#!/bin/bash

fpc ./src/lista-de-listas/test.pas
./src/lista-de-listas/test

rm ./src/lista-de-listas/test ./src/lista-de-listas/test.o ./src/lista-de-listas/listadelistas.o ./src/lista-de-listas/listadelistas.ppu
