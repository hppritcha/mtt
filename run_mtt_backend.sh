#!/usr/bin/bash -l
#PBS -l select=2:ncpus=32:mpiprocs=32:system=polaris
#PBS -l place=scatter
#PBS -l walltime=1:00:00
#PBS -o pbs.out
#PBS -e pbs.err
#PBS -q debug
#PBS -A CSC250STPR27

echo "Hello there"

#module load PrgEnv-gnu
#module use --append $HOME/spack/share/spack/modules/cray-sles15-zen3
#module load python-3.9.13-gcc-11.2.0-xn5ccoy
#module load libevent/2.1.12-gcc-11.2.0-ejszl5p

. $HOME/spack/share/spack/setup-env.sh
module load python/3.10.19-gcc-13.4.0-ay7io2c

python -m venv $HOME/mtt_env
source $HOME/mtt_env/bin/activate


cd $HOME/mtt

export FI_CXI_RX_MATCH_MODE=software
export FI_CXI_DEFAULT_CQ_SIZE=71680
export FI_CXI_REQ_BUF_SIZE=12582912
export FI_UNIVERSE_SIZE=4096

if [ $# -eq 0 ] ; then
  BRANCH=master
else
  BRANCH=$1
fi
if [[ "$BRANCH" = "master" || "$BRANCH" = "v5.0.x" || "$BRANCH" = "v6.0.x" ]]; then
  LAUNCHER=mpirun
else
  LAUNCHER=alps
fi
cd $HOME/mtt
export MTT_HOME=$PWD
echo "LAUNCHER = ",$LAUNCHER
echo "BRANCH = ",$BRANCH
pyclient/pymtt.py --verbose run_ibm_tests_$LAUNCHER\_$BRANCH.ini

