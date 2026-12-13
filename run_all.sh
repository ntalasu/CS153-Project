#!/bin/bash
# Builds the compiler, then compiles, assembles and runs every program in examples/.
# For each sample, sample-output/ gets the generated Jasmin file (<Name>.j)
# and a transcript of the compiler and program output (<Name>-output.txt).
# Run from the project root:  ./run_all.sh
cd "$(dirname "$0")"
ROOT="$(pwd)"
CP="$ROOT/build:$ROOT/lib/antlr-4.13.2-complete.jar"

mkdir -p build sample-output
javac -cp lib/antlr-4.13.2-complete.jar -d build $(find src -name '*.java') || exit 1

TMP="$(mktemp -d)"
for SRC in examples/*.br; do
    BASE="$(basename "$SRC" .br)"
    NAME="$(grep -m1 'quandale' "$SRC" | sed -E 's/.*dingle[[:space:]]+([A-Za-z_][A-Za-z0-9_]*).*/\1/')"
    OUT="sample-output/$BASE-output.txt"
    echo "== $BASE"
    {
        echo "\$ java -cp build:lib/antlr-4.13.2-complete.jar Brainrot -compile $SRC"
        (cd "$TMP" && java -cp "$CP" Brainrot -compile "$ROOT/$SRC")
        if [ -f "$TMP/$NAME.j" ]; then
            echo
            echo "\$ java -jar lib/jasmin.jar $NAME.j"
            (cd "$TMP" && java -jar "$ROOT/lib/jasmin.jar" "$NAME.j")
            echo
            echo "\$ java $NAME"
            (cd "$TMP" && java -cp . "$NAME")
            echo "(exit code $?)"
            cp "$TMP/$NAME.j" "sample-output/$NAME.j"
        fi
    } > "$OUT" 2>&1
    rm -f "$TMP"/*
done
rmdir "$TMP"
echo "Done: see sample-output/"
