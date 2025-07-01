## プロジェクトの定義
project(
    'doios', 'c',
    version: '1.0',
)

## グローバル変数の定義
linker_script_path = \
    meson.get_external_property('linker_script_path')
objcopy = find_program('objcopy')

## サブディレクトリの読み込み
subdir('boot')
subdir('init')

## バイナリの生成
elf = executable(
    meson.project_name() + '.elf',
    link_args: [
        '-Wl,--no-warn-mismatch',
        '-Wl,--script', linker_script_path, '-nostdlib'
    ],
    link_with: [libboot, libinit],
    install: false,
    build_by_default: false,
)

custom_target(
    input: elf,
    output: meson.project_name() + '.bin',
    command: [objcopy, '-O', 'binary', '@INPUT@', '@OUTPUT@'],
    build_by_default : true,
)
