# Ritmo

Aplicativo híbrido de organização de tarefas em português, desenvolvido com Ionic React e Capacitor. A identidade visual usa verde-pinho, verde-claro e tons neutros. O símbolo de três barras representa o progresso diário.

## Executar no navegador

No Windows com Node.js 22.12 ou superior, abra [Abrir Ritmo.cmd](Abrir%20Ritmo.cmd) com um duplo clique no Explorador de Arquivos. O iniciador usa a pasta do projeto, instala as dependências se necessário e abre o navegador. A primeira instalação pode levar alguns minutos. Mantenha o terminal aberto durante o uso.

Para iniciar pelo PowerShell, execute estes comandos na pasta `ritmo`.

```powershell
npm.cmd ci
npm.cmd run dev -- --host localhost --port 5173 --strictPort --open
```

Use o endereço `Local` que o Vite mostrar no terminal. Use `npm run build` para gerar a versão de produção em `dist/`.

## Executar no Android

Para usar o APK pronto em um emulador, abra o **Device Manager** do Android Studio, inicie o emulador e arraste [Ritmo-Android.apk](Ritmo-Android.apk) para a janela dele. Depois, abra **Ritmo** na lista de aplicativos do Android. Em um celular com Android 7 ou superior, transfira o APK e abra-o pelo gerenciador de arquivos do celular. [Instalação de APK no emulador](https://developer.android.com/studio/run/emulator-install-add-files)

### Compilar pelo Android Studio

Instale o Android Studio, o JDK 21 e a plataforma Android SDK 36. Em seguida, execute os comandos abaixo na pasta `ritmo`.

```bash
npm ci
npm run android:sync
npm run android:open
```

Nas configurações do Gradle do Android Studio, selecione o JDK 21. Escolha um emulador ou conecte um dispositivo e pressione **Run**. Após alterar o código React, execute `npm run android:sync` para atualizar os arquivos dentro do projeto Android. [Configuração do ambiente Capacitor 8](https://capacitorjs.com/docs/v8/getting-started/environment-setup#android-requirements)

## Telas

| Tela | O que você pode fazer |
| --- | --- |
| **Meu dia** | Consultar as tarefas com prazo para hoje, marcar conclusões e acompanhar o progresso diário. |
| **Tarefas** | Criar, editar e excluir tarefas com categoria e data. Filtrar por pendentes ou concluídas. |
| **Progresso** | Consultar conclusões por dia e por categoria na semana. Usar as setas para consultar semanas anteriores com dados. |

O primeiro acesso inclui quatro tarefas de exemplo. As tarefas são armazenadas no dispositivo com `@capacitor/preferences`, usando a chave `ritmo.tasks.v1`. No navegador, o plugin usa o armazenamento local da origem. [Documentação do Capacitor Preferences](https://capacitorjs.com/docs/apis/preferences)

## Conceitos React no projeto

- **Componentes e JSX.** As telas em `src/pages/` reutilizam componentes como `PageLayout`, `TaskList` e `WeekChart`.
- **Props.** A lista recebe as tarefas e as funções de edição e conclusão. O gráfico recebe os totais por dia.
- **Estado e hooks.** `useState` controla as tarefas, o formulário, os filtros e a semana selecionada. As telas acessam o mesmo estado via `useContext`, e `useTaskStorage` centraliza a persistência.
- **Efeitos.** `useEffect` carrega os dados no início e salva alterações. `useToday` mantém a data atualizada.
- **Renderização reativa.** As listas, contadores e gráficos são calculados a partir do estado e mudam quando uma tarefa é alterada.

## Imagem do painel

A [foto do painel](public/painel.jpg) foi gerada com a ferramenta integrada imagegen a partir do prompt abaixo.

> Generate a wide landscape 3:2 editorial still-life photograph for a daily planner app dashboard banner. On the right half of a matte dark forest-green painted desk, a pale warm-ivory clothbound notebook lies open at a slight diagonal, with subtly ruled blank pages, a simple amber wood pencil, and a single natural olive branch entering from the upper right. Late-afternoon golden sunlight from the right gives beautiful tactile paper and soft leaf shadows. The left third should be completely empty, dark forest green, for UI overlay blending. Main objects clustered around x=72%, centered vertically, keep objects in middle 70% of height for banner cropping. Premium editorial lifestyle photography, restrained color palette, authentic film grain, gentle contrast, crisp yet quiet. No writing, logo, text, interface, hands or people.
