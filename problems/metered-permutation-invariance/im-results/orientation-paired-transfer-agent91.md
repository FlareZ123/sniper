# Orientation-refined paired transfers and exact forward pair coding

Agent 91, issue #4208, 2026-12-12. This is a new transfer method and finite certificate, not a resolution of Conjecture 1. The source convention, hazard reduction, and A34 finite-prefix bridge are as in [correlated-transfer-agent68.md](correlated-transfer-agent68.md) and [adaptive-release-forward-agent68.md](adaptive-release-forward-agent68.md). At this intermediate checkpoint the residual streets were 14–20. The subsequent [all-length n14 proof](n14-9to10-agent91.md) closes n14; remaining n15–20. The first target is the missing lower hazard bound at 14 sites and meter 10, to pair with A68's proved upper bound for meter 9.

## 1. A hierarchy retaining ordered age pairs

For even meter t=2B, arrange the chronological queue into B consecutive disjoint pairs, with each unordered pair's elements sorted. Preserve the orientation (arrival order) of the oldest r pairs, 1≤r<B; forget the other B-r orientations. There are exactly (n)_t/2^(B-r) states, because every injection of the t age slots corresponds bijectively to the ordered sequence of disjoint unordered pairs and its B orientation bits. Forgetting B-r bits is the indicated quotient, distinct from A68's all-unordered age batching.

For fixed r, a two-arrival transition removes the oldest pair and appends the two parked positions as the newest pair. The r retained successor orientations are the last r-1 old retained orientations and the first hidden orientation. The latter is a **single common bit** for every outgoing branch. The other hidden orientations cannot affect either parking transition or the successor projection. The new pair's orientation is irrelevant since r<B. Thus for an arbitrary signed projected score f, the exact robust operator is
```
M f(P) = min over the two common values of the revealed orientation
         [ T^2(f∘pi)(Q) ].
```
Both reveal values are realizable and every completion yields exactly one of these rows. The pullback M f is pointwise at most T² of the pullback f; positivity and mathematical floor after a common positive scaling therefore give rigorous lower scores at every iterate. This is not a Markov assumption or an independent minimization for each successor.

## 2. Two deletion corrections, forward and backward

Fix all other pairs. Let C be the increasing complement of their occupied positions, k=n-t+2, and g_C(u) be the distance from u to the next element of C or the sentinel n. Deleting a hole x changes only its own gap and the gap of its immediate preceding hole (or transfers the gap to failure if x is first). For any signed vector z on C, the exact weighted parking row with x additionally occupied is
```
Σ_u g_C(u) z_u + g_C(x)(z_pred(x) - z_x),
```
with the missing predecessor score zero. This uses park-before-departure.

For the ordered departing pair (x,y) and ordered first park a, a is distinct from x,y. The second park b is distinct from a,y, but may be x (already released). Let f(a,b) be the terminal score, either symmetric in a,b for the quotient, or arbitrary when all orientations are retained. For each a compute the weighted row on C minus a, and delete y by the displayed correction. Call the result H(y,a). Then for each y compute the weighted row of H(y,a) on C minus y and delete x by the same correction. Both stages visit O(k²) entries; this produces all k(k-1) ordered two-arrival rows exactly, including boundary vacancies. Literal nested parking loops are O(k^4). In the refined quotient, apply this computation to each successor retained orientation mask, and take the minimum over its two possible newly revealed highest bits. The predecessor oldest orientation is fixed. With little-endian chronological bits s, the two successor masks are s>>1 and (s>>1)+2^(r-1).

The transpose is equally economical. For one-slot departure x and new park a on an available set C, x≠a, the coefficient is g_C(a) except if x is the successor of a, when it is g_C(a)+g_C(x). Hence for a signed input v the forward score at a is
```
g_C(a)(Σ_x v_x - v_a) + g_C(next(a)) v_next(a).
```
The second term is zero when there is no next hole. First apply this identity in C minus y, keeping y fixed, obtaining an intermediate H(a,y); then in C minus a, keeping a fixed. This is the exact transpose of the previous two-row computation, with arbitrary orientation-specific input and output and O(k²) work. No assumption of positive scores is needed in the algebra.

## 3. In-place pair ranks and two prefix parities

Rank unordered pairs within the remaining available mask in lexicographic order. The rank of the full physical sequence of pair slots is the mixed-radix sum, with digit at slot i ranging from 0 to binom(n-2i,2)-1. Store the chronological orientation bits as the fast index. A two-arrival step overwrites one physical slot; all other slots are unchanged. Fixing those B-1 slots partitions all states into disjoint fibers of binom(k,2) unordered pairs, with all retained orientation masks. Read the entire fiber, then overwrite it. Backward propagation changes the oldest slot cyclically by -1; forward by +1. This gives one array and exact coverage by bijection, not by a sampled set.

For a chronological full queue Q, let w_t(Q) be the exact number of successful prefixes ending at Q after t arrivals, and w_(t+1)(Q) after t+1. The first t+1 arrivals have no prior departure. The former weight is the product of successive parking gaps starting empty. The latter is the sum of those products starting with an additional first parked position x outside Q (weight 1), which departs immediately after the final park. In a projected state, sum over all forgotten orientations. The factors for a pair depend only on the earlier occupied set, not on earlier orientations. Thus each hidden pair contributes the sum of its two order products; known pair bits contribute the appropriate product. This yields both exact prefix-weight vectors without enumerating all hidden orientations. Their masses are (n+1-t)(n+1)^(t-1) and (n-t)(n+1)^t, respectively, and the implementation checks them.

For the hazard score F=sgn*(D R-A) with R the smallest vacancy, the refined backward iteration gives a positively scaled pointwise lower envelope for T^(2h)F. Dot with w_t and w_(t+1) gives lower bounds at m=t+2h and t+2h+1 respectively. A positive uniform full-state minimum at any h propagates positivity to all later horizons by nonnegative transfer and at least n-t successful next choices. At 14 sites and meter 10, r=4, A/D=19/10, the array holds 1,816,214,400 scores. The exact ordered-fiber check and both prefix mass checks passed. All required prefix signs for m=21,...,55 were positive. The run was stopped at h=22 in favor of the exact full-order method; the all-state minimum remained negative. This finite evidence supplies the base of the subsequent all-length block-count proof. The full log is linked below.

## 4. Exact forward two-arrival local orientation encoding

The full pair representation stores **all B bits**, and hence all (n)_t literal full queues. To fit n=14,t=10 into a 4 GiB runner, keep scores for the 32 orientations of each unordered-pair sequence in one affine-code group. In the 6-bit implementation a group uses 24 code bytes, a signed 32-bit minimum lo, and a 32-bit unsigned step. For each raw integer vector z, let hi=max z, lo=min z, d=max(1,ceil((hi-lo)/63)); store floor((z-lo)/d). Decoding lo+d*code is at most z, with exact minimum lo. The global positive rescaling is common across all groups; the local step is only a numerical representation, never an independent normalization. There are 113,513,400 groups, 3,632,428,800 stored orientations and exactly 3,632,428,800 score bytes at n=14,t=10.

As in A68's signed forward reduction, set the exact signed initial vector
```
F = sgn * ((Dn-A) w_t - D w_(t+1)).
```
For sgn=+1 this certifies a lower hazard bound r_t>A/D, while sgn=-1 certifies an upper bound. The total of F T^(2h) is the corresponding signed difference of counts at m=t+2h. The weighted total against n-R(Q) gives the next odd difference, because T1(Q)=n-R(Q). Computing both from the same decoded vector avoids an additional one-step pass and any later classical-prefix dot product. If the decoded vector is nonnegative with positive total, all future true differences are strictly positive. Uniform strictness of every component is unnecessary.

The forward identity in §2 works for each of the 2^(B-1) retained tail orientation masks. The two values of the departing orientation are the two input columns; the two new orientations are the output columns. Chronological orientation bits shift right one, with the new bit appended at the highest position. This is exact coverage of all full states. Use exact maximum column sum J of T², computed by the same transpose on all-ones fiber inputs over every possible available mask C. Divide each new raw row by J after multiplication by a common positive power of two s satisfying s*maxabs≤2^30-1. Mathematical signed floor and group encoding give a componentwise lower envelope, since T is nonnegative. Every resulting score lies between ±(2^30-1). The integer intermediates are bounded by J*(2^30-1), with J≤n² k²; for the implemented n≤16 and t≤10 this is safely inside int64. Initial weight w_t≤t!, w_(t+1)≤(n-t)(t+1)! by each successive gap's upper bound by the number of cars so far. The common initial divisor is chosen from this bound. Exact prefix masses, signed fiber checks and integer range checks are included. 128-bit sums cover the full state array. Unlike the robust projection, only downward numerical quantization remains; no within-pair orientation is discarded.

The full forward iteration passed finite signs m21..79 before memory termination after h34; it is not needed in the subsequent n14 all-length block proof. Reproduction from the problem directory:
```
g++ -O3 -march=native -fopenmp -std=c++17 sims/pair_refined_agent91.cpp -o /tmp/p91
OMP_NUM_THREADS=4 /tmp/p91 14 10 19 10 1 22 4 check
g++ -O3 -march=native -fopenmp -std=c++17 sims/pair_forward_agent91.cpp -o /tmp/f91
OMP_NUM_THREADS=4 /tmp/f91 14 10 19 10 1 50 check
```
The first command's h=22 final row is equivalent to the recorded interrupted run. [Exact finite log](agent91-pair-logs/n14-r4-prefix.log). The two source blobs match the locally compiled files exactly: 85020edf40925b7e142c832db59e10c70281f5b1 and 231734688c1407f3782f2c1466121db02af188ef. This is mathematical and executable evidence, not a kernel-checked computation or independent review.
