#!/bin/bash -e

if [ -z $1 ]; then
    echo "usage: $0 <build number>"
    exit 1
fi

BUILD_NUMBER=$1

cd $(dirname $0)

if ! git diff HEAD --quiet; then
    echo "must be run with a clean prebuilts/build-tools project"
    exit 1
fi

tmpdir=$(mktemp -d)

/google/data/ro/projects/android/fetch_artifact --bid ${BUILD_NUMBER} --target linux build-prebuilts.zip ${tmpdir}/linux.zip
/google/data/ro/projects/android/fetch_artifact --bid ${BUILD_NUMBER} --target linux build-common-prebuilts.zip ${tmpdir}/common.zip
/google/data/ro/projects/android/fetch_artifact --bid ${BUILD_NUMBER} --target linux manifest_${BUILD_NUMBER}.xml ${tmpdir}/manifest.xml
/google/data/ro/projects/android/fetch_artifact --bid ${BUILD_NUMBER} --target darwin_mac build-prebuilts.zip ${tmpdir}/darwin.zip

rm -rf linux-x86
mkdir linux-x86
unzip -q -d linux-x86 ${tmpdir}/linux.zip

rm -rf common
mkdir common
unzip -q -d common ${tmpdir}/common.zip

rm -rf darwin-x86
mkdir darwin-x86
unzip -q -d darwin-x86 ${tmpdir}/darwin.zip

cp -f ${tmpdir}/manifest.xml manifest.xml

rm -rf ${tmpdir}

git add manifest.xml linux-x86 darwin-x86 common
git commit -m "Update build-tools to ab/${BUILD_NUMBER}

https://ci.android.com/builds/branches/aosp-build-tools/grid?head=${BUILD_NUMBER}&tail=${BUILD_NUMBER}

Test: treehugger"
