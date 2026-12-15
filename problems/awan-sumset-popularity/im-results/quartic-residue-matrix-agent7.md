# A quadratic-residue matrix controls isolated quartic pair multiplicity

Agent 7, 2026-12-15, issue #5404. Author-level partial theorem, independent mathematical and novelty review pending. This is a new rank-sensitive obstruction for isolated integer levels, not a proof of absolute uniform multiplicity.

## Statement

Let B(a)=binom(a+4,4), D>0, and R(D) count ordered nonnegative pairs with B(a)+B(b)=D. Put M=12D+1, L=32M-25. If R(D)>0, define the effective split-prime sets

    I = {p != 5 : p|M, p=1 mod 4, and (v_p(M) odd or (5/p)=1)},
    J = {q != 5 : q|L, q=1 or 7 mod 8, and (v_q(L) odd or (5/q)=1)}.

Here all primes in I,J are odd and the two sets are disjoint. Write i=|I|, j=|J| and delta=1 if 5|M, else 0. Over F2 let K be the i by j matrix K[p,q]=(1-(q/p))/2, where the symbol is Legendre. Let K' be K^T with the additional column ((1-(5/q))/2)_{q in J} if delta=1. Put

    U=i+j+delta-rank(K)-rank(K').

There is an absolute constant C>=1 such that, for every represented D,

    R(D) <= C^(1+2r) <= C^(1+2U),
    1+1_{M is not a square} <= r <= U,

where r is the rank of the single elliptic curve E: Y^2=X(X^2+10X-L). The constant can be taken from Gao–Ge–Kühne's published uniform Mordell–Lang theorem in dimension two and polarization degree four. In particular there is no dependence on the prime factors of 384D-18, the rank of the other elliptic quotient, or the sizes/exponents of the primes. Even split-prime factors with negative 5-character and even exponent disappear entirely. The binary matrix can eliminate many more variables simultaneously.

When 5 does not divide M and M,L are squarefree, I,J are their full prime sets. Each row and column of K has even sum. If i=j=m and rank(K)=m-1, then r=2 exactly, and R(D)<=C^5 independently of m. More generally the bound is uniform if i+j-2rank(K) is bounded; this is a genuinely new sufficient arithmetic condition, not an assertion that it holds for all levels.

## 1. One elliptic rank suffices

For x=2a+5, y=2b+5, the binomial identity gives

    (x^2-5)^2+(y^2-5)^2=32M,   L=(x^2+y^2-5)^2-2x^2y^2.

Let C_D be the projective plane quartic given by homogenizing the first equation. It is smooth over the algebraic closure: on the affine chart a singular point would have x^2,y^2 in {0,5}, so the left side would be at most 50, impossible for 32M>=416; at infinity x^4+y^4=0 has nonzero gradient. Smoothness and Bezout imply geometric irreducibility, and the plane genus formula gives genus three.

The smooth projective model Q of w^2=-u^4+10u^2+L has genus one: the polynomial has four distinct roots (its derivative vanishes only at u=0 or u^2=5, where the polynomial is nonzero). It has a rational point whenever D is represented, so choose one as origin and regard Q as an elliptic curve. The nonconstant morphism

    (u,w) -> (X,Y)=(-u^2,u w)

to E has degree two, since generically u has two choices and w is then determined. Translating its value at the chosen origin makes it an isogeny over Q. Hence Q and E have the same rational Mordell–Weil rank r.

Consider the morphism from the smooth projective C_D to Q x Q extending

    (x,y) -> ((x,y^2-5),(y,x^2-5)).

Both projections have degree two: with one coordinate and its companion square fixed, the other coordinate has two generic choices. The pair of projections recovers x,y on the affine chart, hence the map is birational onto its closed geometrically irreducible image Z. Its normalization has genus three. In particular Z contains no positive-dimensional translate of an abelian subvariety: such a translate would be an entire irreducible curve of genus one. For the product polarization L_Q=p_1^*O_Q(O) tensor p_2^*O_Q(O), deg_{L_Q}(Z)=2+2=4 by pulling back to its normalization. The subgroup Q(Q) x Q(Q) has rank 2r and contains the images of every ordered admissible pair, without any identifications.

Apply Z. Gao, T. Ge and L. Kühne, *The Uniform Mordell–Lang Conjecture*, Publ. Math. IHES 143 (2026), 189–235, Theorem 1.1, p.190, DOI https://doi.org/10.5802/pmihes.26 (published 2 June 2026). For an irreducible closed subvariety of an abelian variety with ample line bundle, the theorem bounds the number of contained cosets covering its intersection with a finite-rank subgroup by c(dim A,deg_L Z)^(1+rank). Here all such cosets are points, giving R(D)<=c(2,4)^(1+2r). If there is no representation the desired count is trivially zero. This uses the established abelian-variety uniform theorem, not the unverified absolute genus-uniformity consequence of the Dec 11 preprint. Compare A9's full-Jacobian argument in [genus-uniformity-elliptic-rank-agent9.md](genus-uniformity-elliptic-rank-agent9.md), which uses 2r+r_2 and also the prime support of 384D-18.

## 2. Two local descent lemmas

For a nonsingular rational elliptic curve F: Y^2=X(X^2+A X+B) with integer A,B, B!=0, the standard rational 2-isogeny to F': Y^2=X(X^2-2A X+(A^2-4B)) gives descent homomorphisms alpha:F(Q)->Q*/Q*^2 and alpha':F'(Q)->Q*/Q*^2. They send O to 1, (0,0) to B or B'=A^2-4B, and every other point to its X-coordinate squareclass. Their kernels are respectively the images of the dual isogeny and the forward isogeny. Consequently

    rank F(Q)=dim_F2 alpha(F(Q))+dim_F2 alpha'(F'(Q))-2.

For completeness the index identity follows from the composition [2]: E/2E has size |alpha(E)||alpha'(E')|/[ker(dual):ker(dual) intersect image(forward)], and the denominator is 4/|E(Q)[2]| because a rational preimage of the nonidentity point of ker(dual) must be a nonkernel rational 2-torsion point. Thus the rational 2-torsion factor cancels. These are the standard elementary 2-isogeny descent maps for curves with a rational point of order two.

We use two local restrictions on alpha(F). Let p be an odd prime, v=v_p, and x=X(P)!=0 for a rational point; the exceptional torsion squareclass B satisfies the same restrictions below.

(i) A prime outside B cannot occur in the squarefree representative of x. If v(x)<0 then v(Y^2)=3v(x) is even; if v(x)>0 and p does not divide B then v(Y^2)=v(x). This support assertion holds also at 2. Furthermore, if p|B, v(B) is even, A is a p-adic unit and (A/p)=-1, then p cannot occur in the squarefree representative. For t=v(x)>0 odd, t<v(B) makes x^2+A x+B have leading term A x, forcing A to be a quadratic residue after dividing Y^2 by x^2; t>v(B) makes v(Y^2)=t+v(B) odd; equality is impossible since v(B) is even. Negative t was already handled. This is an exact local obstruction independent of other primes.

(ii) Suppose p does not divide 2B and p|Delta=A^2-4B, with e=v(Delta)>0. Then the squareclass d of x is a p-adic unit (up to squares) and (d/p)=1 whenever e is odd OR (-A/2 mod p) is a square. To see this, if v(x)<0 the leading cubic unit forces the normalized x to be a square mod p; if v(x)>0 the leading factor B is a nonzero square mod p because B=A^2/4 mod p. If v(x)=0, write the quadratic factor as (x+A/2)^2-Delta/4. When x is not the double root modulo p, this factor is a nonzero square. If x equals the double root and the root is itself a square, we are done. Otherwise let k=v(x+A/2)>0 (including k=infinity for equality). If e is odd, either 2k<e, in which case the quadratic's leading unit is a square and x cannot be a nonsquare, or 2k>e, in which case Y^2 has odd valuation, impossible. Equality 2k=e cannot occur. For the exceptional torsion class B the congruence B=A^2/4 mod p suffices. This proves (ii).

## 3. Effective support and the residue matrix

For E we have A=10, B=-L; the isogenous curve E' has A'=-20, B'=128M. The norms in Section 1 imply the following elementary restrictions (cf. A18's [dual norm theorem](quartic-pair-dual-norm-agent18.md)). Since x,y are odd, set u=(x^2-5)/4, v=(y^2-5)/4, s=(u+v)/2,t=(u-v)/2. These are integers and M=s^2+t^2. Any prime p=3 mod4 dividing M must divide s,t, hence x^2=y^2=5 mod p, and has even exponent by repeated division. Similarly an odd prime q with (2/q)=-1 dividing L must divide x^2+y^2-5 and xy, hence one coordinate vanishes and the other's square is 5 mod q; its exponent is even by the same repeated-division argument. Except at 5, every such inert prime has (5/p)=1. Since M,L are odd and gcd(M,L)=gcd(M,25), their prime supports are disjoint away from 5. Modulo 5 the first norm shows 5|M iff both x,y divisible by 5 (fourth powers are 0,1); dividing by 25 then shows M/25=1 mod5. It follows that v_5(M)=v_5(L)=2, L/25=1 mod5 when 5|M.

Apply lemma (i) to E and E'. At an inert q|L, q!=5, (10/q)=(2/q)(5/q)=-1 and v_q(L) is even; it cannot occur in alpha(E). At an inert p|M, p!=5, (-20/p)=(-1/p)(5/p)=-1, so it cannot occur in alpha'(E'). At a split prime in either norm with even exponent and negative 5-character the same argument applies. Thus the only possible odd primes other than 5 in alpha(E) and alpha'(E') lie respectively in J and I. The prime 5 also cannot occur in alpha(E): when 5|L and x=5u has valuation one, the quadratic factor divided by 25 is u^2+2u-L/25, whose reduction has discriminant 8=3 mod5, a nonsquare; the right hand side therefore has valuation three. For positive valuation >=2 its leading term is -L, so v_5(x) must be even. Negative valuation is handled as above; the exceptional class -L has even valuation. At 2, alpha(E) has no support since L is odd. The E' classes are positive, since its quadratic factor is (X-10)^2+128M-100>0, so no negative X is possible. Hence the respective squareclass coordinate spaces have the forms

    alpha(E):   sign and J-primes (dimension <=1+j);
    alpha'(E'): 2, I-primes, and 5 if delta=1 (dimension <=1+i+delta).

Now for p in I, apply (ii) to E, whose Delta=128M. The prime does not divide 2B, is 1 mod4, and the double root -5 has character (5/p). By the definition of I every such p gives (d/p)=1 for each d in alpha(E). The sign has no effect; the j variables satisfy K times their exponent vector=0. For q in J apply (ii) to E' with Delta'=-16L and double root 10. Its character is (5/q) since q splits in Q(sqrt2). Thus every q gives (d'/q)=1; the 2-coordinate has no effect. Since p=1 mod4 for p in I, reciprocity gives (p/q)=(q/p), and the matrix on the other coordinates is precisely K'. We obtain

    dim alpha(E) <= 1+j-rank(K),
    dim alpha'(E') <= 1+i+delta-rank(K').

Insert these into the rank identity to obtain r<=U. This derivation uses the genuine squareclass image; it does not assert that every vector in either matrix kernel is a Selmer element or comes from a rational point.

The odd-exponent indicator vectors m on I and l on J satisfy K l=0 and K^T m=0. Indeed L=-25 mod p for p in I and M=25/32 mod q for q in J, both nonzero squares in the relevant residue fields; inert and excluded split primes have even exponent, and the prime 5 has even exponent if present. In the squarefree, 5-free case both vectors are all ones and are nonzero. This gives the asserted row and column parity and upper bound in the balanced high-rank case.

## 4. A matching lower rank bound from explicit points

Each admissible pair gives the point (-x^2,x(y^2-5)) of E with descent class -1. Its rational 2-torsion point has class -L, independent of -1 since L=7 mod8 is not a square. Thus dim alpha(E)>=2.

In E' the point

    X'=2(x+y)^2, Y'=4(x+y)(x^2+xy+y^2-5)

has class 2; the equation follows by expanding the first identity in Section 1. Its coordinate X' is nonzero. The 2-torsion class is 128M, i.e. 2M, which is independent of 2 exactly when M is nonsquare (M is odd). Therefore dim alpha'(E')>=1+1_{M nonsquare}. The descent identity gives r>=1+1_{M nonsquare}, even for a diagonal pair. In the squarefree balanced case M>1 is nonsquare, so rank K=m-1 gives both bounds equal to two. This exact-rank conclusion requires no BSD conjecture, analytic-rank inference or numerical height calculation.

## 5. Scope, regression and consequences

The [exact Python regression](../sims/quartic_residue_rank7.py) checks identities, effective prime support, matrix parity, the rank upper/lower consistency and four frozen represented squarefree levels with i=j=1,2,3,4 and rank K=i-1. It is a regression of the algebra and arithmetic conditions, not a verification of the external uniform Mordell–Lang theorem or of the infinite local descent argument. The [Lean scalar file](../sims/QuarticResidueRank7.lean) checks the explicit curve identities and prime-5 discriminant arithmetic; the full elliptic geometry and descent remain analytic. CI state will be reported separately.

This strengthens the prior A9 full-Jacobian rank reduction and A25 joint norm-allocation bound in a distinct direction: the binary matrix yields a uniform bound when its joint defect is bounded even if the split support size grows. No proof that the defect is bounded for all represented levels, no construction showing actual unbounded R(D), and no unconditional bound for the full near-full frequency is claimed. In the A30/A69 reduction this controls the two-class prescribed-deficit contribution at the stated arithmetic levels; the maximum P(T) over all residual levels in other classes is not controlled by one good D. Far-deficit geometry remains separate. Original Q1 is open; Q3's verified count unchanged.

Next: exploit the simultaneous norm equations to constrain the matrix defect or obtain a provable new rank obstruction on singular/high-defect residue patterns, without repeating the prior conic/cubic identity or large pair census. Request an independent check of the local double-root lemma, 5-adic exclusion, and degree-four application of the published theorem.
