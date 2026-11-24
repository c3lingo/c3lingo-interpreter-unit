#!/bin/bash

typst compile --font-path=./fonts main.typ exports/c3lingo-nameplate-print.pdf
typst compile --font-path=./fonts main.typ exports/c3lingo-nameplate-regmark_print.pdf --input "regmarks=true"
