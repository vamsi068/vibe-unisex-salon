import 'package:material_ui/material_ui.dart';
import '../models/salon_models.dart';
import '../state/salon_store.dart';
import '../theme/vibe_theme.dart';
import '../utils/external_links.dart';
import '../widgets/salon_map_view.dart';
import '../widgets/vibe_decorations.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({
    super.key,
    required this.store,
    required this.data,
  });

  final SalonStore store;
  final SalonBootstrapData data;

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  SalonServiceItem? _selectedService;
  DateTime? _selectedDate;
  String? _selectedTime;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _applyPreselectedService();
  }

  @override
  void didUpdateWidget(covariant ContactPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    _applyPreselectedService();
  }

  void _applyPreselectedService() {
    final pre = widget.store.preselectedBookingService;
    if (pre != null) {
      final match = widget.data.services.where((s) => s.id == pre.id).firstOrNull;
      if (match != null) {
        _selectedService = match;
      }
      widget.store.clearPreselectedBookingService();
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 90)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _confirmWhatsAppBooking() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedService == null) {
      _showToast('Please choose a service.', isError: true);
      return;
    }
    if (_selectedDate == null) {
      _showToast('Please select your preferred date.', isError: true);
      return;
    }
    if (_selectedTime == null) {
      _showToast('Please select a preferred time slot.', isError: true);
      return;
    }

    setState(() => _submitting = true);
    final req = AppointmentRequest(
      customerName: _nameCtrl.text,
      phoneNumber: _phoneCtrl.text,
      serviceId: _selectedService!.id,
      serviceName: _selectedService!.name,
      preferredDate: _selectedDate!,
      preferredTime: _selectedTime!,
      notes: _notesCtrl.text,
      bookingSource: 'contact_page',
    );

    try {
      await widget.store.submitAppointment(req);
      if (!mounted) return;
      final settings = widget.data.settings;
      await ExternalLinks.openWhatsAppBooking(
        whatsappNumber: settings.whatsappNumber,
        brandName: settings.brandName,
        customerName: req.customerName,
        phoneNumber: req.phoneNumber,
        serviceName: req.serviceName,
        date: req.formattedDisplayDate,
        time: req.preferredTime,
        notes: req.notes,
      );
      _nameCtrl.clear();
      _phoneCtrl.clear();
      _notesCtrl.clear();
      setState(() {
        _selectedService = null;
        _selectedDate = null;
        _selectedTime = null;
      });
      _showToast('Appointment confirmed! Opening WhatsApp...');
    } catch (e) {
      if (!mounted) return;
      _showToast('Could not save appointment: $e', isError: true);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  void _showToast(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor:
            isError ? VibeColors.crimsonDark : VibeColors.whatsappDark,
        content: Text(message),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = widget.data.settings;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 920;

    return Column(
      children: [
        // 1. Contact Full-Bleed Hero
        _ContactHeroBanner(
          settings: settings,
          testimonials: widget.data.testimonials,
        ),

        // 2. Cream Section: Booking Card + Contact Cards + Find Us Here Map
        Container(
          width: double.infinity,
          color: VibeColors.cream,
          padding: const EdgeInsets.symmetric(vertical: 42),
          child: VibeContentWidth(
            child: Column(
              children: [
                isDesktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 56, child: _buildBookingFormCard()),
                          const SizedBox(width: 24),
                          Expanded(
                            flex: 44,
                            child: _ContactRightColumn(
                              settings: settings,
                              onWalkinTap: () =>
                                  widget.store.navigateTo(SalonRoute.gallery),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          _buildBookingFormCard(),
                          const SizedBox(height: 24),
                          _ContactRightColumn(
                            settings: settings,
                            onWalkinTap: () =>
                                widget.store.navigateTo(SalonRoute.gallery),
                          ),
                        ],
                      ),
                const SizedBox(height: 28),
                _FindUsMapCard(settings: settings),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBookingFormCard() {
    final dateText = _selectedDate == null
        ? 'DD / MM / YYYY'
        : '${_selectedDate!.day.toString().padLeft(2, '0')} / ${_selectedDate!.month.toString().padLeft(2, '0')} / ${_selectedDate!.year}';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE7DFD4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Dark Curved Header Band
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(26, 22, 26, 24),
            decoration: const BoxDecoration(
              color: Color(0xFF110E0D),
              border: Border(
                top: BorderSide(color: VibeColors.goldBright, width: 2.0),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF1D1614),
                    border: Border.all(color: VibeColors.gold, width: 1.1),
                  ),
                  child: const Icon(
                    Icons.calendar_month_rounded,
                    color: VibeColors.goldBright,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Book Your ',
                              style: VibeText.serif(size: 28, color: Colors.white),
                            ),
                            TextSpan(
                              text: 'Appointment',
                              style: VibeText.serif(
                                size: 28,
                                color: VibeColors.crimsonBright,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Fill the form and we will confirm your booking on WhatsApp.',
                        style: VibeText.body(
                          size: 12.5,
                          color: VibeColors.textMutedDark,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // White Form Body
          Padding(
            padding: const EdgeInsets.all(26),
            child: Form(
              key: _formKey,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final twoCol = constraints.maxWidth >= 480;
                  Widget pair(Widget a, Widget b) {
                    if (!twoCol) {
                      return Column(
                        children: [a, const SizedBox(height: 14), b],
                      );
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: a),
                        const SizedBox(width: 16),
                        Expanded(child: b),
                      ],
                    );
                  }

                  return Column(
                    children: [
                      pair(
                        _LabeledField(
                          label: 'Your Name',
                          required: true,
                          child: TextFormField(
                            controller: _nameCtrl,
                            style: VibeText.body(
                              size: 13.5,
                              color: VibeColors.textPrimaryLight,
                            ),
                            decoration: _fieldDeco(
                              'Enter your full name',
                              Icons.person_outline_rounded,
                            ),
                            validator: (v) => (v == null || v.trim().length < 2)
                                ? 'Please enter your name'
                                : null,
                          ),
                        ),
                        _LabeledField(
                          label: 'Phone Number',
                          required: true,
                          child: TextFormField(
                            controller: _phoneCtrl,
                            keyboardType: TextInputType.phone,
                            style: VibeText.body(
                              size: 13.5,
                              color: VibeColors.textPrimaryLight,
                            ),
                            decoration: _fieldDeco(
                              'Enter mobile number',
                              Icons.phone_outlined,
                            ),
                            validator: (v) => (v == null || v.trim().length < 7)
                                ? 'Enter valid mobile number'
                                : null,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      pair(
                        _LabeledField(
                          label: 'Select Service',
                          required: true,
                          child: DropdownButtonFormField<SalonServiceItem>(
                            initialValue: _selectedService,
                            isExpanded: true,
                            dropdownColor: Colors.white,
                            style: VibeText.body(
                              size: 13.5,
                              color: VibeColors.textPrimaryLight,
                            ),
                            decoration: _fieldDeco(
                              'Choose a service',
                              Icons.content_cut_rounded,
                            ),
                            items: [
                              for (final s in widget.data.services)
                                DropdownMenuItem(
                                  value: s,
                                  child: Text('${s.name} (${s.formattedPrice})'),
                                ),
                            ],
                            onChanged: (v) => setState(() => _selectedService = v),
                          ),
                        ),
                        _LabeledField(
                          label: 'Preferred Date',
                          required: true,
                          child: InkWell(
                            onTap: _pickDate,
                            borderRadius: BorderRadius.circular(10),
                            child: InputDecorator(
                              decoration: _fieldDeco(
                                'DD / MM / YYYY',
                                Icons.calendar_today_outlined,
                              ),
                              child: Text(
                                dateText,
                                style: VibeText.body(
                                  size: 13.5,
                                  color: _selectedDate == null
                                      ? VibeColors.textMutedLight
                                      : VibeColors.textPrimaryLight,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      pair(
                        _LabeledField(
                          label: 'Select Time',
                          required: true,
                          child: DropdownButtonFormField<String>(
                            initialValue: _selectedTime,
                            isExpanded: true,
                            dropdownColor: Colors.white,
                            style: VibeText.body(
                              size: 13.5,
                              color: VibeColors.textPrimaryLight,
                            ),
                            decoration: _fieldDeco(
                              'Select time slot',
                              Icons.schedule_rounded,
                            ),
                            items: [
                              for (final slot in widget.data.timeSlots)
                                DropdownMenuItem(
                                  value: slot.slotLabel,
                                  child: Text(slot.slotLabel),
                                ),
                            ],
                            onChanged: (v) => setState(() => _selectedTime = v),
                          ),
                        ),
                        _LabeledField(
                          label: 'Any Note (Optional)',
                          required: false,
                          child: TextFormField(
                            controller: _notesCtrl,
                            style: VibeText.body(
                              size: 13.5,
                              color: VibeColors.textPrimaryLight,
                            ),
                            decoration: _fieldDeco(
                              'Any preference?',
                              Icons.edit_outlined,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      VibePrimaryButton(
                        label: 'Confirm Booking on WhatsApp',
                        leadingIcon: Icons.chat_rounded,
                        trailingIcon: Icons.arrow_forward_rounded,
                        gradient: VibeColors.whatsappGradient,
                        borderRadius: 10,
                        fullWidth: true,
                        fontSize: 15,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        isLoading: _submitting,
                        onTap: _confirmWhatsAppBooking,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.lock_outline_rounded,
                            size: 13,
                            color: VibeColors.textMutedLight,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'We will confirm your appointment instantly on WhatsApp.',
                              style: VibeText.body(
                                size: 11.5,
                                color: VibeColors.textMutedLight,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _fieldDeco(String hint, IconData prefixIcon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: VibeText.body(size: 13, color: VibeColors.textMutedLight),
      prefixIcon: Icon(prefixIcon, size: 18, color: VibeColors.textSecondaryLight),
      filled: true,
      fillColor: const Color(0xFFFAF8F5),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE0D8CE)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE0D8CE)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: VibeColors.crimson, width: 1.3),
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.label,
    required this.required,
    required this.child,
  });

  final String label;
  final bool required;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: label,
                style: VibeText.body(
                  size: 12.5,
                  weight: FontWeight.w600,
                  color: VibeColors.textPrimaryLight,
                ),
              ),
              if (required)
                TextSpan(
                  text: ' *',
                  style: VibeText.body(
                    size: 12.5,
                    weight: FontWeight.w700,
                    color: VibeColors.crimson,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        child,
      ],
    );
  }
}

// ============================================================================
// CONTACT HERO BANNER
// ============================================================================
class _ContactHeroBanner extends StatelessWidget {
  const _ContactHeroBanner({
    required this.settings,
    required this.testimonials,
  });

  final SalonSettings settings;
  final List<Testimonial> testimonials;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 640;

    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: VibeNetworkImage(url: settings.contactHeroImageUrl),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withValues(alpha: 0.94),
                    Colors.black.withValues(alpha: 0.80),
                    Colors.black.withValues(alpha: 0.35),
                  ],
                  stops: const [0.0, 0.52, 1.0],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
          ),
          VibeContentWidth(
            padding: EdgeInsets.fromLTRB(24, compact ? 34 : 50, 24, 34),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VibeSectionEyebrow(
                  label: 'GET IN TOUCH',
                  centered: false,
                  leadingLineOnly: true,
                ),
                const SizedBox(height: 14),
                Text(
                  'Book Your',
                  style: VibeText.serif(
                    size: compact ? 42 : 58,
                    color: Colors.white,
                    height: 1.0,
                  ),
                ),
                Text(
                  'Appointment',
                  style: VibeText.script(
                    size: compact ? 58 : 80,
                    color: VibeColors.crimsonBright,
                    height: 0.92,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 56),
                  child: GoldSwooshUnderline(
                    width: 240,
                    height: 14,
                    includeRedTail: false,
                  ),
                ),
                const SizedBox(height: 14),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: Text(
                    settings.contactHeroDesc,
                    style: VibeText.body(
                      size: 14,
                      color: VibeColors.textSecondaryDark,
                      height: 1.6,
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 24,
                  runSpacing: 18,
                  children: [
                    Wrap(
                      spacing: 22,
                      runSpacing: 12,
                      children: const [
                        _ContactHeroFeature(
                          Icons.content_cut_rounded,
                          'Expert Stylists',
                          'For Him & Her',
                        ),
                        _ContactHeroFeature(
                          Icons.diamond_outlined,
                          'Premium Products',
                          'Loved by Families',
                        ),
                        _ContactHeroFeature(
                          Icons.favorite_rounded,
                          'Unisex Family Salon',
                          'Walk-ins Welcome',
                        ),
                      ],
                    ),
                    // Happy Clients Glass Pill
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xD915110F),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: VibeColors.goldBorder,
                          width: 1.0,
                        ),
                      ),
                      child: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 14,
                        runSpacing: 10,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: List.generate(
                                  5,
                                  (_) => const Icon(
                                    Icons.star_rounded,
                                    size: 16,
                                    color: VibeColors.goldBright,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '${settings.rating.toStringAsFixed(1)} ',
                                      style: VibeText.body(
                                        size: 12.5,
                                        weight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                    ),
                                    TextSpan(
                                      text: settings.ratingLabel,
                                      style: VibeText.body(
                                        size: 12,
                                        color: VibeColors.textSecondaryDark,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          if (testimonials.isNotEmpty)
                            SizedBox(
                              width: 78,
                              height: 36,
                              child: Stack(
                                children: [
                                  for (var i = 0;
                                      i < testimonials.take(3).length;
                                      i++)
                                    Positioned(
                                      left: i * 20.0,
                                      child: Container(
                                        width: 34,
                                        height: 34,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: VibeColors.goldBright,
                                            width: 1.5,
                                          ),
                                        ),
                                        clipBehavior: Clip.antiAlias,
                                        child: VibeNetworkImage(
                                          url: testimonials[i].avatarUrl,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactHeroFeature extends StatelessWidget {
  const _ContactHeroFeature(this.icon, this.title, this.subtitle);

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 22, color: VibeColors.gold),
        const SizedBox(width: 9),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: VibeText.body(
                size: 13,
                weight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Text(
              subtitle,
              style: VibeText.body(size: 11, color: VibeColors.textMutedDark),
            ),
          ],
        ),
      ],
    );
  }
}

// ============================================================================
// CONTACT RIGHT COLUMN (DARK CONTACT CARD + OPENING HOURS + WALK-INS)
// ============================================================================
class _ContactRightColumn extends StatelessWidget {
  const _ContactRightColumn({
    required this.settings,
    required this.onWalkinTap,
  });

  final SalonSettings settings;
  final VoidCallback onWalkinTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Dark Contact Us Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF110E0D),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: VibeColors.goldBorder, width: 1.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Contact Us',
                    style: VibeText.serif(size: 24, color: Colors.white),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Container(height: 1, color: VibeColors.goldHairline),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _DarkInfoRow(
                icon: Icons.phone_rounded,
                title: 'Call Us',
                detail: '${settings.phonePrimary}, ${settings.phoneSecondary}',
                onTap: () => ExternalLinks.callPhone(settings.phonePrimary),
              ),
              const SizedBox(height: 16),
              _DarkInfoRow(
                icon: Icons.email_rounded,
                title: 'Email Us',
                detail: settings.email,
                onTap: () => ExternalLinks.sendEmail(settings.email),
              ),
              const SizedBox(height: 16),
              _DarkInfoRow(
                icon: Icons.location_on_rounded,
                title: 'Visit Us',
                detail: '${settings.addressLine1}\n${settings.addressLine2}',
                onTap: () => ExternalLinks.openUrl(settings.googleMapsUrl),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        // Bottom 2 Side-by-Side Cards (stacked on compact mobile)
        LayoutBuilder(
          builder: (context, constraints) {
            final openingCard = Container(
              constraints: const BoxConstraints(minHeight: 215),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE7DFD4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.schedule_rounded,
                        size: 17,
                        color: VibeColors.goldMuted,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Opening Hours',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: VibeText.serif(
                            size: 14.5,
                            color: VibeColors.textPrimaryLight,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: VibeColors.crimson,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'OPEN DAILY',
                          style: VibeText.body(
                            size: 8,
                            weight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        settings.openingDays,
                        style: VibeText.body(
                          size: 12.5,
                          weight: FontWeight.w600,
                          color: VibeColors.textPrimaryLight,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        settings.openingHoursStart,
                        style: VibeText.body(
                          size: 15,
                          weight: FontWeight.w700,
                          color: VibeColors.crimson,
                          height: 1.15,
                        ),
                      ),
                      Text(
                        'to ${settings.openingHoursEnd}',
                        style: VibeText.body(
                          size: 14,
                          weight: FontWeight.w600,
                          color: VibeColors.crimson,
                          height: 1.15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '10 AM to 9 PM',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: VibeText.body(
                                size: 12,
                                weight: FontWeight.w700,
                                color: VibeColors.textPrimaryLight,
                              ),
                            ),
                            Text(
                              'All 7 Days',
                              style: VibeText.body(
                                size: 11,
                                color: VibeColors.textMutedLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.access_time_filled_rounded,
                        size: 32,
                        color: VibeColors.gold.withValues(alpha: 0.42),
                      ),
                    ],
                  ),
                ],
              ),
            );

            final walkinCard = MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: onWalkinTap,
                child: Container(
                  height: 215,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: VibeColors.goldBorder),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      VibeNetworkImage(url: settings.walkinCardImageUrl),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.85),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 14,
                        right: 14,
                        bottom: 14,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Walk-ins Welcome',
                              style: VibeText.serif(
                                size: 16.5,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    'Experience the ${settings.brandName}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: VibeText.body(
                                      size: 11,
                                      color: VibeColors.textSecondaryDark,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 13,
                                  color: VibeColors.crimsonBright,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );

            if (constraints.maxWidth < 400) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  openingCard,
                  const SizedBox(height: 14),
                  walkinCard,
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: openingCard),
                const SizedBox(width: 14),
                Expanded(child: walkinCard),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _DarkInfoRow extends StatelessWidget {
  const _DarkInfoRow({
    required this.icon,
    required this.title,
    required this.detail,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String detail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: VibeColors.crimson,
              ),
              child: Icon(icon, size: 18, color: Colors.white),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: VibeText.body(
                      size: 13,
                      weight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    detail,
                    style: VibeText.body(
                      size: 12.5,
                      color: VibeColors.textSecondaryDark,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// FIND US HERE — LIVE INTERACTIVE GOOGLE MAPS CARD
// ============================================================================
class _FindUsMapCard extends StatelessWidget {
  const _FindUsMapCard({required this.settings});
  final SalonSettings settings;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 820;

    final leftPanel = Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  'Find Us Here',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: VibeText.serif(
                    size: 28,
                    color: VibeColors.textPrimaryLight,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.location_on_rounded,
                color: VibeColors.crimson,
                size: 26,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            settings.addressLine1,
            style: VibeText.body(
              size: 15,
              weight: FontWeight.w600,
              color: VibeColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            settings.addressLine2,
            style: VibeText.body(
              size: 12.5,
              color: VibeColors.textSecondaryLight,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Easy to reach, easy to park. Visit us for your next style session.',
            style: VibeText.body(
              size: 12,
              color: VibeColors.textMutedLight,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 20),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => ExternalLinks.openUrl(settings.directionsUrl),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF141110),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Get Directions',
                      style: VibeText.body(
                        size: 13,
                        weight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      size: 16,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );

    final mapPanel = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 260,
          width: double.infinity,
          child: SalonMapView(
            title: settings.addressLine1,
            address: settings.addressLine2,
            latitude: settings.latitude,
            longitude: settings.longitude,
            directionsUrl: settings.directionsUrl,
            onGetDirections: () =>
                ExternalLinks.openUrl(settings.directionsUrl),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: const BoxDecoration(
            color: Color(0xFF141110),
            border: Border(
              top: BorderSide(color: VibeColors.goldBorder, width: 0.8),
            ),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.location_on_rounded,
                size: 16,
                color: VibeColors.crimsonBright,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${settings.mapRoadLabel} • ${settings.latitude.toStringAsFixed(6)}, ${settings.longitude.toStringAsFixed(6)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: VibeText.body(
                    size: 12,
                    color: VibeColors.textSecondaryDark,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () => ExternalLinks.openUrl(settings.directionsUrl),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.directions_rounded,
                        size: 15,
                        color: VibeColors.goldBright,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        'Get Directions',
                        style: VibeText.body(
                          size: 12,
                          weight: FontWeight.w600,
                          color: VibeColors.goldBright,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE7DFD4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: isWide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 40, child: leftPanel),
                Expanded(flex: 60, child: mapPanel),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [leftPanel, mapPanel],
            ),
    );
  }
}
