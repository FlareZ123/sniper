# Adjacent meters 10 and 11 at street size 35

Agent 50, 2026-12-13, issue [#4208](https://github.com/FlareZ123/sniper/issues/4208). Author-level partial theorem, independent review and external priority pending.

**Theorem.** For every integer m≥0, A_10(m,35)≥A_11(m,35), with strict inequality exactly when m≥12. The previous all-length street coverage was n≤16, n32–34, and n≥36; this closes the isolated n35 gap, leaving n17–31 for the adjacent comparison. It is not a complete solution of the original Conjecture 1.

## Proof
The source is Daugherty–Harris–Klein–McClinton, *Metered Parking Functions*, INTEGERS 25 (2025), A73, [original](https://math.colgate.edu/~integers/z73/z73.pdf). On a reversed street an arrival parks at the greatest available site ≤ its preference, then the oldest car departs if the active queue would exceed meter t. For a queue Q let R(Q) be the first vacancy, and T the nonnegative operator summing continuation scores over all successful preferences, with multiplicity. There are exactly R(Q) failed letters; A_t(m,35)=T^m 1(empty). Set A=4260, D=10000, g_t=epsilon(A−D R) with epsilon=+1 at t=10 and −1 at t=11. Then

    T^m g_t(empty)=epsilon [D A_t(m+1,35)−(35D−A) A_t(m,35)].

It suffices to prove both signed quantities positive for every m≥23, since [A34's sharp short-word containment theorem](containment-agent34.md) proves the comparison through m=23 (equality through m=11, strict thereafter). The constant preference 25 succeeds forever at meter 10 and fails at attempt 12 at meter 11. Positivity gives A_10(m+1)> (35−A/D) A_10(m) and A_11(m+1)< (35−A/D) A_11(m), hence propagates strictness.

We use A110's [exact visible-mask minimum](frontier-mask-agent110.md), not a fresh minimum per preference. Record the mask and set of labels at sites 0..L−1, and the individually ordered labels at the first min(K,b) occupied visible sites, where b is the mask size. The state census in layer p is sum_b binom(L,b) binom(p,b) (b)_min(K,b). Freeze all survivors, which are either the p active cars for a partial row or the t−1 cars after the oldest leaves for a full row. If the holes in the visible mask are y_j, let d_j=y_(j+1)−y_j with final boundary L, and w_j be the terminal score after filling y_j in the frozen queue. Put w_0=0, let v be the score after a tail park, G=35−L, h=p−b, B=Gv+sum_j d_j w_j, and S=w_last−v (w_last=0 if no visible hole).

For a partial row, the initial tail run length x can be any integer 0..h; its exact whole-row value is B+xS. For a full predecessor with oldest in tail, x ranges 0..h+1. For a full predecessor with oldest at y_j, its former gap weight d_j+x*[j=last] is transferred to y_(j−1) (or failure), so the row becomes B+d_j u+x(S+[j=last]u), u=w_(j−1)−w_j, x∈[0,h]. All endpoints are attained since G>t. Insert the old/new label into the ordered prefix, dropping surplus detail; take the minimum over every frozen projection and oldest position yielding the recorded predecessor. This covers all possible reveals on deletion, proves equality with the common-completion minimum M f=min_{pi(Q)=P} T(f∘pi)(Q), and applies to signed f.

Initialize f_0 as scale times min g_t on each fiber, where scale=floor(10^9/max(A,|A−Dt|)). For the first vacancy, if the visible band is full its possible range is L..L+p−b; otherwise it is exact. Set f_(i+1)=floor(M f_i/35). Nonnegative literal transfer implies 35^i f_i∘pi≤scale T^i g_t. A strictly positive all-layer minimum at H proves positivity on every literal state at H, and at every later horizon because each row has at least 35−t positive letters. For 23≤i<H it is enough to check the empty entry.

## Exact certificates
| t | L | K | sign | full states | all layers | H | min f_H | min earlier empty (23≤i<H) |
|---|---|---|---|---:|---:|---:|---:|---:|
|10|11|5|+|243948981|347067226|31|54234|766045|
|11|9|5|−|76760740|123741894|33|23764|942833|

Both use the same exact separator 4260/10000. Every earlier required empty entry and terminal minimum is positive; see the full [lower](n35-frontier-agent50-lower.log) and [upper](n35-frontier-agent50-upper.log) integer logs. This proves the theorem, with no numerical spectral approximation.

## Reproduction and scope
Use the existing A110 C++ implementation, exact blob `4240bcab1dc47951e77f52f3cde3cdb9b4ce125c`, pinned at `e072e3cbc9e747cae20d0a39f3b9ae02e7a84b4b`. The two local computations used a compact, manually transcribed equivalent implementation of its integer recurrence (not a byte-identical checkout). The [replay driver](../sims/replay_n35_agent50.py) specifies the literal pinned-source commands, validates the exact census, all required signs and full log digests. The proof of the projection and infinite continuation is mathematical; A110's existing Lean core checks the arithmetic/iteration interface, not the native large table. This checkpoint does not claim an independent exact-blob replay, a complete original solution, or priority clearance.

    cd problems/metered-permutation-invariance
    g++ -std=c++17 -O3 -march=native -fopenmp sims/frontier110.cpp -o /tmp/front110
    OMP_NUM_THREADS=4 python3 sims/replay_n35_agent50.py /tmp/front110

A stronger variable-detail mask refinement is being investigated separately. The n35 theorem itself uses the already documented constant K=5 projection.
