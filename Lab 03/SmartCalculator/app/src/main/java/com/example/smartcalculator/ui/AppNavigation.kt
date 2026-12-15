package com.example.smartcalculator.ui

import androidx.compose.runtime.Composable
import androidx.navigation.NavType
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import androidx.navigation.navArgument

object Routes {
    const val CALCULATOR = "calculator"
    const val HISTORY = "history"
    const val DETAIL = "detail/{calculationId}"

    fun detail(id: String): String = "detail/$id"
}

@Composable
fun AppNavigation(viewModel: CalculatorViewModel) {
    val navController = rememberNavController()

    NavHost(
        navController = navController,
        startDestination = Routes.CALCULATOR
    ) {
        composable(Routes.CALCULATOR) {
            CalculatorScreen(
                viewModel = viewModel,
                onOpenHistory = { navController.navigate(Routes.HISTORY) },
                onOpenDetail = { id -> navController.navigate(Routes.detail(id)) }
            )
        }

        composable(Routes.HISTORY) {
            HistoryScreen(
                viewModel = viewModel,
                onBack = { navController.popBackStack() },
                onOpenDetail = { id -> navController.navigate(Routes.detail(id)) }
            )
        }

        composable(
            route = Routes.DETAIL,
            arguments = listOf(navArgument("calculationId") { type = NavType.StringType })
        ) { backStackEntry ->
            val id = backStackEntry.arguments?.getString("calculationId").orEmpty()
            DetailScreen(
                calculationId = id,
                viewModel = viewModel,
                onBack = { navController.popBackStack() },
                onReuse = {
                    navController.popBackStack(Routes.CALCULATOR, inclusive = false)
                }
            )
        }
    }
}
