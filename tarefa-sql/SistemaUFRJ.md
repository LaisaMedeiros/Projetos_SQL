### Modelagem Conceitual 

*A UFRJ possui centenas de alunos, cada um identificado unicamente por um DRE. Cada aluno está vinculado a um curso, como Engenharia, Medicina, ou Letras. Cada curso é oferecido por uma unidade da universidade (como o Instituto de Matemática ou a Faculdade de Letras), e possui um código, um nome e a unidade responsável.* 

*Durante a graduação, os alunos cursam diversas disciplinas, que são oferecidas por meio de turmas. Cada turma tem um código, ano, semestre, horário e sala. Uma turma está sempre associada a uma disciplina e é ministrada por um professor.*

*Cada professor possui um número de Identificação (registro funcional), nome e titulação acadêmica. A cada período letivo, os alunos são associados a um documento chamado CRID, que representa as disciplinas em que o aluno está matriculado naquele semestre. O CRID é uma entidade fraca, pois só existe associado a um aluno. Cada aluno pode ter vários CRIDs ao longo do curso, um para cada período. No CRID, o aluno pode estar matriculado em várias turmas.*

*O desempenho do aluno em cada turma é registrado por meio do Histórico (Boletim Acadêmico), que contém a nota final, frequência e o resultado (Aprovado, Reprovado ou Trancado).*

*Além disso, há a necessidade de organizar os dados das pessoas da universidade. Tanto alunos quanto professores compartilham atributos comuns como nome, CPF, data de nascimento e email. No entanto, cada tipo de pessoa possui atributos específicos (por exemplo, DRE para alunos e Identificador (para professores).*

### Modelagem Lógica

A partir do modelo conceitual construído na etapa anterior, desenvolver o modelo lógico do banco de dados.

Nesta etapa, você deverá:

- **Converter todas as entidades** do modelo conceitual para **tabelas relacionais**, definindo os **nomes das tabelas e colunas**;
- Indicar **chaves primárias (PK)** e **chaves estrangeiras (FK)** de forma clara;
- Usar **nomes descritivos** e evitar ambiguidade nos nomes das colunas.
- As heranças devem ser mapeadas usando partição vertical.
