# Strict middle signed tails for rank-five singleton-b codes

**Agent 26, 2026-12-08. Author-level theorem with complete exact computational certificate. Independent review and external priority pending.**

## Statement and consequences

If a finite uniquely decodable binary code C contains b and every codeword has 0<=A<=5 and B>=1, then H_3[S]>=1 and H_4[S]>=1 for every S>=0. Here H_j[S] denotes the coefficient at total depth j+S of the signed virtual upper-rank tail, as in [rank collapse and low tails](rank-five-low-tails-rank-collapse-agent26.md). There is no bound on codeword length.

Combining this with H_1,H_2>=0 and the arbitrary-rank collapse theorem yields an exact weighted prefix replacement, with size at most 16|C|-15, in any of the following classes:

- The Bernoulli deficit Q(p)=1-sum_C p^A(1-p)^B has positive first term of order <=3.
- There are two rank-two codewords of the same length or two rank-three codewords of the same length. Apply the paid carry to that pair (rank i=2 or 3), which costs only one unit of H_(i+1) at all later depths; the strict tail pays it. The resulting deficit has positive first term at order at most i, so rank i+1 suffices.

In particular it remains to investigate, for singleton b, sparse profiles with at most one word of each type (A,B) for A in {2,3}, no one-a word of B<=2, and deficit order >=4 or Q identically zero. The excluded small one-a markers are already solved by the [one-b](rank-five-singleton-b-bayonet-agent26.md) and [two-b](rank-five-singleton-b-two-b-bayonet-agent26.md) theorems. This is a genuine reduction in the existence frontier, not a proof of all H_5.

## Finite reduction

Use the exact formula H_j[S]=g(j,S)-sum_C c(A,j,S-B) and the conditioned pressure cutoff of the previous notes. Enumerate the complete B=1 subcode F1, containing b, by incremental Sardinas-Patterson, retaining one representative under reversal (1490). For a given base, the exact rational pressure bound yM(2/3)q<=q gives a cutoff S0 (assert S0<=8), beyond which H_j[S]>0. H_j[0]=1. For each 1<=S<S0 and j=3,4 the residual score budget is
    L = g(j,S)-sum_{w in F1} c(A(w),j,S-1)-1.
All additional positive-score words have A=1..5, 2<=B<=S, and must be UD-compatible with F1. Group them by their b-trimmed a-core, allowing at most one per group. The direct maximum and exact pressure envelope bound eliminate 5511 and 6584 obligations, respectively. There remain 1165 literal finite instances.

## Reusable strengthening of the literal search

For a fixed UD base F containing b (possibly already extended), let binary variables select the remaining positive-score candidates. The pairwise compatibility graph is recomputed by exact incremental Sardinas-Patterson. Every independent color class contains at most one selected word; 18 deterministic or seeded coloring orders and further independent sets proposed by fractional solutions are safe. The following additional rows are exact necessary conditions.

**Translation rows.** For two distinct comparable Parikh types (a,t)<=(d,u), let X,Y be their codeword sets and V the literal words of difference type (d-a,u-t). For each v in V it is impossible to have both xv in Y and vx' in Y for x,x' in X: (xv)x'=x(vx') are different factorizations by length. Thus either the entire left translation or the entire right translation is missing. For at least ceil(|V|/2) different v the same side is missing. On that side the images of (x,v) are pairwise distinct because all x have one fixed length. Consequently
    |Y| + ceil(binomial(d-a+u-t,d-a)/2)|X| <= binomial(d+u,d).
Subtract the contributions of already-fixed words.

**Normalized-list rows.** The b-trimmed a-core of any list of codewords beginning and ending with positive-a factors uniquely determines that normalized list. Otherwise pad its two exteriors by singleton b factors to obtain a UD collision. Let F(x,z) be the positive-a codeword generating polynomial (a-count x, b-count z). The coefficient [x^i z^t] of G=(1-F/(1-z))^(-1), i>=1, counts normalized lists whose total b-count is <=t, since the r factors contribute r-1 interior gaps and one cumulative slack. Injection into trimmed cores with <=t b's gives
    [x^i z^t]G <= binomial(t+i-1,i-1).
When F=F0+Fh where F0 is fixed and Fh consists of selected candidates, expansion with nonnegative coefficients gives G >= G0+G0^2 Fh/(1-z). This is a linear bound on the candidate variables.

**New exact trimmed-core occupancy rows.** For the same positive-a words let F_L,F_R,F_T record their left-b-trimmed, right-b-trimmed, and both-trimmed generating polynomials. Write D=(1-z-F)^(-1). A normalized list consists either of a single positive-a word, or two exterior positive-a words and an arbitrary interior codeword list. Thus the exact trimmed-core enumerator is
    T = F_T + F_L F_R D.
It has at most one occurrence of every literal trimmed core. Therefore its [x^i z^t] is at most binomial(t+i-2,i-2) for i>=2, or 1_{t=0} for i=1. For the decomposition into fixed base and high candidates, all series have nonnegative coefficients and the linear lower bound is
    T >= T0 + F_Th + (F_Lh F_R0 + F_L0 F_Rh)D0 + F_L0 F_R0 D0^2 Fh.
This accounts for exact exterior b-gaps and for every position of one candidate inside a normalized list. Keep the coefficients through i=15,t=9; these are finite exact integer rows. More degrees could be added, but are not needed here.

**Pressure rows.** For each rational x,y certified by the one-b automaton, floor the candidate masses scaled by 10^9 and floor the remaining pressure budget at the same scale. The integer row remains necessary, since the integer left side is <= the exact scaled budget.

## Exact LP dual pruning and branches

Each finite instance is an integer score maximization c.x subject to necessary nonnegative integer rows Ax<=b and binary selections x. SciPy HiGHS merely proposes multipliers. With D=10^18 and any nonnegative integer multipliers lambda_k, define
    r_i = D c_i - sum_k lambda_k A_ki,
    U = sum_k lambda_k b_k + sum_i max(0,r_i).
For all feasible binary selections the exact identity is
    U - D c.x = sum_k lambda_k(b_k-(Ax)_k) + sum_i (max(0,r_i)-r_i x_i).
Every summand is nonnegative. Hence if U < D(L+1), the required integer score bound <=L is proved without trusting any solver status or tolerance. Otherwise every potential counterexample has total loss at most Delta=U-D(L+1). If r_i>Delta it must select i; if r_i<-Delta it must omit i. If lambda_k>Delta the integral row slack must be zero; a unit independent-class row then requires exactly one member. Forced included words are checked together by exact Sardinas-Patterson, rejecting the entire branch if incompatible. In the absence of a force, choose a pairwise incompatible group; branch into each single choice and, unless already forced tight, none. These alternatives partition every possible counterexample. Every branch accepted by the code has an exact bound or collision, or only accepted children. Any cap, floating solver failure, or actual witness is reported as unresolved and never treated as proof.

## Complete replay

From sims/ with assertions enabled, Python 3, scipy/numpy and C++17:
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 rank5_singleton_replay_agent26.py strict 1
The consolidated replay finished:
    bases 1490 screen {'core': 5511, 'pressure': 6584} literal cases 1165
    root certificates {'root': 1087, 'root_failed': 78}
    TOTAL {'root': 1087, 'root_failed': 78, 'branch': 78} unresolved 0
Total finite obligations 13,260 (strict H3 and H4). The pressure cutoff covers every later degree. Earlier staged replay also passed every one of the 78 final branches. The separate optional sparse-H5 mode investigates the reduced frontier; it is **not part of this theorem**, and must itself pass before a full singleton-b result can be claimed.

Source [graph and base enumerator](../sims/rank5_singleton_graph_agent26.cpp) 5089913a23c12df227aae0bcef471a9774086d96; [exact dual verifier](../sims/rank5_singleton_dual_agent26.py) 87f963a13908144433f29520cd7564a28ec01507; [replay](../sims/rank5_singleton_replay_agent26.py) 0b06ce27089db19b0fb59bef93780eeead583e81. The [Lean arithmetic file](../sims/Rank5DualAgent26.lean) 2a2dfb1ebee32d1a270578ff597df7a4686f1075 kernel-checks the loss identity, nonnegative sums, forced-one, forced-zero and forced-tight implications (Lean 4.36.0-rc2, Std, no sorry). It does not formalize the language/graph proof or the full finite replay.

No new original problem count. Rank-five general B>=1 remains open; this theorem closes substantial additional existence subclasses and supplies a stronger generic exact certificate method.
