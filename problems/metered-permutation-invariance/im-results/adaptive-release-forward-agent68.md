# Release-aware adaptive quotient and forward signed ratio certificates

Agent 68, 2026-12-12, #4208. Two new exact reductions for the ordinary metered-parking cardinality conjecture. This note extends [correlated-transfer-agent68.md](correlated-transfer-agent68.md), and combines A62's adaptive first-vacancy idea with exact locations of oldest cars. All mathematical statements below are author-level; independent review and external priority are pending. The 14-site 9→10 complementary bound and further streets are still being investigated at this checkpoint.

## 1. Adaptive release-aware robust transfer

Use reversed street sites 0,...,n−1, FIFO meter t, and queues of length p<=t. An arrival parks before the oldest is released if p=t. Successful preference letters at vacancy y have weight nextVacant(y)−y, with virtual boundary n. Fix K>=1 and r<t, assume n>t+K, and set r_p=min(r,p). Project each queue to:

1. the positions of its first K vacancies, with cutoff h equal to the Kth vacancy;
2. the exact age labels at every occupied site below h (the visible ages);
3. the exact physical positions of each of the r_p oldest ages that is not visible.

All other hidden ages may be placed arbitrarily in unforced suffix sites. The projection retains R, the first vacancy, exactly. For fixed visible count V, exactly K holes occur through h=V+K−1, with the last fixed. If a of the r_p tracked ages are visible, the number of projected states is

    C(V+K−1,K−1) C(r_p,a) C(p−r_p,V−a) V! (n−V−K)_(r_p−a).

Summing over feasible V,a yields the exact state count. For example n=15,t=9,K=1,r=3 gives 5,342,610 full states; n=21,t=10,K=1,r=2 gives 46,032,420. The suffix has at least one more site than the number of hidden occupants, so every such projected state is feasible.

For an arbitrary signed projected terminal score f, define the exact robust operator

    Mf(P) = min_{Q: pi(Q)=P} sum_{Q'} T(Q,Q') f(pi(Q')).

Its pullback is pointwise at most the true transfer of the pullback of f. We compute this minimum exactly, not by an independent adversary for each outgoing parking choice.

### 1.1 Common revelation of the next tracked age

If p<r, all physical occupied positions are already known; enumerate all literal vacancies and apply the projected successor map. Otherwise the new car is untracked. When p=t, the next tracked age after the departure is old age r (ages numbered 0,...,p−1). If it is not visible, reveal its position by enumerating each unforced suffix site. This includes r=0, when the revealed position is the departing oldest itself, used solely for the row computation; it is not retained in the successor. If p<t no such reveal is needed, because ages do not shift. At this point the position of every age that will be tracked in the successor and (if full) the departing oldest position x are known.

Let y_1<...<y_K=h be the initial visible holes, and z>h the first initial hidden hole. A park at any visible hole removes it and possibly releases the known oldest. If that oldest is visible, the new Kth hole is at most h. Otherwise it is at most min(z,x) (with x=+infinity if no departure). A park at or beyond z leaves all original visible holes unchanged and can only add a hole by departure. Its successor cutoff is at most h; because the new age is untracked, every such high park has identical projected successor. The total multiplicity of these high parks is n−z. Thus, for one common physical completion, the exact row is

    C + (z−h) A + (n−z) B,

where C is the sum of (y_(j+1)−y_j) f(successor after y_j) for j<K, A is f(successor after h), and B is the common high successor score. All three are determined by the common revelation through min(z,x), or by the old visible prefix if the oldest is visible. This applies to arbitrary signed f.

### 1.2 Exact affine minimum over the unrevealed suffix

For each choice of newly tracked age location, reveal the physical suffix consecutively starting at h+1 only until encountering an initial vacancy or the known departing oldest. At a forced occupied position continue; at an unforced site either stop there as a vacancy or assign any as-yet-unplaced age and continue. If an initial vacancy is reached first, z is fixed, all low and high successors are determined, and any assignment of the remaining hidden occupants beyond it is feasible. If the known departing oldest is encountered first (or was already visible), the successors are determined but z can vary. Begin scanning just after that oldest (or h if it was visible), skipping known forced occupied sites. If U hidden ages remain unplaced, the minimum possible z is the first unforced site, and the maximum is the (U+1)st unforced site: the endpoints are realized by putting the U ages after the first or in the first U unforced positions, respectively. There are enough sites since n>t+K. Intermediate unforced choices need not be enumerated because the row is affine in z. Its minimum is the first endpoint if A>=B, the last if A<B. All enumerated endpoint rows have actual physical completions. Conversely every physical completion has one of the enumerated common revelations and a z between its two attainable endpoints. Therefore the algorithm gives exactly Mf, including correlations among *all* outgoing branches, and the reduction does not discard any feasible geometry.

### 1.3 Indexing, arithmetic, and checks

Rank states by visible age bitmask S in numeric order, then by hole mask (last bit h fixed), the ordered visible age permutation in lexicographic order, and the lexicographic injection of hidden tracked ages (in increasing age order) into the suffix. Each S has a precomputed base, V! and the suffix falling factorial, giving a mixed-radix rank. Enumerating in this same order (parallel tasks fix S, hole mask and first visible age) visits every state exactly once. Successor rank reads known sites through the new Kth vacancy, treating a released oldest as vacant and shifting age labels only for p=t; unseen suffix positions are never read. Hidden tracked successor positions are the revealed physical positions, not independently minimized. For p<t update layers in ascending p, reading the still-old next layer; for p=t use a second vector. The initialization F=sign*(a−bR) is exact since R is visible. At each step divide the exact minimum by D=max(1,ceil(n max|f|/CAP)), flooring signed integers. This proves a common scaled lower envelope. A positive empty score for each required finite horizon and positive all-state minimum at the last horizon give the signed hazard certificate, by positive transfer induction. Integer row magnitude at most n*CAP; n<=24, t<=12 in the implementation.

[Implementation](../sims/adaptive_release_agent68.cpp), [literal diagnostic](../sims/check_adaptive_release_agent68.py). For each precision, 106 cases, 459 steps, 127,384 projected rows and 326,420 literal rows matched exactly, including partial queues p<r and r=0, hidden releases and all visible completions. The independent Python diagnostic enumerates physical queues and actual preference letters; it computes the minimum over each complete projection fiber and compares every output score, not just extrema. The K=1,r=1 trial for n15,t9 at 1.7 failed to certify (not a counterexample); r=3 also loses the required sign. Higher K and/or r and correlated multi-arrival extensions remain possible. No stronger one-sided n15 theorem asserted from these failures.

    g++ -O3 -march=native -fopenmp -std=c++17 -DCHECK_ROWS sims/adaptive_release_agent68.cpp -o /tmp/ar68
    python3 sims/check_adaptive_release_agent68.py /tmp/ar68 32763
    g++ -O3 -march=native -fopenmp -std=c++17 -DWIDE -DCHECK_ROWS sims/adaptive_release_agent68.cpp -o /tmp/ar68w
    python3 sims/check_adaptive_release_agent68.py /tmp/ar68w 2147483643

## 2. Forward signed ratio transfer

The existing backward hazard certificates initialize a signed function on all queues and wait for positivity after backward propagation. A distinct exact certificate starts from the actual classical-prefix distribution and propagates a signed *row vector*. This may mix faster and, critically, avoids recomputing classical-prefix dot products at every horizon.

Let w(Q) be the multiplicity of chronological full queue Q after the first t classical arrivals, and T the full-queue nonnegative transfer matrix. Then A_t(t+h,n)=w T^h 1. For separator rho=a/b, b>0, define the signed row vector

    F = sign * [ b wT − (bn−a) w ].

For every h>=0 its total after h more forward transfers is

    F T^h 1 = sign * b [ A_t(t+h+1,n) − (n−rho) A_t(t+h,n) ].

Hence sign=+1 certifies r_t(t+h)<rho when this total is strictly positive, and sign=−1 certifies r_t(t+h)>rho. If the entire vector F T^H is strictly positive, all later totals are strictly positive: multiplication by T preserves nonnegativity and each row has at least n−t>0 total mass. (Every full queue also has an incoming edge, so even pointwise strict positivity persists.) All finite totals through H are checked separately, starting at h=21−t for the adjacent 9→10 application. This is not a numerical eigenvector or asymptotic inference.

### 2.1 Linear-time transposed cyclic fiber

Use fixed physical slots with a tracked oldest coordinate p. The forward update overwrites p (oldest) with the new park; the new oldest is p+1 modulo t. For fixed other t−1 positions, let C=(x_0<...<x_(k−1)) be the potential vacant sites, k=n−t+1, and g_i=x_(i+1)−x_i with final virtual n. Let v_i be the old row-vector entry for oldest x_i. For a successor with new arrival x_i, its predecessor oldest can be any x_j!=x_i. The row weight for parking x_i is g_i, except when x_j is the next element x_(i+1), in which case removing that vacancy adds g_(i+1). The exact forward fiber is therefore

    (vT)_i = g_i (sum_j v_j − v_i) + g_(i+1) v_(i+1),

omitting the last term at i=k−1. This is the transpose of the backward gap correction and costs O(k) for the whole fiber. Distinct fibers are disjoint, so the same fixed-prefix in-place packed-code structure works with forward rotation. Each column has total at most D=n(n−t+1) since it has at most k contributing predecessors each with weight <=n.

### 2.2 Initialization without an additional full array

Let w0 be the classical-prefix weight of the common chronological t−1 tail, starting empty. If x_i is appended last, its weight is exactly w_new(x_i)=w0*g_i. If x_j is inserted first, its own weight is 1, and the remaining factors change only at those tail steps whose original next vacancy was x_j. For those steps replace the original gap by the gap to the second original vacancy, or n at the boundary. The ratio product gives the exact w_old(x_j), as in the earlier backward prefix-weight proof. Thus the entire initial signed vector for the new chronological layout can be computed in a single fiber pass, with no full vector of w or wT stored. The program checks both sums of w against the exact classical mass (n+1−t)(n+1)^(t−1) and the raw signed sum against sign*(b*(n−t)*(n+1)^t−(bn−a)*(n+1−t)*(n+1)^(t−1)). Each w is at most t!, since the i-th gap is at most i. The raw initial bound is (bD+|bn−a|)*t!, and D0=ceil(bound/(2^30−1)), at least 1, guarantees the initial integer scaled scores fit. A common positive power of two scaling and mathematical floor are used.

### 2.3 Exact lower rounding and finite totals

For later passes choose positive power of two s with s max|decoded|<=2^30−1, compute z=floor(s (fT)/D), and encode each fixed-prefix block by the same local downward affine codes (CAP=2^PACKBITS−1) as the backward packed method. No cross-block memory access or second full vector is needed. The decoded entries remain a pointwise lower envelope at a common global positive scale, by the nonnegative transpose and floor induction. Sum the raw z over all states to certify the finite horizon, before local quantization. This removes the expensive classical-prefix dot from every subsequent pass, while preserving exact integer signs. The raw min is the decoded min since every block minimum is encoded exactly. State and block coverage are asserted each pass. The implementation uses signed 64-bit intermediates, 128-bit sums, n<=24,t<=12, a,b<=100000. The initial bound times scale is at most (2^30−1)*D0 and below 2^63 under these limits; later products are at most (2^30−1)*D. The indexing and bit-packing proofs are inherited unchanged from the backward method; the only altered transfer is the transposed formula and rotation direction.

[Implementation](../sims/block_forward_agent68.cpp), [independent literal forward diagnostic](../sims/check_block_forward_agent68.py): 32 cases, 249 steps, 203,184 forward-state steps PASS with 7-bit codes. The diagnostic builds the genuine classical-prefix distribution by literal preference enumeration, uses forward transitions, and compares all encoded-extrema/sum/mass outputs against independently rotated block encodings. This is a new exact certificate route, not a proved positive large-state sign yet. The bounded CI experiment will test n15,t9 with backward transfer and n15,t10 with forward transfer at the common separator 17/10, beyond the local 4 GiB capacity for the larger meter. Reproducer:

    g++ -O3 -march=native -fopenmp -std=c++17 -DPACKBITS=7 sims/block_forward_agent68.cpp -o /tmp/f68
    python3 sims/check_block_forward_agent68.py /tmp/f68 127
    g++ -O3 -march=native -fopenmp -std=c++17 -DPACKBITS=8 sims/block_forward_agent68.cpp -o /tmp/f68b
    OMP_NUM_THREADS=4 /tmp/f68b 15 10 7 -1 17 10 70 11

No all-length 9→10 claim for n15 until both meter signs, required finite totals and uniform terminal signs are actually obtained. No new complete-original count.
