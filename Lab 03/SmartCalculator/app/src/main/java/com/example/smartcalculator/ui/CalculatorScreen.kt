package com.example.smartcalculator.ui

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.DarkMode
import androidx.compose.material.icons.filled.LightMode
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.FilledTonalButton
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.OutlinedTextFieldDefaults
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.withStyle
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.smartcalculator.model.Operation

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun CalculatorScreen(
    viewModel: CalculatorViewModel,
    onOpenHistory: () -> Unit,
    onOpenDetail: (String) -> Unit
) {
    val isDark = viewModel.isDarkMode
    val glassButtonBg = if (isDark) Color(0xFF2B303A).copy(alpha = 0.85f) else Color.White.copy(alpha = 0.72f)
    val glassBorder = if (isDark) Color.White.copy(alpha = 0.12f) else Color.White.copy(alpha = 0.92f)

    BigSurBackground(isDark = isDark) {
        Scaffold(
            containerColor = Color.Transparent,
            topBar = {
                TopAppBar(
                    colors = TopAppBarDefaults.topAppBarColors(containerColor = Color.Transparent),
                    title = {
                        Column {
                            Text("Smart Calculator", fontWeight = FontWeight.Bold)
                            Text(
                                "Đàm Huỳnh Hoài Nam - 24090022",
                                style = MaterialTheme.typography.labelSmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                    },
                    actions = {
                        IconButton(onClick = viewModel::toggleDarkMode) {
                            Icon(
                                imageVector = if (isDark) Icons.Default.LightMode else Icons.Default.DarkMode,
                                contentDescription = "Toggle theme",
                                tint = BigSurColors.AccentBlue
                            )
                        }
                    }
                )
            }
        ) { innerPadding ->
            Column(
                modifier = Modifier
                    .fillMaxSize()
                    .padding(innerPadding)
                    .padding(horizontal = 16.dp, vertical = 6.dp),
                verticalArrangement = Arrangement.spacedBy(10.dp)
            ) {
                // Big Sur right-aligned calculator display
                GlassCard(isDark = isDark, cornerRadius = 22.dp, modifier = Modifier.fillMaxWidth()) {
                    Column(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(horizontal = 18.dp, vertical = 14.dp),
                        horizontalAlignment = Alignment.End
                    ) {
                        val exprPreview = buildAnnotatedString {
                            val a = viewModel.inputA.ifBlank { "0" }
                            val b = viewModel.inputB.ifBlank { "0" }
                            append("$a ")
                            withStyle(SpanStyle(color = BigSurColors.AccentBlue, fontWeight = FontWeight.Bold)) {
                                append(viewModel.selectedOperation.symbol)
                            }
                            append(" $b")
                        }
                        Text(
                            text = exprPreview,
                            style = MaterialTheme.typography.titleMedium,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                            textAlign = TextAlign.End
                        )
                        Text(
                            text = "= ${viewModel.resultText}",
                            fontSize = 36.sp,
                            fontWeight = FontWeight.Bold,
                            color = MaterialTheme.colorScheme.onSurface,
                            textAlign = TextAlign.End
                        )
                    }
                }

                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(10.dp)
                ) {
                    val fieldColors = OutlinedTextFieldDefaults.colors(
                        focusedContainerColor = glassButtonBg,
                        unfocusedContainerColor = glassButtonBg,
                        focusedBorderColor = BigSurColors.AccentBlue,
                        unfocusedBorderColor = glassBorder
                    )
                    OutlinedTextField(
                        value = viewModel.inputA,
                        onValueChange = viewModel::updateInputA,
                        label = { Text("First number") },
                        singleLine = true,
                        shape = RoundedCornerShape(16.dp),
                        colors = fieldColors,
                        keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Decimal),
                        modifier = Modifier.weight(1f)
                    )
                    OutlinedTextField(
                        value = viewModel.inputB,
                        onValueChange = viewModel::updateInputB,
                        label = { Text("Second number") },
                        singleLine = true,
                        shape = RoundedCornerShape(16.dp),
                        colors = fieldColors,
                        keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Decimal),
                        modifier = Modifier.weight(1f)
                    )
                }

                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(6.dp)
                ) {
                    Operation.entries.forEach { op ->
                        val isSelected = viewModel.selectedOperation == op
                        FilledTonalButton(
                            onClick = { viewModel.selectOperation(op) },
                            modifier = Modifier.weight(1f),
                            shape = RoundedCornerShape(14.dp),
                            border = if (isSelected) null else BorderStroke(1.dp, glassBorder),
                            contentPadding = PaddingValues(vertical = 10.dp),
                            colors = if (isSelected) {
                                ButtonDefaults.filledTonalButtonColors(
                                    containerColor = BigSurColors.AccentBlue,
                                    contentColor = Color.White
                                )
                            } else {
                                ButtonDefaults.filledTonalButtonColors(
                                    containerColor = glassButtonBg,
                                    contentColor = BigSurColors.AccentBlue
                                )
                            }
                        ) {
                            Text(op.symbol, fontSize = 18.sp, fontWeight = FontWeight.Bold)
                        }
                    }
                }

                Button(
                    onClick = viewModel::calculate,
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(48.dp),
                    shape = RoundedCornerShape(16.dp),
                    colors = ButtonDefaults.buttonColors(
                        containerColor = BigSurColors.AccentBlue,
                        contentColor = Color.White
                    )
                ) {
                    Text("=  Calculate", fontSize = 16.sp, fontWeight = FontWeight.Bold)
                }

                viewModel.errorMessage?.let { error ->
                    Text(
                        text = error,
                        color = MaterialTheme.colorScheme.error,
                        style = MaterialTheme.typography.bodySmall,
                        fontWeight = FontWeight.Medium
                    )
                }

                Text(
                    text = "Supported operations",
                    style = MaterialTheme.typography.titleSmall,
                    fontWeight = FontWeight.SemiBold
                )
                GlassCard(isDark = isDark, cornerRadius = 16.dp, modifier = Modifier.fillMaxWidth()) {
                    LazyColumn(
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(78.dp)
                            .padding(horizontal = 12.dp, vertical = 8.dp),
                        verticalArrangement = Arrangement.spacedBy(4.dp)
                    ) {
                        items(viewModel.supportedOperations, key = { it.name }) { op ->
                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                horizontalArrangement = Arrangement.SpaceBetween
                            ) {
                                Text(
                                    text = "${op.symbol}  ${op.label}",
                                    style = MaterialTheme.typography.bodySmall,
                                    fontWeight = FontWeight.SemiBold,
                                    color = BigSurColors.AccentBlue
                                )
                                Text(
                                    text = op.description,
                                    style = MaterialTheme.typography.bodySmall,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                        }
                    }
                }

                Text(
                    text = "Recent calculations",
                    style = MaterialTheme.typography.titleSmall,
                    fontWeight = FontWeight.SemiBold
                )
                LazyColumn(
                    modifier = Modifier
                        .fillMaxWidth()
                        .weight(1f),
                    verticalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    if (viewModel.history.isEmpty()) {
                        item(key = "empty_recent") {
                            GlassCard(isDark = isDark, cornerRadius = 14.dp, modifier = Modifier.fillMaxWidth()) {
                                Text(
                                    text = "No calculations yet. Tap Calculate to add one.",
                                    style = MaterialTheme.typography.bodySmall,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                                    modifier = Modifier.padding(14.dp)
                                )
                            }
                        }
                    } else {
                        items(viewModel.history.take(5), key = { it.id }) { item ->
                            CalculationRow(
                                item = item,
                                isDark = isDark,
                                onClick = { onOpenDetail(item.id) },
                                onLongClick = { onOpenDetail(item.id) }
                            )
                        }
                    }
                }

                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(10.dp)
                ) {
                    OutlinedButton(
                        onClick = viewModel::resetInputs,
                        shape = RoundedCornerShape(14.dp),
                        border = BorderStroke(1.dp, glassBorder),
                        colors = ButtonDefaults.outlinedButtonColors(containerColor = glassButtonBg),
                        modifier = Modifier.weight(1f)
                    ) {
                        Text("AC  Reset")
                    }
                    Button(
                        onClick = onOpenHistory,
                        shape = RoundedCornerShape(14.dp),
                        colors = ButtonDefaults.buttonColors(
                            containerColor = BigSurColors.DeepBlue,
                            contentColor = Color.White
                        ),
                        modifier = Modifier.weight(1f)
                    ) {
                        Text("History (${viewModel.history.size})")
                    }
                }
            }
        }
    }
}
