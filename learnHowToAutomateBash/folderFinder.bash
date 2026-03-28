#!/bin/bash
mkdir -p ./output
for folder in $(find -maxdepth 1 -type d -name "_A*"); do 
    for files in "${folder}"/*.cpp; do
        g++ -I./ -fPIC -c "${files}" -o "${files%.cpp}.o"
        done
    ar rcs "./output/${folder#./}.a" "${folder}"/*.o
    rm "${folder}"/*.o
done
g++ ./output/*.a -o ./output/nice.exe
exit 0

#fun fact # strip from the beginng and % strip at the end