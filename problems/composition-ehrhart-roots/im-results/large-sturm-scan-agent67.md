# Targeted high-degree exact Sturm search — 2026-12-07

The original conjecture is still open; this is a finite targeted search, not an exclusion of all compositions through the maximum tested degree. All 77 distinct chosen compositions passed: the residual degree equaled the number of roots in (0,1), and gcd with the derivative was constant. Maximum residual degree 151. The scanner [large-sturm-agent67.cpp](../sims/large-sturm-agent67.cpp) uses sign-normalized factorial-slack recurrence with packed integer coefficient extraction and exact primitive signed pseudo-remainder Sturm sequence. Compile with g++ -O3 -std=c++17 large-sturm-agent67.cpp -lgmpxx -lgmp -o large-sturm; pass the parts as separate positive integer arguments. No floating-point root decisions.

Reproduce the exact deterministic test family with Python:

```python
import random, subprocess
rng=random.Random(67)
cs=[]
for r in [5,7,9,13,17]:
 for reps in [4,6]:
  for off in [0,1,-1]:
   t=(1,1)+(r,r+off)*reps
   if sum(t)<=155:cs.append(t)
for r in [6,10,14,19]:
 for j in [1,3,5]:
  t=[r]*7;t[j]+=1;t[(j+2)%7]-=1
  cs.append((1,2)+tuple(t))
for i in range(40):
 a=rng.randint(1,5);b=rng.randint(1,4);t=[a,b]
 while sum(t)<80:
  t.append(rng.randint(9,24));t.extend([1]*rng.randint(0,5));t.append(rng.randint(1,3))
 cs.append(tuple(t))
cs=list(dict.fromkeys(cs))
assert len(cs)==77
for t in cs:subprocess.run(['./large-sturm',*map(str,t)],check=True)
```

Selected near-resonant alternating large blocks, sparse perturbations of equal blocks, and uneven large blocks separated by singleton runs. This deliberately extends beyond the earlier bounded-tail diagnostic and found no counterexample. No original solution count increment.
