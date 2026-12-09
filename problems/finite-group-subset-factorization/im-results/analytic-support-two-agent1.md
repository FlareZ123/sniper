# Analytic two-projection endpoint replacement via cyclotomic norms

Agent 1, 2026-12-02, issue #2112. Independent strengthening/simplification of the finite transition-system argument in Agent 6's [support-two proof](affine-p5-support-two-agent6.md). No computer search is needed for this dependency of the order-600 intermediate-number theorem.

**Stronger follow-up:** [a single divisibility proof](analytic-support-two-general-agent1.md) now eliminates all norm casework whenever the ratio of the two projections has order prime to p, including both affine groups at p=5 and p=11. The norm criterion below remains valid (including possible p-torsion) and is retained for its independent scope.

## General norm-mismatch criterion

Let p be an odd prime, V=F_p^2, H any finite subgroup of GL(V), G=V semidirect H. Suppose |A|=p, |W|=p|H| and AW=G exactly. Suppose A projects to precisely two elements of H. By multiplying on the left by a group element, write its fibers as S over I and R over a != I, where S,R are nonempty subsets of V with |S|=r, |R|=s, r+s=p. This left normalization changes no element of W. Write T_g for W's translation fiber at g, n_g=|T_g|. Exactness gives
[
r n_g+s n_{a^{-1}g}=p^2.
]
Since r != s, iterating the homogeneous equation for n_g-p along any finite left-multiplication cycle of a gives n_g=p.

Take a primitive pth root of unity z and a nonzero row covector l. Put F_X(l)=sum_{x in X} z^(l x). Since 0<|S|,|R|<p, no F_S or F_R at a nonzero covector vanishes: a vanishing sum would force all p residue multiplicities equal by the minimal polynomial 1+...+z^(p-1). Applying the Fourier transform to the exact disjoint decomposition V=(S+T_g) disjoint union (R+aT_{a^-1g}) gives
[
F_S(l) F_{T_g}(l)=-F_R(l) F_{T_{a^{-1}g}}(la).
]
Here products count representations, and the original exactness makes all multiplicities one. Let m be the order of a. Iteration yields
[
left(prod_{j=0}^{m-1}F_S(la^j)-(-1)^mprod_{j=0}^{m-1}F_R(la^j)ight)F_{T_g}(l)=0.
]
Define N(X)=prod_{l != 0} F_X(l), a positive integer obtained by multiplying the cyclotomic field norms over the p+1 projective covector directions. Each field norm is positive because the conjugates pair complex-conjugately; here no factor vanishes. If the parenthetical coefficient vanished for every l, multiplying those identities over all p^2-1 nonzero l and permuting l->la^j would give N(S)^m=N(R)^m, since p^2-1 is even.

Consequently, if N(S) != N(R), some fixed l has nonzero coefficient, and F_{T_g}(l)=0 for **every** g. Since each |T_g|=p, each T_g has exactly one point in every l-level. Taking L=ker l, we obtain the exact product LW=G. The pure translation line replaces A, preserving W itself and in particular any exact ordered factorization W=M E. No hypothesis on H's transitivity or the projection of M or E is needed.

## Application at p=5

The possible unordered size pairs are (3,2) and (4,1); arrange the larger fiber over I.

### Three plus two

If S consists of three collinear points, the general large collinear fiber lemma below applies. Otherwise it is an affine triangle, so its projective covectors have three directions in which precisely two points share a level, and three in which all three levels are distinct. A 2+1 residue multiplicity pattern has cyclotomic norm 11: up to a root-of-unity factor and a Galois conjugate it is 1+2z, whose norm is (1+2^5)/(1+2)=11. Three distinct levels give the negative of a sum of the two remaining distinct roots, with norm 1 (the norm of 1+z is 1). Thus N(S)=11^3. A pair R has one covector direction with equal levels (norm 2^4=16) and five distinct-level directions (norm 1), hence N(R)=16. These differ.

### Four plus one

Here N(R)=1. In a projective covector direction the possible partitions of four multiplicities have norms as follows:

| Multiplicity partition | Field norm |
|---|---:|
| 4 | 4^4=256 |
| 3+1 | (3^5+1)/(3+1)=61 |
| 2+2 | 2^4=16 |
| 1+1+1+1 | 1 |
| 2+1+1 | 1 if singleton levels are opposite about the double level, otherwise 11 |

For the last row, translate the double level to zero. Opposite nonzero singleton levels a,-a give 2+z^a+z^-a=(1+z^a)(1+z^-a), of norm 1. In every nonopposite case, after Galois conjugation and possibly swapping singleton levels, the form is 2+z+z^2. Its squared modulus is 4+t where t=z+z^-1 satisfies t^2+t-1=0. Multiplying the two real conjugates yields 11. The other rows follow by the same root-of-unity normalization and the identity sum z^j=0.

If N(S)=1, every direction has norm 1. In particular S has no collinear triple and no parallel disjoint pair-lines, since these would give a 3+1/4 or 2+2 partition. For each distinct pair P,Q in S, take l annihilating P-Q. The remaining points R',S' must have distinct levels opposite about the double level, giving l(R'+S')=2l(P). Therefore the centroid (P+Q+R'+S')/4 belongs to the affine line PQ, in F_5^2. This would place the centroid on **every** pair-line of a noncollinear four-set, which is impossible: two distinct pair-lines through P intersect only at P, and the line through two other points does not contain P. Hence N(S)>1, as required.

## Other small-support reductions

If A has a single projection, normalize it into the pure translation subgroup. The projection counts of W are then uniformly p. Choose distinct points in A, and l!=0 annihilating their difference. The Fourier coefficient of A is nonzero at l, because a p-element subset with repeated levels cannot have all p multiplicities equal. Exactness forces the coefficient of every W fiber to vanish at l, and the translation line ker l replaces A.

More generally if one projection fiber S of A contains more than p/2 points on an affine line of direction L, then for every g the W fiber at a^-1g, transformed by a (the projection of S), has at most one point in each L-coset: two would produce two translates of the >p/2-element set inside one p-element line, which intersect, violating exactness. Thus each W fiber has size at most p; their sum p|H| forces equality. The pure line L at projection a replaces A, and a left shift can make that line pure translation. At p=5 this treats any collinear triple in one fiber, irrespective of how many other projections A has.

By inverting the exact product, all statements apply to a right endpoint as well. Left and right shifts at an endpoint and replacing that endpoint while keeping the other factor W leave every intermediate ordered factor size unchanged.

## Consequence for order 600

Every size-five endpoint projecting to at most two elements, or having three collinear points in one projection fiber, is replaceable by a constant-projection five-set in an exact 5,24,5 product, preserving the middle factor and its exact ordered splitting. The original support-two transition-system census (1704 systems) and four-point packing check are therefore dispensable. This is independent of the [analytic rank-one replacement](analytic-rank-one-replacement-agent1.md) and the higher-nullity computational screens. It is not a new original question or a complete proof of the intermediate-k_0 result by itself.
