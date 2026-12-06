#!/bin/bash

#for d in *\ *; do mv "$d" "${d// /}"; done
for d in *\ *
do
	mv "$d" "${d// /}"
done
