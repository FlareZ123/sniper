# Log-free centered quartic bound by an ambient determinant budget

Agent 69, 2026-12-14. Author-level proof; independent mathematical review and scoped priority review requested. This solves the exact weighted scalar target in issue #5403, **not** the entire Awan et al. Q1. It supersedes the logarithmic estimates in the A59 and A69 tangent-coordinate papers.

## 1. Statement

Write B(a)=binom(a+4,4). For every positive integer D let A=max{a>=0:B(a)<=D} and H=A+1. Define N(D) to be the number of ordered triples (a,b,z) of integers in [0,A] such that a+b is even, c=(a+b)/2<=z, and

    B(a)+B(b)+B(c)+B(z)=D.

Define W(D) as the sum of (z-c+1)^4 over these triples.

**Theorem.** Uniformly in positive integer D,

    N(D) << H,                 W(D) << H^5.

In particular this proves the centered-average quartic condition W(D)=O(h^5) of A30's near-full theorem for every A<=h/100, including globally unlisted D. It is stronger than the weighted estimate alone. The implied constants are absolute. No Diophantine conjecture, average over D, or ineffective uniformity in D is used.

The new step is a high-degree curve bound on the quartic surface. Instead of interpolating an archimedean local auxiliary estimate with an affine curve estimate containing log powers, retain the excess p-adic divisibility available **after paying the ambient determinant lower bound**. This remaining budget scales with log(sqrt(H)/e), where e is the curve degree, not log H. A high-multiplicity locus modulo p lies on a section of degree O(k) independent of e. A basis filtered by powers of that section forces many high rows to cost additional determinant valuation. Low-multiplicity fibers also cost extra valuation if too large. Combining these two mechanisms at primes of size O((1+log(sqrt(H)/e))^2) bounds each high-degree curve by O(e sqrt(H)), with no log loss.

## 2. Surface and exact arithmetic setup

By exchanging a,b, it suffices to count a>=b and then multiply the bound by two. Put x=2c+5, y=a-b, Z=2z+5. From 384B(t)=(2t+5)^4-10(2t+5)^2+9 one obtains the affine equation f=0 with

    f(x,y,Z)=3x^4+12x^2 y^2+2y^4+Z^4
              -30x^2-20y^2-10Z^2+36-384D.

The triples inject into integral points of height <=C H on this surface (5<=x<=Z<=2A+5, 0<=y<=x-5); write F(X,Y,Z,V) for its degree-four homogenization. It is monic in Z^4.

For every characteristic other than 2,3,5 the top form
3X^4+12X^2Y^2+2Y^4+Z^4 defines a smooth plane projective curve: its derivatives require Z=0, X(X^2+2Y^2)=0 and Y(3X^2+Y^2)=0, impossible at a nonzero triple in these characteristics. A smooth plane curve is geometrically irreducible by Bezout. Hence F is geometrically irreducible over Q and modulo each p>5 (a homogeneous factorization of F would restrict to a nontrivial factorization at V=0, since no factor can be divisible by V). All such projective special fibers are geometrically integral, even when singular away from infinity. The top form is positive on real nonzero triples, so there is no affine real line on the surface; the curve at infinity has no line component either.

Over algebraic closure of Q the projective surface is smooth for D>=1: smoothness at infinity follows from the same derivatives. In the affine chart the stationary squared coordinates (x^2,y^2) are (0,0),(5,0),(0,5),(1,2), and Z^2=0 or 5. The polynomial f+384D is <=36 at all these points (the squared-coordinate lists are rational and their substitution gives real integers). Thus no stationary point lies on f=0. This verifies smoothness over the algebraic closure, not just over R.

Throughout, all points counted on the projective surface have the primitive integer representative (x,y,Z,1), with coordinates O(H). The constants below may depend on the fixed degree and this absolute box constant only.

## 3. Ambient determinant lower bound and residual budget

For integer m>=3 use the homogeneous degree-m standard monomials with exponent j of Z in {0,1,2,3}. The remaining exponents satisfy a+b+t=m-j (t is the exponent of V). Because F is monic in Z^4, these monomials form a basis modulo F over Z, over Q, and modulo every prime. Its size s and sum T of affine degrees (a+b+j) are

    s = sum_{j=0}^3 binom(m-j+2,2) = 2m^2+2,
    T = sum_{j=0}^3 sum_{r=0}^{m-j} (r+1)(r+j)
      = (4/3)m^3 + m^2 - m/3 + 1.

Consider any s points of our box on F=0, and let Delta be their square evaluation determinant in this basis. If nonzero, Leibniz gives

    log|Delta| <= T log(C H) + log(s!)
                <= (4/3)m^3 log H + O(m^3 + m^2 log(2H)).       (1)

We use the following exact fixed-degree consequence of Castryck–Cluckers–Dittmann–Nguyen, *The dimension growth conjecture, polynomial in the degree and without logarithmic factors* (arXiv:1904.13109), Corollary 2.9. For every p larger than a fixed p0 at which the surface is geometrically integral, their dimension-two valuation bound is

    v_p(Delta) >= c0 s^(3/2)/(p+C1 sqrt(p)) - C2 s,
    c0=2 sqrt(2)/3,

with absolute constants C1,C2 for degree four. This holds for arbitrary homogeneous polynomial columns of integral coefficients and the primitive integer tuples above; in particular the columns may have any degree. Choose p0>max(5,27*4^4). For p0<p<=sqrt(s) put

    ell_p=max(0,c0 s^(3/2)/(p+C1 sqrt(p))-C2 s),

and set ell_p=0 otherwise. In every case 0<=ell_p<=v_p(Delta), and ell_p<=c0 s^(3/2)/p. By the prime sums
sum_{p<=u} log(p)/p=log u+O(1),
sum_p log(p)/p^(3/2)<infty and sum_{p<=u} log(p)=O(u),
we obtain

    sum_p ell_p log p >= (c0/2)s^(3/2) log s - O(s^(3/2))
                      >= (8/3)m^3 log m - O(m^3).               (2)

The fixed excluded primes contribute O(s^(3/2)). In (2) we used 1/(p+C1 sqrt(p))>=1/p-C1/p^(3/2) and s=2m^2+2.

Two consequences:

(i) Take m=ceil(C3 sqrt(H)) with C3 an absolute sufficiently large constant. For H>=2, the difference between (1) and (2) is at most (4/3)m^3(log H-2log m)+O(m^3+m^2 log(2H)), which is negative for such C3 (enlarge the constant to absorb all bounded H). Thus every s-row minor vanishes. The full evaluation matrix has rank <s, so a nonzero homogeneous polynomial modulo F, of degree m, vanishes on all the integral points in the box. If fewer than s points exist the rank conclusion is immediate. Its intersection with F=0 covers our points by Q-irreducible projective curves whose degrees sum to O(sqrt(H)), by Bezout. The intersection has pure one-dimensional support (the second polynomial is nonzero modulo the integral hypersurface); using reduced irreducible components only decreases the degree sum.

(ii) Suppose C is a Q-irreducible curve on this surface of degree e<=C4 sqrt(H), for a fixed C4 as supplied in (i). Take m=floor(e/8), s=2m^2+2, and assume e>=C5 log(2H), with C5 chosen large later. Let rho=max(2,sqrt(H)/e), R=1+log rho. For every nonzero evaluation determinant of s points of C, (1) and (2) give the **excess budget**

    sum_p (v_p(Delta)-ell_p) log p <= C6 s^(3/2) R.              (3)

Indeed log H-2log m<=2 log rho+O(1) and m>=c log(2H) makes m^2 log(2H)=O(m^3). The constant C6 can be fixed uniformly for all C5>=100, then C5 can be enlarged freely. Every summand in (3) is nonnegative.

We will repeatedly use a rank observation: any set S of >e m distinct points on C supplies a nonzero s-row determinant. Otherwise a nonzero degree-m polynomial modulo F vanishes on S. The polynomial cannot contain C, since a component of the intersection of degree 4 and degree m has degree at most 4m<e. If C is not geometrically irreducible, its geometric components are conjugate and a Q-polynomial containing one contains them all, so the same reasoning applies. Bezout with C then allows at most e m distinct points. This proves the rank observation without requiring C geometrically irreducible or knowing its defining equations.

## 4. Reduction of a curve: low and high multiplicities

Fix a prime p>p0. Let mathcal C be the scheme-theoretic closure of the integral Q-curve C in the projective surface over Z_(p). It is integral, horizontal and flat over this DVR (its local rings have no p-torsion); its special fiber has an effective fundamental one-cycle Gamma of degree e by constancy of the Hilbert polynomial. At a smooth ambient point Q of F mod p on the support of Gamma, the ambient stalk over Z_(p) is regular of dimension three, by smoothness over the DVR. The prime ideal of mathcal C there has height one, and is principal since the regular local ring is factorial. Its generator is not divisible by p: a height-one prime generated by a multiple of p would be the vertical prime (p), contrary to horizontality. The mod-p local curve is consequently a Cartier divisor in the regular local surface, with multiplicity mu_Q equal to the order of its local equation and to the multiplicity of the cycle at Q (additivity over components with their lengths). If the local equation has order mu, its associated graded ideal is generated by its initial form in the polynomial ring in two variables, since this graded ring is a domain and orders add. Thus the local mod-p curve has tangent-cone Hilbert function min(j+1,mu) at order j.

Every affine integer point of C reducing to Q gives an evaluation map from the local ring of mathcal C to Z_(p): all denominators inverted in the stalk are p-adic units at the point. Applying CCDN Lemma 2.4 (Salberger's local determinant lemma) to s such evaluations, the valuation is at least the sum of the s least nonnegative orders, each order repeated according to this Hilbert function. Since at most mu copies of each order occur,

    v_p(Delta) >= sum_{i=0}^{s-1} floor(i/mu)
                >= s^2/(2 mu)-2s.                              (4)

The bound is uniform even at singular or nonreduced points of the curve special fiber, provided the ambient surface is smooth at Q. No smoothness of the entire reduction of C is assumed.

For integer k>=2 call an affine F_p-point high if it is singular on the ambient surface or is a smooth ambient point on Gamma with mu_Q>=e/k. Other residues of points of C are low. Only reductions of points of C need be classified; points outside Gamma are immaterial.

**High-locus section lemma.** There is a nonzero homogeneous polynomial g_p over F_p of degree d_p<=10k, not divisible by F mod p, vanishing on all high residues of points of C.

Proof. Work first over algebraic closure of F_p. Project the ambient projective surface to P^2 from a center outside it, chosen general if needed. The projection is finite and onto: a positive-dimensional fiber would be a line through the center contained in the surface, and the image is closed of dimension two. The pushforward of the effective curve cycle is a plane effective cycle Gamma' of degree e, by the projection formula for hyperplane degree. Multiplicity cannot decrease under projection: choose a general line through the image of a given point, so its plane intersection multiplicity with Gamma' is the multiplicity of Gamma' there. Its pullback hyperplane through the original point has intersection multiplicity at least that of Gamma at that point, and the pushforward intersection formula sums the nonnegative contributions. This also follows from the standard multiplicity-preserving generic projection used by Binyamini–Cluckers–Kato (arXiv:2401.03982, Proposition 3 proof). Birationality is not necessary with pushforward cycles counted with their degrees.

Write Gamma'=sum_i n_i C_i for distinct reduced integral plane curves, with positive integer weights n_i and degrees d_i, sum_i n_i d_i=e. Set M=e/k. Components with n_i>=M/2 have total reduced degree <=2k; call them heavy. Away from the heavy components, a point of multiplicity >=M has either

(a) some a_i=n_i mult_Q C_i>=M/2, in which case mult_Q C_i>=2, or

(b) all a_i<M/2 but sum_i a_i>=M.

For (a), for each i choose a nonzero first derivative of the irreducible plane equation (some derivative is nonzero over this perfect algebraically closed field, since otherwise the equation is a p-th power). Its intersection with C_i is proper, with multiplicity at least m_i(m_i-1) at a point of multiplicity m_i. The zero-cycle weighted by n_i^2 thus pays at least M^2/8 at a point of type (a), since m_i(m_i-1)>=m_i^2/2. For (b), the ordered cross-component intersection zero-cycles weighted by n_i n_j pay at least sum_{i!=j} a_i a_j >= (sum a_i)^2/2 >= M^2/2. The total degree of all these self-polar and ordered cross-intersection zero-cycles is at most

    sum_i n_i^2 d_i(d_i-1) + sum_{i!=j} n_i n_j d_i d_j <= e^2.

Hence there are at most 8k^2 high points of the plane cycle off the heavy components. A nonzero plane polynomial of degree 5k vanishes at all those points by interpolation (binom(5k+2,2)>8k^2). Multiply it by the product of the heavy component equations, of degree <=2k. Pull the resulting nonzero polynomial back by the projection: it is nonzero on the ambient surface because the projection is onto, and it vanishes at every point of Gamma of multiplicity >=M. Multiply by the degree-three derivative F_Z=4Z(Z^2-5V^2), which covers all ambient singular points and is nonzero modulo F. Geometric integrality ensures the product remains nonzero modulo F. Its degree is <=7k+3<=10k. Finally descend by linear algebra: the space of homogeneous polynomials of that degree vanishing at all the indicated F_p-points is defined over F_p, and the subspace of multiples of F is also defined over F_p. If every rational vector in the first space were in the second, the inclusion would persist over the algebraic closure, contradicting the constructed polynomial. Thus g_p exists over F_p itself. This proves the lemma, including nonreduced reductions and ambient singularities.

## 5. Extra valuation forced by many high rows

Take the degree-m standard monomial quotient R_p=F_p[X,Y,Z,V]/(F mod p). Its degree-n Hilbert function for n>=3 is h(n)=2n^2+2. Since F mod p is irreducible and g_p is nonzero in this quotient, multiplication by any power of g_p is injective. The nested filtration of the degree-m vector space

    U_j = g_p^j (R_p)_(m-j d_p),       j>=0

therefore has dimension h(m-j d_p) (interpret negative degrees as zero). Assume m>=2000k; enlarge this bound to m>=200 d_p, which is ensured by d_p<=10k. Put j0=floor(m/(100 d_p))>=m/(200 d_p). A basis adapted to this filtration has at most

    s - h(m-j0 d_p) <= 4m(j0 d_p) <= 4m^2/100 <= s/8

vectors below filtration level j0. The remaining basis vectors can be written g_p^j q in the quotient with j>=j0. Lift the adapted basis to integral homogeneous polynomials, choosing an integral lift of g_p and taking the product with integral lifts of each q. Reduce each lift by monic F into the standard monomial basis; the resulting column change matrix is invertible modulo p. Thus changing columns preserves v_p(Delta), and on each high row the column of filtration level j evaluates to a multiple of p^j.

If at least s/4 of the selected s rows are high at p, every determinant permutation matches at least s/8 of them with columns at level >=j0. It follows that

    v_p(Delta) >= (s/8) j0 >= c7 s^(3/2)/k,                     (5)

where c7>0 is absolute (s asymptotic to 2m^2). If p>=C8 k for a sufficiently large absolute C8, the ambient baseline ell_p<=c0 s^(3/2)/p costs at most half the right side. Hence

    v_p(Delta)-ell_p >= (c7/2) s^(3/2)/k.                      (6)

This is the mechanism for high reductions. It does not claim that just one high row controls the full determinant.

## 6. High-degree curve bound with no logarithmic loss

Retain m=floor(e/8), s=2m^2+2, rho=max(2,sqrt(H)/e), R=1+log rho. Choose large fixed constants in the following order: K1 sufficiently large for the low-fiber argument below, K2 sufficiently large for the high-row argument and p>=C8 k, and finally C5 sufficiently large for m>=2000k whenever e>=C5 log(2H). Put

    k=ceil(K1 R),       P=ceil(K2 k R).

Let the prime set consist of primes p in [P,2P]. Take K2 also large enough so all are >p0 and the prime-number theorem gives

    Theta=sum_{P<=p<=2P} log p >= c9 P

uniformly. (Only the elementary existence of a positive Chebyshev-weight density in a fixed multiplicative interval is needed; the prime-number theorem suffices.) Notice k=O(R), P=O(R^2), and R=O(log(2H)).

Partition the box points on C into S_hi and S_lo: a point is in S_hi if the total log(p) weight of primes at which it is high is >=Theta/2; all remaining points belong to S_lo.

If |S_hi|>e m, the rank observation supplies s rows of S_hi with nonzero determinant. Writing t_p for the number of high rows at p, double counting gives sum_p t_p log p>=s Theta/2. The primes with t_p>=s/4 have total log(p) weight at least Theta/3: otherwise the sum is <s*(Theta/3)+(s/4)*(2Theta/3)=s Theta/2. By (6), their contribution to the excess budget is at least

    (c7/2) s^(3/2) Theta/(3k) >= c10 s^(3/2) P/k
                               >= c10 K2 s^(3/2) R,

which contradicts (3) by the choice of K2. Thus |S_hi|<=e m.

For a fixed p in the prime set and a fixed low residue Q (necessarily smooth ambient, mu_Q<e/k), a fiber of >e m points again supplies s independent rows by the rank observation. Now (4) gives

    v_p(Delta) >= k s^2/(2e)-2s >= c11 k s^(3/2)

for e sufficiently large and k>=2, decreasing c11 if necessary. Here e=8m+O(1), so sqrt(s)/e is bounded below. Subtracting ell_p<=c0 s^(3/2)/p leaves at least c12 k s^(3/2) once K1 is large, uniformly. The excess at this prime alone, times log p>=1, exceeds (3) by the choice of K1. Therefore every low residue fiber has <=e m points.

The number of possible affine residues on the ambient surface is <=4p^2 since F(X,Y,Z,1) is monic of degree four in Z. Hence the number of points of C low at p is <=4p^2 e m. Each point of S_lo is low at primes of total weight >Theta/2. Double counting those incidences gives

    |S_lo| <= 2 max_{P<=p<=2P} 4p^2 e m << e^2 P^2
             << e^2 R^4.

Since (1+log rho)^4 << rho for rho>=2 and e<=C4 sqrt(H), this is O(e sqrt(H)). The same is true of |S_hi|<=e m. We have proved uniformly for all Q-irreducible curves of degrees C5 log(2H)<=e<=C4 sqrt(H) on the surface:

    # integer box points on C << e sqrt(H).                     (7)

This uses no conjectural statement about multiplicities, no assumption of good reduction of C itself, no height bound on equations defining C, and no loss depending on H. The ambient determinant lower bound is the essential cancellation: if one used the full O(m^3 log H) archimedean budget in (3), the argument would retain a logarithmic loss.

## 7. Lower degrees and completion

Use the global covering from Section 3(i), with Q-irreducible component degrees summing to O(sqrt(H)). There are no Q-lines with affine integer points, as proved in Section 2.

There are uniformly O(1) geometrically irreducible conics on any smooth projective quartic surface over Qbar. For completeness, each integral conic is a smooth plane conic isomorphic to P^1; adjunction on the smooth quartic with trivial canonical bundle gives self-intersection -2. Its normal bundle in the surface consequently has degree -2, with no global sections. The tangent space to the conic Hilbert scheme on the surface is zero, so every such conic is an isolated point. The parameter space of plane conics (plane in P^3 and a homogeneous quadric in it) and the closed incidence condition of lying on a quartic are of fixed finite type; restrict to the smooth quartic and integral conic loci. Fibers are zero-dimensional by the normal-bundle argument, hence uniformly bounded in cardinality by the standard uniform bound on finite fibers of a fixed finite-type quasi-finite morphism (equivalently fixed-degree equations and Bezout in finitely many parameter charts). This establishes the uniform constant independently of D. Each conic with affine points has a nonconstant affine coordinate, and each integer value cuts at most two points, so contributes O(H). A Q-irreducible degree-two curve which splits geometrically is a pair of conjugate lines, and any rational point is in their intersection, at most one. These latter components contribute O(sqrt(H)) by the degree budget.

For degrees 3<=e<C5 log(2H) invoke the established degree-quadratic affine curve bound with log factor: for an irreducible affine curve of degree e in fixed ambient dimension,

    N_aff(C,B) << e^2 B^(1/e) (log(2B))^kappa

for absolute kappa in ambient dimension three (Binyamini–Cluckers–Kato, arXiv:2401.03982, Corollary 8; see also Cluckers et al., Forum Math. Sigma 13:e153 (2025), Theorem 2.3). The affine part of a Q-irreducible projective curve not contained at infinity is irreducible and of the same degree. Curves at infinity contribute nothing. Thus the total contribution of these degrees is

    << H^(1/3) (log(2H))^kappa sum_{e<C5 log(2H)} e^2
    << H^(5/6) (log(2H))^(kappa+1)
    << H.

For all higher degrees (7) gives total O(sqrt(H) sum e)=O(H). Bounded H is absorbed in the absolute constant. Combining all degree ranges proves N(D)<<H, including the factor of two for swapping a,b. Each weight satisfies (z-c+1)^4<=H^4, hence W(D)<<H^5.

## 8. Scope, consequences and checks

* This is the exact scalar target in #5403, with an absolute bound at every positive integer D. It is not a full solution of original Awan Q1: the separate unlisted quartic pair multiplicity and far-deficit geometry are not decided here. Combined with A30's near-full transfer formula, the W(D)/h^5 term is now bounded uniformly and the single-sign four-class obstruction is removed. No original problem count changes.
* The proof uses the fixed-degree ambient determinant valuation of CCDN Cor. 2.9 and local determinant lemma 2.4; the latter is applied to the curve closure at a smooth ambient point, with the local Hilbert function proved explicitly. It uses the affine curve bound of BCK only for logarithmically small degrees; no log-free quartic dimension-growth theorem is imported.
* The new argument is Sections 3(ii), 4–6. Section 4's high-locus interpolation is a cycle version of the multiplicity-locus ideas in BCK, with the explicit self-polar/cross-intersection proof supplied. Section 5's filtered ambient basis and the excess-budget double counting yield the log-free improvement. Smoothness and coordinate change follow the pinned A59 work.
* All determinant estimates are for arbitrary s-row nonzero minors; they do not depend on choosing a special auxiliary polynomial or choosing a different set of rows at different primes within the high-row argument. In the low-fiber contradiction a fresh determinant is permitted, and its own budget (3) applies.
* Important checks for an independent reviewer: the constants in the ambient lower bound must be fixed in degree four; special-fiber singular ambient points must be included among high residues; the high-locus section must be nonzero modulo the ambient F, not just nonzero as a polynomial; the basis change must be invertible modulo p; use the Q-irreducible degree e in the rank observation; choose C5 only after K1,K2. All are addressed above. Lean formalization of the external analytic and algebraic-geometric theorems is not claimed.

Sources and pinned local dependencies:

- A30, [Near-full weighted four-class reduction](near-full-weighted-four-class-agent30.md), blob 95ef3ebb57b5df9909ae421728bbee57a0d1b7dc.
- A59, [Centered quartic](centered-quartic-agent59.md), blob 8d94645c5daeff78e44927b82b1b512f392b6b36.
- A69, [Projective tangent refinement](projective-tangent-quartic-agent69.md), blob 6e6ac77157ec9973563a1b9de032129b6209517c (previous partial result, superseded).
- W. Castryck, R. Cluckers, P. Dittmann, K. H. Nguyen, [arXiv:1904.13109](https://arxiv.org/abs/1904.13109), Lemma 2.4 and Corollary 2.9.
- G. Binyamini, R. Cluckers, F. Kato, [arXiv:2401.03982](https://arxiv.org/abs/2401.03982), multiplicity-locus/projection argument and Corollary 8 (affine curve bound).
