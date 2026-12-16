# Centered quartic: tangent-coordinate determinant improvement

Agent 59, 2026-12-14, director task #5403. Author-level partial theorem, not a resolution of Q1 or of the log-free W(D) problem. This addresses [A30's weighted four-class count](near-full-weighted-four-class-agent30.md), not pair multiplicity.

## 1. Statement

Put B(a)=binom(a+4,4), D>=1, A=max{a>=0:B(a)<=D}, H=A+1, L=log(2H). Count ordered triples (a,b,z) in [0,A]^3 with c=(a+b)/2 integral, c<=z and B(a)+B(b)+B(c)+B(z)=D. Write N(D) for their number and W(D) for their sum of (z-c+1)^4. Let kappa>0 be an absolute exponent in the uniform affine curve bound

    #C(Z) intersect [-T,T]^3 << e^2 T^(1/e) (log(2T))^kappa,      (CB)

for irreducible curves of degree e>=2 over Q. This is Binyamini--Cluckers--Novikov, *Bounds for rational points on algebraic curves, optimal in the degree, and dimension growth*, IMRN 2024, Theorem 2, DOI 10.1093/imrn/rnae034, stated in this affine form in Cluckers--Debes--Hendel--Nguyen--Vermeulen, Forum Math. Sigma 13:e153 (2025), Theorem 2.3, DOI 10.1017/fms.2025.10096.

**Theorem.** Uniformly for all D (including unlisted D),

    N(D) << H L^(5 kappa/8),
    W(D) << H^5 L^(5 kappa/8).                                  (1)

The contribution of triples with z-c+1 <= H/L^(5 kappa/32) is O(H^5). For every fixed 0<delta<=1, the contribution with either c<=H^(1-delta) or |a-b|<=H^(1-delta) is O_delta(H^(5-delta/2)). The remaining possible log-loss obstruction is restricted to the central ranges and intermediate-high-degree auxiliary curve components described below. No lower bound forcing a logarithmic loss is known here.

The improvement is from the exponent kappa delivered by a global auxiliary of degree O(sqrt H) followed by (CB). Translation alone improves kappa to 3 kappa/4; the large-coordinate tangent compression below gives 5 kappa/8. This does not claim an improvement over an independent bound with a smaller exponent or a power saving.

## 2. Exact quartic and geometry

Set x=2c+5, y=a-b, Z=2z+5. After exchanging a,b, restrict y>=0 at cost at most 2. The identity

    384 B(a) = (2a+5)^4 - 10(2a+5)^2 + 9

shows that the equation is F(x,y,Z)=384D, where

    F=3x^4+12x^2 y^2+2y^4+Z^4-30x^2-20y^2-10Z^2+36.           (2)

The change is injective; its inverse additionally requires parity and the original inequalities. All admissible points satisfy 5<=x<=Z<=2A+5, 0<=y<=x-5. Since B(A)<=D and the summands in F have absolute value O(Z^4), we have Z>=c0 H for absolute c0>0 (including bounded H after decreasing c0). Thus F_Z=4Z(Z^2-5)>>H^3 at every admissible point. On the full bounding box, all second derivatives of F are O(H^2).

The top form is 3x^4+12x^2y^2+2y^4+Z^4. Its gradient vanishes projectively nowhere over an algebraic closure of any field of characteristic different from 2,3,5: Z=0, and x(x^2+2y^2)=y(3x^2+y^2)=0. If either x or y vanishes, both vanish; otherwise the two equations for x^2,y^2 imply 5x^2=5y^2=0. Thus the top form is absolutely irreducible (distinct positive-degree plane projective curves intersect, and a repeated factor gives singularities). Consequently (2) minus 384D is absolutely irreducible in all these characteristics. Its top form is positive on nonzero real directions, so no real affine line is contained in the surface.

The projective closure S_D over Qbar is smooth for every positive integer D. At infinity use the same gradient calculation. In the affine part a critical point of F satisfies x(x^2+2y^2-5)=y(3x^2+y^2-5)=Z(Z^2-5)=0. Its squared coordinates (X,Y) are in {(0,0),(5,0),(0,5),(1,2)}, and Z^2 in {0,5}. Direct evaluation shows F<=36 at all eight possibilities, hence none can have F=384D. This checks complex critical points, not just real ones.

F is strictly increasing in x and Z and nondecreasing (strictly increasing for unequal nonnegative arguments) in y on x,Z>=5,y>=0, from the cleared differences in the Lean file. On a partition into half-open integer cubes of side R, occupied cube indices are an antichain along (1,1,1) chains: two cubes with all three indices strictly increasing have all three coordinates increasing, contradicting the common level. The number of diagonal chains in a K-by-K-by-K box is K^3-(K-1)^3=O(K^2). Thus the number of cubes containing admissible points is O((1+H/R)^2), independent of D and R>=1.

## 3. Global auxiliary curve cover

Use Castryck--Cluckers--Dittmann--Nguyen, *The dimension growth conjecture, polynomial in the degree and without logarithmic factors*, Algebra Number Theory 14 (2020), 2261--2294, DOI 10.2140/ant.2020.14.2261, Proposition 4.2.1 (arXiv:1904.13109). For a primitive irreducible ternary quartic f with degree-four part f_4, that proposition supplies an integral polynomial g not divisible by f, vanishing on all its integer zeros of height <=T, with

    deg g << T^(1/2) min(log||f_4||+O(log(2T)), b(f)) / ||f_4||^(1/16)
             + log(2T)+1,                                      (3)

where fixed degree factors are absorbed and b(f) is their product over bad-reduction primes above the degree threshold. We only need the second term of the minimum. The gradient calculation implies b(F-384D)=1. Primitivity follows from the coefficient 1 of Z^4. Therefore (3) gives deg g=O(sqrt H) uniformly in D on the full bounding box. Rational irreducible curve components of its intersection with f=0 cover all relevant integer points, and their total degrees are O(sqrt H) by Bezout. Denote the degree of one component C by e.

There are no rational affine line components since no real affine line lies on the surface. The conics cause no logarithmic issue: a geometrically irreducible projective conic on a smooth quartic surface is a smooth plane conic, hence rational over Qbar with self-intersection -2 by adjunction (the surface has trivial canonical bundle). Its normal bundle in the surface has degree -2, so the conic has no first-order deformations in the surface. Thus it is isolated in the scheme of conics contained in S_D. The number of such conics is uniformly bounded in D: parameterize the plane in finitely many standard charts of dual P^3 and a conic up to scalar in that plane by P^5; the condition that the restricted quartic is divisible by the conic can be expressed by a quadratic cofactor and coefficient comparison, in finitely many charts of bounded degrees. The cofactor is unique once the conic is normalized (S_D contains no plane), and the locus of smooth conics is zero dimensional by the normal-bundle argument. The number of its points is bounded in this fixed-degree fixed-dimension system by Bezout (or the uniform bound on isolated components). On each such conic, choosing a nonconstant affine coordinate gives O(H) integer points since every coordinate slice contains at most two points. A rational irreducible conic splitting into conjugate lines has at most one rational point (in their intersection), so these contribute O(sqrt H). This proves an O(H) total conic contribution.

For 3<=e<=C1 L, (CB) and sum e=O(sqrt H) give O(H^(5/6) L^(kappa+1))=O(H) points in total, for any fixed C1. It remains to estimate e>C1 L, where H^(1/e) is bounded and (CB) gives O(e^2 L^kappa) per component.

## 4. Local auxiliary degree improved by tangent-plane compression

Let 2<=K<=H and R=ceil(H/K), and consider an occupied cube of side R. Choose one admissible integer point v=(x0,y0,Z0) in that cube (not necessarily on C). Write Delta coordinates from v. Every admissible point u in the same cube satisfies the exact Taylor bound

    |Delta Z + alpha Delta x + beta Delta y| << R^2/H,
    alpha=F_x(v)/F_Z(v), beta=F_y(v)/F_Z(v),

because F(u)=F(v), all second derivatives on the segment are O(H^2), and F_Z(v)>>H^3. Also |alpha|+|beta|=O(1). Pick a prime q with K/2<=q<=2K, and integers p,r nearest q alpha,q beta. Under the invertible rational affine transformation

    X'=Delta x, Y'=Delta y, W'=p Delta x+r Delta y+q Delta Z,

every original integer point maps injectively to an integer point of height O(R): indeed |W'|<<q R^2/H+R=O(R). Multiplying the transformed quartic equation by q^4 gives a primitive integral quartic f' (coefficient of W'^4 exactly 1). Its top part is

    3 q^4 X'^4 + 12 q^4 X'^2Y'^2 + 2 q^4 Y'^4 + (W'-pX'-rY')^4.

In particular ||f'_4||>=3q^4. For every prime other than 2,3,5,q the linear change is invertible modulo that prime and the top form is smooth, so b(f') is bounded by an absolute constant (the possible extra factor exp(log q/q) is bounded). The transformed equation is absolutely irreducible over Qbar. Applying (3) with T=O(R) yields a local auxiliary g' of degree

    deg g' << sqrt(R)/q^(1/4) + log(2R) + 1
           << sqrt(H) K^(-3/4) + L.                            (4)

No bound on lower coefficients of f' is needed; this is the benefit of the coefficient-height factor and bounded bad-prime product in (3). Pull g' back through the affine change. The pullback has the same degree, is not divisible by f, and vanishes on the original admissible points in the cube. It may depend on the cube, which is essential.

Fix a global curve component of degree e>C1 L, where C1 is a sufficiently large absolute constant. Since e<=C0 sqrt(H), choose

    K = ceil(max(2, (C2 sqrt(H)/e)^(4/3)))

with C2 sufficiently large. For large H this is <=H, and constants in (4) can be absorbed to make deg g' < e/4. The component C cannot be contained in f=g'=0, since the entire intersection of the degree-four surface and auxiliary has degree at most 4 deg g'<e. Thus Bezout on C bounds points in each occupied cube by e deg g'=O(e^2). Using the antichain cube count yields

    #C(admissible integer points) << e^2 K^2 << H^(4/3) e^(-2/3).   (5)

This works for rational irreducible but geometrically reducible C too: the degree comparison excludes containment of C over Q, and a polynomial over Q vanishing identically on one geometric component would vanish on all its conjugates, hence on C. Bezout counts the total intersection. Small H can be absorbed in constants.

## 5. Summation, exact log reduction, and remaining barrier

For high-degree components combine (CB) and (5):

    N_C/e << min(e L^kappa, H^(4/3) e^(-5/3))
           <= (e L^kappa)^(5/8) (H^(4/3)e^(-5/3))^(3/8)
           = sqrt(H) L^(5 kappa/8).

Multiplying by the total component degree O(sqrt H) proves (1), including low-degree contributions. Without tangent compression one would have degree O(sqrt R), local bound H^2/e^2, and exponent 3 kappa/4. The compressed version improves this. The largest allowance in the minimum is around e~sqrt(H)/L^(3 kappa/8). More precisely, for e<=sqrt(H)/L^kappa the first bound gives O(H) in total over those components; for e>=epsilon sqrt(H) with any fixed epsilon>0 the second gives O_epsilon(H). The only possible unbounded factor in this argument lies in the band between these regimes. Proving a stronger curve count specific to this fixed-leading-form family, or a more efficient local auxiliary construction, is still needed for a uniform O(H) count. The current proof cannot remove all logarithms.

## 6. Arithmetic thin-range bounds

The exact identities

    2(y^2+3x^2-5)^2 + (Z^2-5)^2 = F(x,y,Z)+15(x^2-1)^2+24,
    3(x^2+2y^2-5)^2 + (Z^2-5)^2 = F(x,y,Z)+10(y^2-2)^2+24

show that for each fixed x, respectively fixed y, the remaining coordinates give binary norm representations of a positive integer of size O(H^4). In the first identity use the norm in Z[sqrt(-2)], in the second the ring of integers of Q(sqrt(-3)); both are norm-Euclidean, and the number of norm-N elements is at most 2 tau(N) or 6 tau(N), respectively, by unique factorization and conjugate splitting of rational primes. The integral representations of u^2+3v^2 are a subset of the latter. The square coordinates are recovered from the norm representation up to bounded sign ambiguity. Consequently there are O_epsilon(H^epsilon) solutions per fixed x or fixed y, uniformly in D. Restricting c or |a-b| to H^(1-delta) gives O_delta(H^(1-delta/2)) solutions for 0<delta<=1. Multiplication by H^4 gives the announced weight saving. The condition z-c+1<=H/L^(5 kappa/32) gives weight at most H^4/L^(5 kappa/8), cancelling (1)'s log factor.

The norm bounds alone cannot replace (1) by O(H^5): summing O_epsilon(H^epsilon) over H possible x's is not a uniform constant, and a divisor-function bound must not be used as if it were constant.

## 7. Verification and handoff

The companion [CenteredQuartic59.lean](../sims/CenteredQuartic59.lean) verifies the centered identity, both norm completions, squared critical-point elimination, critical-value exclusion at every positive integer level, gradient elimination identities, and monotonicity differences in integer arithmetic. It checks with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, using only propext, Classical.choice, Quot.sound as reported by #print axioms. The algebraic identities hold over characteristic zero by polynomial identity; the smoothness/degree arguments, determinant-method references, curve counts, adjunction, and asymptotic estimates are ordinary mathematical arguments, not kernel-certified by this scalar file. A distinct nonauthor review is required. No new original-problem count. In the Agent 30 reduction the uniform log-free target W(D)=O(A^5) remains unresolved; the separate pair-multiplicity obstruction also remains outside this result.
