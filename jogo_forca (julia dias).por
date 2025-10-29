programa {
  inclua biblioteca Texto --> txt

  //declarações globais
  cadeia palavra, continuar, letra, vetorDaPalvra[100], letras[26]
  inteiro opcao, tentativas = 7, contLetra=0, contAcertos=0, numChar
  logico achoLetra = falso

  funcao inicio() {
    faca{
      escreva("::Jogo da forca::\n\n")
      escreva(" 1 - Iniciar o jogo\n")
      escreva(" 2 - Sair do jogo\n")
      leia(opcao)

      escolha(opcao){
        caso 1:
         iniciar()
        pare
      }
    } enquanto(opcao!=0)
  }

  funcao iniciar(){
    limpa()
    escreva(":: JOGO DA FORCA::\n\n")
    escreva("Para começar, digite a palavra: \n")
    leia(palavra)

    limpa()
    escreva(" Maravilha! Palavra definida\n Vamos começar")
    escreva(" \n\n Precione 'enter' para continuar" )
    leia(continuar)

    novaLetra()
  }
  
     funcao novaLetra(){
      escreva("\n\n")
      listarPalavra()

      enquanto(tentativas >= 0){
        limpa()
        escreva(":: JOGO DA FORCA :: \n\n")
        escreva(" \n A palavra possui", numChar, "letras")

        tentativas = 100
        montarBoneco()

        tentativas= -1

      }
     }
    funcao listarPalavra(){
      numChar = txt.numero_caracteres(palavra)

      para(inteiro i = 0; i < numChar; i++){
       vetorDaPalvra[i] = "_"
       escreva(vetorDaPalvra[i])

      }
    }

    funcao montarBoneco(){
     escreva("\n\n")
     se(tentativas == 100){
      escreva(" ______\n")
      escreva("|      |\n")
      escreva("|\n")
      escreva("|\n")
      escreva("|      Õ\n")
      escreva("|     L|/\n")
      escreva("|_____/_L__\n")
     }
    }
}
