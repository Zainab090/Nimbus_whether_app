import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/favourites_controller.dart';
import '../../models/favourites.dart';
import '../../utils/app_colors.dart';

const int _maxNoteLength = 120;

/// Opens the "Save to favorites" sheet for editing one favourite's note.
Future<void> showFavouriteEditSheet(
    BuildContext context, {
      required Favourites favourite,
      required FavouritesController controller,
    }) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: const Color(0x730B1B3A),
    builder: (_) => _FavouriteEditSheet(
      favourite: favourite,
      controller: controller,
    ),
  );
}

class _FavouriteEditSheet extends StatefulWidget {
  final Favourites favourite;
  final FavouritesController controller;

  const _FavouriteEditSheet({
    required this.favourite,
    required this.controller,
  });

  @override
  State<_FavouriteEditSheet> createState() => _FavouriteEditSheetState();
}

class _FavouriteEditSheetState extends State<_FavouriteEditSheet> {
  late final TextEditingController _noteController;

  static const Color _fieldFillSaving = Color(0xFFEEF3FF);
  static const Color _buttonSaving = Color(0xFF7DA2FF);

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(text: widget.favourite.note ?? '');
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    FocusScope.of(context).unfocus();

    final id = widget.favourite.id;
    final note = _noteController.text.trim();

    // Nothing changed, nothing to send.
    if (id == null || note == (widget.favourite.note ?? '')) {
      Navigator.of(context).pop();
      return;
    }

    final saved = await widget.controller.updateNote(id, note);

    if (saved && mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final city = widget.favourite.city;

    return Obx(() {
      final saving = widget.controller.isSaving.value;

      return PopScope(
        // Back button / tapping outside is ignored while the request runs.
        canPop: !saving,
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Drag handle
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFFCFD8EE),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    'Save to favorites',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.NavyBlue,
                    ),
                  ),

                  const SizedBox(height: 14),

                  // City being edited
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2F6FF),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8EFFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.cloud_outlined,
                            color: AppColors.BrightBlue,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                city?.name ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.NavyBlue,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                city?.country ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF7183A7),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Label + live character counter
                  ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _noteController,
                    builder: (_, value, __) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Note (optional)',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.grey,
                            ),
                          ),
                          Text(
                            '${value.text.length}/$_maxNoteLength',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF7183A7),
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 8),

                  // Note field
                  TextField(
                    controller: _noteController,
                    enabled: !saving,
                    autofocus: true,
                    maxLength: _maxNoteLength,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => saving ? null : _onSave(),
                    style: TextStyle(
                      fontSize: 14,
                      color: saving ? AppColors.grey : AppColors.NavyBlue,
                    ),
                    decoration: InputDecoration(
                      counterText: '',
                      hintText: 'Add a note',
                      filled: true,
                      fillColor: saving ? _fieldFillSaving : Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: saving
                              ? _fieldFillSaving
                              : AppColors.greyBlue,
                        ),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: _fieldFillSaving),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: AppColors.BrightBlue,
                          width: 1.2,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Save button -> "Saving..." while the PATCH runs
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: saving ? null : _onSave,
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: AppColors.BrightBlue,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: _buttonSaving,
                        disabledForegroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (saving)
                            const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2,
                                color: Colors.white,
                              ),
                            )
                          else
                            const Icon(Icons.favorite_border, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            saving ? 'Saving…' : 'Save to favorites',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
