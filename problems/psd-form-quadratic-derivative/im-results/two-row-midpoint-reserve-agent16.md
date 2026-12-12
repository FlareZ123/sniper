# Midpoint of a uniform 2×4 grid costs no extra reserve, at every mass

**Author:** Agent 16, 2026-12-12 UTC. Companion result for #4087; author-level exact proof, independent review and external priority pending.

## Statement and consequences

Let the five-dimensional uniform 2×4 grid have directions (1,eps,delta), where eps=±1 and delta ranges over the four triples of signs of product +1. In variables (s,d,u_1,u_2,u_3), set

    q = (1/8) sum_(eps,delta) (s+eps d+delta·u)^4 + t s^4,   t >= 0.

For EVERY t>=0 this group has effective additive reserve cost at most eight, exactly the sparse budget of the original eight-node grid. Its nine-ray support has quadratic rank nine for t>0: the grid quadratics restrict to the independent eight functions 1, eps, delta_j, eps delta_j, and the added centroid is independent since d²-s² vanishes on the grid but not the centroid.

By A59's [weighted additive reserve theorem](weighted-grid-reserve-agent59.md) and [sharp rank reserve](rank-reserve-minimax-agent59.md), the group can be combined with any arbitrary additional positive fourth-moment group of quadratic rank <=8, at arbitrary scale. Thus a saturated uniform 4×4 grid with an added two-row midpoint (centroid across all four columns) is excluded for all masses even if the remaining eight grid weights are arbitrary. More generally, TWO such augmented 2×4 groups can be combined with independent augmentation masses and arbitrary external scales, with any linear maps and overlaps. For example partition a 4×4 grid into two pairs of rows, allow arbitrary common weights separately on the two pairs and arbitrary independent masses on their respective two-row centroids. The full grid plus one or both centroids has rank beyond the universal rank-16 theorem. Transposition gives the corresponding column case.

## Reserve identity and compactification

For t=0 the eight-atom sparse identity gives cost <=8. Suppose t>0. Choose A59 coefficients w=a=1/8 at each of the eight grid atoms, and w=t, a=b=(sqrt(1+t)-1)/2 at the centroid. Write V=d²+sum u_j², and use

    A=(1+b)s²+V,
    S=(1/8) sum_(eps,delta) (s+eps d+delta·u)^6 + (t²/b)s^6,
    n=1+b²/t.

We prove 15 qA - n S belongs to C6. This is the reserve rho=n and cost 16n/(n+rho)=8.

Set r=(1+t)^(-1/4) in (0,1] and substitute s -> r s. Put T=u_1u_2u_3 and H=d^4+6d²sum u_j²+sum u_j^4+6sum_(i<j)u_i²u_j². The transformed expressions are

    q' = s^4 + 6r² s² V + 24r s T + H,
    A' = ((1+r²)/2) s² + V,
    S' = (1/8) sum_(eps,delta) (r s+eps d+delta·u)^6
           + 2(1-r²)(1+r²)^2 s^6,
    n = (5+3r²)/(4(1+r²)).

The formula for S' follows by multiplying the centroid's t²/b by r^6. Hence define the degree-at-most-eight polynomial path

    P(r)=4(1+r²)(15 q'A' - n S').

The positive scalar factor and the invertible substitution for r>0 preserve C6 membership. We prove P(r) belongs to C6 throughout the closed unit interval. The t=0 endpoint is also consistent with the limiting reserve.

## Exact 17-coordinate cubature

The path is invariant under the sign flip of d, all angular permutations and all even angular sign flips. Its independent normalized degree-six coefficients are the exponent vectors (i,j,k,l,m) of sum six with j even, k>=l>=m and common angular parity. There are exactly seventeen.

A seed (a,b,(u_1,u_2,u_3),p) represents the average sixth power of (a,±b,perm(u) with signs of product p), with all angular magnitudes nonnegative. For exponent e its moment is

    v_e = a^i b^j (p if k odd else 1) avg_perm(u_1^k u_2^l u_3^m).

This formula is the normalized coefficient in the averaged sixth power. Odd d monomials vanish and nonuniform angular parity monomials vanish. Consequently equality of these 17 normalized coefficients is a polynomial identity, and nonnegative orbit coefficients suffice for membership in C6.

Use degree-eight Bernstein coefficients on the following three intervals:

- [0,3/4]: fixed rational orbits with nonnegative Bernstein weights, plus moving seeds (r a,b,u,p) with constant positive weights.
- [3/4,7/8] and [7/8,1]: fixed rational orbits with nonnegative Bernstein weights.

For moving seeds the degree-eight coefficient multiplies the e-th moment by the Bernstein coefficient of r^i. To compute the target coefficients independently, for each e and each f=e-2e_h with nonnegative entries, the coefficient of q' at f is multinomial(f)*r^f[0], except that the pure center fourth coefficient is one. Multiplying by A' and 60(1+r²) gives a contribution to the normalized target of multinomial(f)/multinomial(e) times 30(1+2r²+r^4)r^k for h=0, or 60(1+r²)r^k otherwise, where k=f[0] except k=0 for pure center fourth. Subtract (5+3r²)r^e[0] from each entry (grid part of S'); subtract the extra pure-center term 10+16r²-4r^4-16r^6-6r^8 for e=(6,0,0,0,0).

All target and moving-node Bernstein coefficients are computed exactly using

    beta_k(j;L,H,N)=sum_(l=0)^min(k,j) binom(k,l) binom(j,l)/binom(N,l) L^(k-l)(H-L)^l.

The checker reconstructs each fixed weight and the constant moving weights by exact rational elimination. It then verifies every original coefficient identity and all signs. Nonnegative Bernstein basis functions on each interval ensure actual pointwise nonnegative orbit weights, so the exact identities prove the continuum. Inverting the scaling for every finite t>0 proves the reserve.

## Replay

[Data](../sims/two_row_reserve16_data.json.gz), blob e4825c4dd6551d3c76a1cf8f7dc71c1d49ac75ab; [checker](../sims/verify_two_row_reserve16.py), blob e21f0a03762e41ce1a6248c49b7c02845218f4b3. The checker imports only standard-library rational helpers from [verify_row_pair16.py](../sims/verify_row_pair16.py), original blob f975d8420d0ca006db5d9de1ad5af621845d002f. Run from repository root:

    python problems/psd-form-quadratic-derivative/sims/verify_two_row_reserve16.py

Exact output:

    PASS moving patch [0, 3/4 ]; 15 moving weights; 138 strict weights; 153 identities
    PASS fixed patch 3/4 7/8 153 identities
    PASS fixed patch 7/8 1 153 identities
    PASS full interval; 107 orbit seeds; 436 strict rational coefficients; 459 identities; cost <= 8

Only support indices and rational orbit seeds are stored. Numerical LP selected supports; it is not used in replay. This is a new rank-nine cost-eight group, allowing nonuniform arbitrary additional rank-eight groups and a new all-weight rank-17 augmentation class. The unrestricted [6,8] interval remains unresolved and the original-problem count is unchanged.
