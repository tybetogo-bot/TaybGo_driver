import 'package:flutter/material.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_colors.dart';

class LegalConsentCheckbox extends StatelessWidget {
  const LegalConsentCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.onOpenLegal,
    this.errorText,
    this.enabled = true,
  });

  static const _termsToken = '__TERMS__';
  static const _privacyToken = '__PRIVACY__';

  final bool value;
  final ValueChanged<bool> onChanged;
  final VoidCallback onOpenLegal;
  final String? errorText;
  final bool enabled;

  List<InlineSpan> _buildLabelSpans(
    AppLocalizations l10n,
    TextStyle textStyle,
    TextStyle linkStyle,
  ) {
    final template = l10n.legalConsentLabel(_termsToken, _privacyToken);
    final spans = <InlineSpan>[];
    final pattern = RegExp('$_termsToken|$_privacyToken');
    var cursor = 0;

    for (final match in pattern.allMatches(template)) {
      if (match.start > cursor) {
        spans.add(
          TextSpan(
            text: template.substring(cursor, match.start),
            style: textStyle,
          ),
        );
      }

      final token = match.group(0);
      final label = token == _termsToken
          ? l10n.termsOfService
          : l10n.privacyPolicy;
      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.baseline,
          baseline: TextBaseline.alphabetic,
          child: InkWell(
            onTap: onOpenLegal,
            borderRadius: BorderRadius.circular(4),
            child: Text(label, style: linkStyle),
          ),
        ),
      );
      cursor = match.end;
    }

    if (cursor < template.length) {
      spans.add(
        TextSpan(text: template.substring(cursor), style: textStyle),
      );
    }

    return spans;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondaryColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;
    final surfaceColor = isDark
        ? AppColors.darkSurface
        : AppColors.lightSurface;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final l10n = AppLocalizations.of(context)!;

    final activeBorderColor = errorText != null
        ? AppColors.error
        : value
        ? AppColors.primary
        : borderColor;

    final textStyle = TextStyle(
      fontSize: 13,
      height: 1.5,
      color: secondaryColor,
    );
    const linkStyle = TextStyle(
      fontSize: 13,
      height: 1.5,
      color: AppColors.primary,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.underline,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 6, 16, 6),
          decoration: BoxDecoration(
            color: surfaceColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: activeBorderColor),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: value,
                activeColor: AppColors.primary,
                onChanged: enabled
                    ? (checked) => onChanged(checked ?? false)
                    : null,
              ),
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: enabled ? () => onChanged(!value) : null,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 12, bottom: 8),
                    child: Text.rich(
                      TextSpan(
                        children: _buildLabelSpans(l10n, textStyle, linkStyle),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 12, top: 6),
            child: Text(
              errorText!,
              style: const TextStyle(fontSize: 12, color: AppColors.error),
            ),
          ),
      ],
    );
  }
}
