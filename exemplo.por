programa
{
    funcao inicio()
    {
        inteiro x = 5, y = 10
        real r = 2.5
        cadeia nome = "Marcos"
        logico cond = verdadeiro

        escreva("=== INICIO DO PROGRAMA ===\n")

        se (x < y) {
            escreva("x é menor que y\n")
        }
        senao {
            escreva("x não é menor que y\n")
        }

        enquanto (x < y) {
            escreva("x ainda é menor que y: ", x, "\n")
            x = x + 1
        }

        para (inteiro i = 0; i < 5; i = i + 1) {
            escreva("Iteração do for: ", i, "\n")
        }

        inteiro contador = 0
        repita {
            escreva("Execução do repita: ", contador, "\n")
            contador = contador + 1
        } ate (contador >= 3)

        inteiro soma = somar(3, 7)
        escreva("Resultado da soma: ", soma, "\n")

        inteiro fat = fatorial(5)
        escreva("Fatorial de 5 = ", fat, "\n")

        mostrarMensagem("Finalizando o programa...")

        escreva("=== FIM DO PROGRAMA ===\n")
    }

    funcao inteiro somar(inteiro a, inteiro b)
    {
        retorne a + b
    }

    funcao inteiro fatorial(inteiro n)
    {
        se (n == 0) {
            retorne 1
        }
        senao {
            retorne n * fatorial(n - 1)
        }
    }

    procedimento mostrarMensagem(cadeia msg)
    {
        escreva("Mensagem: ", msg, "\n")
    }
}