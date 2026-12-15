package com.example.smartcalculator.ui

import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.DarkMode
import androidx.compose.material.icons.filled.LightMode
import androidx.compose.material.icons.filled.Search
import androidx.compose.material.icons.filled.SwapVert
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.FilterChip
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.OutlinedTextFieldDefaults
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.example.smartcalculator.model.Calculation
import com.example.smartcalculator.model.Operation

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun HistoryScreen(
    viewModel: CalculatorViewModel,
    onBack: () -> Unit,
    onOpenDetail: (String) -> Unit
) {
    val isDark = viewModel.isDarkMode
    var searchQuery by rememberSaveable { mutableStateOf("") }
    var filterOperation by rememberSaveable { mutableStateOf<Operation?>(null) }
    var sortOrder by rememberSaveable { mutableStateOf(HistorySortOrder.NEWEST) }
    var pendingDeleteItem by remember { mutableStateOf<Calculation?>(null) }
    var showClearDialog by remember { mutableStateOf(false) }

    val filteredHistory = remember(viewModel.history.toList(), searchQuery, filterOperation, sortOrder) {
        viewModel.history
            .filter { item ->
                val matchesOp = filterOperation == null || item.operation == filterOperation
                val q = searchQuery.trim()
                val matchesQuery = q.isEmpty() ||
                    item.expression.contains(q, ignoreCase = true) ||
                    item.formattedResult.contains(q, ignoreCase = true)
                matchesOp && matchesQuery
            }
            .let { list ->
                when (sortOrder) {
                    HistorySortOrder.NEWEST -> list.sortedByDescending { it.timestamp }
                    HistorySortOrder.LARGEST_RESULT -> list.sortedByDescending { it.result }
                }
            }
    }

    val glassFieldBg = if (isDark) Color(0xFF232730).copy(alpha = 0.78f) else Color.White.copy(alpha = 0.72f)
    val glassBorder = if (isDark) Color.White.copy(alpha = 0.12f) else Color.White.copy(alpha = 0.90f)

    BigSurBackground(isDark = isDark) {
        Scaffold(
            containerColor = Color.Transparent,
            topBar = {
                TopAppBar(
                    colors = TopAppBarDefaults.topAppBarColors(containerColor = Color.Transparent),
                    title = {
                        Column {
                            Text("Calculation History", fontWeight = FontWeight.Bold)
                            Text(
                                "${filteredHistory.size} records",
                                style = MaterialTheme.typography.labelSmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                    },
                    navigationIcon = {
                        IconButton(onClick = onBack) {
                            Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Back")
                        }
                    },
                    actions = {
                        IconButton(
                            onClick = {
                                sortOrder = if (sortOrder == HistorySortOrder.NEWEST) {
                                    HistorySortOrder.LARGEST_RESULT
                                } else {
                                    HistorySortOrder.NEWEST
                                }
                            }
                        ) {
                            Icon(
                                Icons.Default.SwapVert,
                                contentDescription = "Sort: ${sortOrder.label}",
                                tint = BigSurColors.AccentBlue
                            )
                        }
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
                    .padding(horizontal = 16.dp, vertical = 8.dp),
                verticalArrangement = Arrangement.spacedBy(10.dp)
            ) {
                OutlinedTextField(
                    value = searchQuery,
                    onValueChange = { searchQuery = it },
                    placeholder = { Text("Search expression or result...") },
                    leadingIcon = { Icon(Icons.Default.Search, contentDescription = null) },
                    singleLine = true,
                    shape = RoundedCornerShape(16.dp),
                    colors = OutlinedTextFieldDefaults.colors(
                        focusedContainerColor = glassFieldBg,
                        unfocusedContainerColor = glassFieldBg,
                        focusedBorderColor = BigSurColors.AccentBlue,
                        unfocusedBorderColor = glassBorder
                    ),
                    modifier = Modifier.fillMaxWidth()
                )

                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .horizontalScroll(rememberScrollState()),
                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    FilterChip(
                        selected = filterOperation == null,
                        onClick = { filterOperation = null },
                        label = { Text("All (${sortOrder.label})") }
                    )
                    Operation.entries.forEach { op ->
                        FilterChip(
                            selected = filterOperation == op,
                            onClick = {
                                filterOperation = if (filterOperation == op) null else op
                            },
                            label = { Text(op.symbol) }
                        )
                    }
                }

                if (filteredHistory.isEmpty()) {
                    Box(
                        modifier = Modifier
                            .fillMaxWidth()
                            .weight(1f),
                        contentAlignment = Alignment.Center
                    ) {
                        Text(
                            text = if (viewModel.history.isEmpty()) {
                                "No calculation history yet."
                            } else {
                                "No matching records found."
                            },
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    }
                } else {
                    LazyColumn(
                        modifier = Modifier
                            .fillMaxWidth()
                            .weight(1f),
                        verticalArrangement = Arrangement.spacedBy(8.dp)
                    ) {
                        items(filteredHistory, key = { it.id }) { item ->
                            CalculationRow(
                                item = item,
                                isDark = isDark,
                                onClick = { onOpenDetail(item.id) },
                                onLongClick = { pendingDeleteItem = item }
                            )
                        }
                    }
                }

                OutlinedButton(
                    onClick = { showClearDialog = true },
                    enabled = viewModel.history.isNotEmpty(),
                    shape = RoundedCornerShape(14.dp),
                    colors = ButtonDefaults.outlinedButtonColors(
                        containerColor = glassFieldBg,
                        contentColor = MaterialTheme.colorScheme.error
                    ),
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Text("Clear History")
                }
            }
        }
    }

    pendingDeleteItem?.let { item ->
        AlertDialog(
            onDismissRequest = { pendingDeleteItem = null },
            title = { Text("Delete Calculation") },
            text = { Text("Remove \"${item.expression} = ${item.formattedResult}\" from history?") },
            confirmButton = {
                TextButton(
                    onClick = {
                        viewModel.deleteCalculation(item.id)
                        pendingDeleteItem = null
                    }
                ) {
                    Text("Delete", color = MaterialTheme.colorScheme.error)
                }
            },
            dismissButton = {
                TextButton(onClick = { pendingDeleteItem = null }) {
                    Text("Cancel")
                }
            }
        )
    }

    if (showClearDialog) {
        AlertDialog(
            onDismissRequest = { showClearDialog = false },
            title = { Text("Clear All History") },
            text = { Text("Are you sure you want to delete all ${viewModel.history.size} calculations?") },
            confirmButton = {
                TextButton(
                    onClick = {
                        viewModel.clearHistory()
                        showClearDialog = false
                    }
                ) {
                    Text("Clear All", color = MaterialTheme.colorScheme.error)
                }
            },
            dismissButton = {
                TextButton(onClick = { showClearDialog = false }) {
                    Text("Cancel")
                }
            }
        )
    }
}
