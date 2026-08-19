.PHONY: build clean

build:
	mkdir -p docs
	cd latex && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
	cp latex/main.pdf docs/main.pdf

clean:
	cd latex && latexmk -C main.tex
