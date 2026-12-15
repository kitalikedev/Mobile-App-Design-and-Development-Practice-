package com.example.smartcalculator.ui

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxScope
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.LocalContentColor
import androidx.compose.material3.MaterialTheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp

object BigSurColors {
    val AccentBlue = Color(0xFF1991FF)
    val DeepBlue = Color(0xFF005DB2)
    val LightBgTop = Color(0xFFF6FAFF)
    val LightBgBottom = Color(0xFFCFE4FC)
    val DarkBgTop = Color(0xFF17191D)
    val DarkBgBottom = Color(0xFF0F1115)
}

@Composable
fun BigSurBackground(
    isDark: Boolean,
    content: @Composable BoxScope.() -> Unit
) {
    val baseGradient = if (isDark) {
        Brush.verticalGradient(listOf(BigSurColors.DarkBgTop, BigSurColors.DarkBgBottom))
    } else {
        Brush.verticalGradient(listOf(BigSurColors.LightBgTop, BigSurColors.LightBgBottom))
    }

    val glowColor = BigSurColors.AccentBlue.copy(alpha = if (isDark) 0.22f else 0.14f)

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(baseGradient)
            .background(
                Brush.radialGradient(
                    colors = listOf(glowColor, Color.Transparent),
                    center = Offset(900f, 180f),
                    radius = 950f
                )
            )
    ) {
        CompositionLocalProvider(LocalContentColor provides MaterialTheme.colorScheme.onBackground) {
            content()
        }
    }
}

@Composable
fun GlassCard(
    isDark: Boolean,
    modifier: Modifier = Modifier,
    cornerRadius: Dp = 20.dp,
    content: @Composable ColumnScope.() -> Unit
) {
    val containerColor = if (isDark) {
        Color(0xFF232730).copy(alpha = 0.78f)
    } else {
        Color.White.copy(alpha = 0.68f)
    }
    val borderColor = if (isDark) {
        Color.White.copy(alpha = 0.10f)
    } else {
        Color.White.copy(alpha = 0.90f)
    }

    Card(
        modifier = modifier,
        shape = RoundedCornerShape(cornerRadius),
        colors = CardDefaults.cardColors(
            containerColor = containerColor,
            contentColor = MaterialTheme.colorScheme.onSurface
        ),
        border = BorderStroke(1.dp, borderColor),
        elevation = CardDefaults.cardElevation(defaultElevation = 0.dp),
        content = content
    )
}
