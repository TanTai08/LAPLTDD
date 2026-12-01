
import 'dart:math';
import 'package:flutter/material.dart';
import 'bmi_result_screen.dart';

class BmiCalc extends StatefulWidget {
  const BmiCalc({super.key});

  @override
  State<BmiCalc> createState() => _BmiCalcState();
}

class _BmiCalcState extends State<BmiCalc> {
  bool isMale = true;
  double height = 170;
  int weight = 60;
  int age = 21;

  static const teal = Color(0xFF087E8B);

  void changeNumber({
    required bool add,
    required bool changeWeight,
  }) {
    setState(() {
      if (changeWeight) {
        weight = (weight + (add ? 1 : -1)).clamp(1, 300);
      } else {
        age = (age + (add ? 1 : -1)).clamp(1, 120);
      }
    });
  }

  void calculate() {
    final bmi = weight / pow(height / 100, 2);

    String status;
    Color statusColor;

    if (bmi < 18.5) {
      status = 'Thiếu cân';
      statusColor = Colors.orange.shade800;
    } else if (bmi < 25) {
      status = 'Bình thường';
      statusColor = Colors.green.shade700;
    } else if (bmi < 30) {
      status = 'Thừa cân';
      statusColor = Colors.deepOrange;
    } else {
      status = 'Béo phì';
      statusColor = Colors.red.shade700;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BmiResultScreen(
          age: age,
          result: bmi,
          isMale: isMale,
          status: status,
          statusColor: statusColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 18),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: teal.withOpacity(.12),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(
                      Icons.monitor_heart_outlined,
                      color: teal,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SỨC KHỎE',
                        style: TextStyle(
                          fontSize: 11,
                          letterSpacing: 1.5,
                          color: teal,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Tính chỉ số BMI',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 4, 18, 18),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Giới tính',
                        style: _sectionStyle,
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(
                            child: _GenderOption(
                              label: 'Nam',
                              icon: Icons.male,
                              selected: isMale,
                              onTap: () {
                                setState(() {
                                  isMale = true;
                                });
                              },
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: _GenderOption(
                              label: 'Nữ',
                              icon: Icons.female,
                              selected: !isMale,
                              onTap: () {
                                setState(() {
                                  isMale = false;
                                });
                              },
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Chiều cao',
                            style: _sectionStyle,
                          ),

                          Text(
                            '${height.round()} cm',
                            style: const TextStyle(
                              color: teal,
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                        ],
                      ),

                      Slider(
                        value: height,
                        min: 100,
                        max: 220,
                        divisions: 120,
                        activeColor: teal,
                        onChanged: (value) {
                          setState(() {
                            height = value;
                          });
                        },
                      ),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Text('100 cm', style: _hintStyle),
                          Text('220 cm', style: _hintStyle),
                        ],
                      ),

                      const SizedBox(height: 28),

                      const Text(
                        'Thông tin cá nhân',
                        style: _sectionStyle,
                      ),

                      const SizedBox(height: 12),

                      _ValueLine(
                        icon: Icons.fitness_center,
                        title: 'Cân nặng',
                        value: '$weight kg',
                        onMinus: () {
                          changeNumber(
                            add: false,
                            changeWeight: true,
                          );
                        },
                        onPlus: () {
                          changeNumber(
                            add: true,
                            changeWeight: true,
                          );
                        },
                      ),

                      const Divider(height: 26),

                      _ValueLine(
                        icon: Icons.cake_outlined,
                        title: 'Tuổi',
                        value: '$age tuổi',
                        onMinus: () {
                          changeNumber(
                            add: false,
                            changeWeight: false,
                          );
                        },
                        onPlus: () {
                          changeNumber(
                            add: true,
                            changeWeight: false,
                          );
                        },
                      ),

                      const SizedBox(height: 28),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: calculate,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: teal,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(13),
                            ),
                          ),
                          child: const Text(
                            'XEM KẾT QUẢ',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              letterSpacing: .6,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(
                bottom: 12,
                top: 6,
              ),
              child: Text(
                'BMI chỉ mang tính chất tham khảo',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const _sectionStyle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.bold,
);

final _hintStyle = TextStyle(
  fontSize: 11,
  color: Colors.grey.shade500,
);

class _GenderOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _GenderOption({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFE3F2F3)
              : const Color(0xFFF7F8F8),
          borderRadius: BorderRadius.circular(13),
          border: Border.all(
            color: selected
                ? const Color(0xFF087E8B)
                : Colors.transparent,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: const Color(0xFF087E8B),
              size: 21,
            ),
            const SizedBox(width: 7),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ValueLine extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  const _ValueLine({
    required this.icon,
    required this.title,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFF087E8B),
          size: 22,
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 14),
          ),
        ),

        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),

        const SizedBox(width: 12),

        _MiniButton(
          icon: Icons.remove,
          onTap: onMinus,
        ),

        const SizedBox(width: 7),

        _MiniButton(
          icon: Icons.add,
          onTap: onPlus,
        ),
      ],
    );
  }
}

class _MiniButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _MiniButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: const Color(0xFFE3F2F3),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 17,
          color: const Color(0xFF087E8B),
        ),
      ),
    );
  }
}
