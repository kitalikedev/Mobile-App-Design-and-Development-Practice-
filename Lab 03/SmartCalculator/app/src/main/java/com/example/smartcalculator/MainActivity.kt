package com.example.smartcalculator

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.lifecycle.viewmodel.compose.viewModel
import com.example.smartcalculator.ui.AppNavigation
import com.example.smartcalculator.ui.CalculatorViewModel
import com.example.smartcalculator.ui.theme.SmartCalculatorTheme

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            val calculatorViewModel: CalculatorViewModel = viewModel()
            SmartCalculatorTheme(darkTheme = calculatorViewModel.isDarkMode) {
                AppNavigation(viewModel = calculatorViewModel)
            }
        }
    }
}
