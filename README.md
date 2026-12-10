# PPO ESTÚDIOS — NOVA INSTALAÇÃO

Esta pasta é uma segunda instalação independente da PPO ESTÚDIOS, ligada ao novo projeto Supabase informado.

## O que foi mantido
- Catálogo público: visitantes entram sem e-mail, senha ou cadastro. O cabeçalho identifica o acesso como “Visitante”.
- A sequência cinematográfica de estreia, com os mesmos grupos e nomes.
- Contador global sincronizado com o relógio do banco.
- Painel administrativo ⚡ para alterar data/horário, pausar, reativar ou começar agora.

## 1. Configurar o Supabase novo
1. Abra o projeto `axaghssgozzegupjjuhf` no Supabase.
2. Vá em SQL Editor → New query.
3. Abra `supabase/novo-projeto-premiere.sql`, copie tudo e execute.
4. Confira o resultado final: a tabela precisa mostrar uma linha com `id = 1` e o `owner_id` informado.

**Importante:** o UUID administrador precisa existir em Authentication → Users neste projeto novo. Se o SQL der erro de chave estrangeira, crie/convide primeiro a conta administradora neste projeto, confirme o UUID correto e ajuste o `owner_id` no SQL.

## 2. Abrir o site
1. Extraia o ZIP.
2. Abra a pasta `ppo-estudios-estreia` no Visual Studio Code.
3. Abra `index.html` com o Live Server.
4. A primeira execução usa um cronograma de teste: libera o acesso em cerca de 2 minutos e inicia a estreia em cerca de 7 minutos após executar o SQL.

## 3. Acesso dos visitantes
- Depois da estreia, qualquer pessoa abre diretamente o catálogo, sem criar conta e sem informar e-mail ou senha.
- O perfil “Visitante” é automático e não precisa ser configurado.

## 4. Editar o contador
1. No site, clique no botão ⚡ no canto inferior direito.
2. Entre com o e-mail e a senha da conta administradora do NOVO projeto.
3. Altere os campos “Disponibilizar o site em” e “Início da estreia”.
4. Clique em “SALVAR HORÁRIOS”. A mudança será global para todos os visitantes.
5. Você também pode pausar, reativar ou clicar em “COMEÇAR AGORA”.

## Segurança
- `supabase-config.js` contém apenas URL e chave publishable, apropriadas para o navegador.
- Nunca coloque `service_role` ou secret key no front-end.
- O painel só altera o cronograma quando a sessão autenticada corresponde ao UUID configurado em `owner_id`.
- Somente o painel administrativo ⚡ continua exigindo o login do administrador. Não compartilhe essa senha.

## Áudios
O projeto usa o arquivo `assets/music/natal-1.mp3` que já acompanha o ZIP. Efeitos de tique e nome são opcionais e ficam silenciosos quando não há arquivos correspondentes.
