# n19 finite continuation: exact classical mass and m=26

Author-level exact finite count theorem: the adjacent 10→11 comparison on n=19 is strict for m=26, extending the contiguous established range to m=12..26 (A34 through 23; A46 24–25). Equality through m=11. This is not an all-length street or original conjecture closure.

The exact mass functional is proved in [n19-exact-mass-agent46.md](n19-exact-mass-agent46.md); the arbitrary-capacity two-arrival robust transfer and signed normalization are in [n19-saturated-two-arrival-agent46.md](n19-saturated-two-arrival-agent46.md). Write P_h for the product of successive integer divisors, CAP=252608512. A signed directed even anchor at h for meter t bounds the count at m=t+2h; odd at t+2h+1. Multiply the recorded anchor by P_h/CAP and reverse sign for an upper bound. In particular no rate bound is needed when using the anchor at its own length.

For the lower wide L12/K4/O2/B8/QLOW2 board, the h8 even integer numerator is 702287527619912575541; successive divisors are 361,360,356,350,343,333,324,313. For the upper wide L11/K4/O2/B8/QLOW2 board, the h7 **exact** odd prefix integer is -218510274735991037317120; divisors 361,361,355,350,343,333,318. Thus the exact lower/upper ratio at m=26 is
```python
from fractions import Fraction
from math import prod
l=702287527619912575541*prod([361,360,356,350,343,333,324,313])
u=218510274735991037317120*prod([361,361,355,350,343,333,318])
assert Fraction(l,u)==Fraction(13168865785674849922142631,12847721309867723022255040)>1
```
The common CAP cancels. No extrapolation.

## Upper exact-mass trace (all completed rows through h7)
```
n=19 t=11 L=11 K=4 old=2 B=8 QLOW=2 sign=-1 cap=252608512 full=1013118054 frozen=87991443 count=2
h 0 div 0 min -252608512 max -252608512 even 0 odd 0 rate 91191672832/252608512 approx 361.000000000000
h 1 div 361 min -251920384 max -50388992 even 0 odd 0 rate 0/1 approx 0.000000000000
h 2 div 361 min -248152064 max -17063936 even 0 odd 0 rate 0/1 approx 0.000000000000
h 3 div 355 min -244678656 max -9269248 even 0 odd 0 rate 0/1 approx 0.000000000000
h 4 div 350 min -239697920 max -5441536 even 0 odd 0 rate 0/1 approx 0.000000000000
h 5 div 343 min -232783872 max -4315136 even 0 odd 0 rate 0/1 approx 0.000000000000
h 6 div 333 min -222134272 max -4432896 even 0 odd 0 rate 0/1 approx 0.000000000000
h 7 div 318 min -218955776 max -4973568 even -12404085128186139338752 odd -218510274735991037317120 rate 79043035136/4973568 approx 15892.621782993618
```
The intentionally loose rate uses n²*maxabs/minabs, a valid global upper bound; it avoids an expensive rate scan and is irrelevant to the direct m26 anchor. Every exact prefix dot asserts its summed unsigned mass equals the classical parking count. Lower h8 row from prior complete 36-step native trace in the first manuscript: min=8785920 max=216432640, even=702287527619912575541, odd=12428382649263055845423, rate=14707146752/50503680. The independent census/rational gate accepted these logs and found first uncovered length 27 at this checkpoint.

## Reproduction and RAM
[Generator](https://github.com/FlareZ123/sniper/blob/bc3d733569db6f612e14a5c12d58450de6fe809d/problems/metered-permutation-invariance/sims/make_disk_finite_agent46.py), blob 3ee6371e2b5f8cf9d535fd5d1e5f3b57cc3bbd14, derives exact mass finite mode and optional file-backed score vectors from the packed base. Use the ci/agent46 revision bc3d7335, then:
```sh
cd problems/metered-permutation-invariance/sims
python make_disk_finite_agent46.py . /tmp/a46finite
cd /tmp/a46finite
g++ -O3 -march=native -std=c++17 -fopenmp parking_exact_mass_finite_agent46.cpp -o finite
OMP_NUM_THREADS=3 ./finite 19 11 11 4 2 -1 9 8 2
```
The native upper finite run used no disk flag; lower exact-mass experiment used optional disk backing to remain under the local 4 GiB cgroup while upper ran. File-backed storage uses fresh unlinked files, mmap shared pages, and the same exact integer transfer. With all allocations forced to mmap, local signed n8,t4,L5 mass oracle passed four vectors per sign, matching literal count and both prefix dots. [Push-only storage oracle CI](https://github.com/FlareZ123/sniper/actions/runs/49481085260) exact head bc3d7335, queued at checkpoint. Larger exact-mass run [49478675292](https://github.com/FlareZ123/sniper/actions/runs/49478675292) also pending. Local packed wide upper stopped voluntarily after complete h23 (best scanned h21 squared rate 35467091968/111575040); no rate separation against lower h36, so compute shifted to direct finite anchors. No CI cancellation.
