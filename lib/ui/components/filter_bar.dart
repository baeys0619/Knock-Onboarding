import 'package:flutter/material.dart';
import '../../data/model/post_model.dart';

// 필터 상태를 UI에서 관리하기 위한 Enum (UI 전용)
enum FilterType { all, post, question }

class FilterBar extends StatelessWidget {
  final FilterType currentFilter;
  final Function(FilterType) onFilterChanged;

  const FilterBar({
    Key? key,
    required this.currentFilter,
    required this.onFilterChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white, // 배경색 흰색
      child: Row(
        children: [
          _buildFilterChip("전체", FilterType.all),
          const SizedBox(width: 8),
          _buildFilterChip("게시글", FilterType.post),
          const SizedBox(width: 8),
          _buildFilterChip("질문", FilterType.question),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, FilterType type) {
    final isSelected = currentFilter == type;
    return GestureDetector(
      onTap: () => onFilterChanged(type),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.black : Colors.grey[300]!,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}