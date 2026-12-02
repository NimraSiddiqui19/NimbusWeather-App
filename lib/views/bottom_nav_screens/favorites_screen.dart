import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nimbus_weather_app/controllers/favorite_controller.dart';
import 'package:get/get.dart';
import 'package:nimbus_weather_app/models/get_fav_model.dart';
import '../../theme/app_colors.dart';

/// A very simple model for one favorite city.
// class FavoriteCity {
//   String name;
//   String temperature;
//   String note;
//   bool isCloudy;
//
//   FavoriteCity({
//     required this.name,
//     required this.temperature,
//     required this.note,
//     this.isCloudy = false,
//   });
// }

/// Favorites screens (Figma sections 11 to 14):
/// list, add/edit note sheet, saving state, and delete confirmation.
/// Data is static for now (no API).
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoriteController favoriteController = Get.put(FavoriteController());

  // final List<FavoriteCity> favorites = [
  //   FavoriteCity(name: 'Karachi', temperature: '28°', note: 'Home town'),
  //   FavoriteCity(
  //     name: 'Tokyo',
  //     temperature: '17°',
  //     note: 'Trip in spring',
  //     isCloudy: true,
  //   ),
  // ];

  // Add a new favorite (opens the sheet for a sample city).
  Future<void> _addFavorite() async {
    final note = await _openNoteSheet(
      cityName: 'Paris',
      cityInfo: 'France · Europe',
      oldNote: '',
      isCloudy: true,
    );
    if (note == null) return;
    // setState(() {
    //   favoriteController.listOfFav.add(
    //     FavoriteCity(
    //       name: 'Paris',
    //       temperature: '14°',
    //       note: note,
    //       isCloudy: true,
    //     ),
    //   );
    // });
  }

  // Edit the note of an existing favorite.
  Future<void> _editFavorite(Favorites city) async {
    final note = await _openNoteSheet(
      cityName: city.city!.name ?? "",
      cityInfo: 'Saved city',
      oldNote: city.note ?? "",
      isCloudy: city.city!.weather!.condition!.icon == "cloud-rain",
    );
    if (note == null) return;
    setState(() {
      city.note = note;
    });
  }

  // Ask before deleting.
  Future<void> _deleteFavorite(Favorites city) async {
    final sure = await Get.dialog<bool>(_deleteDialog(city));
    if (sure == true) {
      setState(() {
        favoriteController.listOfFav.remove(city);
      });
    }
  }

  Future<String?> _openNoteSheet({
    required String cityName,
    required String cityInfo,
    required String oldNote,
    required bool isCloudy,
  }) {
    return Get.bottomSheet<String>(
      NoteSheet(
        cityName: cityName,
        cityInfo: cityInfo,
        oldNote: oldNote,
        isCloudy: isCloudy,
      ),
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(() {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _header(),
                SizedBox(height: 16.h),
                favoriteController.isLoading.value
                    ? Center(child: CircularProgressIndicator())
                    : Expanded(
                  child: favoriteController.listOfFav.isEmpty
                      ? _emptyView()
                      : ListView.builder(
                          itemCount: favoriteController.listOfFav.length,
                          itemBuilder: (context, index) {
                            return _favoriteCard(
                              favoriteController.listOfFav[index],
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Favorites',
                style: GoogleFonts.sora(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navy,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                '${favoriteController.listOfFav.length} saved cities',
                style: GoogleFonts.dmSans(
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        ElevatedButton.icon(
          onPressed: _addFavorite,
          icon: Icon(Icons.add, size: 18.r),
          label: Text(
            'Add',
            style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.r),
            ),
          ),
        ),
      ],
    );
  }

  Widget _emptyView() {
    return Center(
      child: Text(
        'No favorites yet. Tap Add to save a city.',
        style: GoogleFonts.dmSans(
          fontSize: 14.sp,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }

  Widget _favoriteCard(Favorites city) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Row(
        children: [
          // Weather icon tile
          Container(
            width: 48.r,
            height: 48.r,
            decoration: BoxDecoration(
              color: city.city!.weather!.condition!.icon == "cloud-rain"
                  ? const Color(0xFFE5EDFF)
                  : const Color(0xFFFFF2CC),
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Icon(
              city.city!.weather!.condition!.icon == "cloud-rain"
                  ? Icons.cloud_outlined
                  : Icons.wb_sunny_outlined,
              size: 26.r,
              color: city.city!.weather!.condition!.icon == "cloud-rain"
                  ? AppColors.primary
                  : const Color(0xFFFFB800),
            ),
          ),
          SizedBox(width: 12.w),

          // City name and note
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${city.city!.name ?? ""} ${city.city!.weather!.temperatureC ?? ""}',
                  style: GoogleFonts.sora(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(
                      Icons.edit_outlined,
                      size: 12.r,
                      color: AppColors.textSecondary,
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: Text(
                        '"${city.note}"',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.dmSans(
                          fontSize: 12.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Edit and delete buttons
          _squareButton(
            icon: Icons.edit_outlined,
            color: AppColors.primary,
            background: const Color(0xFFE5EDFF),
            onTap: () => _editFavorite(city),
          ),
          SizedBox(width: 8.w),
          _squareButton(
            icon: Icons.delete_outline,
            color: AppColors.error,
            background: const Color(0xFFFDE8E6),
            onTap: () => _deleteFavorite(city),
          ),
        ],
      ),
    );
  }

  Widget _squareButton({
    required IconData icon,
    required Color color,
    required Color background,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        width: 34.r,
        height: 34.r,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(icon, size: 18.r, color: color),
      ),
    );
  }

  // Delete confirmation (Figma screen 14)
  Widget _deleteDialog(Favorites city) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44.r,
              height: 44.r,
              decoration: const BoxDecoration(
                color: Color(0xFFFDE8E6),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.delete_outline, color: AppColors.error),
            ),
            SizedBox(height: 12.h),
            Text(
              'Remove ${city.city!.name ?? ""}?',
              style: GoogleFonts.sora(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.navy,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              'This deletes "${city.note}" from your favorites.',
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(
                fontSize: 13.sp,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 16.h),
            SizedBox(
              width: double.infinity,
              height: 46.h,
              child: ElevatedButton(
                onPressed: () => Get.back(result: true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.error,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                ),
                child: Text(
                  'Delete',
                  style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
                ),
              ),
            ),
            SizedBox(height: 8.h),
            SizedBox(
              width: double.infinity,
              height: 46.h,
              child: OutlinedButton(
                onPressed: () => Get.back(result: false),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.navy,
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                ),
                child: Text(
                  'Cancel',
                  style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Add / edit note sheet (Figma screens 12 and 13).
/// Pops with the typed note when saved.
class NoteSheet extends StatefulWidget {
  final String cityName;
  final String cityInfo;
  final String oldNote;
  final bool isCloudy;

  const NoteSheet({
    super.key,
    required this.cityName,
    required this.cityInfo,
    required this.oldNote,
    required this.isCloudy,
  });

  @override
  State<NoteSheet> createState() => _NoteSheetState();
}

class _NoteSheetState extends State<NoteSheet> {
  static const int maxLength = 120;

  late final TextEditingController noteController;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    noteController = TextEditingController(text: widget.oldNote);
  }

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  // Fake save: show the "Saving..." state for a moment, then close.
  Future<void> _save() async {
    setState(() {
      isSaving = true;
    });
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    Get.back(result: noteController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    // Keeps the sheet above the keyboard.
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h + keyboardHeight),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Little handle
          Center(
            child: Container(
              width: 36.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'Save to favorites',
            style: GoogleFonts.sora(
              fontSize: 17.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
          SizedBox(height: 12.h),

          // City tile
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Row(
              children: [
                Container(
                  width: 36.r,
                  height: 36.r,
                  decoration: BoxDecoration(
                    color: widget.isCloudy
                        ? const Color(0xFFE5EDFF)
                        : const Color(0xFFFFF2CC),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(
                    widget.isCloudy
                        ? Icons.cloud_outlined
                        : Icons.wb_sunny_outlined,
                    size: 20.r,
                    color: widget.isCloudy
                        ? AppColors.primary
                        : const Color(0xFFFFB800),
                  ),
                ),
                SizedBox(width: 12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.cityName,
                      style: GoogleFonts.dmSans(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.navy,
                      ),
                    ),
                    Text(
                      widget.cityInfo,
                      style: GoogleFonts.dmSans(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),

          // Label and live counter
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Note (optional)',
                style: GoogleFonts.dmSans(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                '${noteController.text.length}/$maxLength',
                style: GoogleFonts.dmSans(
                  fontSize: 12.sp,
                  color: AppColors.hint,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),

          // Note field (disabled while saving)
          TextField(
            controller: noteController,
            enabled: !isSaving,
            maxLength: maxLength,
            onChanged: (text) => setState(() {}),
            style: GoogleFonts.dmSans(fontSize: 15.sp, color: AppColors.navy),
            decoration: InputDecoration(
              counterText: '',
              hintText: 'Honeymoon trip',
              hintStyle: GoogleFonts.dmSans(color: AppColors.hint),
              filled: true,
              fillColor: isSaving ? AppColors.background : Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(color: AppColors.primary),
              ),
            ),
          ),
          SizedBox(height: 16.h),

          // Save button (shows a spinner while saving)
          SizedBox(
            width: double.infinity,
            height: 52.h,
            child: ElevatedButton(
              onPressed: isSaving ? null : _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                disabledBackgroundColor: AppColors.primary.withValues(
                  alpha: 0.5,
                ),
                foregroundColor: Colors.white,
                disabledForegroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
              child: isSaving
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 16.r,
                          height: 16.r,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          'Saving...',
                          style: GoogleFonts.dmSans(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.favorite_border, size: 18.r),
                        SizedBox(width: 8.w),
                        Text(
                          'Save to favorites',
                          style: GoogleFonts.dmSans(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
