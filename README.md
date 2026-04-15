# Running OpenClaw on the UCI ICS Openlab

## A note on technology choice
OpenClaw requires the Node JS runtime as well as a bunch of other little tools. Once you get OpenClaw running, further integrations and skills require installing more programs. While you could patch something together and manually install binaries for this process, it's more efficient to containerize this system and get it all running in there.

Openlab doesn't support Docker as it can be quite insecure since it operates at the root level. While rootless docker does exist, it requires some programs to be installed by the root, which aren't installed on these servers. As such, we cannot use docker. Instead, we use Singularity (now called Apptainer, but these servers have an old version installed).

## Acknowledgements
- David Culciar's [UCI ICS GPU](https://github.com/daciwolf/uci-ics-gpu) setup repository

## Step 1: Log into ICS Openlab Account  
1. Log in to your ICS Openlab account.
```bash
ssh UCINetID@openlab.ics.uci.edu
```
2. Verify the correct user by running:  
   ```bash
   whoami
   ```  
   This should return your UCI Net ID.  

## Step 2: Clone and setup the OpenClaw container with singularity 
1. Initialize the singularity module.
```bash
module load singularity
```
2. Pull the OpenClaw container
```bash
singularity pull docker://ghcr.io/openclaw/openclaw:latest
```
3. Setup OpenClaw through the Singularity shell
```bash
singularity shell openclaw_latest.sif
openclaw onboard
```

## Step 3: Run OpenClaw through SLURM
1. Initialize the SLURM module
```bash
module load slurm
```
 - Further info on SLURM is available here: [UCI SLURM Wiki](https://wiki.ics.uci.edu/doku.php/services:slurm#running_a_shell_on_a_slurm_only_cluster)  
2. Launch the OpenClaw gateway
```bash
sbatch slurm_openclaw.sh
```
3. To kill the OpenClaw gateway identify the slurm jobid running the process and kill that
```bash
squeue --me
scancel <JOBID>
```

## Accessing a shell that can interact with OpenClaw
We need to ask singularity to give us a shell within the OC gateway instance container. However, this command must run on whatever machine singularity is running our gateway on. We must first get that machine's ID, then we can ask SLURM to ask singularity to give us a shell on that machine.

1. We first identify what machine our gateway is running on (the NODELIST)
```bash
squeue --me
```
2. Ask SLURM to give us a shell
```bash
srun -p openlab.p -w <NODE> --pty singularity shell instance://oc-gateway
```

## Next steps
I currently haven't setup TailScale to be able to access the OpenClaw gateway remotely. Once I get that setup OpenClaw should be fully properly usable.

I'm working with David to get this OpenClaw instance to be able to interface with LLMs running on the OpenGPU servers. Once that's done, a fully self-contained agentic AI setup should be possible with our scripts.
