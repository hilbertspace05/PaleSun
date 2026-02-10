#!/bin/bash
# Build Pale Moon com log visível em build.log
# Uso: ./run-build-with-log.sh
# Para acompanhar noutro terminal: tail -f build.log

cd /home/pedrob/codigo/Pale-Moon
export CONDA_PREFIX=/home/pedrob/miniconda3/envs/pm-py2
export LD_LIBRARY_PATH=$CONDA_PREFIX/lib:${LD_LIBRARY_PATH:-}

echo "=== Build started at $(date) ===" | tee build.log
conda run --no-capture-output -n pm-py2 ./mach build -j4 2>&1 | tee -a build.log
EXIT=$?
echo "=== Build finished at $(date) with exit code $EXIT ===" | tee -a build.log
exit $EXIT
