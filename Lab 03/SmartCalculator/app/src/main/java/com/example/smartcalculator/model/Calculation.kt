package com.example.smartcalculator.model

import java.text.DecimalFormat
import java.text.DecimalFormatSymbols
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.UUID

enum class Operation(
    val symbol: String,
    val label: String,
    val description: String
) {
    ADD("+", "Addition", "Add two numbers (A + B)"),
    SUBTRACT("−", "Subtraction", "Subtract second from first (A − B)"),
    MULTIPLY("×", "Multiplication", "Multiply two numbers (A × B)"),
    DIVIDE("÷", "Division", "Divide first by second (A ÷ B, B ≠ 0)"),
    MODULO("%", "Modulo", "Remainder of division (A % B, B ≠ 0)"),
    POWER("^", "Power", "Raise first to power of second (A ^ B)")
}

data class Calculation(
    val id: String = UUID.randomUUID().toString(),
    val numberA: Double,
    val numberB: Double,
    val operation: Operation,
    val result: Double,
    val timestamp: Long = System.currentTimeMillis()
) {
    val expression: String
        get() = "${formatNumber(numberA)} ${operation.symbol} ${formatNumber(numberB)}"

    val formattedResult: String
        get() = formatNumber(result)

    val formattedTime: String
        get() = SimpleDateFormat("HH:mm:ss", Locale.getDefault()).format(Date(timestamp))

    companion object {
        private val numberFormatter = DecimalFormat(
            "#.######",
            DecimalFormatSymbols(Locale.US)
        ).apply {
            isGroupingUsed = false
        }

        fun formatNumber(value: Double): String {
            if (value == 0.0) return "0"
            return numberFormatter.format(value)
        }
    }
}
