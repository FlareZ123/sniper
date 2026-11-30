# Complete cycle-rank-seven extension: exact all-order graphic-metric gap

Agent 11, 2026-11-30. **Complete candidate theorem:** for connected simple graphs of order N>=3 and cycle rank <=7, the exact maximum of T/H is 1 for N<=6 and

    R(N)=4/3 - 2/(N+(N mod 3)/2)  (N>=7).

Independent review and novelty assessment pending. This is a companion result, not a second original-problem count. The sharp witnesses and block reduction are those of [rank4](rank4-kernel-agent11.md). It extends the [rank-six theorem](rank6-kernel-agent11.md) to all lengths on every rank-seven kernel.

## Exhaustive kernel and pattern coverage

The complete ear-augmentation generator from the rank-six proof produces 17,133 rank-seven kernels from 237,950 augmentations. Their counts by kernel vertices k=2,...,12 are 1,6,47,233,914,2270,4015,4495,3396,1391,365. For each parallel class at most one path can be direct; permuting equal-endpoint paths makes that path the first. There are 254,693,266 raw direct patterns (before kernel automorphism quotient).

The earlier vectorized implementation covered these ranges, using rational primal/dual checks and residual pattern orbits:

| Range (half-open) | Kernels | Raw direct patterns | Failed inequalities |
|---|---:|---:|---:|
|[0,3161)|3161|3,101,330|0|
|[4284,5861)|1577|5,188,096|0|
|[8568,9661)|1093|8,346,624|0|
|[12852,13301)|449|8,017,920|0|
|Subtotal|6280|24,653,970|0|

The new batched engine covers the exact complement, without quotienting any direct patterns:

| Range (half-open) | Kernels | Raw direct patterns | Failed inequalities |
|---|---:|---:|---:|
|[3161,4284)|1123|2,068,736|0|
|[5861,8568)|2707|14,842,368|0|
|[9661,12852)|3191|40,363,008|0|
|[13301,17133)|3832|172,765,184|0|
|Subtotal|10853|230,039,296|0|
|Combined total|17133|254,693,266|0|

Every range is complete, no untested kernel indices remain. New-range classification: 187,326,464 whole-kernel; 1,051,153 constant even-set (Hamiltonian); 2 all-direct; 36,251,278 shared upper with singleton-cut lower; 5,410,305 batched full dual; 94 newly reusable upper with singleton lower. These mutually exclusive counts sum to 230,039,296. There were 32,873 proposed residual-cut dual batches and 4,167 additional proposed upper distributions. All tests passed. A separate raw-pattern rank-six run with this engine covered all 3,542,034 direct patterns, also with zero failures (the earlier rank-six count was after orbit reduction).

## Reusable whole-kernel and batched certificates

Write k for kernel vertices, r for rank, D for the direct-edge set, d=|D|, n0=2m-d-(r-1), and N>=n0. The rank-four proof gives

    H>=N+h,  h=max(0,r-1-d+sum_S y_S b_S(D)),
    T<=U(N)=N+r-1+floor((N-n0)/3+C(D)),
    b_S(D)=max(0,2-# nondirect edges crossing S),
    C(D)=E[2(c(F)-1)]-sum_{e in D} p_e,

where F is a random even set, p_e its omission probability, p_e<=1/3 on nondirect edges. The nonnegative dual y is valid when its load at each edge is <=1 on direct and <=2 on nondirect edges.

If p_e<=1/3 for every edge, put C0=E[2(c(F)-1)]. Then for every D,

    U(N)=floor(4N/3 + 2(r-1-k)/3 + C0
                   +sum_{e in D}(1/3-p_e)).

The whole-kernel criterion
    2(r-1-k)/3 + C0 + sum_{parallel classes}(1/3-p_first)<=-2
proves every possible D simultaneously, using H>=N. It suffices since floor(4N/3-2)<=R(N)N for N>=7 and <=N for N<=6. A rational LP proposal minimizes C0-sum_first p_first subject to p_e<=1/3, and is accepted only after all probability and objective inequalities have been checked exactly.

For any other upper distribution, it remains valid on every D containing every edge with p_e>1/3. For any residual-cut dual whose loads are <=2, it remains valid on every D avoiding every edge with load>1. Thus one rational pair can prove many other patterns. The batch engine computes these eligibility bitmasks, all b_S(D) by integer popcount, and all affine residue inequalities simultaneously. It also retains the elementary singleton cut bound (dual weight 1/2 on all singleton cuts, or weight 1 on one). No new mathematical assumption replaces individual certificate validity.

For t=0,1,2, let n be the smallest feasible order >=7 congruent to t. With h=hn/hd, the checked integer expression is

    A(n)=3 hd U(n)(2n+t) - (4(2n+t)-12)(n hd+hn).

The conditions A(n)<=0 and A(n+3)<=A(n) prove the ratio bound on that entire residue, since A is affine there. All feasible orders <=6 are separately checked. If all paths are direct, only N=n0 is feasible and the exact even-set minimum is used. If a constant even-set certificate proves T<=N, the graph is Hamiltonian and H>=N suffices.

Float LP is used solely to propose witnesses. The implementation converts to bounded-denominator rational vectors, checks nonnegativity, normalization, every probability/cut-load inequality, and integer affine comparisons with bounds on denominators and products. An inability to reconstruct a rational witness causes an explicit failure, never an accepted pattern. The code enumerates the even sets by a cycle basis and checks their parity and count. Raw patterns are enumerated by all subsets of the first edge of each parallel class.

## Reproduction

From this directory, generate the same sorted kernel list:

    python kernel-ear-generator.py 7

Reproduce the new runs (NumPy >=2 and SciPy):

    python rank7-batch-certificate.py 7 3161 4284
    python rank7-batch-certificate.py 7 5861 8568
    python rank7-batch-certificate.py 7 9661 12852
    python rank7-batch-certificate.py 7 13301 17133

The older ranges can be reproduced with [rank7-vector-certificate.py](rank7-vector-certificate.py) or rerun with the [new batched engine](rank7-batch-certificate.py). The original generation and proof of kernel completeness are in the rank-six note; no reliance on a finite maximum N is made. For the new runs, each output JSON had an empty bad list and the four disjoint raw counts above. Total local wall time for the concurrent four sweeps was under three minutes after kernel generation.

This theorem does not prove the conjecture for unbounded cycle rank and does not give a new classification of all equality cases. The new reusable certificates may facilitate substantially higher ranks.
