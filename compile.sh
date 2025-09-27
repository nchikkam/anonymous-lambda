#!/bin/bash

echo "🔧 Building Lambda Calculus Interpreter..."

# Paths
INPUT_DIR="./input"
OUTPUT_DIR="./output"
DIST_DIR="./dist"

LEX_FILE="$INPUT_DIR/lambda.l"
YACC_FILE="$INPUT_DIR/lambda.y"
INPUT_FILE="$OUTPUT_DIR/input.txt"
OUTPUT_FILE="$OUTPUT_DIR/output.txt"
EXECUTABLE="$DIST_DIR/lambda"

# Create necessary directories
mkdir -p "$OUTPUT_DIR"
mkdir -p "$DIST_DIR"

# Clean previous build artifacts
rm -f "$OUTPUT_DIR"/*.c "$OUTPUT_DIR"/*.h "$DIST_DIR/lambda" "$OUTPUT_FILE"

# Step 1: Run yacc
yacc -d "$YACC_FILE" -o "$OUTPUT_DIR/y.tab.c"
mv y.tab.h "$OUTPUT_DIR/y.tab.h"

# Step 2: Run lex
lex "$LEX_FILE"
mv lex.yy.c "$OUTPUT_DIR/lex.yy.c"

# Step 3: Compile and place binary in ./dist
gcc -o "$EXECUTABLE" "$OUTPUT_DIR/lex.yy.c" "$OUTPUT_DIR/y.tab.c" -ll

# Step 4: Run with input.txt (if present)
if [ -f "$INPUT_FILE" ]; then
    echo "🚀 Running interpreter with $INPUT_FILE"
    "$EXECUTABLE" < "$INPUT_FILE" > "$OUTPUT_FILE"
    echo "✅ Output written to $OUTPUT_FILE"
else
    echo "⚠️  No input file found at $INPUT_FILE"
fi