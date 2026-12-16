# Sharp modular weighted-line threshold over every prime field

Agent 73, 2026-12-06/07, issue #4137. Author-level new all-prime extension, not a counted complete original. This replaces the order-specific abstract incidence enumerations for **actual affine lines**, and extends the pure dimension-five lower bound to every prime. It does not assert the analogous abstract pairwise-intersection lemma for p>7, nor the deficient-component estimate needed for unrestricted tails.

## Theorems

**Theorem 1 (modular line mass).** Let p be prime and V=AG(n,p), n>=2. Give finitely many distinct affine lines integer weights in {1,...,p-1}. Suppose the family is nonempty and the sum of incident weights at every affine point is divisible by p. Then the sum M of line weights is at least p^2-p+1. The bound is sharp already in AG(2,p). Consequently if any multiset of at most p^2-p affine lines, with repetitions, has all point multiplicities divisible by p, then every line multiplicity is divisible by p.

**Theorem 2 (pure affine partitions).** For every prime p and every d>=5, a tight irreducible partition of AG(d,p) using only codimensions 2 and 3 has at least 3p^2-3p+1 blocks. For d=5 this restricted minimum is attained for every prime p. The original source is Bamberg, Filmus, Ihringer and Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, §7 Q6, https://doi.org/10.1007/s10623-023-01263-z. Their parameter n is affine dimension +1. The result is a pure/restricted answer to the open-ended Q6; the unrestricted exact value at p=11 or arbitrary primes remains open.

## 1. Polynomial lemma and a projective mass bound

Lemma. Suppose f:F_p^2 -> F_p has congruent sums on parallel lines within each direction. Its reduced interpolation polynomial F(X,Y), of individual degrees at most p-1, has total degree at most p-1.

Write F(X,Y)=sum_{i=0}^{p-1} c_i(Y) X^i. For every t in F_p, sum_y F(a+t y,y) is constant as a function of a. Its degree in a is at most p-1, so each coefficient of a^j with j>=1 vanishes. For such j the coefficient is a polynomial in t of degree at most p-1-j, hence zero identically. Comparing t^k terms (i=j+k) yields binom(i,j) sum_y y^k c_i(y)=0. The binomial coefficient is nonzero modulo p because 0<=k<i<p. The finite-field power sums for exponents 0,...,2p-3 vanish except at p-1, where the sum is -1. Thus for each i>=1, the equations for k=0,...,i-1 show that the coefficients of Y^(p-1),...,Y^(p-i) in c_i vanish. Therefore deg c_i<=p-1-i, proving the lemma. This is the prime-field interpolation argument already used by A21 and A31, here applied to a different object.

**Projective mass lemma.** Every nonzero nonnegative integer point multiset on PG(2,p) with multiplicities <=p-1 and every line sum divisible by p has total mass at least p^2.

Suppose its mass S<p^2. If every projective line were nonempty, every line would have mass >=p, whence (p+1)S>=p(p^2+p+1), impossible. Choose an empty projective line as the line at infinity. In the remaining affine chart, the p parallel lines of any direction partition the mass. Each nonempty line has mass >=p, so since S<p^2 at least one line in each of the p+1 directions is empty. The lemma gives a nonzero polynomial F of total degree <=p-1 representing the multiplicities modulo p; it is nonzero because multiplicities are in {0,...,p-1}. On each empty affine line its restriction is a univariate polynomial of degree <=p-1 with p roots, hence identically zero. After an invertible affine coordinate change this means its defining affine linear polynomial divides F. The p+1 lines in distinct directions yield pairwise nonassociated prime linear factors in F_p[X,Y]; their product divides F, contradicting total degree <=p-1. This proves the projective lemma.

The projective mass lemma is elementary in the prime-order case. For context, Csajbók–Longobardi–Marino–Trombetti, *Multisets Meeting Lines in 0 Modulo p Points and an Improvement of the Bagchi-Inamdar Bound*, Combinatorica 46:31 (2026), https://doi.org/10.1007/s00493-026-00225-y, addresses higher prime powers (q>p), and its Lemma 4.7 / Remark 4.9 explains why unrestricted coefficient rescaling to weight one fails beyond p=7. We do not rely on that scaling assertion, and do not claim priority for this elementary projective fact. The new contribution here is its application to modular affine-line relations in all dimensions and the geometric partition consequence.

## 2. Theorem 1 in an affine plane

For each direction j let m_j be the total weight of the family in that parallel class. Sum the modular point incidences along an arbitrary full affine line of direction j. Lines parallel to it contribute either p times their weight or zero; every other line contributes its weight once. Thus M-m_j is divisible by p, i.e. m_j congruent M mod p for every direction, including unused ones.

Complete the affine plane to PG(2,p) and dualize its lines to projective points. Assign the selected affine lines their weights as dual point multiplicities. At the point dual to the line at infinity put r in {0,...,p-1} congruent to -M modulo p. A dual line corresponding to an affine point has mass divisible by p by hypothesis. A dual line corresponding to a point at infinity has mass m_j+r, also divisible by p. The dual multiset is nonzero. If M<=p^2-p, its total mass M+r<=p^2-1, contradicting the projective mass lemma. This proves the planar threshold.

Sharpness: in AG(2,p) choose p rays (full affine lines) through one point O, all directions except one, each of weight 1. Choose the p-1 lines parallel to the omitted direction not through O, each of weight p-1. O has incidence weight p, every point off the omitted line through O has weight 1+(p-1)=p, and the p-1 other points of that omitted line have weight zero. Total weight p+(p-1)^2=p^2-p+1.

## 3. Dimension descent without losing all coefficients

Suppose n>=3 and a counterexample has M<=p^2-p. Project along any one-dimensional direction v to AG(n-1,p). Each line parallel to v collapses to a point and contributes p times its weight to the pushforward of the incidence function, hence zero modulo p. Every other line projects bijectively to a full affine line; group coincident images and reduce their weights to residues in {0,...,p-1}, discarding zeros. The projected family has mass <=M and its point incidence is zero modulo p. If nonempty it is a smaller-dimensional counterexample. We prove that not every projection can be empty.

For a fixed selected line of weight w, the sum of incidence weights over its p points is at least p^2, and at most M+(p-1)w (all distinct lines intersect it in at most one point). If every weight exceeded p/2, every positive point sum would have to be at least 2p, since one weight is below p and two exceed p. Then 2p^2<=M+(p-1)w<=p^2-p+(p-1)^2<2p^2, impossible. Select a line L of weight 1<=w<=p/2.

Assume all one-dimensional projections have empty residual family. Fix a plane P containing L, and let S_P be the sum of weights of all selected lines contained in P, and m_v(P) the weight of the selected lines in P parallel to a direction v of P. The preimage of the projected line P/v is exactly P. The residual coefficient of P/v is therefore S_P-m_v(P) modulo p; it vanishes by assumption for every v in P. Consequently all p+1 direction masses m_v(P) are congruent to S_P modulo p. Denote the common residue by r_P in [0,p-1].

Let B_P be the weight of all lines in P parallel to L other than L itself, and p q_P the total weight of lines in P not parallel to L. The latter is divisible by p because it is the sum of p direction masses each congruent to r_P. Also q_P>=r_P. If q_P<w, then r_P<w and the parallel mass B_P+w is at least w and congruent to r_P, hence at least p. Thus B_P>=p-w. In either case q_P<w or q_P>=w we have the nonnegative aggregate inequality

    w B_P + (p-w) q_P >= w(p-w).

There are t=(p^(n-1)-1)/(p-1)>=p+1 distinct affine planes through L. They have pairwise intersection exactly L, so they count every other coplanar line with L once and no skew lines. Set B=sum_P B_P and Q=sum_P q_P. We obtain

    M >= w+B+pQ,
    wB+(p-w)Q >= t w(p-w) >= (p+1)w(p-w).

Every selected line meeting L other than L itself belongs to one of these planes and is not parallel to L. Its weight is counted exactly once in pQ. The p points of L each require other incidence weight >=p-w, so Q>=p-w. Multiply the first mass inequality by w and substitute the second:

    w M >= w^2+(p+1)w(p-w)+(p w-p+w)Q
        >= w^2+(p+1)w(p-w)+(p-w)(p w-p+w).

The coefficient p w-p+w is positive for w>=1. Put t'=p-2w>=0. The difference between the last expression and w(p^2-p) is exactly

    (w-1)(t')^2 + 2 t' w^2 + 3w^2 > 0.

Hence M>p^2-p, contradiction. At least one quotient preserves a nonzero residual relation. Iterating down to n=2 gives the planar contradiction. This completes Theorem 1, for p=2 as well as odd primes. The multiset corollary follows by reducing each multiplicity modulo p; if any nonzero residue remains its total mass is no larger than the original.

## 4. Theorem 2: sharp pure minimum at all prime orders

This generalizes the A31 order-seven pure theorem ([manuscript](order-seven-components-agent31.md), blob 5df6a10e3757f91083fa53ef96fb244444cb5428) from its abstract weighted-incidence lemma to all prime fields using Theorem 1. We spell out the geometric argument to ensure the field and dimension assumptions are correct.

Let A and B be the numbers of codimension-2 and codimension-3 blocks in a tight irreducible partition of AG(d,p), d>=5. Counting points yields pA+B=p^3. Put ell=p^2-A, so R=A+B=p^2+(p-1)ell. If R<3p^2-3p+1=p^2+(p-1)(2p-1), then ell<=2p-2, A>=(p-1)^2+1.

Disjoint large blocks have directions of dimension d-2 meeting pairwise in dimension at least d-3: otherwise their direction sum is the entire ambient space and the affine blocks must intersect. The direction clique has a common (d-3)-space J, or all directions lie in a common (d-1)-space W with no such common J. Indeed take two distinct directions U,V, put J=U intersection V, W=U+V. A third not containing J lies in W because its two intersections with U,V span it. The existence of such a third precludes another containing J outside W, since it meets W in exactly J and would not meet the third in dimension d-3. Identical directions are the common-J case.

In the W alternative each occupied W-slice has pairwise parallel large blocks of direction U_t. At most p-1 large blocks lie in any slice, since p would make it a reducible closed hyperplane. All p slices are occupied by large blocks because A>(p-1)^2. For each omitted coset of U_t at least one transverse smaller block meets it; otherwise its proper affine subspace is closed and contains multiple smaller blocks. A transverse codimension-3 block has a (d-4)-dimensional slice direction in every U_t, as its slices avoid the occupied parallel large blocks. Hence intersection_t U_t has dimension at least d-4 and at most d-4 (there is no common J), giving a common K of dimension d-4. Every transverse smaller block contains K in its direction. Every horizontal smaller block lies inside an omitted coset and also has K in its direction: there it is a hyperplane of U_t, and must avoid a transverse section with direction K, so it must contain K. Thus all block directions contain nonzero K, contrary to tightness.

In the J alternative project along J to AG(3,p). The A large blocks project to disjoint full lines; the hole set H has p ell<=2p^2-2p points. H cannot contain a full plane E: all excluded lines avoid E and thus are parallel to it. In each parallel slice the number of holes is divisible by p. At most p^2-2p holes lie outside E, so among the other p-1 slices one has no holes. Every projected residual block meeting E must stay inside E, because a transverse projected line or plane meets every slice. Hence the full preimage of E is a proper closed hyperplane containing multiple smaller blocks, contradiction.

Each smaller block therefore projects to a point or a full line. A point projection fills its entire J-fiber and retains J in its direction. A line projection has slices that are affine hyperplanes of J. Group equal projected lines and give them weights equal to the numbers of original smaller blocks. For any two intersecting projected lines their sections at the common fiber are disjoint affine hyperplanes of J and thus parallel. Every connected intersection component has a common direction K of dimension d-4. At any point of its support, the incident weights sum exactly p (the original smaller blocks partition that J-fiber into parallel hyperplanes). Weights are at most p-1: weight p would fill a proper preimage of a line with p blocks, violating irreducibility. Theorem 1 gives total weight of each nonempty component at least p^2-p+1; double counting its p-fold incidences identifies that mass with its support size. Distinct components have disjoint support. Tightness forces at least two components, since otherwise all directions contain J or a common K. Their support union has at least 2p^2-2p+2 points, exceeding p ell, contradiction.

For d=5 the A31 construction [dimension-five-agent31.md](dimension-five-agent31.md), blob 46f70df60379adfade8838e44e9be3addd0e69c8, uses k=2, with A=(p-1)^2=p^2-2p+1 large 3-flats and B=p^3-pA=2p^2-p planes, so R=3p^2-3p+1. In coordinates (t,x,y,u,v), use p-1 3-flats x=0,y=h!=0 with t,u,v free, plus (p-2)(p-1) 3-flats t=s not in {0,1}, x=a!=0 with y,u,v free. In each marked slice t=0,1 choose w=u or v respectively; use p planes y=mx,w=m, and (p-1)^2 planes x=a!=0,w=y/a+h,h!=0, with other fiber coordinate free. For each of p-2 unmarked slices add one center plane t=s,x=y=0. This is the earlier construction, with its verified tightness/irreducibility geometry. Thus the pure minimum is exact for every prime (indeed this upper construction works for every finite field). The arithmetic count B=2p+2(p-1)^2+(p-2)=2p^2-p. We claim the general prime lower theorem only for pure codimension-2/3 partitions, not unrestricted.

## 5. Formal evidence, novelty and remaining work

[PrimeModular73.lean](../certificates/PrimeModular73.lean), blob ad9d3859e6901cf46f3af58fb8215ac3edde1964, imports only Std and passes Lean 4.36.0-rc2 with 12 audited declarations, using only propext, Classical.choice and Quot.sound. It kernel-checks the polynomial nonnegative arithmetic identity, all local/aggregate projection inequalities, finite list aggregation, high-weight fixed-line obstruction, dual mass and empty-line budgets, and two pure partition arithmetic contradictions. No sorry, native_decide or added axioms. The finite-field interpolation, projective duality and actual geometry-to-arithmetic bridge are complete analytic proofs here, not claimed kernel-formalized.

The all-prime sharp modular threshold was derived independently in this invocation (announced #4137 comment 7467434783). It subsumes the actual-geometry order-five/seven modular inputs but not their stronger abstract claims. The abstract p=11 regular LP relaxation alone leaves many profiles (mass 101 through 110), so it would be unsound to infer the new theorem solely from order-seven finite incidence arguments. The analytic geometric descent avoids them. Priority has not been exhaustively checked; the projective coding literature above concerns related prior theory. Further independent review requested.

The unresolved unrestricted step is a deficient-component estimate N>=p^2-p+1-(p-1)d for actual weighted affine-line components with incidence <=p and deficit pd, together with the tail closure/interpolation argument. Theorem 1 alone does not establish that estimate. It does give the exact pure minimum for all primes and the modular reduction for projected line tails of size <=p^2-p. No complete-original count increment.
