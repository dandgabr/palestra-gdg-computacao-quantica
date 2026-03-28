# Além do Bit: Uma breve introdução à computação quântica

Este repositório contém o material da palestra **"Além do Bit"**, apresentada no **GDG Londrina 2026**. A apresentação explora os fundamentos da computação quântica, comparando-a com a computação clássica e discutindo os algoritmos e desafios atuais.

## 📄 Conteúdo da Palestra

A apresentação aborda os seguintes tópicos:

1.  **Computação Clássica:** Revisão de bits, portas lógicas e HDL (Hardware Description Language).
2.  **Fundamentos Quânticos:** Qubits, superposição, emaranhamento e representação na Esfera de Bloch.
3.  **Implementações Físicas:** Spin do elétron, polarização de fótons e circuitos supercondutores.
4.  **Modelos de Computação:** Portas lógicas quânticas (Hadamard, Pauli-X/Y/Z, CNOT) e circuitos quânticos.
5.  **Linguagens de Programação:** Introdução ao OpenQASM, Qiskit, Q#, entre outras.
6.  **Algoritmos Famosos:** Algoritmo de Shor (fatoração) e Algoritmo de Grover (busca).
7.  **Desafios e Perspectivas:** Decoerência, erros de porta, escalabilidade e o estado atual do hardware.

## 🛠️ Tecnologias Utilizadas

Os slides foram desenvolvidos utilizando:

*   [**Typst**](https://typst.app/): Um novo sistema de composição baseado em marcação para documentos técnicos.
*   [**Polylux**](https://github.com/andreasKrueger/polylux): Um pacote Typst para criação de apresentações.
*   **Tema Customizado:** Um tema baseado na identidade visual do **GDG (Google Developer Groups)**, definido em `gdg-polylux.typ`.

## 🚀 Como Visualizar

Você pode visualizar a versão final da palestra diretamente pelo PDF:
*   [quantum_comp.pdf](./quantum_comp.pdf)

### Compilando localmente

Se você deseja modificar os slides ou compilar o código fonte `.typ`, siga os passos:

1.  Instale o [Typst](https://github.com/typst/typst) em sua máquina.
2.  Clone este repositório.
3.  Execute o comando de compilação:
    ```bash
    typst compile quantum_comp.typ
    ```
4.  Para visualizar em tempo real enquanto edita:
    ```bash
    typst watch quantum_comp.typ
    ```

## 👤 Autor

**Daniel Gonçalves Araujo**
*   [LinkedIn](https://www.linkedin.com/in/dandga/)

---
*Apresentado no GDG Londrina · 2026*
