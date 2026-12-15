package com.example.smartcalculator

import com.example.smartcalculator.model.Operation
import com.example.smartcalculator.ui.CalculatorViewModel
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class CalculatorViewModelTest {

    private fun compute(
        vm: CalculatorViewModel,
        a: String,
        b: String,
        op: Operation
    ) {
        vm.updateInputA(a)
        vm.updateInputB(b)
        vm.selectOperation(op)
        vm.calculate()
    }

    @Test
    fun arithmeticOperations_produceExpectedResults() {
        val vm = CalculatorViewModel()

        compute(vm, "10", "5", Operation.ADD)
        assertEquals("15", vm.resultText)

        compute(vm, "10", "5", Operation.SUBTRACT)
        assertEquals("5", vm.resultText)

        compute(vm, "10", "5", Operation.MULTIPLY)
        assertEquals("50", vm.resultText)

        compute(vm, "10", "4", Operation.DIVIDE)
        assertEquals("2.5", vm.resultText)

        compute(vm, "-3", "1.5", Operation.ADD)
        assertEquals("-1.5", vm.resultText)

        compute(vm, "10", "3", Operation.MODULO)
        assertEquals("1", vm.resultText)

        compute(vm, "2", "3", Operation.POWER)
        assertEquals("8", vm.resultText)

        assertEquals(7, vm.history.size)
        assertNull(vm.errorMessage)
    }

    @Test
    fun invalidInputsAndDivisionByZero_showErrorAndDoNotAddHistory() {
        val vm = CalculatorViewModel()

        compute(vm, "", "5", Operation.ADD)
        assertNotNull(vm.errorMessage)
        assertEquals(0, vm.history.size)

        compute(vm, "abc", "5", Operation.ADD)
        assertNotNull(vm.errorMessage)
        assertEquals(0, vm.history.size)

        compute(vm, "10", "0", Operation.DIVIDE)
        assertNotNull(vm.errorMessage)
        assertEquals(0, vm.history.size)

        compute(vm, "10", "0", Operation.MODULO)
        assertNotNull(vm.errorMessage)
        assertEquals(0, vm.history.size)
    }

    @Test
    fun reuseAndReset_manageInputsWithoutCorruptingHistory() {
        val vm = CalculatorViewModel()
        compute(vm, "25", "15", Operation.ADD)
        val record = vm.history.first()

        vm.resetInputs()
        assertEquals("", vm.inputA)
        assertEquals("", vm.inputB)
        assertEquals("--", vm.resultText)
        assertEquals(1, vm.history.size)

        vm.reuseCalculation(record)
        assertEquals("25", vm.inputA)
        assertEquals("15", vm.inputB)
        assertEquals(Operation.ADD, vm.selectedOperation)
        assertEquals(1, vm.history.size)

        vm.calculate()
        assertEquals(2, vm.history.size)
    }

    @Test
    fun deleteClearAndDarkMode_updateSharedState() {
        val vm = CalculatorViewModel()
        compute(vm, "12", "5", Operation.MULTIPLY)
        compute(vm, "100", "20", Operation.SUBTRACT)
        assertEquals(2, vm.history.size)

        val firstId = vm.history.first().id
        vm.deleteCalculation(firstId)
        assertEquals(1, vm.history.size)
        assertNull(vm.getCalculationById(firstId))

        vm.clearHistory()
        assertTrue(vm.history.isEmpty())

        assertEquals(false, vm.isDarkMode)
        vm.toggleDarkMode()
        assertEquals(true, vm.isDarkMode)
    }
}
