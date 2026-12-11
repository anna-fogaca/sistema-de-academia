// ATIVIDADE 1 - CALCULADORA - 4 OPERAÇÕES (SOMA, SUBTRAÇÃO, DIVISÃO E
// MULTIPLICAÇÃO) soma= + subtração = - divisão = / multi = *
#include <stdio.h>
#include <locale.h>

void soma(float numeroA, float numeroB) {
    float resultado;
    resultado = numeroA + numeroB;
    printf("Resultado: %f\n", resultado);
    // return resultado;
}

void subtracao() {
    float numeroA, numeroB;
    float resultado;
    resultado = numeroA - numeroB;
    printf("Resultado: %f\n", resultado);

}

void divisao(float numeroA, float numeroB) {
    float resultado;
    resultado = numeroA / numeroB;
    printf("Resultado: %f\n", resultado);

}

void multiplicacao(float numeroA, float numeroB) {
    float resultado;
    resultado = numeroA * numeroB;
    printf("Resultado: %f\n", resultado);

}

int main() {
    setlocale(LC_ALL, "Portuguese");
    while(1) {
        float numeroA, numeroB;
        int opcao;
        printf("\n----------------------------\n");
        printf("-- BEM-VINDO A CALCULADORA --\n");
        printf("1. Soma\n2. Subtracao\n3. Divisao\n4. Multiplicacao\n");
        printf("Digite a opção desejada: ");
        scanf("%d", &opcao);
        switch(opcao) {
            case 1:
                printf("Digite o 1º número: \n");
                scanf("%f", &numeroA);
                printf("Digite o 2º número: \n");
                scanf("%f", &numeroB);
                // soma();
                soma(numeroA, numeroB);
                break;
            case 2:
                printf("Digite o 1º número: \n");
                scanf("%f", &numeroA);
                printf("Digite o 2º número: \n");
                scanf("%f", &numeroB);
                subtracao(numeroA, numeroB);
                break;
            case 3:
                printf("Digite o 1º número: \n");
                scanf("%f", &numeroA);
                printf("Digite o 2º número: \n");
                scanf("%f", &numeroB);
                divisao(numeroA, numeroB);
                break;
            case 4:
                printf("Digite o 1º número: \n");
                scanf("%f", &numeroA);
                printf("Digite o 2º número: \n");
                scanf("%f", &numeroB);
                multiplicacao(numeroA, numeroB);
                break;
            default:
                printf("Você digitou uma opção inválida\n");
                printf("Programa fechando... Tchau!");
                return 0;
        }
    }
}
