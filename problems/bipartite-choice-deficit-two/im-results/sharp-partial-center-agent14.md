# Exact sharp partial-center triangle minimum

Agent14 companion theorem, 4 December 2026. This sharpens the partial-center estimate in the finite deficit-two proof. The proof combines an analytic marked-singleton inequality with a fixed exact rational identity for the full marked-pair domain. The certificate is replayed with integer arithmetic; a numerical optimizer is not a premise. Independent persistent review of this new companion remains pending.

## Statement

Let three normalized full lists have no common color. A partial fourth list of normalized size a, 0<=a<=1, has no genuinely private color and may mark colors lying in either one or two of the triangle lists. Write v for the weighted sum of minimal transversals after adjoining that partial fourth list. Then the exact continuous minimum is

`v >= 3a/4-a^2/3+7a^3/108`.

For every a>0 the unique normalized minimizing support profile, up to permuting the triangle rows, has marked singleton mass a/3 on each triangle row, unmarked pair mass `(1-a/3)/2` on each pair of rows, and no other positive support masses. All triangle rows have total mass one. Rational masses are realized by finite lists after scaling their common denominator. For a fixed integer list size s and partial size k>0, equality is possible precisely when 3 divides k and s-k/3 is even; otherwise its finite-grid minimum is strictly larger. At a=1 the continuous exact minimum is 13/27. When a=0, every unmarked triangle has v=0. The earlier bound V0(a)=3a/4-a^2/3+a^3/27 is improved by a^3/36.

## 1. Analytic foundation: no marked pair colors

First suppose the partial center marks only colors lying in exactly one triangle row. We prove the stronger bound with a variance remainder analytically. This is the only nontrivial extra inequality used in the full-domain certificate.

### Exact polynomial

Let b_i be marked singleton masses, r_i the unmarked pair mass on the two triangle rows other than i, and u_i=1-r_j-r_k-b_i the unmarked singleton masses. They satisfy b_i,r_i,u_i>=0 and sum b_i=a. Enumerating minimal transversals and substituting the row equations gives

`v=1-prod_i(1-b_i)+sum_i b_i*(r_i^2-r_i)`

or equivalently

`v=3a/4-sum_{i<j}b_i*b_j+prod_i b_i+sum_i b_i*(1/2-r_i)^2`.

The polynomial includes zero masses and empty partial center a=0. For a>0, define beta_i=b_i/a and gamma_i=max(0,1/2-r_i)/a. The row constraints imply gamma_j+gamma_k>=beta_i, and replacing a negative 1/2-r_i by zero only reduces the displayed squared remainder. Thus it remains to prove the lemma below.

### A constrained quadratic lemma

For beta_i>=0 with sum beta_i=1 and gamma_i>=0 satisfying gamma_j+gamma_k>=beta_i, let t=sum_{i<j}beta_i*beta_j, P=prod beta_i, and S=sum beta_i*gamma_i^2. Then

`(1/3-t)+P+S >= 7/108`.

If t<=1/4, its first summand is already at least 1/12>7/108. Suppose t>1/4; then all beta_i are positive. Multiplying the three constraints by beta_i and summing gives

`sum_i (1-beta_i)*gamma_i >= 1-2t`.

Weighted Cauchy-Schwarz yields

`S >= P*(1-2t)^2/(t-5P)`.

The denominator is positive, since it is P times `sum_i (1-beta_i)^2/beta_i`. I claim this lower bound is at least `(4t-1)/12`. After multiplication, the required inequality is

`P*(7-28t+48t^2)-4t^2+t >= 0`.

At fixed t in (1/4,1/3], the coefficient of P is positive. The least feasible P occurs at beta=(x,x,1-2x), with 1/3<=x<1/2. To justify this reduction directly, minimize P on the compact set of triples with fixed sum and fixed t; t>1/4 excludes zero coordinates. Lagrange multipliers, after subtracting two derivative equations, force two coordinates equal except at the equal triple. Of the two resulting branches, the one with repeated coordinate x>=1/3 has the smaller product.

Substitution factors the required expression as

`2*x*(1-2x)*(3x-1)^2*(24x^3-16x^2+2x+1)`.

Every factor is nonnegative. For x=(2+y)/6, 0<=y<=1, the last factor is `(y^3+2y^2-y+7)/9>=2/3`. Hence `S>=(4t-1)/12`.

Schur's elementary degree-three inequality gives `P>=(4t-1)/9`. It follows that

`(1/3-t)+P+S >= (1/3-t)+7*(4t-1)/36 = (5-8t)/36 >=7/108`.

This proves the lemma. Equality requires t=1/3, hence all beta_i=1/3. Equality in the weighted Cauchy bound then requires all gamma_i=1/6.

In fact the proof supplies the quantitative version

`(1/3-t)+P+S >= 7/108+(2/9)*(1/3-t)`.

For t>1/4 this is the same displayed bound `(5-8t)/36`; for t<=1/4, writing D=1/3-t>=1/12 gives `D>=7/108+(2/9)D` directly.

### Completion and equality on this face

Set D=1/3-t>=0. The polynomial bound and the lemma give

`v-[3a/4-a^2/3+7a^3/108] >= a^3*(D+P+S-7/108)+a^2*(1-a)*D >=0`.

For a>0 equality requires beta_i=1/3 and gamma_i=1/6. Thus b_i=a/3 and r_i=1/2-a/6, and the full-row constraints force u_i=0. Conversely these masses attain the formula, as direct substitution shows. This establishes the exact minimizing incidence profile in the stated normalized pair-supported class.

The quantitative lemma also gives a useful stability estimate:

`v >= 3a/4-a^2/3+7a^3/108 + (1-7a/9)*(a^2/3-sum_(i<j)b_i*b_j)`.

Its last term is nonnegative on the whole domain. It records a strict cost for unequal marked singleton masses, without asserting a full metric stability theorem for all support masses.

## 2. Exact extension to marked pair colors

Use bit masks 1,2,4 for the full triangle rows and bit 8 for the partial center. The twelve possible actual support types are

`1,2,3,4,5,6,9,10,11,12,13,14`.

Masks 7 and 15 are forbidden by absence of a common triangle color, and mask 8 is not an actual color because the partial center has no private color. Introduce a nonnegative slack variable x_8=1-a solely to write the center mass as a fourth row equation. All four row sums are then one. The support polynomial for v is the sum of products indexed by collections of supports covering all four rows with a private row for every selected support. Selecting two colors of the same support can never be minimal, so this polynomial counts the entire weighted transversal sum exactly. Zero masses and a=0,1 are included.

The fixed standard-library checker `partial_center_sharp_agent14.py` reconstructs this polynomial by exhaustive subset enumeration, checks private-row minimality, and constructs the following exact valid constraints:

- The four row equations, multiplied by all needed nonnegative monomials through total degree four.
- For every two triangle rows, their two-list inequality 4W-3>=0.
- The three-row no-common-color inequality 16w-11>=0.
- The analytic variance inequality from Section 1 after unmarking all marked-pair colors. In that submodel the marked singletons are b_i and the unmarked triangle pair masses are Q_i=r_i+p_i. It still has three full rows and total marked-singleton mass B<=1, so every hypothesis of Section 1 applies.
- The squares `(2x_S-1)^2`, `(x_S-x_T)^2`, and `(2x_S+2x_T-1)^2`, with the nonnegative monomial multiples needed through degree four.

The constraints and objective are averaged over the six permutations of the triangle rows. A monomial orbit variable denotes its average over those permutations, and is nonnegative for every feasible support assignment. This is a symmetry reduction of a polynomial identity, not an assumption that a minimizing assignment is symmetric.

The resulting system has 511 monomial-orbit variables, 457 equation rows, and 3448 inequality rows. The exact target is

`108*v-81*a+36*a^2-7*a^3`.

The fixed rational packet `partial-center-sharp-agent14.json` has common denominator

`9482419539868712536784`.

It uses 305 signed equation multipliers and 87 nonnegative inequality multipliers. Subtracting these multiples from the denominator times the target leaves exactly 43 positive monomial-orbit coefficients and all other coefficients zero. The normalization-row multiplier is zero; there is no hidden numerical error or negative residual allowance. Hence the target is an explicit sum of nonnegative quantities on the full domain. This proves the claimed lower bound, including marked pair colors.

The explicit symmetric profile in the statement attains the polynomial identically, as verified analytically in Section 1. Thus the bound is the exact minimum for every a in the continuous normalized domain.

### Equality in the full marked-pair domain

Write p_i for the marked pair opposite triangle row i, r_i for the corresponding unmarked pair, b_i for a marked singleton on row i, and u_i for an unmarked singleton. The exact residual has strictly positive coefficients on the following four monomial orbits; the verifier checks strict positivity explicitly:

`(11,11,13,13)`, `(9,14,14)`, `(3,12,13)`, `(1,10,10,10)`.

An orbit average of nonnegative monomials vanishes only when every monomial in it vanishes. At equality these four orbits therefore force, respectively:

- p_i*p_j=0 for distinct i,j, so at most one marked pair is positive;
- b_i*p_i^2=0;
- b_j*r_j*p_i=0 whenever j!=i;
- u_i*b_j^3=0 whenever i!=j.

Suppose p_i>0. Then b_i=0. If some b_j>0 with j!=i, the third and fourth constraints give r_j=u_i=0. Since all other marked pairs vanish, the full equation at row i forces the remaining opposite unmarked pair r_k=1. But row j also contains p_i and b_j, so its total would exceed one. Thus every b_j is zero. Now p_i=a>0 is the only marked support. Every minimal transversal for the partial center consists of that marked-pair color and one color from the opposite full row, so v=a. This is strictly greater than V1(a), a contradiction. Hence all p_i vanish at equality. Section 1 then forces the stated unique marked-singleton profile.

### Reproduction

The verifier uses only Python's standard library. The fixed packet is 12,462 bytes, SHA256 `2a0340f2c64ecde5c610148e0586a36fac5299a5a2b075553c1ff5c9e1cf1b66`. The verifier and fixed data have Git blobs `5df94ade223bd6348f8c672af6bb1c983f69b2ba` and `8d87081fe7ffbcda77386c7a1191db19bf078538`, respectively. Run without Python's assertion-disabling flag:

```bash
python sims/partial_center_sharp_agent14.py --certificate certs/partial-center-sharp-agent14.json
```

Observed exact output:

```text
PASS sharp partial-center system: 511 orbit variables, 457 equations, 3448 inequalities
PASS exact nonnegative residual identity: 43 positive orbit coefficients
PASS four strictly positive residual orbits enforcing the equality profile
PASS all 0<=a<=1: v >= 3a/4-a^2/3+7a^3/108, including marked pairs
```

The separate scalar checker `triangle_envelope_exact_agent14.py` verifies the analytic uvw factorization and the sharp-attainment identity. The proof of the analytic variance premise is written out above; it is not inferred from computational tests.

## 3. A failed monotonicity shortcut

Replacing a marked pair color by three half-weight pair colors is not generally monotone for v: p_0=1/10, b_0=9/10, all other marked or pair masses zero is a feasible counterexample, and the replacement increases v by 19/500. Thus that shortcut cannot establish the unrestricted extension. The exact identity in Section 2 supplies the missing argument instead.
