# Front-end — Sistema de Gestão de Clínica

Interface web (SPA) do sistema de gestão para o Centro de Serviços em Psicologia da FACCAT (CESEP) desenvolvido como **Trabalho de Conclusão de Curso (TCC)**. A aplicação cobre o dia a dia da clínica: **prontuário eletrônico**, **controle financeiro**, **agendamento de atendimentos** e gestão de pacientes e terapeutas.

Este repositório contém apenas o front-end. Ele consome a [API REST em Ruby on Rails](https://github.com/DKrupp03/faccat-tcc-cesep-api) (repositório git independente).

## Tecnologias

- **React 19** + **TypeScript**
- **Vite** — bundler e servidor de desenvolvimento (HMR)
- **Ant Design (antd)** — biblioteca de componentes de UI
- **React Router** — roteamento e rotas protegidas por autenticação
- **Axios** — client HTTP para consumir a API (sessão via cookie HttpOnly com JWT e proteção CSRF por header `X-XSRF-TOKEN`)
- **i18next / react-i18next** — internacionalização (textos por módulo)
- **Recharts** — gráficos do dashboard financeiro
- **Tabler Icons** — ícones
- **Figtree (Fontsource)** — tipografia
- **ESLint** — análise estática

## Principais funcionalidades

- **Autenticação** — login, logout, recuperação e definição de senha (fluxo de e-mail), com rotas protegidas. A sessão fica em cookie HttpOnly e é restaurada automaticamente ao recarregar a página.
- **Cadastro público** — terapeutas se cadastram e recebem um e-mail para definir a senha; pacientes enviam seus dados para que o CESEP entre em contato (pacientes não acessam o sistema).
- **Controle de acesso por perfil** — a interface se adapta ao papel do usuário: **administrador** (acesso completo, incluindo o módulo de terapeutas), **supervisor** (vê também os dados dos terapeutas que supervisiona) e **terapeuta** (vê apenas os próprios pacientes e atendimentos).
- **Pacientes** — cadastro e gestão de pacientes, incluindo dados pessoais, foto, terapeuta responsável e valor padrão do atendimento.
- **Terapeutas** — cadastro e gestão de terapeutas, com supervisor, pacientes vinculados e atendimentos.
- **Anamnese** — formulário de anamnese do paciente em três modelos (adulto, adolescente e criança), dividido em seções.
- **Prontuário eletrônico** — registros de prontuário por atendimento (evolução, registro documental e anexos), com **visto do supervisor** e registros da supervisão. Só o terapeuta do atendimento cria e edita o prontuário; o supervisor dele assina o visto; os demais usuários apenas consultam.
- **Agendamento de atendimentos** — atendimentos entre terapeuta e paciente em visualização de **calendário** ou **lista**, com tipo de atendimento, status (agendado, confirmado, atendido, faltou, cancelado), **sala** e **recorrência**. As salas são cadastradas pela própria tela de atendimentos.
- **Controle financeiro** — pagamentos por atendimento (valor, vencimento, forma de pagamento, comprovantes) com status (pago, atrasado, não pago ou gratuito) e **dashboard com gráficos** (status dos pagamentos e valores recebidos/a receber por mês).

## Exemplos de algumas telas

### Login
![Tela de login](docs/screenshots/login.png)

### Agendamento de atendimentos
![Calendário de atendimentos com legenda de status](docs/screenshots/atendimentos.png)

### Pacientes
![Listagem de pacientes com status de pagamento](docs/screenshots/pacientes.png)

### Cadastro de paciente
![Formulário de cadastro de paciente](docs/screenshots/paciente-formulario.png)

### Anamnese
![Formulário de anamnese com seleção de modelo e seções](docs/screenshots/anamnese.png)

### Prontuário eletrônico
![Prontuários do paciente](docs/screenshots/prontuarios.png)

![Edição de prontuário com as regras de edição e supervisão](docs/screenshots/prontuario-formulario.png)

### Terapeutas
![Listagem de terapeutas com supervisor](docs/screenshots/terapeutas.png)

### Controle financeiro
![Listagem de pagamentos com totais recebido e a receber](docs/screenshots/pagamentos.png)

![Gráficos de status dos pagamentos e pagamentos por mês](docs/screenshots/pagamentos-graficos.png)

---

> Projeto de TCC. Para o tratamento de dados sensíveis e LGPD, consulte o [SECURITY.md](./SECURITY.md).
