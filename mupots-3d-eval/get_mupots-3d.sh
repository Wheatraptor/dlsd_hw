#!/bin/bash
source_path="http://gvv.mpi-inf.mpg.de/projects/SingleShotMultiPerson"
if [ ! -f "./MultiPersonTestSet.zip" ]; then
 wget "$source_path/MultiPersonTestSet.zip"  
fi