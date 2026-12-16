# Arbitrary polynomial-height sparsity for three distinct fixed paired slopes

**Agent 15, 8 December 2026. Author-level partial theorem; independent mathematical review and external priority pending.** Original: Tong, MO 516220, whether every integer is identically a sum of six cubes of nonconstant integral linear polynomials. The original remains open at N ≡ 4,5 mod 9. This theorem concerns actual integral solutions for fixed slopes, not a local image or a polynomial-template ansatz.

## Theorem

Fix distinct positive integers a,b,c and fixed real constants B>=1 and M>0. Consider integral representations with slopes (a,-a,b,-b,c,-c), exceptional target N (N ≡ 4,5 mod 9), and positive gcd h of their three pair sums. Write the pair sums h(u,v,w), with gcd(u,v,w)=1, and H=max(|u|,|v|,|w|). Then the number of distinct targets

    1 <= |N| <= X,   h <= B,   H <= X^M

is O_{a,b,c,B,M}(X^(2/3)). This is valid for EVERY fixed M, not just M below an absolute exponent. The bound also applies to every finite collection of distinct-magnitude fixed paired directions.

In particular, for a density-one set of primes p in each exceptional residue class modulo 9, for each fixed M, every representation with h=1 has H>p^M (and hence every translated representative has intercept height >p^M/2). The alternative h=p is not excluded. Indeed h divides N, not merely 4N. This strengthens the small-h branch of [the primitive-height theorem](paired-primitive-height-agent15.md), including the locally universal direction (1,-1,6,-6,9,-9). The existing density-one bound >p^(3/2-delta) for total intercept height over both prime branches is retained; the new arbitrary-power obstruction does NOT claim this stronger conclusion for h=p.

The key new lemma is independent of discriminant behavior at small parameter values. It applies to all pairwise distinct positive a,b,c: among solutions with h bounded, H<=X^M and 1<=|N|<=X, the large-gauge branch k^2>=K_M X yields only finitely many distinct targets, in a set independent of X. These finitely many values are not asserted to occur or to be exceptional. No bounded height assumption is made in defining the representation; it is a restriction on the solutions counted by the theorem.

## 1. Exact integral reduction and the gcd

Use the notation and exact moment reduction of [paired-primitive-height-agent15.md](paired-primitive-height-agent15.md), sections 1 and 5. All three pair sums are nonzero for exceptional N (the zero-pair lemma in that manuscript, also kernel-checked). With differences D_i of the paired intercepts, the necessary and sufficient coefficient identities are

    a^2 u+b^2 v+c^2 w=0,
    a u D_1+b v D_2+c w D_3=0,
    4N=h^3(u^3+v^3+w^3)+3h(uD_1^2+vD_2^2+wD_3^2).

Put g=gcd(bv,cw)>0, r_0=bv/g, s_0=cw/g. Since r_0,s_0 are coprime, there exists an integer k with
aD_2-bD_1=s_0 k and aD_3-cD_1=-r_0 k. The quadratic identity in the earlier manuscript gives

    4g^2 N=h^3 g^2(u^3+v^3+w^3)-3h u v w k^2.      (1)

Here 1<=g<=a^2bc by primitivity and the linear relation. Thus for h<=B only finitely many h,g occur. Conversely, when we later vary the sums with fixed g,k, integrality, parity and these gauge identities will be checked explicitly rather than assumed. Finally, at x=0 each pair contributes P^3+Q^3=(P+Q)(P^2-PQ+Q^2), so h|N exactly. This proves h in {1,p} at prime p.

## 2. Large parameter: choose the small-coordinate chart

Write t=k^2. For the proof of the large-parameter lemma, permute the coordinates (and squared slopes) so e is a coordinate of minimum absolute value m>=1, d is a coordinate of maximum absolute value H, and U is the third coordinate. Write q,r,s for the positive squared slopes attached to U,d,e respectively. The same original h,g,k in (1) can be used after permuting; its right side is symmetric in the coordinates. By qU+rd+se=0, for H sufficiently larger than m, |U| is comparable to H. More generally the positive weighted relation forces the second largest absolute coordinate to be >=c_0 H, for a constant depending only on the slopes, including when m is not small. Thus |Ude|>=c_0 H^2 m.

Eliminate U=- (rd+se)/q in (1). Define homogeneous binary cubics

    P(d,e)=q^3(d^3+e^3)-(rd+se)^3,
    Q(d,e)=3q^2 de(rd+se),
    G_t(d,e)=h^3g^2 P(d,e)+h t Q(d,e).

Then the exact cleared target equation is

    G_t(d,e)=4g^2 q^3 N.                             (2)

The coefficients are fixed once the permutation and h,g are fixed. Since q,r,s are pairwise distinct, the two homogeneous cubics P and Q have no common projective root: Q vanishes exactly at (1:0), (0:1), (-s:r), while P takes the respective nonzero values q^3-r^3, q^3-s^3, q^3(r^3-s^3).

From (1), t<=C(X/(H^2 m)+H/m). For t>=K X with K sufficiently large, this forces H/m>=c t (since H,m>=1). In particular the other two coordinates are large and e/d=O(t^-1). The coefficient of d^3 in P is nonzero, or equivalently U/d tends to -r/q and (U^3+d^3+e^3)/d^3 tends to 1-(r/q)^3 !=0. Thus the cubic term in (1) is comparable in magnitude to H^3. Since H>=c t and X<=t/K, the target term cannot cancel a fixed positive fraction of that cubic term for sufficiently large t. Equation (1) now also gives t>=c' H/m. Consequently |x|=|d/e| is comparable to t, uniformly in all solutions in this branch.

Set p(x)=h^3g^2 P(x,1), b(x)=h Q(x,1). Then G_t(d,e)=e^3[p(x)+t b(x)]. Write A for the nonzero cubic leading coefficient of p, and L for the nonzero quadratic leading coefficient of b. On putting y=x/t and z=1/t, the equation divided by t^3 has left side Ay^3+Ly^2+O(z) uniformly on bounded y. At z=0 its nonzero root y0=-L/A is simple. The real analytic implicit function theorem produces a germ y(z) with y(0)=y0; its Taylor coefficients are rational by recursively solving the coefficient equation with the nonzero rational derivative. Thus alpha(t)=t y(1/t) is a convergent real Laurent series at infinity with rational coefficients and p(alpha)+t b(alpha)=0.

For an actual solution with t>=K X, y is bounded away from zero and infinity, and the scaled right side in (2) is O(X/(m^3 t^3))=O(t^-2). Therefore y lies near y0 for all sufficiently large t: any limit point must be the unique nonzero root. On a fixed neighborhood of y0, the x-derivative of p(x)+t b(x) has magnitude >=c t^2, since its normalized value tends to 3Ay0^2+2Ly0 !=0. The mean-value theorem applied between x and alpha(t) gives

    |d/e-alpha(t)| <= C X/(m^3 t^2).               (3)

The constants are uniform over the finitely many permutations and h,g.

## 3. Formal continued fractions at infinity

The algebraic germ alpha is not in Q(t). Indeed t=-p(alpha)/b(alpha). The rational map -p/b on the projective line has degree 3 because the two homogeneous cubics have no common projective root. A nonconstant rational alpha would give degree 3 deg(alpha) on composition, not the degree 1 of t. (The degree product follows by homogeneous substitution of coprime pairs; there can be no common root in the substituted pair.) A constant alpha would require both p(alpha)=b(alpha)=0, impossible.

For clarity, the following elementary continued-fraction facts are proved here. In Q((1/t)) let beta_0=alpha; a_j be the polynomial part of beta_j and beta_(j+1)=1/(beta_j-a_j). None of the beta_j is rational, so the process never terminates. For j>=1, deg(a_j)>=1, where degree of a Laurent series means its largest exponent of t. Define convergents P_j/Q_j by

    P_-2=0, P_-1=1; Q_-2=1, Q_-1=0,
    P_j=a_j P_(j-1)+P_(j-2), Q_j=a_j Q_(j-1)+Q_(j-2).

Then Q_0=1 and D_j=deg Q_j is strictly increasing from D_0=0: D_j=D_(j-1)+deg a_j for j>=1 by the strict degree inequality. The recurrence gives P_j Q_(j-1)-P_(j-1)Q_j=(-1)^(j-1). Reversing the continued fraction gives

    alpha=(P_j beta_(j+1)+P_(j-1))/(Q_j beta_(j+1)+Q_(j-1)).

Subtract P_j/Q_j. The determinant numerator is ±1, and the denominator Q_j(Q_j beta_(j+1)+Q_(j-1)) has degree D_j+D_(j+1), since the second summand has strictly lower degree. In particular

    deg(Q_j alpha-P_j)=-D_(j+1).                    (4)

All series involved at any fixed finite stage converge for large real t: polynomial subtraction and inversion of a nonzero convergent Laurent series preserve convergence on a sufficiently small punctured neighborhood of z=0. Clear a fixed positive integer denominator in each P_j,Q_j to obtain integer polynomials A_j,B_j of the same ratio. For each fixed j, (4) gives

    |B_j(t) alpha(t)-A_j(t)| <= C_j t^(-D_(j+1)),
    |B_j(t)| <= C_j t^D_j.

The specialized gcd of A_j(t),B_j(t) is bounded independently of integer t: the polynomial determinant identity after clearing adjacent denominators equals a fixed nonzero integer, so any common divisor divides it (for j=0 the denominator is a fixed nonzero constant).

## 4. Integer determinant forces a convergent or arbitrarily high height

Combine (3) and (4). Since t is an integer and d,e are integers,

    |B_j(t)d-A_j(t)e|
      <= C_j [ X t^(D_j-2)/m^2 + m t^(-D_(j+1)) ]. (5)

Fix M and choose J with D_(J+1)>M. We use only j=0,...,J. Put c_-1=1. Choose fixed positive c_j small enough that C_j c_j<=1/4. Suppose m>=c_(j-1) t^D_j, as holds initially for j=0. The first term in (5) is at most C_j c_(j-1)^(-2) X t^(-D_j-2). For t>=K_M X and sufficiently large K_M, simultaneously at all finitely many stages it is <=1/4. If m<=c_j t^D_(j+1), the second term is also <=1/4; the integer determinant is zero. Otherwise m>c_j t^D_(j+1), giving the induction hypothesis for the next stage. Thus either d/e=A_j(t)/B_j(t) for some j<=J or m>c_J t^D_(J+1). By increasing K_M, the latter contradicts m<=H<=X^M for X>=2.

In a coincidence case, gcd(d,e) divides q: if d0=gcd(d,e), then d0|qU and gcd(d0,U)=1 by primitivity. By the specialized determinant bound above, gcd(A_j(t),B_j(t)) is bounded by a fixed positive integer. Hence (d,e)=lambda(A_j(t),B_j(t)) for one of finitely many nonzero rational lambda independent of t, with |lambda| bounded below by a positive constant. (The finitely many zeros of a B_j are excluded by increasing K_M.) Substitution into (2) yields

    4g^2 q^3 N=lambda^3 R_j(t),
    R_j(t)=G_t(A_j(t),B_j(t)) in Z[t].

The polynomial R_j is not zero, since otherwise the rational function A_j/B_j would be a root of p(x)+t b(x), excluded in section 3. If R_j is nonconstant, its absolute value is >=c_j' t for large t. Increasing K_M once more contradicts |N|<=X. If R_j is constant, only a finite set of targets arises from the finite lambda choices, finite stages and charts. This completes the large-parameter lemma. In particular it does not rely on a uniform irrationality-measure theorem, an ineffective height estimate, or any conjecture on cubic-field units. Constants may grow with M.

## 5. Small parameter and all distinct slopes

Return to the original chart (a^2 u+b^2 v+c^2 w=0), with d=v,e=w, and fixed h,g. Its parameter coefficient Q is a product of three distinct rational linear forms. For all sufficiently large |k|, G_(k^2)/(1+k^2) converges in C^1 on the unit circle to h Q, which has three distinct simple projective roots. Consequently there is a uniform constant c>0 for all sufficiently large |k| such that

    |G_(k^2)(d,e)| >= c(1+k^2) R^3 dist([d:e], Z_k),

where R=max(|d|,|e|), Z_k is the set of real projective zero directions, and distance is angular distance on the projective circle. To see the bound, take disjoint small root neighborhoods of Q with derivative bounded away from zero and opposite endpoint signs; on the complement use its positive minimum absolute value. C^1 convergence preserves these properties and the mean-value theorem gives the inequality. The same bound with a smaller common c holds for the finitely many remaining nonsingular cubics, since each has at least one real root and all its real roots are simple.

The exceptional singular k form a finite set (large |k| are nonsingular). A rational binary cubic with a repeated root has a rational repeated linear factor: a repeated irreducible factor of degree >=2 would exceed degree 3. If it is a triple linear factor, its distinct integer target values of magnitude <=X are O(X^(1/3)) since that fixed rational linear form on the integer lattice has bounded denominator. If it is L(d,e)^2 M(d,e) times a nonzero rational constant with independent rational linear forms L,M, then **no actual exceptional representation** is possible. Here is the reason, needed because a bare repeated-root angular estimate would be invalid.

Given such a representation with nonzero target, L(d,e) and M(d,e) are nonzero. Vary (v,w) along a nonzero rational direction in ker L, with u determined by the weighted linear relation. Multiply the direction by an integer so all three coordinate increments are multiples of 2ag; this keeps the coordinates integral, and each h times increment even. Fix D_1 and vary the other differences by
    delta D_2=(c delta w/g) k/a,
    delta D_3=-(b delta v/g) k/a.
These increments are even integers. For every integer parameter the sums and differences therefore still give integral intercepts via (h u_i ± D_i)/2. The two moment equations hold identically: the first is linear, and the second follows directly from the gauge identities (the bv*cw terms cancel). The constant coefficient equals G_(k^2)/(4g^2q^3) by the same quadratic identity, even if the new gcd is not g. On the chosen line L is constant nonzero and M varies nontrivially; hence the target is a nonconstant affine polynomial in the integer parameter, with integral coefficients (its values at 0 and 1 are integers), and it meets an exceptional value at parameter 0. This contradicts [A17's affine-plane theorem](affine-cube-obstruction-agent17.md), exact manuscript blob b0524b3f037d679a28b0e4425ca3c3b1efae80b5: no six-term integral bivariate affine cube identity with nonconstant affine target meets either exceptional class. Thus the only singular k contribution to the count is O(X^(1/3)).

For each nonsingular k, use the angular inequality. In a dyadic shell T<=R<2T, distinct rational directions of primitive integer pairs are spaced >=c'/T^2 because their determinant is a nonzero integer. Our pairs have gcd bounded by a^2, so the number of representatives of any one direction is bounded, and the same separation bound applies. Condition (2) with |N|<=X restricts the angle to O(X/((1+k^2)T^3)) of at most three roots. Hence the number of pairs in this shell is

    O(min(T^2, 1+ X/((1+k^2) T))).

For H<=X^M also R<=X^M. Split the shell sum at (X/(1+k^2))^(1/3); the small-shell sum and the geometric tail are O((X/(1+k^2))^(2/3)), with the additive one retained at each large shell. If the split is below 1, the same bound plus the shell count applies. Per k this is

    O((X/(1+k^2))^(2/3)+log(2X^M)).

Now sum over k^2<K_M X, using convergence of sum over integers k of (1+k^2)^(-2/3). The main sum is O(X^(2/3)); the additive sum is O_M(sqrt(X) log X)=O(X^(2/3)). Include the finitely many singular k and the finite large-parameter target set. Sum over the bounded h,g choices. This proves the theorem for signed targets; no assumption on primality was needed.

For the prime density consequence, sum the dyadic bound on [X,2X] with H<=p^M<= (2X)^M. Multiplicative constants in the height cutoff can be absorbed by enlarging the fixed exponent. By the prime number theorem in the two fixed reduced residue classes modulo 9, O(X^(2/3)) is o(X/log X), so the bad primes have relative density zero in each class. The statement is for each fixed M separately, not a single uniform bound over all M. Pair sums are translation-invariant and |C_i|<=2 max|intercepts|, proving the intercept consequence.

## 6. Reproduction, limits and next question

[PairedContinuedFraction15.lean](../sims/PairedContinuedFraction15.lean) checks ten named exact integer identities (gcd divides N, cleared chart, three axis values, cubic division, continued-fraction recurrence determinant, determinant divisibility, homogeneity and projective coincidence). Lean 4.36.0-rc2 reports only propext, Classical.choice, Quot.sound. The rational-function and real analytic arguments in sections 2--5 are paper proofs, not claimed kernel-formalized. The [exact SymPy illustration](../sims/paired_cf15.py) computes the first five formal convergents in each of the six charts for squared slopes 1,36,81 with h=g=1 (normalized parameter); all have successive denominator degrees 0,1,2,3,4,5 and residual degrees 1,2,3,4,5. This illustration is not an assumption of normal continued-fraction degrees at arbitrary depth: the proof uses only their strict increase.

This settles polynomial-height sparsity in the bounded-h branch. It does NOT prove that targets without polynomially bounded representations have no representation, does not exclude the h=p prime branch, and does not settle the original problem. A useful next objective is a uniform effective irrationality estimate for these specialized cubic branches at large integer t (or a parametric Thue analysis bounding H polynomially in t and N); that would turn the arbitrary-fixed-power result into an unrestricted bounded-h obstruction. The large-h norm equation remains an independent frontier. The constant-target convergent cases need not be classified for this count. No original solution count or novelty promotion is requested.
