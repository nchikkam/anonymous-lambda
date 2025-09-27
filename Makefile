LEX = lex
YACC = yacc
CC = gcc

INPUT_DIR = ./input
OUTPUT_DIR = ./output
DIST_DIR = ./dist

LEX_FILE = $(INPUT_DIR)/lambda.l
YACC_FILE = $(INPUT_DIR)/lambda.y

LEX_C = $(OUTPUT_DIR)/lex.yy.c
YACC_C = $(OUTPUT_DIR)/y.tab.c
YACC_H = $(OUTPUT_DIR)/y.tab.h

BINARY = $(DIST_DIR)/lambda
INPUT = $(OUTPUT_DIR)/input.txt
OUTPUT = $(OUTPUT_DIR)/output.txt

all: $(BINARY)

$(OUTPUT_DIR):
	mkdir -p $(OUTPUT_DIR)

$(DIST_DIR):
	mkdir -p $(DIST_DIR)

$(YACC_C) $(YACC_H): $(YACC_FILE) | $(OUTPUT_DIR)
	$(YACC) -d $(YACC_FILE) -o $(YACC_C)
	mv y.tab.h $(YACC_H)

$(LEX_C): $(LEX_FILE) | $(OUTPUT_DIR)
	$(LEX) $(LEX_FILE)
	mv lex.yy.c $(LEX_C)

$(BINARY): $(LEX_C) $(YACC_C) | $(DIST_DIR)
	$(CC) -o $(BINARY) $(LEX_C) $(YACC_C) -ll

run: all
	@echo "🚀 Running interpreter..."
	@$(BINARY) < $(INPUT) > $(OUTPUT)
	@echo "✅ Output saved to $(OUTPUT)"

clean:
	rm -f $(OUTPUT_DIR)/*.c $(OUTPUT_DIR)/*.h $(DIST_DIR)/lambda $(OUTPUT)

.PHONY: all run clean