# 🚗 MOVIDA =) — Simulador de Reserva de Veículos (AC2 Flutter)

Aplicativo **Flutter** desenvolvido como AC2 da disciplina de Flutter (2º trimestre). O app simula o cálculo de uma reserva de veículo em uma locadora (inspirado na MOVIDA): o usuário escolhe o carro, os serviços extras e a quantidade de dias, e o app mostra o resumo da reserva com descontos e a categoria do cliente.

## ✨ Funcionalidades

- **Tipo de veículo** (`SegmentedButton`):
  - Econômico — R$ 120,00 / dia
  - SUV — R$ 180,00 / dia
  - Luxo — R$ 300,00 / dia
- **Seguro** (`Checkbox`) — acréscimo de R$ 40,00 / dia
- **GPS** (`Checkbox`) — acréscimo de R$ 15,00 / dia
- **Motorista adicional** (`Switch`) — acréscimo fixo de R$ 100,00
- **Quantidade de dias** (`Slider` de 1 a 30 dias)
- **Desconto fidelidade** pela quantidade de dias:
  - 5% a partir de 7 dias
  - 10% a partir de 15 dias
- **Categoria do cliente** pelo valor bruto:
  - Bronze — até R$ 1.000,00
  - Prata — de R$ 1.001,00 a R$ 3.000,00
  - Ouro — de R$ 3.001,00 a R$ 5.000,00
  - Platinum — acima de R$ 5.000,00
- **Resumo da reserva** em um `AlertDialog` com opções *Cancelar* e *Confirmar Reserva*; ao confirmar, exibe um `SnackBar` de sucesso.

### Regras de cálculo

```text
valor bruto    = dias × (valor da diária + extras diários) + motorista adicional
valor do desconto = valor bruto × percentual de fidelidade
valor final    = valor bruto − valor do desconto
```

## 🛠️ Tecnologias

- [Flutter](https://flutter.dev/) / [Dart](https://dart.dev/) (SDK `^3.8.1`)
- Widgets do Material Design: `SegmentedButton`, `Checkbox`, `Switch`, `Slider`, `AlertDialog`, `SnackBar`
- Lints: `flutter_lints`

## 📁 Estrutura

```text
lib/
├── main.dart               # Tela principal e regras de negócio da reserva
└── widgets/
    ├── button.dart         # Botão estilizado (myButton)
    ├── checkbox.dart       # Checkbox customizado (myCheckbox)
    ├── segmented.dart      # Seletor de categoria de veículo (segmentedButton)
    ├── slider.dart         # Slider de dias (mySlider)
    └── switch.dart         # Switch de motorista adicional (mySwitch)
android/ ios/ web/ windows/ linux/ macos/   # Projetos gerados pelo flutter create
pubspec.yaml                # Configuração do projeto e dependências
```

## ▶️ Como executar

Pré-requisitos: Flutter instalado e configurado (`flutter doctor`).

```bash
flutter pub get
flutter run
```

## 📝 Observações

- Projeto acadêmico originalmente criado com `flutter create` (pacote `flutter_application_ac2`).
- Artefatos de build e configurações locais de IDE (`build/`, `.dart_tool/`, `.idea/`) não são versionados.
- O uso do nome MOVIDA é apenas uma referência visual para fins de estudo, sem vínculo com a empresa.
- O código-fonte foi mantido como entregue na atividade.
