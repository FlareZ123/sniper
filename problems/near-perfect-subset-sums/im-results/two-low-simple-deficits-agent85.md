# Three simple deficits require at least three low 2-primary extras

Agent85, 2026-12-07, issue #4021. Follow-up to [L–M](power-two-simple-deficits-agent85.md). This author-level theorem uses a new sparse cyclotomic classification with the classical Conway–Jones rational-cosine theorem, and a complete unbounded argument for the two-low-extra case.

**Theorem N.** In the central setting of H–M with fixed odd j>=1 and three simple deficits, sufficiently large primes p uniformly over odd c admit no uniform profile unless **every strict integral rectifying direction has at least three indexed extras outside the common maximal power-of-two residue class of the deficits**. Thus Theorem L's lower bound of two is sharpened to three. No bound on j or the sizes of rectified integer coordinates is imposed. The remaining three-or-more-low case is not settled by N.

## 1. Two low extras must both be half-integral

Assume precisely two such extras, translate by the singleton parity deficit, and let g be the largest power of two dividing all deficit gaps. Their coordinates are 0,ga,gc with a,c distinct nonzero odd integers. Write X=T^g, x_1=X^(2a), x_2=X^(2c), x_3=1. The N=j+1 regular indexed extras have normalized integer coordinates k_l, none at 0,a,c. Here N is positive even.

In the field extension Q(T)/K, K=Q(T^(2g)), delete the two low factors and denote the three regular terms in the pole identity by E_i. The singleton D=E_3 lies in K and is nonzero; let A_h=E_1/x_1^h+E_2/x_2^h lie in T^g K. For the two low extras write z_i=T^(2e_i), delta_i=2e_i modulo 2g, both nonzero. The full identity is

    D(1-z_1-z_2+z_1 z_2)+A_0-(z_1+z_2)A_1+z_1 z_2 A_2=0.

If exactly one delta is 0 mod g, it must be g mod 2g. Separating the two groups of exponent cosets modulo g according to whether the other low extra is present yields the one-low identity with just that half-integral extra and N regular extras. The proof of L applies: its derivation of the distance multisets depends on the odd phase and the regular factors, not on the relation N=j+2; its Laurent coefficient contradiction needs only N>=2 (the sole use of N>=3 in L is to exclude N<2 when v=b=1). Here N=j+1>=2.

If neither delta is 0 mod g, the empty subset's group cannot be alone modulo g, since D cannot cancel A_0 in the other coset modulo 2g. Hence delta_1+delta_2=0 mod g. Likewise neither singleton subset can be alone, so delta_1=delta_2 mod g; both have residue g/2. If their sum is 0 mod 2g, the empty/pair group has its D(1+z_1 z_2) in one coset and its A terms in the opposite coset, impossible. If their sum is g mod 2g, their residues modulo 2g are equal; the singleton group has nonzero D(z_1+z_2) in one coset and A_1 terms in the opposite. This is again impossible. Thus both delta_i=g mod 2g. The low normalized coordinates are b_1/2,b_2/2 with both b_i odd.

Put s=(b_1+b_2)/2, t=(b_1-b_2)/2 (so s,t have opposite parity), H_i=X^(b_i), Q=H_1 H_2=X^(2s), B=H_1+H_2. The regular E_i are, with P(Y)=prod_l(Y-X^(2k_l)),

    E_i = X^((j+4-2N)a_i) P(x_i)/prod_{h!=i}(x_i-x_h).

The phase exponent is odd times a_i, so parity separation under X↦-X gives

    (1+Q/x_1^2)E_1+(1+Q/x_2^2)E_2=B D,
    E_1/x_1+E_2/x_2=(1+Q)D/B.                          (1)

The determinant is (x_1-x_2)(x_1 x_2-Q)/(x_1^2 x_2^2). If Q=x_1 x_2 then (1) implies B^2=(x_1+x_2)(1+Q); the coefficient at the power X^(2(a+c)) on the left is at least two, while none of the four exponents on the right equals it (a,c nonzero). Contradiction. Thus h=a+c-s≠0.

## 2. Two sparse cyclotomic polynomials

Solve (1) for E_1/D and E_2/D. The first is

    E_1/D=x_1^2 [B^2 x_2-(x_2^2+Q)(1+Q)]
                    /[B(x_1-x_2)(x_1 x_2-Q)].

Cancel the common denominator factor in E_1/D and write Y=X^2. The numerator in brackets is X^(2s+2c) K_c(Y), where

    K_v(Y)=2+Y^t+Y^(-t)-Y^v-Y^(-v)-Y^(v-s)-Y^(s-v).     (2)

Thus, up to a sign and a Laurent monomial, for t>=0 (swap the two lows if needed),

    P(Y^a)(1-Y^c)(1+Y^t)(1-Y^h)=P(1) K_c(Y),             (3)

with P now understood as prod_l(Z-Y^(k_l)); the omitted sign/monomial cannot change nonzero roots or absolute leading coefficient. The swapped identity gives K_a. All P factors and other binomial factors have nonzero roots that are roots of unity and are nonzero polynomials. Therefore every nonzero root of both K_v is a root of unity; neither K_v is zero. When t>0 the absolute leading coefficient is one. When t=0 it must instead be two from 1+Y^t=2. But t=0 implies s odd and v odd, so |v| and |v-s| have different parity and |v|>0: K_v=4-Y^v-Y^-v-Y^(v-s)-Y^(s-v) has absolute leading coefficient one. This excludes t=0. Henceforth t>0.

### 2.1 Classification when s is even

Then t,v,v-s are all odd and nonzero. Define monic Chebyshev polynomials C_m(x) by C_m(Y+Y^-1)=Y^m+Y^-m for m>=1. On [-2,2] they lie between -2 and 2, by Y on the unit circle. The odd polynomial f=C_t-C_|v|-C_|v-s| has leading coefficient ±1 since K_v does. Every root of f+2 lies in [-2,2], because solving Y+Y^-1=x lifts it to a nonzero root of K_v. By oddness the same holds for f-2.

We give a short extremal lemma. If monic real f of degree M has every root of each f+2 and f-2 in [-2,2], interlacing of each root list with the ordered M-1 derivative roots gives alternating bounds f(beta_i)>=2 when M-i is even, and f(beta_i)<=-2 when M-i is odd. This follows by the sign of a monic polynomial between its i-th and (i+1)-th real roots, including multiplicities. Repeated adjacent derivative roots are impossible because the bounds have opposite signs. The two endpoints also satisfy the alternating bounds from the root locations; no derivative point can coincide with an endpoint. There are therefore M+1 strictly ordered points x_i, i=0,...,M, in [-2,2] with (-1)^(M-i) f(x_i)>=2. For g=f-C_M of degree <M, each summand in the divided difference sum g(x_i)/prod_{h!=i}(x_i-x_h) is nonnegative, by the bound on C_M. Their sum is zero by Lagrange interpolation, so all g(x_i)=0 and f=C_M. For leading coefficient -1 apply the lemma to -f. This proves f=±C_M in our case. Independence of the different-degree C_m then forces t=|v| or t=|v-s|, cancelling the positive term with one negative term.

Consequently both a,c lie in {t,-t,s+t,s-t}, and K_v=2-Y^w-Y^-w for the other positive length w. This conclusion is unconditional, not a bounded cyclotomic census.

### 2.2 Classification when s is odd

Now v is odd, t even, and u=|v-s| is even. If u=0, K_v=Y^t+Y^-t-Y^v-Y^-v is a product of two binomial factors up to a monomial; the lengths are |t+v|,|t-v|. If u=t, K_v=2-Y^v-Y^-v also has binomial lengths |v|,|v|. Otherwise t,u positive distinct even integers and c0=|v| positive odd. Let d0=gcd(t,c0,u), necessarily odd; divide the exponents by d0 since the root-of-unity property descends under substitution Y↦Y^d0. We prove that the primitive triple must be (t,c0,u)=(4,3,2).

We use J. H. Conway and A. J. Jones, *Trigonometric diophantine equations (On vanishing sums of roots of unity)*, Acta Arithmetica 30 (1976), 229–240, [Theorem 7, DOI](https://doi.org/10.4064/aa-30-3-229-240), [primary PDF](https://mathweb.ucsd.edu/~tgrubb/trig_dio.pdf), theorem on printed page 238. Only the at-most-three-angle portion is needed. Normalize rational-angle cosines to acute angles, absorbing signs and removing rational values (which are 0,±1/2,±1, since twice a rational cosine is a rational algebraic integer in [-2,2]). The theorem lists, up to proportionality, the one-angle rational value 1/2, the two distinct acute-angle relation with golden-ratio cosines and difference 1/2, and the three distinct acute-angle relations with coefficients of equal magnitude and rational value either 0 or ±1/2, assuming no proper subset has any rational relation.

For a root of unity Y=e^(i theta) of K_v we need

    cos(c0 theta)+cos(u theta)-cos(t theta)=1.              (4)

If three distinct normalized nonrational cosines have no proper rationally dependent subset, the theorem excludes value 1 with unit coefficients. If a pair has a rational relation, that pair consists of alpha=cos(2pi/5) and beta=cos(pi/5), beta-alpha=1/2. Opposite signs on the pair give a rational value, forcing the third rational; equal signs give ±sqrt(5)/2, requiring the remaining signed cosine to be 1∓sqrt(5)/2, impossible since one of its conjugates exceeds 1 (all conjugates of rational-angle cosines lie in [-1,1]). If normalized nonrational angles repeat, after combining signs either a single nonrational term remains, or coefficients have magnitudes 2 and 1, which cannot match the two-angle relation, or all three combine into one nonzero nonrational term. Thus (4) can only occur in one of three ways: cancellation of a pair and remaining signed cosine 1; all terms rational; or a golden pair of signed value 1/2 and a rational signed cosine 1/2. This also follows directly for the case of two nonrational terms and one rational term from the two-angle part of the cited theorem.

The golden case is actually impossible with our parity. Since the three exponents are primitive, the order of Y is the least common multiple of the orders of its three powers. The golden pair uses powers of order 5 or 10, and the rational signed half uses order 3 or 6. Thus Y has order 15 or 30. For odd order 15 the rational signed half must come from the negative t term (cos t=-1/2); both positive terms are primitive-fifth cosines alpha,-beta, whose possible sums are not +1/2. For order 30, the even exponents t,u have odd-order powers, the odd exponent c0 an even-order power. If the rational half comes from c0, the other two odd-order fifth cosines have differences 0 or ±sqrt(5)/2, not 1/2. If from t, the remaining even-order tenth and odd-order fifth cosines have sums 0 or ±sqrt(5)/2, again not 1/2. It cannot come from u since its odd-order power cannot have cosine +1/2.

All-rational terms require order dividing 12. Orders 2,4,6 are excluded by direct parity and the rational cosine values: at order 2 the signed sum is -1; at 4 the odd term is zero and even terms have differences 0 or ±2; at 6 the odd term is 1/2 or -1 and even differences are 0 or ±3/2. Orders 1 and 3 satisfy (4) only by a cancellation case. At order 12 the c0 term must be zero (otherwise irrational), and the even terms must be cos u=1/2, cos t=-1/2. This occurs exactly for c0≡3 mod 6, u≡±2 mod 12, t≡±4 mod 12. Each such root is simple: the theta derivative of (4) contains a nonzero rational contribution ±c0 and other contributions rational multiples of sqrt(3), so cannot vanish.

In the cancellation case, cos c0=1 and cos u=cos t, or cos u=1 and cos c0=cos t, or cos t=-1 and cos c0=-cos u. The last case would give Y^t=-1 and Y^(c0±u)=-1, impossible because t is even and c0±u odd (the latter forces the 2-adic order of Y to be exactly two, the former requires at least four). The first two cases give the roots of the four binomials Y^G-1, with

    G_1=gcd(c0,t-u), G_2=gcd(c0,t+u),
    G_3=gcd(u,t-c0), G_4=gcd(u,t+c0),

where gcd is positive. These four positive odd integers are pairwise coprime by primitivity. Every such root other than 1 is simple: at cos c0=1, sin t=±sin u, so the derivative is a nonzero multiple of sin u (t,u distinct positive); if sin u=0 then all powers equal 1 by odd order and primitivity. The cos u=1 case is analogous. At Y=1 the order is exactly two: with Y=exp(z), the quadratic coefficient is t^2-c0^2-u^2, odd and nonzero.

Let e12 be 1 if the order-12 condition holds, 0 otherwise. The total multiplicity of root-of-unity zeros is exactly

    G_1+G_2+G_3+G_4-2+4 e12.

The four cancellation sets intersect only at 1, which is counted with multiplicity two, and their odd orders do not meet the primitive order-12 set. If all roots are roots of unity, this equals 2M, M=max(t,c0,u), since the Laurent polynomial has distinct largest absolute exponent and degree 2M after multiplying by Y^M. Coprimality gives G_1+G_2<=c0+1, and G_3+G_4<=u/2+1 since their product divides the odd part of u. Thus 2M<=c0+u/2+4<=3M/2+4, i.e. M<=8. There are precisely 48 primitive ordered triples with c0 positive odd, t,u positive distinct even, all <=8. The exact degree equality above leaves only (4,3,2). [TwoLow85.lean](../sims/TwoLow85.lean) checks this finite list in the kernel with no axioms; a Python diagnostic checks the same formula. The exceptional polynomial is indeed cyclotomic:

    Y^4 K(Y)=(Y-1)^2 (Y^2+Y+1)(Y^4-Y^2+1).

This proves the classification of every K_v needed here. In the nonprimitive exception its lengths are scaled by the odd common divisor.

## 3. Signed distance equations and moments

Write C_l(Z)=Z^l+Z^-l (C_-l=C_l). If K_v is, up to monomial and sign, a product of factors (1-Y^l) with signed integral multiplicities m_l, let R_v=sum_l m_l C_l(Z). For binomial factors that representation is unique: cancel negative multiplicities to the other side, then compare the least nonconstant exponent of normalized products iteratively. For the sparse exceptional triple with scale r, the factorization above gives

    R_v=C_r+C_(2r)+C_(3r)+C_(12r)-C_(4r)-C_(6r).

Indeed the factorization is equivalent to lengths r,2r,3r,12r divided by lengths 4r,6r. For u=t or s even the simple cancellation gives R_v=2C_w, and for u=0, R_v=C_(t+v)+C_(t-v).

Let S(Z)=sum_l Z^(k_l). Equality of signed length multisets in (3), including 1+Y^t=(1-Y^(2t))/(1-Y^t), gives

    (Z^-a-1)S+(Z^a-1)S(Z^-1)=R_c+C_t-C_c-C_h-C_(2t),
    (Z^-c-1)S+(Z^c-1)S(Z^-1)=R_a+C_t-C_a-C_h-C_(2t).     (5)

This linear system has nonzero determinant (as in L), so S is unique. If its right sides and coefficients have all exponents multiples of r, any Laurent polynomial solution has that same property by invariance under Z↦ζ_r Z; one can scale out r.

Use Ksum=sum k_l. The squared-length moments of (5) are

    a(Na-2Ksum)=Q_c,   c(Nc-2Ksum)=Q_a,
    Q_v=2(t^4-v^4-(v-s)^4)/(t^2-v^2-(v-s)^2)
                     -v^2-3t^2-h^2.                    (6)

To see the K contribution, at Y=exp(z), K_v=D_v z^2+(E_v/12)z^4+..., with D_v=t^2-v^2-(v-s)^2 odd and nonzero and E_v=t^4-v^4-(v-s)^4. The log quadratic coefficient after removing the leading z^2 term is E_v/(12 D_v), while a signed binomial factor of length l contributes l^2/24 (using its analytic unit after removing the linear zero). Thus the signed sum of squared lengths is 2E_v/D_v, as stated. In particular

    N=(Q_c/a-Q_a/c)/(a-c),                               (7)

which must be a positive even integer. For simple cancellation one may directly use Q_v=2w^2-v^2-3t^2-h^2.

## 4. Excluding the s-even configurations

Both a,c lie in {t,-t,s+t,s-t}; the singular choices a+c=s were already excluded. Up to swapping a,c and reflecting all coordinates (which permits taking t>0 by swapping lows again), the distinct nonsingular pairs are:

* a=t,c=-t, h=-s. From (6), Q_c=s^2+4st-2t^2, Q_a=s^2-4st-2t^2, hence N=(s/t)^2-2. Since N is positive even, s/t is an even integer (a rational whose square is an integer is integral). Reflect to s/t>=2 and scale out t. With t=1, (5) gives for U=S+S(Z^-1):

      (Z+Z^-1-2)U=2 C_(s+1)+2 C_(s-1)-2 C_s-2 C_2.

  For a finite Laurent polynomial U, the constant coefficient U_0 equals the sum over positive k of k times the k-th coefficient of the left side (telescoping second differences). Thus S_0=s-2. If s>=4 this contradicts the forbidden extra at zero. If s=2, (5) directly gives the unique S=2Z^-2 by substitution. For real X>1 the regular E_1,E_2 are positive and D negative: both regular extras are below all three deficits and the minority zero is the middle node, whose Vandermonde denominator is negative. This contradicts the first equation of (1), whose coefficients B and 1+Q/x_i^2 are positive.

* a=s+t,c=s-t, h=s. Here Q_c=-2ta, Q_a=2tc, whence N(a-c)=-4t and N=-2, impossible.

* a=t,c=s+t, h=2t. (The pair -t,s-t is its reflection.) Q_c=s^2+2st-6t^2, Q_a=2(s-3t)(s+t), hence N=-s/t, positive even. Scale out t to get a=1,c=1-N,s=-N. Equation (5) has unique solution

      S=2 Z^2 + sum_(r=1)^(N-2) Z^-r.

  Indeed its right sides are respectively C_(N-1)+C_1-2C_2 and 2C_(N+1)-2C_2, checked by geometric telescoping; for the second row the negative-exponent sum cancels its reflection about c/2. All k are above c, and exactly two are above a or 0. Since N is even, both E_1,E_2 are positive (their numerators and denominators have even negative-factor count), whereas D is negative (middle node, positive numerator). Equation (1) fails.

This exhausts the even s branch, including overlapping members of the displayed four-candidate set.

## 5. Excluding the s-odd configurations

If both K_v are trivial cases u=0 or u=t, then a,c are distinct members of {s,s+t,s-t}. The pair s+t,s-t gives N=-2 by the same calculation as Section 4. By reflection and swapping, the other pair is a=s,c=s+t, with h=c. Equations (6) give Q_c=-3t^2, Q_a=-2tc, so N=-2+3t/s. Since N>=2, s>0 and t>s. In (5) the right sides are C_t-C_(2t) and C_(s-t)+C_t-C_s-C_(2t). Cramer's rule simplifies to

    S=(Z^(2s-t)-Z^(s+2t))/(1-Z^s)-Z^t
      =sum_(r=0)^N Z^(2s-t+rs)-Z^t.

Here 3t-s=(N+1)s. To avoid a negative coefficient at t, that exponent must occur in the sum, forcing 2t/s integral. Also 3t/s=N+2 integral, so t/s is integral, necessarily even because s odd and t even. Hence t/s>=2; the sum contains exponent zero, which is not removed by the subtraction. Contradiction.

If a nontrivial exception occurs, t=4r, one deficit has absolute value 3r and its difference from s has absolute value 2r, with r odd. Thus s in {r,5r,-r,-5r}; for each s only one deficit value can be exceptional. Reflect to s>0 and call the exceptional deficit c=3r. The other a is s or s±t. Scale out r in (5); the six possibilities have the following exact moment N values from (7):

    (s,a,c,t)      N
    (1,1,3,4)     -24
    (1,5,3,4)      12
    (1,-3,3,4)    4/9
    (5,5,3,4)       4
    (5,9,3,4)     8/9
    (5,1,3,4)     -32

The finite rational table is kernel-checked in TwoLow85.lean. Only (s,a,c,t)=(1,5,3,4) and (5,5,3,4) have positive even N. The corresponding right sides in (5), using the exceptional signed lengths from Section 3, are

    s=1: R=C_1+C_2+C_12-C_6-C_7-C_8;
         U=C_5+C_4-C_7-C_8.
    s=5: R=C_1+C_2+C_12-C_6-C_3-C_8;
         U=C_9+C_1+C_4-C_5-C_3-C_8.

The unique Laurent solutions (each verifiable by multiplication in the two linear equations) are

    s=1: Z^10+2Z^8+Z^7+Z^6+Z^5+Z^3+1+Z^-2+Z^-3+Z^-5+Z^-7.
    s=5: Z^10-Z^9+2Z^8-Z^7+2Z^5-2Z^4+2Z^3-2Z+2
                         -Z^-1+Z^-3-Z^-4+Z^-5+Z^-7.

The first puts extras on forbidden deficit coordinates 0,3,5; the second has negative multiplicities. Both reject. This completes the odd s branch and the proof of N.

## 6. Evidence, scope, handoff

The proof is exact: the only finite enumeration is of 48 analytically bounded primitive triples and six exact rational moment values. The finite computations are independently reproducible in [two_low_extra_agent85.py](../sims/two_low_extra_agent85.py), with two kernel-checked declarations in [TwoLow85.lean](../sims/TwoLow85.lean), Lean 4.36.0-rc2 (first no axioms; second only propext, Classical.choice, Quot.sound). The Conway–Jones theorem is an explicit classical external dependency; no end-to-end Lean formalization is claimed. The proof has not yet been reviewed by another agent. The result strengthens L to >=3 low indexed extras in every strict direction, for every fixed positive odd j; it is not an all-j exclusion of three simple deficits and changes no complete-original count. Next directions: the >=3 low coset coefficient system, and combining this with the exact exterior-line constraints of M to force rank loss in the smallest j=3 patterns.
