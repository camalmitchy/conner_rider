import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme.dart';

enum DocStatus { verified, pending, notUploaded }

class RiderDocument {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  DocStatus status;
  String? fileName;

  RiderDocument({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.status,
    this.fileName,
  });
}

class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({super.key});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  final _docs = [
    RiderDocument(
      id: 'national_id',
      title: 'National ID',
      subtitle: 'Front and back of your Kenyan National ID',
      icon: Icons.badge_outlined,
      status: DocStatus.verified,
      fileName: 'national_id_james.pdf',
    ),
    RiderDocument(
      id: 'licence',
      title: "Rider's Licence",
      subtitle: 'Valid motorcycle riding licence (Class A)',
      icon: Icons.card_membership_outlined,
      status: DocStatus.verified,
      fileName: 'riders_licence.jpg',
    ),
    RiderDocument(
      id: 'good_conduct',
      title: 'Good Conduct Certificate',
      subtitle: 'Certificate of Good Conduct from DCI Kenya',
      icon: Icons.verified_user_outlined,
      status: DocStatus.pending,
      fileName: 'good_conduct_cert.pdf',
    ),
    RiderDocument(
      id: 'insurance',
      title: 'Insurance Certificate',
      subtitle: 'Valid third-party motorcycle insurance',
      icon: Icons.security_outlined,
      status: DocStatus.notUploaded,
    ),
    RiderDocument(
      id: 'logbook',
      title: 'Vehicle Logbook',
      subtitle: 'Proof of vehicle ownership or authorisation',
      icon: Icons.description_outlined,
      status: DocStatus.notUploaded,
    ),
  ];

  int get _verified =>
      _docs.where((d) => d.status == DocStatus.verified).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        title: Text('Documents', style: Theme.of(context).textTheme.titleLarge),
        backgroundColor: kBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress banner
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1A1A2E), Color(0xFF252545)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.folder_outlined,
                        color: Colors.white70,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '$_verified of ${_docs.length} documents verified',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${(_verified / _docs.length * 100).round()}%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: _verified / _docs.length,
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      valueColor: const AlwaysStoppedAnimation<Color>(kAccent),
                      minHeight: 8,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Complete all documents to unlock full delivery access.',
                    style: TextStyle(color: Colors.white60, fontSize: 11),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Info note
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: kAccent.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: kAccent.withValues(alpha: 0.2)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: kAccent, size: 16),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Accepted: JPG, PNG, PDF · Max 5 MB per file',
                      style: TextStyle(color: kAccent, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Document cards
            ...List.generate(
              _docs.length,
              (i) => _DocCard(
                doc: _docs[i],
                onUpload: () => _showUploadSheet(context, i),
                onView: _docs[i].status != DocStatus.notUploaded
                    ? () => _showViewSheet(context, i)
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showUploadSheet(BuildContext context, int index) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _UploadSheet(
        doc: _docs[index],
        onUploaded: (fileName) {
          setState(() {
            _docs[index].fileName = fileName;
            _docs[index].status = DocStatus.pending;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${_docs[index].title} uploaded. Under review.'),
              backgroundColor: kOnline,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showViewSheet(BuildContext context, int index) {
    final doc = _docs[index];
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(
          color: kSurface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: _statusColor(doc.status).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(doc.icon, color: _statusColor(doc.status)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doc.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      if (doc.fileName != null)
                        Text(
                          doc.fileName!,
                          style: const TextStyle(
                            color: kTextSecondary,
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                ),
                _StatusBadge(doc.status),
              ],
            ),
            const SizedBox(height: 16),
            // Mock preview
            Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(
                color: kBackground,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    doc.fileName?.endsWith('.pdf') == true
                        ? Icons.picture_as_pdf_outlined
                        : Icons.image_outlined,
                    size: 44,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    doc.fileName ?? '',
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                  ),
                ],
              ),
            ),
            if (doc.status == DocStatus.pending) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.hourglass_top_outlined,
                      color: Color(0xFFE65100),
                      size: 16,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Under review — usually 1–2 business days.',
                        style: TextStyle(
                          color: Color(0xFFE65100),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: BorderSide(color: Colors.grey.shade300),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Close',
                      style: TextStyle(color: kTextSecondary),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      _showUploadSheet(context, index);
                    },
                    icon: const Icon(Icons.refresh_outlined, size: 16),
                    label: const Text('Re-upload'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      minimumSize: Size.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Color _statusColor(DocStatus s) {
  switch (s) {
    case DocStatus.verified:
      return kOnline;
    case DocStatus.pending:
      return const Color(0xFFE65100);
    case DocStatus.notUploaded:
      return kTextSecondary;
  }
}

// ── Document card ─────────────────────────────────────────────────────────────
class _DocCard extends StatelessWidget {
  final RiderDocument doc;
  final VoidCallback onUpload;
  final VoidCallback? onView;
  const _DocCard({required this.doc, required this.onUpload, this.onView});

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(doc.status);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [kCardShadow],
        border: doc.status == DocStatus.verified
            ? Border.all(color: kOnline.withValues(alpha: 0.25))
            : null,
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(doc.icon, color: color, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doc.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      doc.subtitle,
                      style: const TextStyle(
                        color: kTextSecondary,
                        fontSize: 11,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _StatusBadge(doc.status),
            ],
          ),
          if (doc.fileName != null) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: kBackground,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    doc.fileName!.endsWith('.pdf')
                        ? Icons.picture_as_pdf_outlined
                        : Icons.image_outlined,
                    size: 16,
                    color: kTextSecondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      doc.fileName!,
                      style: const TextStyle(
                        color: kTextSecondary,
                        fontSize: 12,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              if (onView != null) ...[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onView,
                    icon: const Icon(Icons.visibility_outlined, size: 15),
                    label: const Text('View', style: TextStyle(fontSize: 13)),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      side: BorderSide(color: Colors.grey.shade300),
                      foregroundColor: kTextSecondary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onUpload,
                  icon: Icon(
                    doc.status == DocStatus.notUploaded
                        ? Icons.upload_outlined
                        : Icons.refresh_outlined,
                    size: 15,
                  ),
                  label: Text(
                    doc.status == DocStatus.notUploaded
                        ? 'Upload'
                        : 'Re-upload',
                    style: const TextStyle(fontSize: 13),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    minimumSize: Size.zero,
                    backgroundColor: doc.status == DocStatus.notUploaded
                        ? kAccent
                        : Colors.grey.shade100,
                    foregroundColor: doc.status == DocStatus.notUploaded
                        ? Colors.white
                        : kTextSecondary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Status badge ──────────────────────────────────────────────────────────────
class _StatusBadge extends StatelessWidget {
  final DocStatus status;
  const _StatusBadge(this.status);

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(status);
    final label = switch (status) {
      DocStatus.verified => 'Verified',
      DocStatus.pending => 'Pending',
      DocStatus.notUploaded => 'Required',
    };
    final icon = switch (status) {
      DocStatus.verified => Icons.check_circle_outline,
      DocStatus.pending => Icons.hourglass_top_outlined,
      DocStatus.notUploaded => Icons.upload_outlined,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Upload bottom sheet ───────────────────────────────────────────────────────
class _UploadSheet extends StatefulWidget {
  final RiderDocument doc;
  final ValueChanged<String> onUploaded;
  const _UploadSheet({required this.doc, required this.onUploaded});

  @override
  State<_UploadSheet> createState() => _UploadSheetState();
}

class _UploadSheetState extends State<_UploadSheet> {
  bool _uploading = false;
  double _progress = 0;
  String? _selectedSource;

  void _simulateUpload(String source) async {
    setState(() {
      _uploading = true;
      _progress = 0;
      _selectedSource = source;
    });
    for (var i = 1; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 180));
      if (mounted) setState(() => _progress = i / 10);
    }
    if (mounted) {
      final ext = source == 'PDF' ? '.pdf' : '.jpg';
      final name = '${widget.doc.id}$ext';
      Navigator.pop(context);
      widget.onUploaded(name);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: const BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: kAccent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(widget.doc.icon, color: kAccent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Upload ${widget.doc.title}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        widget.doc.subtitle,
                        style: const TextStyle(
                          color: kTextSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            if (_uploading) ...[
              // Upload progress
              Row(
                children: [
                  Icon(
                    _selectedSource == 'PDF'
                        ? Icons.picture_as_pdf_outlined
                        : Icons.image_outlined,
                    color: kAccent,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Uploading${_selectedSource != null ? ' ($_selectedSource)' : ''}…',
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: _progress,
                            backgroundColor: Colors.grey.shade200,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              kAccent,
                            ),
                            minHeight: 6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '${(_progress * 100).round()}%',
                    style: const TextStyle(
                      color: kAccent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ] else ...[
              // Source options
              const Text(
                'Choose upload source',
                style: TextStyle(
                  color: kTextSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              _SourceOption(
                icon: Icons.camera_alt_outlined,
                label: 'Take a photo',
                subtitle: 'Use your camera to capture the document',
                onTap: () => _simulateUpload('Photo'),
              ),
              const SizedBox(height: 8),
              _SourceOption(
                icon: Icons.photo_library_outlined,
                label: 'Choose from gallery',
                subtitle: 'Select an image from your phone',
                onTap: () => _simulateUpload('Image'),
              ),
              const SizedBox(height: 8),
              _SourceOption(
                icon: Icons.upload_file_outlined,
                label: 'Upload PDF',
                subtitle: 'Select a PDF file from your storage',
                onTap: () => _simulateUpload('PDF'),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: kBackground,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.lock_outline, size: 14, color: kTextSecondary),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Your documents are encrypted and stored securely.',
                        style: TextStyle(color: kTextSecondary, fontSize: 11),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _SourceOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;
  const _SourceOption({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: kBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: kAccent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: kAccent, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(color: kTextSecondary, fontSize: 11),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: kTextSecondary, size: 18),
          ],
        ),
      ),
    );
  }
}
