#!/bin/bash

#touch ./tmp/$1
#touch ./tmp/$2
#kicad-cli jobset run --file release-script-R01.kicad_jobset

mkdir -p manufacturing/$2/source
cp $1.* manufacturing/$2/source
cp *.kicad_sch manufacturing/$2/source

cd ./manufacturing/$2/step
zip $1-$2.zip $1-$2.step
cd ../../..

cd ./manufacturing/$2/ems/odb
zip -r $1-odb-$2.zip *
cd ../../../..

cd ./manufacturing/$2/ems/gerber
zip -r $1-gerber-$2.zip *
cd ../../../..

cd ./manufacturing/$2/ems
zip -r ../$1-ems-$2.zip *
cd ../../..

#cp /home/rth/projects/lib/kicad/release_script/create_openpnp_posfile.py ./manufacturing/$2/openpnp
#cd ./manufacturing/$2/openpnp
#python3 ./create_openpnp_posfile.py $1
