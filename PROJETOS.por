programa {
  //MELHORAR A EXPERIÊNCIA DO USUÁRIO
    cadeia materiais [3][3], continuar, nomePesquisa, nome[3], nomeMaterial
    //para testar, mude de 500 para 3
    inteiro opcao, contNome = 0, quantidade [3][3], contQuant = 0, codigo
    caracter simOuNao
    logico achado = falso
  funcao inicio() {
    

    faca{
      escreva("::: Seja Bem-Vindo! :::\n")
      escreva("Nosso sistema está prezando para um sistema no qual você possa")
      escreva(" organizar os materiais que são utilizados!\n")
      escreva("1- Adicionar materiais\n")
      escreva("2- Listar materiais\n")
      escreva("3- Pesquisar materiais\n")
      escreva("4- Editar materiais\n")
      escreva("0- Sair\n")
      leia(opcao)
      escolha(opcao){
        caso 1:


        escreva("Para iniciarmos a adicionar os materiais, precisaremos saber quem está o fazendo.\n")
        escreva("Quem está entrando no sistema?\n")
        leia(nome[contNome])
        contNome++

          para(inteiro i = 0; i < 1; i++){
            para(inteiro j=0; j<3; j++){
              escreva("Nome do material\n")
              leia(materiais[i][j])
              escreva("quantidade de materiais\n")
              leia(quantidade[i][j])
            }
          }
          escreva("Clique 'enter' para continuar: \n")
          leia(continuar)
        pare
        caso 2:
          para(inteiro i = 0; i < 1; i++){
            escreva("Material ", i+1, ":", materiais[i][i] , "\n")
            para(inteiro j=0; j<3; j++){
              escreva("Quantidade :", quantidade[i][j] , "\n" )   
            }
          }
        escreva("Clique 'enter' para continuar: \n")
        leia(continuar)
        pare
        caso 3:
        
          limpa()
          escreva("\nDigite o nome de quem entrou \n")
          leia(nomePesquisa)
          para(inteiro i = 0;i < 3; i++){
                  se(nome[i] == nomePesquisa){
                    achado = verdadeiro
                    escreva("Nome de usuário encontrado: \n")
                    escreva("Nomes: " , nome[i], "\n")
                    escreva("Qual Material quer encontrar?\n")
                    leia(nomeMaterial)
          }
        }
          para(inteiro i = 0; i< 3; i++){
            para(inteiro j = 0; j < 3; j++){
                  se(nomeMaterial == materiais[i][j]){
                  escreva("Material encontrado")
                  escreva("\nmaterial: " , materiais[i][j], "\n")
                  escreva("Quantidade: ", quantidade[i][j] , "\n")
                  escreva("\n") 
                  }    
              }
          }

          se(achado == falso){
            escreva("Pesquisa não encontrada! \n\n")
          }senao{
          achado = falso
          }
          escreva("\nDigite 'Enter' para voltar ao menu \n")
          leia(continuar)
      
          limpa()
        pare
        caso 4:
        editar()
        pare
        caso 0:
        escreva("Até mais, " , nome[contNome])
        escreva("Saindo...")
        pare
        caso contrario:
        escreva("Nenhuma função encontrada, ", nome[contNome],  " clique 'enter' para continuar:")
        leia(continuar)
        pare

        
      }
    }enquanto (opcao != 0)
  }
  funcao editar(){
    escreva("Qual Material deseja editar?")
    leia(nomeMaterial)
    limpa()
    para(inteiro i = 0; i < 3; i++){
      para(inteiro j = 0; j < 1; j++){
        se(nomeMaterial == materiais[i][j]){
          escreva("encontramos o materia \n\ngostaria de editar?")
          leia(simOuNao)              
          se(simOuNao == "s"){
            escreva("Qual a quantidade ")
            leia(quantidade[i][j])
          }
          achado = verdadeiro
        }
      }
    }
    se(achado == falso){
      escreva("O item não foi encontado")
    }senao{
      achado = falso
    }
  }
}
