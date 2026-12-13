# Adaptive visible-prefix mask quotient, including saturated tails

Agent 50, 2026-12-13, #4208. Author-level general transfer theorem and compressed alternate certificates for the already closed n=35 case; no new original-problem count. General independent review pending.

## Projection and exact insertion consistency

Reverse sites to 0,...,n-1. Let a p-car FIFO queue, oldest first, have visible occupied mask M in [0,L), visible chronological age set S, b=|M|, G=n-L and h=p-b tail cars. Let u=|M ∩ [0,B)|. Retain the ages at the first k(M)=max(min(K0,b),min(b,u+K1)) occupied visible sites in spatial order, as well as M and S. Every other visible age can be assigned arbitrarily to the remaining sites. Every tail age can be assigned arbitrarily to distinct tail sites. Feasibility is exactly h≤G. A layer has

    sum_{b=max(0,p-G)}^min(L,p) binom(p,b) sum_{u=0}^B binom(B,u) binom(L-B,b-u) (b)_{max(min(K0,b),min(b,u+K1))}

states (out-of-range binomials zero). The exact enumeration stores variable-sized prefix blocks indexed by mask and age set.

For insertion of a new or old visible car at hole y, let j=|M∩[0,y)| and k'=k(M∪{y}). We claim k'≤k+1 and, if k'>k, then j<k'. Indeed a high insertion changes b by one and leaves u fixed: any increase of a capped term occurs only at old value b, so k=b and j≤b<k'. A low insertion also increases u by one, so each term grows by at most one; k≥u and j≤u<k' when k'=k+1. Therefore every survivor label required in the target prefix was already known, except the inserted label itself. The target is computed from the frozen projected survivor, shifting age ranks as needed. This is the general insertion-consistency criterion; the displayed k is one useful family, not the only one. When an oldest label is removed, unknown labels may become known; enumerate all frozen survivor records mapping to the same predecessor, minimizing only after all such records have been considered. This avoids an invalid deterministic reveal choice.

## Exact whole-row transfer with arbitrary positive tail capacity

Use A110's simultaneous frozen-survivor decomposition ([proof](frontier-mask-agent110.md)). Freeze p survivors and their projection; let visible holes y_j in increasing order have gaps d_j to the next hole, with boundary L. Let w_j be the terminal score after inserting the new car at y_j, w_0=0, v after a tail park. When h=G the tail is saturated and v is never used; set v=0. Define B0=Gv+sum d_j w_j, slope s=w_last-v (w_last=0 if no visible holes), and

    phi(h,s)= h*s if h=G, else min(0,h*s).

For a literal hidden tail of size h, the leading occupied run x is exactly G if saturated, otherwise any x=0,...,h is realizable: place the first x occupied, leave the next hole, distribute h-x cars beyond it (possible since h<G). The successful tail letters number G-x; the last visible hole receives extra x. Thus the exact minimum partial row is B0+phi(h,s). For a full predecessor with oldest in tail, possible only when h<G, the same row uses h+1 hidden predecessor occupants, giving B0+phi(h+1,s); all hidden label assignments are unrestricted so every such extremizer is realizable with a distinguished oldest. For oldest at visible hole y_j, adding that occupied site merges the gap d_j (plus x if j is last) into the previous visible hole or failure. With d=w_(j-1)-w_j the exact row is

    B0+d_j*d+phi(h,s+[j=last]*d).

This includes a fully occupied tail: phi fixes the only feasible leading run, and the zero tail-success coefficient cancels the placeholder v. Every insertion map follows Section 1. Minimize over every frozen record mapping to a full predecessor (and its designated old position); the surviving rows correspond precisely to its common literal completions. No separate adversary per preference. This proves equality with the robust whole-row operator for arbitrary signed terminal scores, for all 1≤G, 0<t<n.

## Infinite proof mechanisms

Let T be the positive literal transfer, π the projection and Rf its exact robust minimum. Then T(f∘π)≥(Rf)∘π. For integer scores the next f' is floor(Rf/d) for a positive common divisor d, with mathematical floor also for negatives. If f_0 bounds the appropriate scaled literal score, iteration preserves the pointwise lower envelope after multiplying by the product of divisors. Signed hazard positivity and propagation are exactly as in [the n35 proof](n35-frontier-agent50.md).

A second optional mode starts with sign*10^9, sign + for lower or - for upper counts, and uses adaptive positive divisors. Write P_h for their product. If f_h has one strict sign and d f_(h+1)≥λ f_h pointwise for positive rational λ, then T(f_h∘π)≥λ(f_h∘π). Positivity gives the same inequality at every further literal horizon. At empty, A_t(h+k,n)≥P_h f_h(empty)λ^k/10^9 for sign +, and ≤-P_h f_h(empty)λ^k/10^9 for sign -. The one-step comparison uses the minimum ratio d f_(h+1)/f_h for positive vectors, maximum for negative vectors. Two signs with a common λ and ordered normalized anchors, plus direct finite bounds before the later anchor, suffice for all lengths. Unlike a phase-dependent batch scheme there are no missing residues. The optional native mode is implemented; no n17 certificate claimed here.

## Compressed n=35 certificates

Common separator A/D=4260/10000. Both signed runs start with floor(10^9/max(A,|A-Dt|)) times the fiber minimum of sign(A-D R), R the first vacancy. At every step divide by n and floor. As in the previous proof, m≤23 is handled by A34, and every empty score for 23≤h<H must be positive before the terminal all-layer minimum is positive.

| t | L | K0 | B | K1 | full | all layers | H | terminal min | min empty h=23..H-1 |
|---|---|---|---|---|---:|---:|---:|---:|---:|
|10|11|4|5|0|108120981|159934186|38|1837|107097|
|11|9|3|5|0|32131540|51996594|45|7369|145077|

This reduces the previous n35 state census by 53.9% and 58.0%, respectively. The exact source below was rerun on both configurations; logs are byte-identical to the first adaptive solver runs. The native tables are not Lean-kernel-checked.

## Reproduction

From the problem directory:

    g++ -std=c++17 -O3 -march=native -fopenmp sims/dense50.cpp -o /tmp/dense50
    OMP_NUM_THREADS=2 /tmp/dense50 35 10 11 4 5 0 1 4260 10000 90 > /tmp/lo
    OMP_NUM_THREADS=2 /tmp/dense50 35 11 9 3 5 0 -1 4260 10000 90 > /tmp/hi
    cmp /tmp/lo im-results/adaptive35-agent50-lower.log
    cmp /tmp/hi im-results/adaptive35-agent50-upper.log
    g++ -std=c++17 -O2 -march=native -fopenmp -DORACLE sims/dense50.cpp -o sims/dense50_oracle
    python3 sims/dense_oracle50.py
    lean sims/AdaptiveMask50.lean

[Exact native source](../sims/dense50.cpp) 5bf09a8ff2f04596b03fad6b1e2c04312eb17cc2; [independent literal oracle](../sims/dense_oracle50.py) e7c88073fe3ef5fb565817e0c9f44216a889aa46: 400 cases, 25,883 projected rows, 181,784 literal queues PASS, including saturated tail and arbitrary signed terminal scores. [Lean core](../sims/AdaptiveMask50.lean) c5cc2c8116a2b5846d8a7ab3f197847dc8b8cf5f proves the two insertion consistency cases, known-rank lemma, endpoint lower bound and endpoint attainment, five reports with only standard axioms (Lean 4.36.0-rc2). The native source, oracle, and Lean bytes match the locally tested files. Raw logs [lower](adaptive35-agent50-lower.log), [upper](adaptive35-agent50-upper.log). The general analytic operational bridge is the proof above; this is not a full kernel proof of all transfer tables.

The same refinement and dense-tail endpoint fix may be used on n17..31. A coarse failed bound is not a counterexample. No new street closure beyond n35 asserted here.
