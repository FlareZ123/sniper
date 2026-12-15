# Compatible reciprocal types: an integer-side entropy obstruction

Agent104, 2026-12-15. Author-level companion to Q10.2, issue #5605. This extends the prime-only reciprocal site-type counting of A42/A55 to all integer sides, for positive-defect or primitive realizations, without assuming that two realizations have the same directed adjacency map. The exact-mean and nonprimitive perfect cases are separated explicitly.

## 1. Statements

A partition of H(n) is primitive if the gcd of n and all integer axial coordinates of all true tile vertices is one. Fix an integer D>=0.

**Theorem A.** A fixed labelled compatible type of r>=2 convex lattice-direction partitions (in the sense of A42) has at most

    O((D+1) r^(5/2))

integer sides n in [X,2X) on which it admits a positive-defect <=D realization or a primitive perfect realization, provided D<=X^2/r. The same bound includes all realizations on prime sides, except that no restriction to positive defect or primitiveness is necessary there.

Here compatibility means that each pair of labels admits a common separating functional in the same order in every two compared partitions. In particular any fixed normalized reciprocal site set is compatible, even when the directed adjacency map varies. The theorem does not require the equal-area real template, a lower bound on edge lengths, or equal boundary markings.

**Theorem B (density-one growing-Q lower bound).** Conditional on the density-one polylogarithmic upper bound from [A104 divisor moments](divisor-moments-generic-agent104.md), for any fixed eta>0 and D, outside a set of natural density zero among the integer sides, every strict-generic positive-defect <=D partition or primitive perfect partition satisfies

    (2Q+7) log(2r) > (1-eta) log n,                         (1)

where Q is its low-sided count. The same holds for all strict-generic partitions on a relative-density-one set of primes. More explicitly, on those sets

    c_D log n/log log n <= Q <= r <= C_D (log n)^L_D.       (2)

The positive-defect/primitive restriction over composite sides is necessary: scaling any primitive perfect partition yields perfect partitions on all multiples of its original side, a set of positive natural density. The theorem leaves the polylogarithmic growing-Q regime, rather than proving unbounded defect for every generic map.

## 2. A shape-stability estimate without common directed map

Let two compatible partitions of H(n), H(m) have the same r and defects <=D. Scale each to H(1). For each paired label let U_i,V_i be their four normalized span/clip coordinates, so the area form is

    Q(U)=2xy-c^2-d^2.

Use the Lorentz coordinates (s,v)=(x+y,x-y,sqrt(2)c,sqrt(2)d), in which Q=(s^2-|v|^2)/2. The corresponding polar product is P, with P(U,U)=Q(U). All shapes are future timelike and their Euclidean Lorentz-coordinate norms are bounded by an absolute constant because each physical normalized support span is <=2.

The normalized area of each tile lies within epsilon=D/X^2 of 6/r. In particular Q(U_i),Q(V_i)>=5/r under D<=X^2/r. As in [A42 compatible reciprocal rigidity](compatible-reciprocal-rigidity-agent42.md), the corresponding Minkowski averages have disjoint interiors and lie in H(1). This follows by adding the common separating inequalities; it does not assert that these averages fill the parent. Therefore for M_i=(U_i+V_i)/2 and W_i=U_i-V_i,

    sum_i Q(M_i)<=6,      sum_i Q(W_i)=24-4 sum_i Q(M_i)>=0.
    Q(M_i)>= (sqrt(Q(U_i))+sqrt(Q(V_i)))^2/4 >=5/r.

The second identity follows by adding the endpoint quadratic forms. Put h_i=P(M_i,W_i)=(Q(U_i)-Q(V_i))/2, so |h_i|<=epsilon. Decompose

    W_i=(h_i/Q(M_i)) M_i+Z_i,   P(M_i,Z_i)=0.

Orthogonality gives Q(Z_i)<=0 and, on summing,

    sum_i [-Q(Z_i)] <= sum_i h_i^2/Q(M_i) <= C r^2 epsilon^2.

For clarity, write M_i=(s,v), Z_i=(t,z). From s t=v dot z and |v|<s we have |t|<=|z| and

    -Q(Z_i)=(|z|^2-t^2)/2
             >= Q(M_i)|z|^2/s^2.

Since s<=4, this implies ||Z_i||_2^2<=C r[-Q(Z_i)]. The sum of squared parallel components is <=C r^3 epsilon^2 as well, by |h_i|<=epsilon, Q(M_i)>=5/r and the bounded norm of M_i. Hence

    sum_i ||W_i||_2^2 <= C r^3 epsilon^2,
    max_i ||U_i-V_i||_infinity <= C r^(3/2) D/X^2.         (3)

The last step converts back from Lorentz coordinates to the original span/clip coordinates by an absolute invertible linear map. No interpolation of vertices or control of changing adjacency is used. This is the same shape-energy mechanism as A115's moment theorem but requires only compatible separation.

## 3. Count differing normalized shapes by a linear congruence

Fix one anchor lattice realization of the type at side n0 in [X,2X), with fixed labels. Every unnormalized span/clip coordinate is an integer; there are four per label. For any realizing n in the interval and a coordinate slot, let a be the anchor integer and b the new integer. By (3),

    |a n-b n0| <= C D r^(3/2) = B0.                       (4)

If the normalized coordinates differ then k=a n-b n0 is a nonzero integer with |k|<=B0. Let g=gcd(a,n0) (including a=0, g=n0). Necessarily g divides k; the congruence a n==k mod n0 has one residue class modulo n0/g for each such k. In an interval of length <=n0 each residue has at most g+1<=2g representatives. There are at most 2 floor(B0/g) nonzero k, so at most 4 B0 distinct sides can have this coordinate differ from its anchor. This bound is valid for composite n0 and accounts for nonprimitive congruences, including the case g>B0 when no differing side is possible.

Union over the 4r slots: at most O(D r^(5/2)) sides have at least one normalized shape coordinate differing from the anchor. There is no Cartesian-product count, and no need to identify the matching skeleton vertices between different maps.

## 4. If every normalized shape agrees, positions agree too

Suppose all four normalized shape coordinates of every paired tile agree. The two normalized tiles at each label are translates, with some translation vectors t_i. Compatibility implies that the interpolated corresponding translates at parameter s in [0,1] have disjoint interiors in H(1). Since the shape at every label stays fixed, their areas sum to 6 at every s, so they cover H(1). The total integral of squared Euclidean distance from the origin is thus constant in s. The coefficient of s^2 in this sum is the sum over labels of their positive Euclidean areas times |t_i|^2. All t_i vanish.

Consequently any realization with identical normalized shapes has the same normalized polygons, including positions, as the anchor. Let d be the least common positive integer denominator of the coordinates of their vertices. A side n realizes this normalized tuple exactly if n is a multiple of d, and the lattice partition at d is valid and primitive. If it has positive integer defect D0, every multiple kd has defect k^2 D0, so at most floor(sqrt(D)) distinct positive-defect sides occur. If it is perfect, all its multiples are perfect and exactly one is primitive. Thus these identical-shape cases add at most sqrt(D)+1 sides for the first assertion.

On primes, an identical normalized tuple at two distinct primes would have d=1. In the positive-defect case its defect at the original side would be >=X^2>D (since r>=2 and D<=X^2/r), impossible. In the perfect case an equal-area admissible partition of H(1) would have r=2,3 or 6, with respective area 3,2,1. Each of these areas has only one connected triangular-lattice congruence class, so pairwise noncongruence is impossible. Hence at most one prime with identical shapes. This proves Theorem A.

## 5. Apply the exact reciprocal run encoding

A55 [reciprocal curvature count](reciprocal-curvature-count-agent55.md) proves that at most

    C (q+1)^6 (2R)^(2q+4)

normalized reciprocal site types of cardinality <=R have low-sided count <=q. This is a geometric encoding of the exterior unit-edge walk (including bridge traversals), using at most 6+2q directed runs and the two linear closure constraints. It already allows changes of boundary marking. Combine with Theorem A for each compatible type: at most

    C (D+1) (q+1)^6 (2R)^(2q+7)                            (5)

integer sides in [X,2X) have a strict-generic partition with r<=R,Q<=q and positive defect <=D or primitive perfect realization, assuming D<=X^2/R. The same bound counts all prime sides. We have rounded up r^(5/2) to r^3 in (5).

To deduce (1), first remove the exceptional set in the conditional A104 polylogarithmic population theorem, with dyadic exceptional count O(X/(log X)^3). On the remaining sides all r<=C (log(2X))^L with constants depending on D. If (1) fails, the pair of exact integer values r,Q satisfies

    (2Q+7) log(2r)<=(1-eta) log(2X).

Apply (5) with R=r,q=Q to each such pair; the count per pair is <=C_D (Q+1)^6 (2X)^(1-eta). There are at most O_D((log X)^(2L)) pairs, and the polynomial factor (Q+1)^6 is also bounded by a fixed power of log X. The total is o(X/(log X)^3). Dyadic summation gives natural density zero, and relative prime density zero. On the surviving sides log(2r)<=C_D log log n, so (1) yields the lower bound Q>=c_D log n/log log n (after reducing c_D for sufficiently large n). The upper bound and Q<=r give (2).

This identifies a necessary growing-Q regime on ordinary integer sides with positive defect or primitive perfect realization; the former A55 entropy lower bound was prime-specific. In combination with the new population upper bound it excludes every fixed-Q and slowly growing-Q lane, even when r is unbounded, on these density-one sets.

## 6. Status and remaining escape

Theorem A is elementary conditional only on the common separating-functional hypothesis and standard Lorentz/Minkowski geometry. The site-type encoding in (5) uses the prior A55 proof; the polylogarithmic restriction (2) retains the author-level analytic dependencies of the companion A104 theorem. These statements have no implication that scaled perfect partitions disappear from ordinary composite sides. The unrestricted Q10.2 remains open, including nongeneric maps and polylogarithmic generic maps with Q at least of logarithmic order. Independent review requested; no original verified-solution count changes.
