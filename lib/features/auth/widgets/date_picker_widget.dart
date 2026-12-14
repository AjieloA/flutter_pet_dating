import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:petdating/core/app_colors.dart';

class DatePickerWidget {
  static Future<DateTime?> show({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    String? title,
    String confirmText = "Choose a Date",
    String cancelText = "Cancel",
  }) {
    final now = DateUtils.dateOnly(DateTime.now());
    final first = DateUtils.dateOnly(firstDate ?? DateTime(2000, 1, 1));
    final last = DateUtils.dateOnly(lastDate ?? DateTime(2100, 12, 31));
    final init = DateUtils.dateOnly(initialDate ?? now);
    assert(!first.isAfter(last), 'firstDate 不能晚于 lastDate');
    final safeInit = init.isBefore(first)
        ? first
        : init.isAfter(last)
        ? last
        : init;
    return showModalBottomSheet<DateTime>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      barrierColor: Colors.black54,
      builder: (context) {
        return _CustomDatePickerSheet(
          initialDate: safeInit,
          firstDate: first,
          lastDate: last,
          title: title,
          confirmText: confirmText,
          cancelText: cancelText,
        );
      },
    );
  }
}

class _CustomDatePickerSheet extends StatefulWidget {
  const new({
    super.key,
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
    required this.title,
    required this.confirmText,
    required this.cancelText,
  });
  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final String? title;
  final String confirmText;
  final String cancelText;
  @override
  State<_CustomDatePickerSheet> createState() => __CustomDatePickerSheetState();
}

class __CustomDatePickerSheetState extends State<_CustomDatePickerSheet> {
  late DateTime _displayMonth;
  late DateTime _selectedDate;

  /// 月份英文全称（用于顶部标题展示，如 December 2023）
  static const List<String> _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  /// 星期缩写（以周一为第一列，对应图三：Mo Tu We Th Fr Sa Su）
  static const List<String> _weekdays = [
    'Mo',
    'Tu',
    'We',
    'Th',
    'Fr',
    'Sa',
    'Su',
  ];
  static const Color _bg = Color(0xFF0A0A0D); // 弹窗深黑背景
  static const Color _pink = Color(0xFFE56B7A); // 选中/确认按钮粉色
  static const Color _textMain = Colors.white; // 主要文字
  static const Color _textMuted = Colors.white38; // 星期标题等次要文字
  static const Color _textDisabled = Colors.white24; // 禁用/非本月文字
  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
    // 展示月份初始化为选中日期所在月的 1 号
    _displayMonth = DateTime(
      widget.initialDate.year,
      widget.initialDate.month,
      1,
    );
  }

  bool _isSameDay(DateTime a, DateTime b) => DateUtils.isSameDay(a, b);

  /// 判断日期是否超出可选范围（输入日期均已归一化为零点）
  bool _isOutOfRange(DateTime date) =>
      date.isBefore(widget.firstDate) || date.isAfter(widget.lastDate);
  bool get _canGoPrevMonth {
    final prevMonth = DateTime(_displayMonth.year, _displayMonth.month - 1, 1);
    final firstMonth = DateTime(
      widget.firstDate.year,
      widget.firstDate.month,
      1,
    );
    return !prevMonth.isBefore(firstMonth);
  }

  /// 是否允许切换到下一个月
  bool get _canGoNextMonth {
    final nextMonth = DateTime(_displayMonth.year, _displayMonth.month + 1, 1);
    final lastMonth = DateTime(widget.lastDate.year, widget.lastDate.month, 1);
    return !nextMonth.isAfter(lastMonth);
  }

  void _prevMonth() {
    if (!_canGoPrevMonth) return;
    setState(() {
      _displayMonth = DateTime(_displayMonth.year, _displayMonth.month + 1, 1);
    });
  }

  void _nextMonth() {
    if (!_canGoNextMonth) return;
    setState(() {
      _displayMonth = DateTime(_displayMonth.year, _displayMonth.month - 1, 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: _bg,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        border: Border(top: BorderSide(color: Colors.white, width: 1)),
      ),
      padding: const EdgeInsets.only(top: 16, bottom: 20, left: 16, right: 16),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.title != null) ...[
              Text(
                widget.title!,
                style: const TextStyle(
                  color: _textMain,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 80),
            ],
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: _canGoPrevMonth ? _prevMonth : null,
                  icon: Icon(
                    Icons.chevron_left,
                    color: _canGoPrevMonth ? Colors.white70 : _textDisabled,
                  ),
                ),
                Text(
                  "${_months[_displayMonth.month - 1]} ${_displayMonth.year}",
                  style: const TextStyle(
                    color: _textMain,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                  onPressed: _canGoNextMonth ? _nextMonth : null,
                  icon: Icon(
                    Icons.chevron_right,
                    color: _canGoNextMonth ? Colors.white70 : _textDisabled,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // 星期标题行：Mo Tu We Th Fr Sa Su（7 等分）
            Row(
              children: _weekdays
                  .map(
                    (d) => Expanded(
                      child: Center(
                        child: Text(
                          d,
                          style: const TextStyle(
                            color: _textMuted,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 10),
            // 日期网格（固定 6 行 42 格，避免切月时弹窗高度跳动）
            _buildGrid(),

            const SizedBox(height: 20),

            // 底部按钮栏：Cancel + Choose a Date
            Row(
              children: [
                // 取消按钮：透明底 + 细边框
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white24, width: 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        foregroundColor: Colors.white,
                      ),
                      child: Text(
                        widget.cancelText,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // 确认按钮：粉色实心
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context, _selectedDate),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _pink,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        widget.confirmText,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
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

  /// 构建日历网格（周一为第一列，固定 6 行 42 格，自动补齐前后月真实日期）
  Widget _buildGrid() {
    final year = _displayMonth.year;
    final month = _displayMonth.month;

    // 当月 1 号是周几（Dart: 1=周一 ... 7=周日）
    final firstWeekday = DateTime(year, month, 1).weekday;

    // 当月总天数（下个月第 0 天即本月最后一天）
    final daysInMonth = DateTime(year, month + 1, 0).day;

    // 上个月总天数（用于补齐月初空白格）
    final prevMonthDays = DateTime(year, month, 0).day;

    // 固定 6 周 * 7 天 = 42 格，确保切换不同月份时弹窗高度恒定、按钮不位移
    const totalCells = 42;

    final today = DateUtils.dateOnly(DateTime.now());

    return GridView.builder(
      shrinkWrap: true, // 内嵌在 Column 中必须开启
      physics: const NeverScrollableScrollPhysics(), // 禁止自身滚动
      itemCount: totalCells,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7, // 每周 7 天
        mainAxisSpacing: 6,
        crossAxisSpacing: 4,
        childAspectRatio: 1.15,
      ),
      itemBuilder: (context, index) {
        final DateTime date;
        final bool isCurrentMonth;

        // 根据 index 构造对应月份的真实 DateTime 对象
        if (index < firstWeekday - 1) {
          // 上个月末尾几天（Dart DateTime 支持 month - 1 自动跨年）
          final day = prevMonthDays - (firstWeekday - 1 - index) + 1;
          date = DateTime(year, month - 1, day);
          isCurrentMonth = false;
        } else if (index >= firstWeekday - 1 + daysInMonth) {
          // 下个月开头几天（Dart DateTime 支持 month + 1 自动跨年）
          final day = index - (firstWeekday - 1 + daysInMonth) + 1;
          date = DateTime(year, month + 1, day);
          isCurrentMonth = false;
        } else {
          // 本月日期
          final day = index - (firstWeekday - 1) + 1;
          date = DateTime(year, month, day);
          isCurrentMonth = true;
        }

        // 非本月 或 超出可选范围 → 禁用
        final disabled = !isCurrentMonth || _isOutOfRange(date);
        // 是否当前选中
        final isSelected = isCurrentMonth && _isSameDay(date, _selectedDate);
        // 是否今天
        final isToday = isCurrentMonth && _isSameDay(date, today);

        return GestureDetector(
          behavior: HitTestBehavior.opaque, // 扩大热区，透明区域也可响应点击
          onTap: disabled
              ? null
              : () {
                  setState(() => _selectedDate = date);
                },
          child: Center(
            child: Container(
              width: 38,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                // 选中态：粉色实心；否则透明
                color: isSelected ? _pink : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                // 今天且未选中：白色细描边提示
                border: isToday && !isSelected
                    ? Border.all(color: Colors.white70, width: 1.2)
                    : null,
              ),
              child: Text(
                '${date.day}',
                style: TextStyle(
                  // 禁用态灰暗，选中态白色加粗，普通态白色
                  color: disabled
                      ? _textDisabled
                      : isSelected
                      ? Colors.white
                      : _textMain,
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
