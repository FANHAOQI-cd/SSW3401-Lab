import 'package:flutter/material.dart';

class TravelTabs extends StatelessWidget {
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelect;
  const TravelTabs(this.labels, this.selected, this.onSelect, {super.key});
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: const Color(0xffe2e3e9),
      borderRadius: BorderRadius.circular(28),
    ),
    child: Padding(
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          for (final (i, label) in labels.indexed)
            Expanded(
              child: Semantics(
                selected: i == selected,
                child: Material(
                  color: i == selected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(23),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(23),
                    onTap: () => onSelect(i),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      child: Text(label, textAlign: TextAlign.center),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
