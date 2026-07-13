# Goal Forge

Aplicativo pessoal de produtividade. Os dados funcionam localmente e, quando o Supabase esta configurado e o usuario entra na conta, sao sincronizados entre computador e celular.

## Areas da plataforma

- **Dashboard:** checklist diario, cronograma, habitos, graficos e calendario mensal com intensidade de progresso.
- **Gaferos:** objetivos maiores organizados em etapas, checklist, anotacoes e graficos.
- **Saude:** marcadores diarios de exercicio, meta nutricional, skincare e marcadores personalizados, com matriz semanal.
- **Social:** atividades com metas semanais e registro dos dias praticados.
- **Cerebro:** obras para consumir com reflexoes e um diario para as proprias criacoes.

Todas as areas fazem parte do mesmo estado persistente e sao incluidas na sincronizacao entre dispositivos.

## Ativar a sincronizacao

1. Crie um projeto em [Supabase](https://supabase.com/).
2. No **SQL Editor**, execute todo o arquivo [`supabase/schema.sql`](./supabase/schema.sql).
3. Em **Project Settings > API**, copie a URL do projeto e a chave publica (`publishable` ou a `anon` legada).
4. Preencha esses dois valores em [`config.js`](./config.js):

```js
window.GOAL_FORGE_CONFIG = {
  supabaseUrl: "https://SEU-PROJETO.supabase.co",
  supabaseAnonKey: "SUA-CHAVE-ANON",
};
```

5. Em **Authentication > URL Configuration**, defina **Site URL** como o endereco publicado do Goal Forge.
6. Publique o site e use **Criar minha conta** uma unica vez. Depois, entre com essa mesma conta em todos os dispositivos.
7. Como este e um aplicativo pessoal, depois de criar a conta desative novos cadastros em **Authentication > Providers > Email > Allow new users to sign up**.

A chave `anon` e publica por definicao e pode ficar no site. As politicas RLS do banco garantem que cada usuario autenticado so consiga acessar o proprio registro. Nunca coloque a `service_role` no `config.js`.

## Comportamento da sincronizacao

- Cada alteracao e salva imediatamente no navegador e enviada ao banco apos um pequeno intervalo.
- Uma sessao permanece conectada ao recarregar a pagina.
- Alteracoes recebidas de outro dispositivo aberto sao aplicadas em tempo real.
- Os dados antigos do navegador sao enviados automaticamente quando a conta ainda nao possui dados online.
- Se a internet cair, o navegador mantem os dados e tenta envia-los novamente quando a conexao voltar.
