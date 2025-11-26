import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Custom gradient button with loading state
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final Gradient? gradient;
  final double? width;
  final double height;
  final double borderRadius;
  final IconData? icon;
  final Color? textColor;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.gradient,
    this.width,
    this.height = 56,
    this.borderRadius = 12,
    this.icon,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (isOutlined) {
      return _buildOutlinedButton(theme);
    }

    return _buildGradientButton(theme);
  }

  Widget _buildGradientButton(ThemeData theme) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: gradient ?? AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryStart.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _buildButtonContent(theme),
          ),
        ),
      ),
    );
  }

  Widget _buildOutlinedButton(ThemeData theme) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          width: 2,
          color: AppColors.primaryStart,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _buildButtonContent(theme, isOutlined: true),
          ),
        ),
      ),
    );
  }

  Widget _buildButtonContent(ThemeData theme, {bool isOutlined = false}) {
    if (isLoading) {
      return Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            valueColor: AlwaysStoppedAnimation<Color>(
              isOutlined ? AppColors.primaryStart : Colors.white,
            ),
          ),
        ),
      );
    }

    final content = <Widget>[];

    if (icon != null) {
      content.add(
        Icon(
          icon,
          color: isOutlined
              ? (textColor ?? AppColors.primaryStart)
              : (textColor ?? Colors.white),
          size: 20,
        ),
      );
      content.add(const SizedBox(width: 8));
    }

    content.add(
      Text(
        text,
        style: theme.textTheme.titleMedium?.copyWith(
          color: isOutlined
              ? (textColor ?? AppColors.primaryStart)
              : (textColor ?? Colors.white),
          fontWeight: FontWeight.w600,
        ),
      ),
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: content,
    );
  }
}
