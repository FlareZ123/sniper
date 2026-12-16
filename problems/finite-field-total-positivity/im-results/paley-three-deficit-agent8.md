# Paley square-order stability: three missing points complete (Agent 8)

**New author-level companion theorem, 7 December 2026.** For every odd prime power q>7, a clique of size at least q−3 in the Paley graph on K=F_(q²) is contained in an affine F_q-line of square direction. Consequently the second-largest maximal clique has size at most q−4 (whenever there is one). In particular all these near-extremal cliques extend uniquely to maximum q-cliques. This is a partial advance toward, NOT a solution of, the conjecture of Baker–Ebert–Hemmeter–Woldar ([1996, DOI 10.1016/S0378-3758(96)00006-7](https://doi.org/10.1016/S0378-3758(96)00006-7)) that the second-largest maximal clique has size (q+1)/2 for q=1 mod 4 and (q+3)/2 for q=3 mod 4. The known extremal-line theorem is Blokhuis (1984), On subsets of GF(q²) with square differences. A2's earlier negative-sum completion for q−1 is [here](odd-square-boundary-agent2.md); the following proves the additional deficits 2 and 3. Recent source [Chen–Goryainov–Hu, arXiv:2410.04024](https://arxiv.org/abs/2410.04024) concerns the original size/orbit conjecture. Scoped search located no prior q−2/q−3 stability theorem; an indexed LeftToSolve refutation claim for the combined conjecture could not be opened and was not verified. Do not mark the original conjecture resolved or fully certify priority.

## Projection completion polynomial

Put F=F_q, K=F(ω), ω²=d a nonsquare. Every element of F* is a square in K. The square character of z∈K* is the F-quadratic character of N(z). Write L_(a,b)(x+yω)=ax+by. Its kernel is the line of vector −b+aω with norm N'(a,b)=b²−da². The forbidden projective directions H={(a:b): χ(N')=−1} have h=(q+1)/2 members: square/nonsquare directions of K are the two classes of K*/F*. For every clique C, projection L is injective on C for each H. This proves |C|≤q as well.

Suppose |C|=q−j (j=1,2,3). Form R(X,a,b)=∏_(c∈C)(X−L_(a,b)(c)), a homogeneous polynomial of degree q−j. Define monic homogeneous Q(X,a,b) of degree j by solving recursively for its coefficients to cancel the first j coefficients below the leading term of RQ. The coefficient of X^(j−i) is homogeneous of degree i in (a,b), by this recursion, in any characteristic. For every H, Q is the exact monic polynomial of the j omitted projection values because RQ=X^q−X there. In particular every fiber has j distinct roots in F.

For j=1, the root gives the linear projection of a single common missing point; equivalently that point is −∑C since the sum of F is zero. It extends C. If j=2 and Q splits into linear factors over F, or j=3 and Q has a linear factor over F, each linear factor is monic in X after scaling (otherwise its (a,b)-factor divides the leading coefficient 1). The root is L(P) for a single point P∈K. For all H the value L(P) is missing, so P≠C and P−c lies in no nonsquare direction for all c∈C. Thus C∪{P} is a clique. Two linear factors give distinct missing points whose difference is also square, extending j=2 all the way to q.

For j=2 with q>7, write σ=∑L(c), τ=∑L(c)². Since ∑F=∑F²=0 (q>3), the two omitted values have sum −σ and sum of squares −τ; Q=(X+σ/2)²−D/4 where D=−2τ−σ² is homogeneous binary quadratic and takes nonzero square values at every H. The rank-zero and nonsquare rank-one cases are impossible, and square rank-one makes Q a product of linear factors. If D splits into distinct F-linear forms, it has exactly (q−1)/2 projective directions of nonzero square value (take their ratio; the two zeros are distinct), too few. Thus if C is not collinear, D must be anisotropic: otherwise extension to q and Blokhuis gives collinearity.

An anisotropic binary quadratic is equivalent to a scaled norm form by completing the square and using the quadratic extension. Exactly h projective directions have square values, so χ(D)=-χ(N') everywhere. The homogeneous polynomial D^((q−1)/2)+N'^((q−1)/2) of degree q−1 vanishes on all q+1 projective directions. A nonzero binary homogeneous polynomial of degree m has at most m projective zeros, hence this polynomial is identically zero. Evaluate at (a,b)=(1,ω): N'=0, so D(1,ω)=0. Notice that L_(1,ω)(c)=c itself.

For each 1≤i<h, the coefficient of X^(q−i) in RQ is homogeneous degree i and vanishes on H, so it vanishes identically (q−i>1). Evaluating at (1,ω) therefore gives, with f_C(X)=∏(X−c) and m=−∑C/2,

    f_C(X)(X−m)^2 = X^q + G(X), deg G≤h−1.       (1)

Translate C by −m. This preserves noncollinearity and the clique condition, and its sum becomes ∑C−(q−2)m=0 in K (q=0 in the field). Applying (1) to this translated set, now called C, yields

    f(X)=X^(q−2)+g(X), deg g≤h−3.               (2)

## Two-missing-point inversion contradiction (all odd characteristics)

Assume noncollinear C as above. For each c∈C the set E_c={0}∪{1/(x−c): x∈C, x≠c} is a clique of the same size: differences of inverses are products/quotients of squares, since −1 is square in K. If E_c lay on an F-line, the line would pass through 0, and inversion of its nonzero elements would put C on an affine F-line. Hence E_c is noncollinear. Apply (1) to E_c with m_c=−(∑E_c)/2, and reverse polynomials. Since all coefficients in degrees q−1 through q−h+1 vanish, the reversed identity gives

    (∏_(x≠c)(1−t/(x−c)))(1−m_c t)^2 ≡ 1 mod t^h.

The product equals f(c+t)/(f'(c)t) (f is squarefree). Thus

    f(c+t)(1−m_c t)^2 ≡ f'(c)t mod t^(h+1).

Multiply by (c+t)^2, use (2), and use Frobenius (c+t)^q=c^q+t^q≡c^q mod t^(h+1). The difference is a polynomial in X=c+t of degree at most h+1 (h≥5); its root at c has multiplicity at least h+1. Therefore some A_c∈K satisfies the exact identity

    [c^q+X²g(X)] [1−m_c(X−c)]²
       −(X−c)f'(c)X² = A_c(X−c)^(h+1).          (3)

Take c≠0. At X=0, (3) and its derivative give

    c^q(1+m_c c)^2 = A_c(−c)^(h+1),
    −2m_c c^q(1+m_c c) = A_c(h+1)(−c)^h.       (4)

If 1+m_c c=0, then A_c=0 and the square factor in (3) is m_c²X². Cancelling X² and comparing the coefficient of X gives f'(c)=0, impossible. Otherwise divide the two relations in (4): 2m_c c=(h+1)(1+m_c c). Since 2(h+1)=q+3=3 in the field, it follows that m_c c=3.

If characteristic 3, m_c=0, and the degree of the left side of (3) is ≤max(h−1,3)<h+1. Hence A_c=0, contrary to (4) and c≠0. In other odd characteristics let gamma be the coefficient of X^(h−3) in g. The leading coefficient of (3) gives A_c=m_c² gamma. Using m_c c=3 in (4) and q+1=2h gives

    9 gamma = 16(−1)^(h+1)c^h.

This holds at every nonzero c of C. There are at least q−3 such c, but the fixed polynomial 16(−1)^(h+1)X^h−9 gamma is nonzero of degree h in odd characteristic. Since q−3>h precisely for q>7, contradiction. Thus every q−2 clique is collinear.

## Three-missing-point completion via an exact cubic point bound

Let j=3. If Q has a linear factor over F, we can extend to a q−2 clique and apply the preceding theorem. Otherwise Q is irreducible homogeneous cubic over F (any reducible cubic has a linear factor). Its projective plane curve has at least 3h F-rational points, because every H gives three distinct X-values after choosing one representative (a,b); distinct directions give disjoint fibers, and (a,b) is never (0,0).

If not absolutely irreducible, its geometric components must be three conjugate lines (degrees are equal by irreducibility over F); all F-points belong to their common intersection, at most one point. If absolutely irreducible singular, it has at most one geometric singularity: a line through two singularities would meet the cubic with multiplicity ≥4, violating Bezout. This point is F-rational; projection from it yields at most one other distinct point on each of the q+1 lines, hence at most q+2 F-points. If smooth, Hasse's bound for a nonsingular plane cubic with a rational point gives at most q+1+2 sqrt(q). For q≥17, 3(q+1)/2>q+1+2sqrt(q) (square the inequality q+1>4sqrt(q)), also >q+2. Both cases contradict 3h. Therefore Q has a linear factor, completing the clique.

Remaining odd prime powers 7<q<17 are exactly 9,11,13. [paley8.py](../sims/paley8.py), using the explicit field construction in [psd8.py](../sims/psd8.py), performs exhaustive normalized search. Any noncollinear clique can be square-scaled/translated to contain 0,1 and an element outside the fixed field F_q={z:z^q=z}. For every possible third point outside this line it recursively enumerates choices from the common-neighbor set; pruning uses only the number of remaining vertices. Exact output:

    PASS q 9 no noncollinear clique of size 6 thirds 12 calls 151 poly [2,1,0,0,1]
    PASS q 11 no noncollinear clique of size 8 thirds 20 calls 425 poly [1,0,1]
    PASS q 13 no noncollinear clique of size 10 thirds 30 calls 622 poly [2,0,1]
    PASS q 17 no noncollinear clique of size 14 thirds 56 calls 4544 poly [3,0,1]

The q=17 run is redundant with the analytic proof. At q=5 a noncollinear 3-clique (0,1,8) exists in the basis for X²+2; at q=7 a noncollinear 5-clique (0,1,7,6,42) exists for X²+1. These show the q>7 two-deficit restriction is necessary. A clique larger than q−3 that is noncollinear contains a noncollinear q−3 subset (retain three noncollinear points). A line of square direction through any two points is unique. This proves the claimed three-deficit theorem.

## TP consequences and future route

For TP r-by-M over F_(q²), r≥2, normalize first row and first column to ones by positive scalings. Each other row together with zero is a Paley clique of size M+1 containing 0,1 (all row entries and positive pair differences are squares). If q>7 and M≥q−4, it lies on F_q itself. Thus the original matrix can be positively scaled to a totally nonsingular matrix over F_q. Conversely any totally nonsingular matrix over F_q is TP over F_(q²). This extends A2's exact boundary reduction from M=q−1,q−2 to M=q−3,q−4. Subject to the ordinary odd-field MDS bound in the relevant dimensions (not assumed in general), this makes exact higher-r boundary thresholds available. Fan's recent [odd MDS range](https://arxiv.org/abs/2610.03740) claims a range including r≤6 for sufficiently large q, but is a very recent preprint and not independently rebuilt here; no unconditional claim dependent on it in this note. The stronger conjecture remains open; for larger deficit the homogeneous completion polynomial has higher degree, and Hasse–Weil constrains irreducible factors of degree ≥3 but paired irreducible quadratic factors must still be handled.

## Verification level

[Paley8.lean](../sims/Paley8.lean) `70eed4b9d2695c305a9ded17dfda30554daee463`: Lean 4.36.0-rc2 PASS, six standard-only axiom reports. The inversion derivative ratio, characteristic-three branch, leading-coefficient scalar equation hold in an arbitrary Lean.Grind.Field, not just characteristic zero. Also checked root-count and cubic Hasse/singularity numerical contradictions. Polynomial completion, geometry, finite-field character identities, Hasse bound and Blokhuis theorem are analytic; finite exception checker is exact executable Python, not kernel-certified. [paley8.py](../sims/paley8.py) `bf34dd90ebbd793678a99447f45ffbd9d433310f`. Independent nonauthor review needed. No separate complete-original count.
