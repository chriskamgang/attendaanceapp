import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DigitalClockWidget extends StatefulWidget {
  final bool is24HourTimeFormat;
  final TextStyle hourMinuteDigitTextStyle;
  final TextStyle secondDigitTextStyle;
  final TextStyle amPmDigitTextStyle;

  const DigitalClockWidget({
    Key? key,
    this.is24HourTimeFormat = true,
    this.hourMinuteDigitTextStyle = const TextStyle(fontSize: 55, color: Colors.white),
    this.secondDigitTextStyle = const TextStyle(fontSize: 24, color: Colors.white),
    this.amPmDigitTextStyle = const TextStyle(fontSize: 24, color: Colors.grey),
  }) : super(key: key);

  @override
  State<DigitalClockWidget> createState() => _DigitalClockWidgetState();
}

class _DigitalClockWidgetState extends State<DigitalClockWidget> {
  late Timer _timer;
  late DateTime _currentTime;

  @override
  void initState() {
    super.initState();
    _currentTime = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _currentTime = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String timeFormat = widget.is24HourTimeFormat ? 'HH:mm' : 'hh:mm';
    final String hourMinute = DateFormat(timeFormat).format(_currentTime);
    final String second = DateFormat('ss').format(_currentTime);
    final String amPm = widget.is24HourTimeFormat ? '' : DateFormat('a').format(_currentTime);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          hourMinute,
          style: widget.hourMinuteDigitTextStyle,
        ),
        const SizedBox(width: 8),
        Text(
          second,
          style: widget.secondDigitTextStyle,
        ),
        if (!widget.is24HourTimeFormat) ...[
          const SizedBox(width: 8),
          Text(
            amPm,
            style: widget.amPmDigitTextStyle,
          ),
        ],
      ],
    );
  }
}
