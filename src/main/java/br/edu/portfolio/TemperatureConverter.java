package br.edu.portfolio;

/** Conversões simples entre as escalas Fahrenheit e Celsius. */
public final class TemperatureConverter {
    private TemperatureConverter() {
        // Classe utilitária.
    }

    public static double fahrenheitToCelsius(double fahrenheit) {
        return (fahrenheit - 32.0) * 5.0 / 9.0;
    }

    public static double celsiusToFahrenheit(double celsius) {
        return celsius * 9.0 / 5.0 + 32.0;
    }
}

