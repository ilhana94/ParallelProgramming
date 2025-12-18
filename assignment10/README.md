student@itcenter-lab128:~/Desktop/assignment10$ sudo slurmd -C
NodeName=itcenter-lab128 CPUs=4 Boards=1 SocketsPerBoard=1 CoresPerSocket=2 ThreadsPerCore=2 RealMemory=7826
UpTime=0-00:28:07

student@itcenter-lab128:~/Desktop/assignment10$ hostname
itcenter-lab128

System Information
Hostname: itcenter-lab128

Total Logical CPUs (Threads): 4 (nproc --all)

Hardware Configuration (from sudo slurmd -C): CPUs=4 Boards=1 SocketsPerBoard=1 CoresPerSocket=2 ThreadsPerCore=2 RealMemory=7826

Slurm Status: Active and correctly configured

-Test Results Comparison Table
Test Scenario	Command Used	# of Processes	Avg. CPU% per Process	Total CPU%	Load Avg	System Responsiveness	Key Observation
compute.sh (with Slurm)	sbatch compute.sh (x3)	4 bc processes per job	~6.9% (per slurm_scriptd)	~27.6%	6.42	- Good	Only 1 job runs; others queue (PD). Slurm prevents over-subscription.
overload.sh (with Slurm)	sbatch overload.sh	4 stress processes	~99.7%	~400% (maxed out)	6.31	-Good	Resources are exclusively allocated. Maximum efficiency achieved.
overload.sh (NO Slurm)	stress --cpu 4 in 2 terminals	4 stress processes visible*	~82-99%	~368%	3.54	⚠️ Slower	Performance loss (~8%). OS scheduling overhead due to implicit over-subscription (8 threads competing for 4 cores).
salloc (1 thread) + stress(2)	salloc -N1 -n1 then stress --cpu 2	2 stress processes	~50% each	~100%	~1.5	-Good	Slurm does not strictly enforce the 1-thread limit at the OS level for the allocated session, but overall system load is managed.
salloc (1 thread) + stress(4)	salloc -N1 -n1 then stress --cpu 4	4 stress processes	~25% each	~100%	~1.5	- Good	Confirms Slurm's advisory role in salloc. The job gets priority on 1 core, but can spawn more threads which then compete with each other and other system processes.
**Note: When running stress twice without Slurm, a total of 8 processes are created, but top showed competition, resulting in lower efficiency for each.*

 Analysis and Answers to Assignment Questions
1. What happens when running overload.sh without a batch scheduler?
When you run the equivalent stress --cpu 4 command in two different terminals without Slurm, both processes start immediately. This creates 8 compute-intensive threads competing for only 4 physical/logical CPUs. The operating system's scheduler is forced to constantly switch between them (context switching), leading to:

Performance Loss: Each thread gets less CPU time, reducing individual efficiency (seen as ~82-99% CPU vs. ~99.7% with Slurm).

System Slowdown: The overall system (GUI, terminals) becomes less responsive because the scheduler is overwhelmed.

Unpredictable Behavior: There is no coordination; the first user's job can be severely impacted by a second user.

2. Is the behavior the same with/without Slurm?
No, the behavior and result are fundamentally different.

Aspect	With Slurm (sbatch)	Without Slurm (Direct stress)
Resource Control	Enforced. Second job waits (PD state).	None. Both jobs run instantly, causing conflict.
Efficiency	Maximized. Jobs get dedicated resources.	Reduced. Over-subscription leads to scheduling overhead.
Fairness	Guaranteed. First-in, first-served queue.	Chaotic. "Loudest" process wins.
System Stability	Protected. Total load is managed.	Compromised. Can lead to system freeze.
Result: Without a scheduler, you get chaos and degraded performance. With Slurm, you get order, fairness, and optimal efficiency.

3. Results of the salloc tests
The salloc command provides an interactive allocation.

When allocating 1 task (-n 1) and running stress --cpu 2 or --cpu 4, Slurm does not hard-limit the process at the OS level to a single CPU.

The stress process is free to create more threads. However, these threads now compete among themselves within the allocated session on the node.

The key difference from the no-scheduler scenario is that other Slurm jobs are protected. The salloc session has priority on its allocated resource (1 CPU), preventing other sbatch jobs from starting on the node, thus maintaining overall cluster order.


![image](slika1.png)
![image](slika2.png)
![image](slika3.png)
![image](slika4.png)
![image](slika5.png)
![image](slika6.png)