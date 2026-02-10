# Build Pale Moon usando UXP local

Para compilar o Pale Moon contra uma árvore UXP local (por exemplo `../UXP`) em vez do submodule `platform/`:

## 1. Apontar `platform` para o teu UXP

Na raiz do Pale-Moon (ex.: `~/codigo2/Pale-Moon`):

```bash
# Se o submodule estiver inicializado, desliga-o
git submodule deinit -f platform 2>/dev/null || true

# Remove o diretório platform (vazio ou com o clone do submodule)
rm -rf platform

# Cria um symlink para o teu UXP local (ajusta o caminho se for diferente)
ln -s /home/pedro/codigo2/UXP platform
```

Confirma que `platform` aponta para o UXP:

```bash
ls -la platform
# Deve mostrar: platform -> /home/pedro/codigo2/UXP
```

## 2. Configurar o build

Cria ou edita `.mozconfig` na raiz do Pale-Moon. Exemplo mínimo para Linux:

```bash
# .mozconfig
mk_add_options MOZ_OBJDIR=./obj-@CONFIG_GUESS@
ac_add_options --enable-application=palemoon
ac_add_options --enable-default-toolkit=cairo-gtk3
# Opcional: testes (como no UXP)
# ac_add_options --enable-tests
```

Ver a documentação oficial para mais opções:
- [Build Pale Moon for Linux](https://developer.palemoon.org/build/linux/)

## 3. Configurar e compilar

```bash
cd /home/pedro/codigo2/Pale-Moon
./mach configure
./mach build
```

O binário deve ficar em algo como `obj-x86_64-pc-linux-gnu/dist/bin/palemoon`.

## Voltar a usar o submodule UXP

Para voltar a usar o UXP do repositório em vez do symlink:

```bash
rm platform
git submodule update --init platform
```

Depois é preciso fazer de novo `./mach configure` e `./mach build`.
