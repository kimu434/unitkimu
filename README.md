# unitkimu

![test](https://github.com/kimu434/unitkimu/actions/workflows/test.yml/badge.svg)

標準入力から読み込んだ数値を、指定した単位（角度・速度・温度）に変換して出力するコマンドです。

## インストール方法

```bash
$ git clone https://github.com/kimu434/unitkimu.git
$ cd unitkimu
$ chmod +x unitkimu
```

## 使い方

変換モードを指定して、標準入力から数値を渡します。

- `deg2rad` : 度（deg）からラジアン（rad）へ変換
- `rad2deg` : ラジアン（rad）から度（deg）へ変換
- `kmh2ms` : 時速（km/h）から秒速（m/s）へ変換
- `ms2kmh` : 秒速（m/s）から時速（km/h）へ変換
- `c2f` : 摂氏（℃）から華氏（℉）へ変換
- `f2c` : 華氏（℉）から摂氏（℃）へ変換

### オプション

- `-r 桁数`, `--round 桁数` : 小数点以下の桁数を指定（0以上の整数）
- `-h`, `--help` : ヘルプを表示

### 実行例

```bash
$ echo "0 90 180" | ./unitkimu deg2rad
0 1.570796 3.141593
$ echo 1 | ./unitkimu deg2rad -r 10
0.0174532925
$ echo 1000000 | ./unitkimu ms2kmh
3600000
```

## 必要なソフトウェア・テスト環境
- Python 3.10〜3.14
- Ubuntu 24.04 LTS

## ライセンス
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 Kazutoshi Murata
