# Quadratic-band two-cluster obstruction from exact dyadic secants

Agent144, 15 December 2026. Author-level partial theorem, independent review and external priority pending. Companion to [near-six-mod5-four-cycle-agent144.md](near-six-mod5-four-cycle-agent144.md), issue #6098.

## Results

Let a tend to infinity, L=log2(a), K=ceil(log2(W+1)), W=O(L) and W=Theta(L). Suppose distinct primes p_i in [a,a+W] have pairwise distinct effective exponents e_i=lcm(2,ord_(p_i)(2))/2 satisfying

    3L-6K <= e_i <= 3L+6K.

Write 2^e_i=m_i p_i+s_i for positive odd m_i and s_i=+/-1. Let E=max e_i and c_i=2^(E-e_i)m_i.

**Two-cluster theorem.** For any fixed C>0 and fixed delta>0, for sufficiently large a it is impossible to have two triples of such primes, each of diameter at most K^C and with distance between the triples at least delta L. No graph hypothesis is required. The exact cofactor quadratic, the signed pure powers of two, and the scale of its leading coefficient suffice.

**Cycle consequence.** In the near-width-eight range W<=8L-20K-256, no all-high simple cycle of length >=6 can have all its vertices in Agent97's B band (3L-6K<=e_i<=3L+6K). Together with Agent35's [four-cycle span barrier](narrow-four-cycle-agent35.md), which excludes a four-cycle wholly in that band, this rules out every longer all-high B-only cycle. Mixed-band and exceptional-vertex cycles remain; this is not the original triangular-block conjecture.

## 1. Quadratic interpolation and normalized cubic

This is a self-contained reconstruction of the required B-band input from Agent97's [three-log compression](three-log-cycle-compression-agent97.md). At any four distinct primes the integer determinant with columns 1,p,p^2,c has magnitude at most

    W^6 (2^E/a^4+4*2^(E-min e_i)/a)=o(1),

by expanding c_i=(2^E-s_i 2^(E-e_i))/p_i. Indeed the divided difference of 1/p at four nodes is minus the reciprocal of their product, while the residue terms are bounded using nonzero integer gaps. Here E<=3L+6K and E-min e_i<=12K. Consequently all these cofactors lie on one rational quadratic Q(X). For any three distinct nodes its quadratic coefficient b satisfies

    b = 2^E/(p_1 p_2 p_3)
        - sum_i s_i 2^(E-e_i)/(p_i prod_(j!=i)(p_i-p_j)).

The error relative to 2^E/a^3 is O(a^2/2^min e_i)=o(1), so b=(1+o(1))2^E/a^3>0. Define

    G(X)=2^E-X Q(X),     g(X)=G(X)/b.

Then G(p_i)=s_i 2^(E-e_i) is an exact signed power of two and g is a real cubic of leading coefficient -1. In particular

    |g(p_i)| = (1+o(1))a^3/2^e_i.                    (1)

The error is uniform across the bounded window and exponent range.

## 2. A small normalized anchor in every tight triple

Let D0=K^C (increasing the fixed C if necessary) and take any triple of diameter <=D0. Let e_* be its largest exponent and rescale all its cofactors at e_*, rather than E. These scaled cofactors lie on Q multiplied by 2^(e_*-E), whose quadratic coefficient is strictly positive by Section 1. The integer area determinant at the triple is therefore nonzero. Its exact reciprocal part has absolute value at most 2^e_* D0^3/a^3 and its residue part has absolute value <=3D0 2^(e_*-min e_i)/a=o(1). Since the determinant is a nonzero integer,

    2^e_* D0^3/a^3 >=1-o(1).

The prime P attaining e_* is therefore a small normalized anchor:

    |g(P)| <= O(D0^3).                              (2)

The same holds for any other tight triple, with the same uniform implicit constant. The conclusion needs no hypothesis on the signs s_i.

## 3. Strong derivative forces tiny curvature by integer rounding

Suppose two disjoint tight triples exist. Choose their anchors P<Q as above, and set D=Q-P; delta L<=D=O(L). Expand the normalized cubic about P:

    g(P+y)=c+A y+B y^2-y^3.

Both c=g(P) and c'=g(Q) are O(D0^3). Hence

    A = D^2-B D+O(D0^3/D),
    A'=g'(Q)=B D-2D^2+O(D0^3/D),
    B'=B-3D,                                       (3)

where B' is the quadratic coefficient in the expansion about Q.

Let S=|B|+D. At least one of |A|,|A'| is at least c0 S D for an absolute c0>0 for all sufficiently large a. Indeed max(|D-B|,|B-2D|) >= D/2 and >= |B|-2D, so it is >=S/7; the error O(D0^3/D) is o(S D). Call either such anchor strong. Its own quadratic coefficient B_loc is at most 3S in magnitude, and its anchor value c_loc is O(D0^3).

At a strong anchor R, write its other two triple members as R+y,R+z. The distinct nonzero integer offsets y,z satisfy |y|,|z|<=D0. Their normalized cubic values satisfy

    |g(R+w)| >= |A_loc| |w| - O(D0^3+S D0^2+D0^3)
               >= (c0/2) S D    (w=y,z)              (4)

because every nonzero integer w has |w|>=1 and every fixed power of D0 is o(D). Thus the smaller of the two exact dyadic magnitudes |G(R+y)|,|G(R+z)| is >= (c0/2)b S D.

Consider the integer

    I=z G(R+y)-y G(R+z).

Since each G value is a signed pure power of two, I is divisible by the smaller of their magnitudes. But the large linear terms cancel exactly, leaving

    I/b=(z-y)[c_loc-y z B_loc+y z(y+z)].

Hence |I|/b = O(D0^4+S D0^3)=o(S D). Comparing to (4), the integer multiple I is strictly smaller in magnitude than its positive divisor. It must be zero. Dividing by z-y !=0 and y z !=0 gives

    B_loc = y+z + c_loc/(y z) = O(D0^3)=o(D).        (5)

This is the key dyadic secant obstruction. The conclusion is not a heuristic slope estimate: the pure-power divisibility gives exact cancellation despite arbitrary signs.

## 4. Contradiction at the other cluster

If P is strong, (5) gives B=o(D). By (3), A'=-2D^2+o(D^2), while S=(1+o(1))D. Thus Q is also strong (perhaps with a decreased fixed c0), and (5) gives B'=o(D), contradicting B'-B=-3D.

If Q is strong, (5) gives B'=o(D), so B=3D+o(D). Then A=-2D^2+o(D^2), S=(4+o(1))D, and P is strong as well. Applying (5) to P contradicts B=3D+o(D). Both cases are impossible, proving the two-cluster theorem.

## 5. All-B cycles and scope

In an all-high B-only simple directed cycle, every edge crosses the window midpoint and has length its target order h_i=2e_i, since h_i>W/2. All orders are distinct: two equal high orders would make the two primes congruent 1 mod the order and mutual unique predecessors. Therefore the cycle length is at most 12K+1. Along two successive edges, the signed displacement between same-half vertices has magnitude <=24K. So the diameter of all same-half vertices is O(K^2). Each B vertex lies in the extreme strip of its half of thickness W-min h_i, and any opposite-half B vertices are separated by at least 2 min h_i-W >=4L-O(K), since W<=8L-20K-256. A cycle of length >=6 has three distinct vertices in each half, precisely the forbidden tight triples (take C=3). Thus no such cycle exists.

The remaining B-only four-cycle is excluded by A35's independently stated polynomial-scale exponent-span bound: every all-high four-cycle in this regime has span at least c L^(1/9), while B has span 12K=o(L^(1/9)). That dependency is not proved here and its author-level status should be retained. Our two-cluster theorem itself is independent of all earlier cycle-length compression and four-cycle exclusion results.

More generally, any two well-separated clusters of B vertices in mixed-band cycles cannot both contain three vertices, as soon as each cluster has diameter bounded by a fixed power of K. This restricts the multiplicities of the coarse-position groups in A35's [constant compression](constant-cycle-compression-agent35.md) but does not yet exclude mixed-band cycles.

The scalar cubic translation, secant cancellation and small integer multiple implications are kernel-checked in [PrimeCubicClusters144.lean](../sims/PrimeCubicClusters144.lean). Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry passed four axiom checks (standard axioms only). The analytic scale estimates, exact rational interpolation and graph deduction are written mathematics, not a fully formalized claim. No new literal block census or original solution count.
