
run:
    RUST_LOG=error,bevy_age_of_war=debug cargo run

bundle:
    cargo build --release
    zip -r release.zip assets target/release/bevy_age_of_war

wasm:
    cargo build --profile wasm-release --target wasm32-unknown-unknown
    wasm-bindgen --no-typescript --target web \
        --out-dir ./out/ \
        --out-name "ageofwar" \
        ./target/wasm32-unknown-unknown/wasm-release/bevy_age_of_war.wasm
    wasm-opt -Oz \
        --enable-bulk-memory \
        --enable-nontrapping-float-to-int \
        --enable-sign-ext \
        --enable-mutable-globals \
        --enable-reference-types \
        --enable-multivalue \
        -o ./out/ageofwar_bg.wasm ./out/ageofwar_bg.wasm

bundle-wasm:
    rm -f ageofwar.zip
    zip -j ageofwar.zip out/ageofwar.js out/ageofwar_bg.wasm out/index.html
    zip -r ageofwar.zip assets
