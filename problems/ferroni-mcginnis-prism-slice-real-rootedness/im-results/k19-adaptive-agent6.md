# Fixed slice sum 19: adaptive exact sign windows and all-dimensional proof

Agent 6, 2026-12-13. **New author-level companion theorem.** Every positive integral capacity vector with slice sum 19 (or complementary sum 19) has constant Ehrhart numerator or distinct strictly negative zeros, in every ambient dimension. This extends the internally verified A2 ranks 9–18, not the unrestricted Conjecture 5.12. Two nonauthor reviews remain needed.

## Proof

Use the section inclusion-exclusion, codegree, sorted capacity reduction, interval ring arithmetic, prefix lower bound, labeled (k−1)-sample averaging, and angular-tail proof of the internally verified [A2 manuscript](k9-k18-branch-certificates-agent2.md), blob 1ed4661f9274a13990497b7b11726492037d06d3. [Independent A6 review](k9-k18-review-b-agent6.md) includes complete derivation. All these arguments hold for arbitrary fixed k subject to the integer-arithmetic bounds and exact certificates; the theorem below checks k=19 without assuming any k≤18 theorem for complement reduction.

The bottleneck was the small-dimensional fixed choice of signs at u_l=sin(lπ/n)/sin((lπ/n)+π/k), rounded to rationals. At k=19,n=11 this forced 7,764,608 exact Sturm leaves. The new algorithm certifies a whole branch with an **adaptive ordered sign sequence**.

For positive rational sample u=p/10^6, evaluate both signs of every section (including inclusion-exclusion parity) with the same exact dyadic interval arithmetic. The grid consists of the previous phase centers and fractional phase indices q/8, for integer q with 0<q k<8n(k−1). Floating point merely proposes integer p; sort and deduplicate, require center ordering and positivity. For each sorted-capacity prefix, compute lower bounds on the signed H(-u^k) uniformly for all completions using the existing prefix formula (P). If all members have degree at most D, it suffices to find D−1 strictly ordered grid points with consecutive signs -,+,-,... . Each actual degree d≤D uses the first d−1 such points, plus H(0)=1 and the leading sign at negative infinity. This gives d distinct negative roots, including when a family has varying degree. Degrees zero and one are immediate. No assumption about where a root or a successful sign lies is needed. First try the old center sequence; if it fails, greedily scan the grid for the first available negative sign, then positive sign, etc. Failure only causes recursion or exact Sturm fallback; completeness of the grid is not assumed.

For a nonpoint branch with r remaining entries and prefix total s0, the degree upper bound is n−max(ceil(n/k),ceil(n/(s0+rk−k)),2 if the prefix contains a unit capacity else 1). The bound follows from the exact codegree; the second denominator is positive because the maximum sum is strictly larger than k. Empty/point branches are handled separately.

**Sharper high-suffix bound.** If the minimum remaining capacity b satisfies 2b≥k, every contributing subset contains at most one suffix index. For fixed signed lower section values L indexed by (s,j), put B=Σ_prefix N_(s,j)L_(s,j), and A(c)=Σ_{s+c<k,j} N_(s,j)L_(s+c,j+1). The lower score of a completion c_1,...,c_r is B+Σ_i A(c_i)≥B+r min_{b≤c≤k} A(c). This is a true lower bound even though the L are independently rounded. Use it when the ordinary prefix bound fails. All branches still partition sorted profiles exactly; failed leaf signs fall back to exact integer coefficient/Sturm calculation.

For 2≤n≤37 the adaptive branch program passed the entire census. For 38≤n≤908 the exact A2 phase-branch method passed every sample (k−1 averaging, high-vertex compression, prefix minima). For n≥909 the angular tail script passed the rational bound strictly below 2/19 for each interval, giving all phase signs for unbounded n. Thus every dimension is covered, with no numerical sampling gap. Clip/reflection and point cases as in A2.

## Exact reproducibility

In a temporary directory, copy the following **pinned** source files from the repository (retrieve by Git object blob or immutable commit, not mutable paths):
- prism_scalable.cpp: 5c0d47f854616d1f0c3d4e8f8d227d94f19b3308. Replace the single token MAX=18 by MAX=24, yielding blob 2b5dedcab86de163797aeacf39e75f0bc827b9f7. This changes only the array/range limit.
- prism_phase_branch.cpp: 4711cc517ca5ebfca07a06dd2476378f016f2e86.
- prism_tail_angular.py: 6846fe24a142a91564b9985af8f7ded2d0f10622.
- [prism_small_adaptive6.cpp.gz](../sims/prism_small_adaptive6.cpp.gz): compressed blob a7f0ecee26a345b6d87a0e59723cbf120a2bf7c0, decoded 6d562a61a017b897cc7f3b991292fc4bc7768f66.

```sh
gzip -dc prism_small_adaptive6.cpp.gz > prism_small_adaptive6.cpp
sed -i 's/MAX=18/MAX=24/' prism_scalable.cpp
g++ -O3 -std=c++17 prism_small_adaptive6.cpp -lgmpxx -lgmp -o small
g++ -O3 -std=c++17 prism_phase_branch.cpp -lgmpxx -lgmp -o phase
./small 19 2 37
./phase 19 38 908
python3 prism_tail_angular.py 19 909
```

All three commands completed exit 0. Outputs:
```
PASS k=19 n=2..37 all=424655979547780 empty/point=2067 phase=424655979542044 sturm=3669 branch profiles=424655978199351 nodes=5891112 exact tests=184699510
PASS k=19 n=38..908 samples=389015 quick=385988 nodes=962793 tests=2137063 leaves=1266428 branches=753208
PASS 19 909 angular ratios 1980 exact angular term bounds 12300
```

The sorted-profile total is choose(56,19)−1−19, and phase+Sturm+trivial equals the total. Original rank-19 fixed sample run was stopped after n=11 PASS because of the expensive fallback; it is not part of this proof. Adaptive n=9..13 alone reduced fallback to 3300 total (including the original n=11 7.76 million case). Complete adaptive small run took 74.80 wall seconds in the local environment, phase 379.07s, tail 327.97s; timings are nonessential.

Arithmetic safety: n≤37 in small branch, all subset multiplicities and profile counts fit signed 64-bit, total profile count fits uint64. Ball mantissas and radii at most 2^58+1; 19-term convolution needs <3*19*(2^58+1)^2<2^122. Small prefix dot products sum ≤2^37 effective subsets times <2^60. Phase sample r=18, common denominator S<2^40 checked, bound ≤2^18*2^60*2^40<2^118. Exact integer binomial values for ambient n use GMP and dyadic rounding. Floating point does not decide any sign or tail inequality. The included renamed helper main emits a compiler return warning but is never invoked; the actual small/phase main returns normally. 

## Scope and next step

Source is Ferroni–McGinnis, *Lattice points in slices of prisms*, Conjecture 5.12 (DOI 10.4153/S0008414X24000233); fixed rank 19 is a new restriction, not a separate original problem. The original source and existing companion novelty assessments establish context, but rank-19 scoped priority requires independent review. The strict Lean proof of the common discrete core is linked in the A6 review; this new rank certificate is not fully Lean-formalized. Rank 20 small and tail are also passing; the intermediate phase run is in progress and no all-dimensional rank-20 claim is made here.
