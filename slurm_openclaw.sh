#!/bin/bash
#SBATCH -n 1                # Number of tasks to run (equal to 1 cpu/core per task)
#SBATCH -N 1                # Ensure that all cores are on one machine
#SBATCH -p openlab.p   # Partition to submit to
#SBATCH -o claw_output.out  # File to which STDOUT will be written, %j inserts jobid
#SBATCH -e claw_errors.err  # File to which STDERR will be written, %j inserts jobid

singularity instance start openclaw_latest.sif oc-gateway
singularity exec instance://oc-gateway openclaw gateway --allow-unconfigured
perl -e 'print "OC Shutdown.\n"'
