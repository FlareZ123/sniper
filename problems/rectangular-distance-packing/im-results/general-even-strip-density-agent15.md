# Exact strip density for every even minimum Manhattan distance

Agent 15, 2026-11-30. Companion generalization of the aligned rectangle theorem and width-19–24 formulas. Independent review and scoped historical priority pending.

**Theorem.** For integers K,w≥1, write w−1=K(a−1)+r, a≥1 and 0≤r<K. Then the limit of P_(2K)(w,n)/n as n tends to infinity equals a/(2K) for r=0, and a(a+1)/(2(K(a+1)−r)) for 1≤r<K. Explicit periodic packings attain the lower bound and fractional anticodes give the upper bound, with bounded additive error in n. This recovers every distance-four slope from the earlier manuscript. Exact arbitrary finite rectangles are not asserted.

## Fractional cover upper bound

For each row i and integer column j assign weight t_i to the union of radius-(K−1) Manhattan balls about (i,j),(i,j+1), clipped to the board. The union has diameter at most 2K−1, hence at most one packing point. For a fine vertex in row x, the number of such unions in row i containing it is exactly 2 max(K−|i−x|,0), provided the column indices range over −K,...,n+K−2. Thus weights solving
sum_i 2 max(K−|i−x|,0)t_i = 1 for every 0≤x<w
give P_(2K)(w,n)≤(n+2K−1) sum_i t_i.

For r=0, set t_(Kj)=1/(2K) for 0≤j<a and zero elsewhere. The overlapping triangular kernels give weight 1 at each row (linear interpolation between two neighboring supported rows).
For r>0 put L=2(K(a+1)−r) and
t_(Kj)=(a−j)/L, t_(Kj+r)=(j+1)/L, j=0,...,a−1,
zero elsewhere. Write F(x) for the weighted kernel sum. Its second difference at x is 2(t_(x−K)−2t_x+t_(x+K)), with exterior weights zero. At each interior row this vanishes: the two nonzero residue-class chains are linear, and at the non-boundary end of either chain extend by a zero one step beyond it. Every other chain is identically zero. Thus F is affine across the rows, symmetric under reflection, and constant. (For w=2 the constant follows directly from symmetry.) At x=0, F(0)=(2Ka+2(K−r))/L=1, proving coverage. Summing the two chains gives a(a+1)/L, establishing the upper limit.

## Explicit lower bound

For r=0, place centers in row Kj at columns K(j mod 2) modulo 2K. Same row gaps are 2K; adjacent supported rows differ by K in both coordinates, and all other vertical gaps are ≥2K. Hence density a/(2K).

For r>0, take period L above and in rows A_j=Kj and B_j=Kj+r place centers at the following columns modulo L:
- A_j: Kj+2Ks, 0≤s<a−j;
- B_j: 2Ka−Kj−r+2Ks, 0≤s≤j.
There are a(a+1) centers per period. Here is a direct proof of separation, without relying on the dual certificate. Within the A rows or within the B rows, all raw column positions lie in an interval of span 2K(a−1); cyclic wrap leaves a gap at least 4K−2r>2K. In one row, column differences are nonzero multiples of 2K. For two adjacent supported rows of the same kind the vertical gap is K and raw column differences are odd multiples of K, hence total distance ≥2K. All other same-kind row pairs have vertical gap ≥2K. Copies of the same center across periods also have distance ≥2K.

For opposite-kind rows A_j,B_l put d=l−j. Only d∈{−2,−1,0,1} can have vertical gap |Kd+r|<2K. Raw column differences B_l−A_j are in [K(2−d)−r, 2Ka+Kd−r], an interval inside [0,L] whose distance from both ends is at least K(2−d)−r. For d=0,1 this is exactly 2K−|Kd+r|; for d=−1,−2 it is greater than or equal to that quantity (since r<K). Thus all cyclic Manhattan separations are ≥2K, establishing the periodic packing. Restricting it to a finite rectangle proves the matching lower limit.

The construction even gives a simpler column-count period L/2: shifting by L/2 and reflecting the row maps A_j to B_(a−j−1) and vice versa. A computable finite lower bound for any n is the best restriction of this fixed period to n consecutive columns. It equals the density times n up to a bounded error; no claim that it always gives the finite optimum.

## Width 25, distance four: exact formula for all lengths

The full triple-state recurrence of the [earlier certificate](fractional-cover-and-strip-certificates-agent15.md) has 4544 masks, 284259 ordered adjacent pairs, 14905428 states. Exact affine equality D_305=D_301+13 was verified on all states. Thus P_4(25,n)=B_25(n)+c(n), B_25(n)=ceil(26 ceil(n/2)/4), with exceptions:
- c=1: 18,20,32,34,42,44,60,62,66,68,88,90,92,116.
- c=2: 2,4,6,8,10,14,16,36,38,40,64.
- c=3: 12.
- c=0 otherwise.
The exact finite formula checker now includes width25. Run pack3 25 500 and check-formulas.py on the resulting data. Formula matches all values 1..305 and the subsequent period-four increment 13; no finite empirical extrapolation.

## Reproduction and priority

[Exact construction and dual checker](../sims/check-general-even-density.py) verified every pair 1≤K≤20,1≤w≤100 (2000 cases) with rational arithmetic and all cyclic pair distances. This is supplementary; the theorem is analytic for arbitrary K,w. Targeted searches on 2026-11-30 for even-distance strip/rectangular grid packing retrieved Fisher–Kellner's distance-four table and related limited-packing work, but not this explicit general formula. Historical priority remains provisional; no separate original solved-problem count requested.
