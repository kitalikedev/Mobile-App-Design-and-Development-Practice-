package com.example.smartcalculator.ui

import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.lifecycle.ViewModel
import com.example.smartcalculator.model.Calculation
import com.example.smartcalculator.model.Operation
import kotlin.math.pow

enum class HistorySortOrder(val label: String) {
    NEWEST("Newest"),
    LARGEST_RESULT("Largest")
}

class CalculatorViewModel : ViewModel() {

    val supportedOperations: List<Operation> = Operation.entries

    private val _history = mutableStateListOf<Calculation>()
    val history: List<Calculation> get() = _history

    var inputA by mutableStateOf("")
        private set

    var inputB by mutableStateOf("")
        private set

    var selectedOperation by mutableStateOf(Operation.ADD)
        private set

    var resultText by mutableStateOf("--")
        private set

    var errorMessage by mutableStateOf<String?>(null)
        private set

    var isDarkMode by mutableStateOf(false)
        private set

    fun toggleDarkMode() {
        isDarkMode = !isDarkMode
    }

    fun updateInputA(value: String) {
        inputA = value
        errorMessage = null
    }

    fun updateInputB(value: String) {
        inputB = value
        errorMessage = null
    }

    fun selectOperation(operation: Operation) {
        selectedOperation = operation
        errorMessage = null
    }

    fun calculate() {
        val trimmedA = inputA.trim()
        val trimmedB = inputB.trim()

        if (trimmedA.isEmpty() || trimmedB.isEmpty()) {
            errorMessage = "Please enter both numbers."
            return
        }

        val numA = trimmedA.toDoubleOrNull()
        val numB = trimmedB.toDoubleOrNull()

        if (numA == null || numB == null || !numA.isFinite() || !numB.isFinite()) {
            errorMessage = "Invalid number format."
            return
        }

        if ((selectedOperation == Operation.DIVIDE || selectedOperation == Operation.MODULO) && numB == 0.0) {
            errorMessage = "Cannot divide by zero."
            return
        }

        val computed = when (selectedOperation) {
            Operation.ADD -> numA + numB
            Operation.SUBTRACT -> numA - numB
            Operation.MULTIPLY -> numA * numB
            Operation.DIVIDE -> numA / numB
            Operation.MODULO -> numA % numB
            Operation.POWER -> numA.pow(numB)
        }

        if (!computed.isFinite()) {
            errorMessage = "Result is out of range."
            return
        }

        val record = Calculation(
            numberA = numA,
            numberB = numB,
            operation = selectedOperation,
            result = computed
        )
        _history.add(0, record)
        resultText = record.formattedResult
        errorMessage = null
    }

    fun resetInputs() {
        inputA = ""
        inputB = ""
        selectedOperation = Operation.ADD
        resultText = "--"
        errorMessage = null
    }

    fun getCalculationById(id: String): Calculation? {
        return _history.firstOrNull { it.id == id }
    }

    fun deleteCalculation(id: String) {
        _history.removeAll { it.id == id }
    }

    fun clearHistory() {
        _history.clear()
    }

    fun reuseCalculation(calculation: Calculation) {
        inputA = Calculation.formatNumber(calculation.numberA)
        inputB = Calculation.formatNumber(calculation.numberB)
        selectedOperation = calculation.operation
        resultText = "--"
        errorMessage = null
    }
}
