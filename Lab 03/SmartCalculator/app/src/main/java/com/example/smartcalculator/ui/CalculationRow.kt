package com.example.smartcalculator.ui

import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.background
import androidx.compose.foundation.combinedClickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.smartcalculator.model.Calculation
import com.example.smartcalculator.model.Operation

@OptIn(ExperimentalFoundationApi::class)
@Composable
fun CalculationRow(
    item: Calculation,
    isDark: Boolean,
    onClick: () -> Unit,
    onLongClick: () -> Unit,
    modifier: Modifier = Modifier
) {
    val (badgeBg, badgeFg) = operationColors(item.operation, isDark)

    GlassCard(
        isDark = isDark,
        cornerRadius = 16.dp,
        modifier = modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(16.dp))
            .combinedClickable(
                onClick = onClick,
                onLongClick = onLongClick
            )
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 14.dp, vertical = 12.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            Box(
                modifier = Modifier
                    .size(40.dp)
                    .clip(CircleShape)
                    .background(badgeBg),
                contentAlignment = Alignment.Center
            ) {
                Text(
                    text = item.operation.symbol,
                    color = badgeFg,
                    fontSize = 18.sp,
                    fontWeight = FontWeight.Bold
                )
            }

            Column(
                modifier = Modifier.weight(1f),
                verticalArrangement = Arrangement.spacedBy(2.dp)
            ) {
                Text(
                    text = item.expression,
                    style = MaterialTheme.typography.titleMedium,
                    fontWeight = FontWeight.SemiBold,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                Text(
                    text = item.formattedTime,
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }

            Text(
                text = item.formattedResult,
                style = MaterialTheme.typography.titleLarge,
                fontWeight = FontWeight.Bold,
                color = badgeFg
            )
        }
    }
}

fun operationColors(operation: Operation, isDark: Boolean): Pair<Color, Color> =
    if (isDark) {
        when (operation) {
            Operation.ADD -> Color(0xFF1991FF).copy(alpha = 0.22f) to Color(0xFF60B6FF)
            Operation.SUBTRACT -> Color(0xFF38BDF8).copy(alpha = 0.20f) to Color(0xFF7DD3FC)
            Operation.MULTIPLY -> Color(0xFFA855F7).copy(alpha = 0.22f) to Color(0xFFD8B4FE)
            Operation.DIVIDE -> Color(0xFFF97316).copy(alpha = 0.22f) to Color(0xFFFDBA74)
            Operation.MODULO -> Color(0xFF14B8A6).copy(alpha = 0.22f) to Color(0xFF5EEAD4)
            Operation.POWER -> Color(0xFFEC4899).copy(alpha = 0.22f) to Color(0xFFF9A8D4)
        }
    } else {
        when (operation) {
            Operation.ADD -> Color(0xFFDBEAFE) to Color(0xFF005DB2)
            Operation.SUBTRACT -> Color(0xFFE0F2FE) to Color(0xFF0369A1)
            Operation.MULTIPLY -> Color(0xFFF3E8FF) to Color(0xFF7E22CE)
            Operation.DIVIDE -> Color(0xFFFFEDD5) to Color(0xFFC2410C)
            Operation.MODULO -> Color(0xFFCCFBF1) to Color(0xFF0F766E)
            Operation.POWER -> Color(0xFFFCE7F3) to Color(0xFFBE185D)
        }
    }
