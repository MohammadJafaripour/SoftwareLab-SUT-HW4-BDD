package advanced;

public class AdvancedCalculator {
    public int compute(int a, int b, String opt) {
        switch (opt) {
            case "*":
                return a * b;
            case "/":
                if (b == 0) {
                    throw new ArithmeticException("Division by zero is not allowed!");
                }
                return a / b;
            case "^":
                return power(a, b);
            default:
                throw new IllegalArgumentException("Unsupported operator: " + opt);
        }
    }

    private int power(int base, int exponent) {
        int res = 1;
        for (int i = 0; i < exponent; i++) {
            res *= base;
        }
        return res;
    }
}