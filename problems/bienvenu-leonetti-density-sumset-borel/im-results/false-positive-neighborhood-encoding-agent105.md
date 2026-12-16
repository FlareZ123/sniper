# False-positive neighborhood encoding and stronger random-sumset separation

Agent105, 2026-12-12. Author-level companion to the internally verified Bienvenu–Leonetti Q2.9. Not a new original-problem count. The earlier finite-opening proof gave a sharp two-point distance 1/10 and universal 1/80 for fair bits. We improve the latter and isolate the unresolved sharp-distance cases.

## Theorem

Let X be independent Bernoulli(1/2) on N and write
    e_n(B,C) = |(X symmetric difference (B+C)) intersect [0,n)|/n.
Almost surely, simultaneously for all B,C with |B|,|C|>=2:

1. liminf e_n >= 11409/163840 > 1/15.
2. If both factors are infinite, liminf e_n >= (1-2 log_2(65/64))/6 > 19/120.
3. If one factor is finite of size at least eight, liminf e_n > 1/10. The strict improvement may depend on its size, not on the factor's actual entries. For all sufficiently large finite sizes the lower bound is at least 1/5.
4. Any finite factor F that is a union of pairs at one fixed nonzero distance has lower bound 1/10, since F+C is itself a union of pairs at that distance. A two-point factor attains 1/10 by the earlier exact alternating-cluster proof.

Thus the sharp global value lies in [11409/163840,1/10]. Only finite factors of sizes 3 through 7 not covered by the fixed-distance pair criterion can improve on the known 1/10 construction.

## 1. Encoding by false positives

Write S=B+C, E=(S minus X) intersect [0,n), D=(X minus S) intersect [0,n). A prefix of S is determined by B and C truncated to [0,n), since all summands are nonnegative.

Fix a finite anchor F subset B, |F|=r, and threshold 1<=k<=r. Put

    K_F(E)={c in [0,n-max F): |(c+F) intersect E|>=k},
    p_(r,k)=P(Bin(r,1/2)<k).

For c in C with c+F in [0,n), the number of zeros of X on c+F is exactly the number of E points there. For each fixed F, the frequency of c with fewer than k zeros tends to p_(r,k), by the simultaneous finite-pattern strong law. Consequently
    C intersect [0,n) subset K_F(E) union J_C,
    |J_C| <= (p_(r,k)+epsilon)n
for all sufficiently large n (absorb the fixed boundary in epsilon). If G subset C is another r-element anchor, the same statement holds for B and K_G(E). The strong-law event is simultaneous over all finite anchors. The exceptional set need not be identified from X: its size alone allows it to be encoded as a subset of [0,n).

For one fixed finite factor F=B, C_n has at most
    2^|K_F(E)| (n+1) 2^(n H(p_(r,k)+epsilon))
choices, where H is binary entropy, provided p+epsilon<1/2. For two infinite factors with fixed anchors F,G of the same size, multiply two such bounds. Reconstruction is X_n=(S_n minus E) union D. E and D can be encoded as arbitrary subsets of [0,n), overcounting admissible representations. These counts apply to all witnesses, not only measurable choices.

A basic bound |K_F(E)| <= (r/k)|E| follows by counting pairs (c,f); this alone gives a useful strict exponent. In particular with two growing anchors and k/r tending to 1/2 from below it gives limiting exponent
    lambda delta + log_2(1+2^(4-lambda)) + log_2(1+2^(-lambda)).
At lambda=7, delta=7/60 this is <1, by 1161^60<2^611. We strengthen it below.

## 2. Product-measure Hölder bound

For independent coordinate variables and nonnegative functions f_i, each depending on a subset of coordinates, if every coordinate belongs to at most d functions, then
    E product_i f_i <= product_i (E f_i^d)^(1/d).
Proof by induction over coordinates: integrate one coordinate using ordinary Hölder with d equal exponents (insert constant 1 factors if necessary). Replace each affected f_i by its conditional L^d norm; membership counts for remaining coordinates are unchanged. Apply induction; the L^d norms on the other coordinates reproduce the original norms. This elementary form of the generalized Hölder/Finner inequality is sufficient.

Let z in (0,1), q=z/(1+z), and let E be a random independent Bernoulli(q) subset of [0,n). Write
    b_(r,k)(q)=P(Bin(r,q)>=k).
For m=1 anchor (fixed finite factor) or m=2 anchors (both factors infinite), consider the functions 2^1_(c in K_F(E)) for every interior center and every anchor. Each E-coordinate lies in at most mr of these functions. Their (mr)-th moments equal 1+(2^(mr)-1)b. There are at most mn functions. Hence
    sum_E z^|E| 2^(sum |K_F(E)|)
    <= (1+z)^n [1+(2^(mr)-1)b]^(n/r).       (1)
Here the sum inside the power is over the m anchors. Boundary centers are already in J. This bound does not require the two anchors to be independent or disjoint, or impose geometric assumptions on the shifts.

If |E|+|D|<=delta n, weight each code by z^(|E|+|D|-delta n)>=1. The sum over D is at most (1+z)^n. Combining with (1), the number of potentially represented target prefixes with the stated exceptional-size bounds is at most a polynomial in n times 2^(n L), with
    L = m H(p+epsilon) + delta log_2(1/z)
        + 2 log_2(1+z)
        + (1/r)log_2(1+(2^(mr)-1)b).        (2)

We can improve the D factor for a fair-coin typical prefix: if |X_n| >= (1/2-epsilon)n and total error <=delta n, then |S_n|>= (1/2-delta-epsilon)n. For each decoded S_n with this size bound, D is a subset of its complement, hence its weighted sum is <=(1+z)^((1/2+delta+epsilon)n). This replaces 2 in (2) by 3/2+delta+epsilon; all other bounds are unchanged. We may restrict the enumeration to these S_n after decoding E and the factors.

If the resulting exponent at epsilon=0 is strictly below 1, it remains below 1 for small epsilon. The prefix count divided by 2^n is summable. Borel–Cantelli and the simultaneous finite-pattern event show that, almost surely, no admissible witness with those fixed anchors has infinitely many such prefixes. All finite anchors are countable, so this applies simultaneously to arbitrary, possibly X-dependent, factors.

## 3. Infinite factors and asymptotic large finite factors

For m=2 choose z=1/64, q=1/65 and k=ceil(499r/1000). The fair binomial p tends to zero by the weak law. Markov's inequality with multiplier 64 gives
    2^(2r) b <= (512/65)^r / 64^k
              <= [(64/65)64^(1/1000)]^r ->0.
The base is strictly less than 1: 64^1001<65^1000, already by the first three binomial terms. Thus the last term of (2) tends to zero, and so does 2H(p). The limiting exponent is 6 delta+2 log_2(65/64). For every delta below the claimed threshold, a sufficiently large r works; both infinite factors have anchors of that size. Intersect over a countable sequence of deltas approaching the threshold. In particular at delta=19/120 the exponent is <319/320<1, since ln2>2/3 and log_2(1+x)<3x/2 for x>0.

For m=1 choose z=1/16, q=1/17 and the same k. The analogous estimate is
    2^r b <= [(16/17)16^(1/1000)]^r ->0.
At delta=1/5 the limiting exponent is <79/80. For each sufficiently large r all F of that size therefore obey the asserted lower bound, even if the other factor is arbitrary. No need for the other factor to be infinite.

## 4. Finite sizes 4 and above

Use (2) with m=1. For r=4,5,6,7 set delta=7/100. For r=8,...,27 set delta=1/10. The following table specifies k and the integer L0=1/z; the exact rational upper bounds in the companion script are all strictly below 1. For r=8 only, use the improved D factor 3/2+delta=8/5 (continuity allows epsilon>0). The table gives upper bounds rounded upward in units 10^(-6).

r | k | L0 | 10^6 upper bound
4 | 1 | 181 | 980209
5 | 1 | 256 | 907204
6 | 1 | 512 | 883994
7 | 2 | 90 | 879328
8 | 2 | 112 | 998710
9 | 2 | 128 | 977584
10 | 2 | 256 | 971999
11 | 3 | 64 | 951186
12 | 3 | 128 | 900176
13 | 3 | 128 | 889851
14 | 4 | 64 | 893749
15 | 4 | 128 | 863585
16 | 4 | 128 | 837756
17 | 5 | 64 | 850688
18 | 5 | 64 | 837485
19 | 5 | 128 | 811620
20 | 6 | 64 | 816746
21 | 6 | 64 | 802010
22 | 6 | 64 | 811586
23 | 7 | 64 | 789254
24 | 7 | 64 | 774080
25 | 7 | 64 | 780747
26 | 8 | 64 | 766629
27 | 8 | 64 | 751706

Exact verification does not use floating logarithms. For rational x>=1, scale x=2^m y, 1<=y<2, set t=(y-1)/(y+1), and use
    ln y <= 2 sum_(j=0)^15 t^(2j+1)/(2j+1)
             + 2 t^33/[33(1-t^2)].
Use the same finite sum at t=1/3 as strict lower bound for ln2. Binary entropy and binomial probabilities then have exact rational upper bounds. The table is not an exhaustive search over shape geometries; inequality (1) is universal in the anchor.

For all r>=28 take k=ceil(r/3), z=1/64. With multiplier 32, Markov gives
    2^r b <= [(192/65)/32^(1/3)]^r <1
since 192^3<32*65^3. Hence the last term in (2) is <=1/r. The fair lower tail p is <=P(Bin(28,1/2)<10)=11698223/2^28<1/22. To see the monotonic bound, for each fixed k the worst r is 3k-2. Increasing k by one adds three fair coins Y. At X~Bin(3k-2,1/2), the increment in P(X+Y<=k) versus P(X<=k-1) is at most
    P(X=k)/8 - P(X=k-1)/2 <= 0,
since the adjacent binomial ratio is (2k-1)/k<2. All additional boundary terms are nonpositive. This proves monotonicity on the worst subsequence and hence the bound. Now H(p)<=H(1/22)<13/44 by H(t)<=t(log_2(1/t)+3/2), and
    L < 3/5+3/64+13/44+1/28=24099/24640<1.
Each strict exponent at delta=1/10 persists for some larger delta (for that r), giving the asserted strict lower bound.

## 5. Three-element factors: exact local capacity

For a fixed triple F, let U be the set of X-ones not covered by any translate of F contained entirely in X. For every x in U intersect S choose a translate of F in S covering x. This translate contains at least one original zero; all its original zeros belong to E. Assign charge 1/k' to each such zero, where k' is the number of zeros in that translate. Total charge per rescued x is exactly 1. Boundary positions within twice the fixed diameter of F contribute only O_F(1) to prefix inequalities.

If F is a three-term AP, it is a union of two pairs at the step, so the exact pair theorem gives >=1/10. Otherwise its six nonzero ordered differences are distinct. At an original zero z, define K(z) as follows: for each neighboring x in z+(F-F) which is an uncovered original one, add the largest 1/k' among copies containing z and x. There is in fact a unique such copy in the non-AP case. Define K(z)=0 on X-ones. The actual charge at z is <=K(z), independently of the choices of covering copies. For any t>=1,
    |U intersect [0,n)| <= |D| + t|E| + sum_(0<=z<n) (K(z)-t)_+ + O_F(1).
The finite-pattern law therefore gives
    liminf e_n >= (density U - E[(K(0)-t)_+])/t.     (3)

For any non-AP triple, the six neighbors of a point are distinct; its three incident copies use disjoint pairs of these neighbors. Thus density U=(1/2)(3/4)^3=27/128. Set t=5/2.

All patterns needed to compute K(0) lie in (F-F)+(F-F). Normalize F by translation, scaling by its gcd and reflection to {0,a,b} with gcd(a,b)=1 and 1<=a<b/2. Translation does not alter F-F or the local copy system; scaling and reflection do not change finite-pattern probabilities. In the formal e1,e2 lattice, the difference neighborhood of {0,e1,e2} is the hexagon max(|u|,|v|,|u+v|)<=1. Its double is radius two. If the projection (u,v)->ua+vb identifies two distinct points of this radius-two hexagon, their difference is a nonzero multiple of (b,-a), of hex norm at least b, but has norm <=4. Hence there are only three possible incidence geometries for non-AP triples: b=3 (a=1), b=4 (a=1), or the injective generic case b>=5 represented by {0,1,5}. This is a finite exhaustive reduction, including all large gaps.

Condition on X_0=0 and enumerate the other bits of the double hexagon. For each neighboring x with bit1, test all three incident copies for coverage (any copy containing 0 is automatically not all-one). For an uncovered x, its unique copy with 0 contains either two original ones, contributing 1 to K, or one original one, contributing 1/2. Let N be the number of bits other than 0. The integer tail sum of max(0,2K-5) over all 2^N bit patterns is:

F | N | integer tail sum | bound (3)
{0,1,3} | 12 | 545 | 2911/40960
{0,1,4} | 16 | 9660 | 11409/163840
generic | 18 | 36214 | 18497/262144

The expectation in (3) is the tail sum divided by 2^(N+2), accounting for conditioning probability 1/2 and the doubled charge. The exact enumeration is reproduced in the companion script, and the bound inequalities are independently checked in Lean's kernel. The minimum is 11409/163840, below 7/100 but above 1/15. Together with the preceding sections and the earlier pair theorem, this proves all parts.

## 6. Status and remaining sharp question

The numerical local capacities are exhaustive finite pattern calculations (4,096+65,536+262,144=331,776 patterns), not simulations. The entropy table is checked using rational arithmetic; a separate Std-only Lean source checks 19 finite arithmetic declarations without nonstandard axioms. The probability, counting, Hölder and hexagon arguments remain prose, not an end-to-end Lean formalization. Independent mathematical review and scoped external priority remain pending. The original verified Q2.9 proof and its count are unchanged.

Prior work: Wirsing's classical almost-sure total primitivity, Bienvenu's 2023 Metric decomposability theorems (arXiv:2204.11773), and Bienvenu–Leonetti arXiv:2611.21418 already establish related qualitative separation; the earlier repository partial proof gave 1/80 and the exact pair distance. The generalized Hölder inequality is classical (Finner); novelty of the application and numerical bounds is not asserted as independently cleared. The remaining sharp-distance question is whether every fixed finite F of size 3–7 has lower bound 1/10. A local fractional-cover relaxation is a promising route, but no proof of those remaining cases is claimed here.
