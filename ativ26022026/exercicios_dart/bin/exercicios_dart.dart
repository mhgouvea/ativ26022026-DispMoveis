void main() {
  print("=== EXERCÍCIOS DART ===");

  somaPares(10);

  print("\nFatorial de 5: ${fatorial(5)}");

  print("\n7 é primo? ${ehPrimo(7)}");

  print("\n'arara' é palíndromo? ${ehPalindromo("arara")}");

  print("\n30°C em Fahrenheit: ${celsiusParaFahrenheit(30)}");

  print("\nIMC (63.5kg, 1.65m): ${calcularIMC(63.5, 1.65)}");

  print("\nTabuada do 5:");
  tabuada(5);
}

void somaPares(int n) {
  int soma = 0;

  for (int i = 1; i <= n; i++) {
    if (i % 2 == 0) {
      soma += i;
    }
  }

  print("\nSoma dos pares até $n: $soma");
}

int fatorial(int n) {
  int resultado = 1;

  for (int i = 1; i <= n; i++) {
    resultado *= i;
  }

  return resultado;
}

bool ehPrimo(int n) {
  if (n < 2) return false;

  for (int i = 2; i < n; i++) {
    if (n % i == 0) {
      return false;
    }
  }

  return true;
}

bool ehPalindromo(String palavra) {
  String invertida = palavra.split('').reversed.join('');
  return palavra == invertida;
}

double celsiusParaFahrenheit(double c) {
  return (c * 9 / 5) + 32;
}

double calcularIMC(double peso, double altura) {
  return peso / (altura * altura);
}

void tabuada(int n) {
  for (int i = 1; i <= 10; i++) {
    print("$n x $i = ${n * i}");
  }
}