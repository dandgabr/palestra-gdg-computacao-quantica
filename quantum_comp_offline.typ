// slides.typ
// Exemplo mínimo usando o tema GDG com Polylux.
//
// Este arquivo funciona como referência prática de composição de deck:
// - Mostra a ordem recomendada (import -> show -> slides).
// - Demonstra cada tipo de slide exportado pelo tema.
// - Serve como base para duplicar e iniciar novas apresentações.

#import "@preview/polylux:0.4.0": *
#import "gdg-polylux.typ": *
#import "@preview/circuiteria:0.2.0": *
#import "@preview/physica:0.9.8": *
#import "@preview/czbloch:0.1.0"
#import "@preview/cetz:0.4.2": canvas, draw
#import "@preview/cetz-plot:0.1.3": plot
#import "@preview/quill:0.7.2" as quill: tequila as tq

// Aplica o tema a todo o documento.
// Dica: mantenha um único `#show: theme.with(...)` no arquivo.
// Isso evita configurações conflitantes entre slides.
#show: theme.with(
  aspect-ratio: "16-9",
  footer: [GDG Londrina · 2026],
)

// Title slide (usa heading nível 1).
#title-slide[
#set text(fill: gdg-red)
#text(size: 2.3em, weight: "bold")[Além  do Bit]

#v(2em)
#set text(fill: gdg-grey)
Uma breve introdução à computação quântica
]

#slide[
#set page(
  header: block[
    #v(0.4em)
    #align(center)[#gdg-color-strip()]
  ],
  header-ascent: 1.2em,
)

== Índice

#context[
  #set text(fill: gdg-grey)
  #outline(target: heading.where(level: 1))
]
]

// Nova seção (heading nível 1) + primeiro slide (heading nível 2).
// `= Seção` cria capa automática porque o tema intercepta heading nível 1.

= Apresentação

#slide[
  == Perfil
  
  #align(center)[
  #block(width: 98%)[
    #grid(
      columns: (1fr, 1fr),
      gutter: 1em,
      [
        #set text(weight: "bold", fill: gdg-blue)
        Daniel Gonçalves Araujo

        #set text(weight: "regular", fill: gdg-grey)
        #block(
          stroke: 1pt + black, // Define a espessura e cor da moldura
          radius: 2pt,         // Opcional: cantos arredondados
          inset: 4pt,          // Espaço entre a moldura e a imagem
          image("eu2.png", width: 60%)
        )
      ],
      [
        #set text(weight: "bold", fill: gdg-green)
          Linkedin
        #set text(weight: "regular", fill: gdg-grey)
          #gdg-qr-code("https://www.linkedin.com/in/dandga/",     width: 6cm)
        ],
      )
    ]
  ]
]

= Computação clássica

#slide[
  == O que é computação clássica?

  #set text(fill: gdg-grey)
  Computação clássica processa informação usando bits, que assumem apenas dois
  estados possíveis: 0 ou 1.

  #v(0.8em)

  - Circuitos digitais combinam sinais binários
  - Portas lógicas implementam operações fundamentais
  - Algoritmos são executados por sequências dessas operações
]

#slide[
  == Portas lógicas fundamentais

  #align(center + horizon)[
    #block(width: 98%)[
      #grid(
        columns: (1fr, 1fr, 1fr),
        gutter: 0.9em,
        [
          #rect(
            stroke: 1pt + gdg-blue,
            radius: 10pt,
            inset: 0.9em,
            [
              #set text(weight: "bold", fill: gdg-blue)
              AND

              #v(0.5em)
              #set text(fill: gdg-grey)
              
              #circuit(
                gates.gate-and(x: 0, y: 0, w: 1.5, h: 1.5, id: "and-gate")
              )
            ],
          )
        ],
        [
          #rect(
            stroke: 1pt + gdg-green,
            radius: 10pt,
            inset: 0.9em,
            [
              #set text(weight: "bold", fill: gdg-green)
              OR

              #v(0.5em)
              #set text(fill: gdg-grey)
              
              #circuit(
                gates.gate-or(x: 0, y: 0, w: 1.5, h: 1.5, id: "or-gate")
              )
            ],
          )
        ],
        [
          #rect(
            stroke: 1pt + gdg-red,
            radius: 10pt,
            inset: 0.9em,
            [
              #set text(weight: "bold", fill: gdg-red)
              NOT

              #v(0.5em)
              #set text(fill: gdg-grey)

              #circuit(
                gates.gate-not(x: 0, y: 0, w: 1.5, h: 1.5, id: "not-gate")
              )
            ],
          )
        ],
      )
    ]
  ]
]

#slide[
  == Linguagem de descrição de hardware (HDL)
  
  ````verilog
  module full_adder (
    input  a,
    input  b,
    input  cin,
    output soma,
    output cout
  );

  // Lógica combinacional direta
  assign soma = a ^ b ^ cin; 
  assign cout = (a & b) | (cin & (a ^ b));
  endmodule
  ````
]

= Fundamentos e representação

#slide[
  == Qubit

  Qubit é a unidade básica de informação quântica, análogo ao bit clássico com dois estados possíveis.

  - O estado zero é representado por $ket(0)$
  - O estado um é representado por $ket(1)$

  Que podem ser representados como:

  $ ket(0) = mat(1; 0) = alpha psi_0(x) e^(-i E_0 t / hbar) $ e $ ket(1) = mat(0; 1) = beta psi_1(x) e^(-i E_1 t / hbar) $
  
]

#slide[
  == Superposição
  Superposição é um fenômeno quântico onde um sistema pode existir simultaneamente em múltiplos estados.
  - Um qubit pode estar em uma combinação linear de $ket(0)$ e $ket(1)$
  - A medição colapsa o estado para um dos estados base com probabilidades determinadas pelos coeficientes da superposição

  #v(0.8em)
  
  $ ket(psi) = alpha ket(0) + beta ket(1) $
  ou
  

  Tal que:

  $ |alpha|^2 + |beta|^2 = 1 $
]

#slide[
  == Implementações físicas de qubits

  #set text(fill: gdg-grey)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 0.8em,
    [
      #rect(stroke: 1pt + gdg-blue, radius: 8pt, inset: 0.8em, width: 100%)[
        #set text(weight: "bold", fill: gdg-blue)
        Spin do elétron

        #v(0.4em)
        #align(center)[
          #stack(
            dir: ttb,
            spacing: 0.3em,
            text(size: 1.8em)[$arrow.t$],
            v(0.5em),
            text(size: 0.75em, fill: gdg-blue)[$ket(0) = $ spin up],
            v(0.5em),
            text(size: 1.8em)[$arrow.b$],
            v(0.5em),
            text(size: 0.75em, fill: gdg-blue)[$ket(1) = $ spin down],
          )
        ]
        #v(0.3em)
        #set text(weight: "regular", size: 0.8em)
        Campo magnético externo separa os dois níveis de energia via efeito Zeeman.
      ]
    ],
    [
      #rect(stroke: 1pt + gdg-green, radius: 8pt, inset: 0.8em, width: 100%)[
        #set text(weight: "bold", fill: gdg-green)
        Polarização do fóton

        #v(0.4em)
        #align(center)[
          #stack(
            dir: ttb,
            spacing: 0.3em,
            text(size: 1.8em)[$arrow.r$],
            v(0.5em),
            text(size: 0.75em, fill: gdg-green)[$ket(0) = $ horizontal],
            v(0.5em),
            text(size: 1.8em)[$arrow.t$],
            v(0.5em),
            text(size: 0.75em, fill: gdg-green)[$ket(1) = $ vertical],
          )
        ]
        #v(0.3em)
        #set text(weight: "regular", size: 0.8em)
        Filtros polarizadores projetam o fóton em uma das duas direções ortogonais.
      ]
    ],
    [
      #rect(stroke: 1pt + gdg-red, radius: 8pt, inset: 0.8em, width: 100%)[
        #set text(weight: "bold", fill: gdg-red)
        Supercondutor

        #v(0.4em)
        #align(center)[
          #stack(
            dir: ttb,
            spacing: 0.3em,
            text(size: 1.8em)[$circle.filled$],
            v(0.5em),
            text(size: 0.75em, fill: gdg-red)[$ket(0) = $ estado base $E_0$],
            v(0.5em),
            text(size: 1.8em)[$circle.dotted$],
            v(0.5em),
            text(size: 0.75em, fill: gdg-red)[$ket(1) = $ estado excitado $E_1$],
          )
        ]
        #v(0.3em)
        #set text(weight: "regular", size: 0.8em)
        Junção Josephson cria potencial aniarmônico; micro-ondas excitam apenas o 1º nível.
      ]
    ],
  )
]

#slide[
  == Emaranhamento
  
  É um fenômeno onde o estado de dois ou mais qubits se torna interdependente, não podendo ser descrito separadamente.
  Um exemplo é o estado de Bell:

$ ket(Phi^+) = 1/sqrt(2) (ket(00) + ket(11)) $

e

$ ket(Phi^-) = 1/sqrt(2) (ket(00) - ket(11)) $

Medir qubit 1 = 0 → qubit 2 = 0 (instantâneo!)

]

#slide[
  == Representação visual de estados quânticos

  *Esfera de Bloch:* representação geométrica de um qubit puro como um ponto na superfície de uma esfera unitária.

  #v(2.0em)
  #stack(
  	dir: ltr,
  	spacing: 16pt,
    czbloch.bloch(..czbloch.zero, state-color: gdg-blue, sphere-style: "sphere"),
    czbloch.bloch(..czbloch.one, state-color: gdg-red, sphere-style: "sphere"),
    czbloch.bloch(..czbloch.plus, state-color: gdg-green, sphere-style: "sphere"),
    czbloch.bloch(..czbloch.minus, state-color: gdg-yellow, sphere-style: "sphere"),
  )
]

= Modelos de computação quântica

#slide[
  == Portas lógicas quânticas

  Portas lógicas quânticas são operações unitárias que manipulam qubits, preservando ortonormalidade e permitindo computação quântica universal.

  === Portas de 1 qubit

  #set text(size: 20pt)
  #table(
    columns: (auto, auto, 1fr),
    ..gdg-table-style,

    [#text(fill: gdg-blue)[*Porta*]], [#text(fill: gdg-blue)[*Matriz*]], [#text(fill: gdg-blue)[*Função*]],

    [H (Hadamard)], 
    [$ 1/sqrt(2) mat(1, 1; 1, -1) $], 
    [Cria superposição: $H ket(0) = (ket(0) + ket(1))/sqrt(2)$],

    [X (Pauli-X)], 
    [$ mat(0, 1; 1, 0) $], 
    [Inverte base computacional: $X ket(0) = ket(1)$],

    [Y (Pauli-Y)], 
    [$ mat(0, -i; i, 0) $], 
    [Rotação + fase: $Y = i X Z$],

    [Z (Pauli-Z)], 
    [$ mat(1, 0; 0, -1) $], 
    [Fase: $Z ket(1) = -ket(1)$],

    [$R_x (theta)$], 
    [$ mat(cos(theta/2), -i sin(theta/2); -i sin(theta/2), cos(theta/2)) $], 
    [Rotação em torno do eixo X],

    [$R_z (theta)$], 
    [$ mat(e^(-i theta/2), 0; 0, e^(i theta/2)) $], 
    [Rotação em torno do eixo Z]
  )

  #v(9.0em)
  === Portas de 2 qubits
  #set text(size: 17pt)
  #table(
    columns: (auto, auto, 1fr),
    ..gdg-table-style,

    [#text(fill: gdg-blue)[*Porta*]], [#text(fill: gdg-blue)[*Matriz*]], [#text(fill: gdg-blue)[*Função*]],

    [CNOT (Controlled-NOT)], 
    [$ mat(1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; 0, 0, 1, 0) $], 
    [Inverte o segundo qubit se o primeiro for $ket(1)$],

    [CZ (Controlled-Z)], 
    [$ mat(1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, -1) $], 
    [Aplica Z no segundo qubit se o primeiro for $ket(1)$],

    [SWAP], 
    [$ mat(1, 0, 0, 0; 0, 0, 1, 0; 0, 1, 0, 0; 0, 0, 0, 1) $], 
    [Troca os estados dos dois qubits]
  )
]

#slide[
  == Circuitos quânticos

  Circuitos quânticos são representações gráficas de algoritmos quânticos, onde linhas horizontais representam qubits e símbolos representam portas lógicas.

  #v(1.0em)

  #align(center+horizon)[
    #scale(300%)[
      #quill.quantum-circuit(
        quill.lstick($ket(0)$), $H$, quill.ctrl(1), quill.rstick($(ket(00)+ket(11))/√2$, n: 2), [\ ],
        quill.lstick($ket(0)$), 1, quill.targ(), 1
      )
    ]
  ]
]

#slide[
  == Propriedades de circuitos quânticos

  - *Unitariedade:* Todas as operações quânticas são unitárias, preservando a norma dos estados.
  - *Reversibilidade:* Circuitos quânticos são reversíveis, permitindo a reconstrução do estado inicial a partir do estado final.
  - *Medida:* A medição colapsa o estado quântico para um dos estados base, introduzindo aleatoriedade e limitando a extração de informação sem perturbar o sistema.
]

#slide[
  == Descrevendo circuitos quânticos
  Circuitos quânticos podem ser descritos usando linguagens de descrição de hardware (HDL) adaptadas para a computação quântica, como:
  - *OpenQASM:* Linguagem de baixo nível para descrever circuitos quânticos, usada por plataformas como IBM Quantum.
  - *Quil:* Linguagem de baixo nível desenvolvida pela Rigetti para descrever circuitos quânticos, suportada por seu SDK Forest.
  - *QCEngine*: Linguagem de descrição de hardware quântico desenvolvida pela Xanadu, usada em seu SDK PennyLane.
  - *Qiskit*: Framework de código aberto para desenvolvimento de circuitos quânticos, desenvolvido pelo IBM.
  - *Q\#*: Linguagem de programação para computação quântica desenvolvida pela Microsoft, parte do framework Quantum Development Kit (QDK).
]

#slide[
  == Exemplo
  ````QCEngine
    qc.reset(1);             // Alocação de um quibit
    qc.write(0);             // Escreve o valor zero no qubit
    qc.had();                // Aplica a porta Hadamard para criar superposição
    var result = qc.read();  // Lê o valor do qubit, colapsando o estado para 0 ou 1
  ````

  ````OpenQASM
  OPENQASM 2.0;
  include "qelib1.inc"; // Importa a biblioteca padrão de portas quânticas
  qreg q[1];            // Declara um registrador quântico com 1 qubit
  creg c[1];            // Declara um registrador clássico com 1 bit
  h q[0];               // Aplica a porta Hadamard no qubit 0 (superposição)
  measure q[0] -> c[0]; // Mede o qubit 0 e armazena o resultado em c[0]
  ````
]

#slide[
  == Simulador
  #align(center+horizon)[
    #link("https://quantum.cloud.ibm.com/composer")[Compose IBM Quantum
    #gdg-qr-code("https://quantum.cloud.ibm.com/composer?initial=N4IgjghgzgtiBcIDyAFAogOQIoEEDKAsgAQBMAdAAwDcAOgHYCWdAxgDYCuAJgKZE3jdWDAEYBGMk2b9ademABO3AOZEwAbRIBdGc0Urma0dvoALVWorGWAD3OWANOaNUQ9kHQgxuCEAFU6AC4MAazcnETMDPLM7MEgAL5AA",     width: 10cm)]
  ]
  #figure(
    image("simulador.jpeg", width: 80%),
    caption: [Imagem do simulador rodando um circuito quântico de exemplo]
  )
]

= Algoritmos quânticos

#slide[
  == Algoritmos quânticos famosos

  - *Shor's Algorithm:* Algoritmo para fatoração de números inteiros, exponencialmente mais rápido que os melhores algoritmos clássicos conhecidos.
  - *Grover's Algorithm:* Algoritmo para busca em uma lista não ordenada, oferecendo uma vantagem quadrática sobre algoritmos clássicos.
  - *Quantum Fourier Transform (QFT):* Transformada de Fourier adaptada para sistemas quânticos, usada em muitos algoritmos quânticos, incluindo Shor's.
  - *Variational Quantum Eigensolver (VQE):* Algoritmo híbrido para encontrar o estado fundamental de um sistema quântico, útil em química quântica e física de materiais.
  - *Quantum Approximate Optimization Algorithm (QAOA):* Algoritmo híbrido para resolver problemas de otimização combinatória, aplicável a uma ampla gama de problemas NP-difíceis.
]

#slide[
  == Shor
  O algoritmo de #link("https://quantum.cloud.ibm.com/docs/en/tutorials/shors-algorithm")[Shor] é um algoritmo quântico para fatorar inteiros em tempo polinomial, exponencialmente mais rápido que os melhores algoritmos clássicos conhecidos, quebrando na prática criptografia baseada em fatoração (como RSA).
  
  1. Reduz a fatoração de $N$ ao problema de encontra o período (ordem) de uma função modular: dado o coprimo com $N$, considerar $f(x)=a^x mod N$.
  2. Acha o menor $r$ tal que $a^r equiv 1 mod N$. Com esse $r$, em muitos casos, gcd($a^(r/2) plus.minus 1$, $N$) fornece fatores não triviais de $N$.

  *OBS:* gcd (greatest common divisor) é o máximo divisor comum.
]

#slide[
  == Grover
  O algoritmo de #link("https://quantum.cloud.ibm.com/docs/en/tutorials/grovers-algorithm")[Grover] é um algoritmo quântico para busca em uma lista não ordenada, oferecendo vantagem quadrática sobre algoritmos clássicos: cerca de $O(sqrt(N))$ operações, contra $O(N)$ no pior caso clássico.

  #v(0.8em)
  #set text(size: 0.8em, fill: gdg-grey)
  Comparação visual (mesma escala de operações para os dois gráficos):
  
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,

    [
      #rect(stroke: 1pt + gdg-red, radius: 8pt, inset: 0.7em, width: 100%)[
        #set text(weight: "bold", fill: gdg-red)
        Clássico — $O(N)$

        #v(0.4em)
        #align(center + horizon)[
          #canvas({
            import draw: *

            set-style(axes: (stroke: 0.4pt), legend: (stroke: none))

            plot.plot(
              size: (5.2, 3.2),
              x-min: 1,
              x-max: 25,
              y-min: 0,
              y-max: 25,
              x-label: $N$,
              y-label: "operações",
              x-tick-step: 6,
              y-tick-step: 5,
              {
                plot.add(x => x, domain: (1, 25), style: (stroke: gdg-red + 1.4pt))
              },
            )
          })
        ]
      ]
    ],

    [
      #rect(stroke: 1pt + gdg-green, radius: 8pt, inset: 0.7em, width: 100%)[
        #set text(weight: "bold", fill: gdg-green)
        Grover — $O(sqrt(N))$

        #v(0.4em)
        #align(center + horizon)[
          #canvas({
            import draw: *

            set-style(axes: (stroke: 0.4pt), legend: (stroke: none))

            plot.plot(
              size: (5.2, 3.2),
              x-min: 1,
              x-max: 25,
              y-min: 0,
              y-max: 25,
              x-label: $N$,
              y-label: "operações",
              x-tick-step: 6,
              y-tick-step: 5,
              {
                plot.add(calc.sqrt, domain: (1, 25), style: (stroke: gdg-green + 1.4pt))
              },
            )
          })
        ]
      ]
    ],
  )
]

= Desafios e perspectivas

#slide[
  == Computador quântico real (Brasil)

  #align(center + horizon)[
    #figure(
      image("555555.webp", width: 40%),
      caption: [Sistema de processador quântico de 50 qubits da IBM (Foto: Divulgação/IBM)],
    )
  ]
]

#slide[
  == Desafios atuais

  - *Decoerência:* Perda de coerência quântica devido à interação com o ambiente, limitando o tempo de operação dos qubits.
  - *Erros de gate:* Imperfeições na implementação de portas lógicas quânticas, levando a erros computacionais.
  - *Escalabilidade:* Dificuldade em aumentar o número de qubits mantendo a fidelidade e controlabilidade do sistema.
  - *Correção de erros:* Necessidade de códigos de correção de erros quânticos para proteger a informação contra decoerência e erros operacionais.
  - *Hardware:* Desenvolvimento de tecnologias de hardware robustas e confiáveis para implementar qubits e operações quânticas em larga escala.
]

= Conclusão

#centered-slide[
  #text(size: 1.8em, weight: "bold", fill: gdg-blue)[Perguntas?]
  #v(0.7em)
  #text(fill: gdg-grey)[Obrigado por acompanhar.]
]