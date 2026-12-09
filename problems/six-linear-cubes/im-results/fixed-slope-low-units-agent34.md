# Complete fixed-slope unit classification in the remaining prime-adic regimes

Agent 34, 1 December 2026. **Exact local theorem, not an integral fixed-target solution.** Together with [Z_3 classification](fixed-slope-unit-local-agent34.md) and [five/six unit slope theorem](fixed-slope-good-primes-agent34.md), this gives a finite exact unit-target criterion at every prime for arbitrary fixed primitive slopes, not necessarily paired. Source: [Tong, MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in). Independent review and wider priority pending.

Fix a prime p and six nonzero a_i in Z_p with sum a_i^3=0, at least one unit. Let r count the unit slopes, so r>=2. We classify unit N for p>=5 and r<=4, and for p=2 (all r). The required equations are L=sum a_i^2 b_i=0, Q=sum a_i b_i^2=0, F=sum b_i^3=N.

## 1. Exact block decomposition, valid even at p=2

Reorder units first; translate x to arrange b_1=0, which preserves the constant when L=Q=0 and preserves all nonunit intercept residues. Eliminate b_2=-a_2^(-2) sum_{i>=3} a_i^2 b_i. Let I={3,...,r} and J={r+1,...,6}, y=(b_i)_{I}, c=(b_j)_{J}, k0=a_2^(-3), t=sum_I a_i^2 y_i, z=sum_J a_j^2 c_j, s=sum_I a_i^3, sigma=sum_J a_j^3. The quadratic condition is

    Q=sum_I a_i y_i^2 + sum_J a_j c_j^2 + k0(t+z)^2.

Put kappa=1/(a_2^3+s) = -1/(a_1^3+sigma), a p-adic unit. Let U(y)=sum_I a_i y_i^2+k0(sum_I a_i^2 y_i)^2. Define y'=y+kappa a_I z. Expanding and using kappa(1+k0 s)=k0 gives exactly

    Q=U(y')+sum_J a_j c_j^2+kappa z^2.

The matrix of U has determinant (prod_I a_i)(1+k0 s), a unit by the displayed formula (or the empty block when r=2). Its change of y coordinates is integral and identity modulo p, since z is divisible by p^2.

There is an exact rank-one isometry of the second summand to a diagonal form. Solve 2q+sigma q^2=kappa: for odd p use Hensel at q=kappa/2 modulo p since sigma is divisible by p^3. For p=2 write q=h/2 and solve h+(sigma/4)h^2=kappa, whose derivative is odd and whose coefficient sigma/4 is even. Set c'=c+q a_J z. Direct expansion gives

    Q=U(y')+sum_J a_j (c'_j)^2.

This is invertible: the inverse on c is c' -> c' - [q/(1+q sigma)] a_J sum_J a_j^2 c'_j, with 1+q sigma a unit. Even at p=2 the correction is divisible by p^2, so both transformations preserve all residues modulo p. This decomposition is exact over Z_p, not only a congruence approximation.

For odd p, U is unimodular and can be diagonalized to unit coefficients by integral Gram--Schmidt: some vector has unit norm (otherwise by polarization its whole matrix would vanish mod p), split it off and iterate. One can choose leading diagonal coefficients by the same procedure over F_p. If r=4, U modulo p is a split binary form iff the product of the four unit slopes is a square modulo p. Indeed its determinant, by the formula above, has square class minus that product.

## 2. Split r=4 for p>=5

On the active units, write b_i=a_i x_i modulo p, weights w_i=a_i^3. Their weighted L,Q cone modulo translation has rank two and, in the split case, a nonzero isotropic vector, i.e. a nonconstant x. The two remaining intercepts are free modulo p, so the target is F_active(x)+c_1^3+c_2^3. At a nonzero target the three-equation Jacobian has rank three: two distinct active x_i give rank two in the first two rows, and either a free c_j is nonzero (its last-row derivative is nonzero) or the active cubic is nonzero, forcing at least three distinct x_i as in [Section 3 of the good-prime proof](fixed-slope-good-primes-agent34.md). Thus any such residue solution lifts.

For p=2 mod 3 the cube map is bijective. For p=1 mod 3 and p>=13, every nonzero T is a sum of two cubes: the smooth plane cubic X^3+Y^3=T Z^3 has at least p+1-2 sqrt(p)>3 points by Hasse, at most three at Z=0. Zero is also a sum of two cubes. Consequently every unit target lifts in these cases.

For p=7 the four active weights must be (1,1,-1,-1) up to permutation, since the nonzero cubes are +/-1. This is split, and L=Q=0 implies the two plus-coordinate values have the same unordered multiset as the minus-coordinate values (equal sum and square sum imply equal product). Hence the active cubic is zero for every direction. The two free cubes give exactly 0,+/-1,+/-2 modulo 7. A nonconstant active direction exists, so all four admitted unit residues lift. Exactly +/-3 are excluded.

## 3. Odd p>=5, r=2,3, or nonsplit r=4: complete finite criterion

In these cases U modulo p is absent or anisotropic, so Q=0 forces y'=0 modulo p. Write y'=p u and diagonalize U over Z_p. The exact quadratic condition is diagonal on four coordinates:

    sum_{i in I} p^2 d_i u_i^2 + sum_{j in J} a_j (c'_j)^2=0,

where d_i are units. In the gauge b_1=0, all active intercepts now vanish mod p (also b_2 by the eliminated equation). Thus a unit target is possible exactly when a residue vector v=(v_j) in F_p^J with sum v_j^3=N mod p can be realized by this diagonal equation with c'_j=v_j mod p. It suffices to realize the residue: the resulting exact constant N0 is a unit with N/N0=1 mod p, and scaling every intercept by a cube root of N/N0 (Hensel, derivative 3 unit) gives the prescribed N.

Here is an exact test of the diagonal equation. Write each coefficient as p^w A with A a unit; for auxiliary u variables w=2, and their residue is unrestricted. For c' variables the residue is the specified v_j. At least one fixed residue is nonzero. Put m=min{w_j:v_j nonzero}. Test each integer 0<=L<=m. Build a sum in F_p as follows.

- A fixed nonzero residue at weight w=L contributes A v_j^2 necessarily; one at weight w>L contributes zero.
- A fixed zero residue may optionally contribute A z^2 for some z nonzero in F_p if L-w is even and at least 2.
- An unrestricted auxiliary variable may optionally contribute A z^2 for some z nonzero in F_p if L-w is even and nonnegative.
- At least one actual contribution must be selected. Require their sum to be zero.

The residue vector is possible iff some choice passes. Necessity follows by taking L the minimum valuation of the nonzero quadratic terms and reducing their normalized sum modulo p. Conversely set the forced residues to integral representatives, and selected optional coordinates to p^((L-w)/2) times their indicated unit; all other optional coordinates are zero. Divide the diagonal equation by p^L. Its residue vanishes, and varying the unit factor of one minimum term has unit derivative 2 A z. Hensel gives an exact zero while preserving all required coordinate residues. This proves sufficiency without a truncation assumption. Enumerating p^(6-r) possible residue vectors and finitely many L and leading terms decides every unit target. Only coefficient valuations and leading units are used, including the leading diagonal coefficients of U.

## 4. p=2: complete unit image

Modulo 2, slope cancellation makes r even, and L=0 makes the sum of active intercept residues zero. Therefore F is odd iff the number of odd nonunit intercepts is odd. The transforms in Section 1 preserve this condition. Once an exact cancellation with odd constant N0 exists, scaling intercepts by the 2-adic cube root of any odd N/N0 gives N (ordinary Hensel). Hence all or none of the odd targets occur for a fixed slope vector.

**r=6:** none, by the parity condition.

**r=4:** write the two nonunit slopes as 2^m A, 2^n B, with m,n>=1 and A,B odd. All odd targets occur unless both of the following hold:

(i) all four unit slopes are congruent modulo 4;

(ii) both m,n are even and either m=n, or m!=n and A+B=4 modulo 8.

In the excluded cases no odd target occurs.

Proof: the matrix U is even unimodular of rank two: its diagonal entries a_i+a_i^4/a_2^3 are even and its off-diagonal a_3^2 a_4^2/a_2^3 is odd. The polynomial U/2 modulo 2 has form alpha y_1^2+y_1 y_2+beta y_2^2. It is anisotropic exactly when alpha=beta=1, i.e. a_3,a_4 agree with a_2 modulo 4, and then a_1 also does by slope cancellation modulo 4. In the split case U/2 represents every 2-adic integer: nonzero vectors realize both residues, and one partial derivative is odd at either such vector. In the anisotropic case U/2 represents exactly zero and all numbers of even valuation: mod 2 it is nonzero on every nonzero vector, so factor out the common power of 2; every odd value lifts from a nonzero vector.

Exactly one nonunit intercept must be odd. In the split case choose any such pair c', and U represents the negative of its diagonal contribution (always even). In the anisotropic case require S=2^m A c_1'^2+2^n B c_2'^2 to be zero or have odd valuation. If either coefficient valuation is odd, choose that intercept odd and the other zero. If both valuations are even, unequal term valuations give an even valuation and fail. Equal term valuations are possible only if m!=n and the odd intercept is on the larger coefficient valuation, the other having valuation |m-n|/2. Then S=2^max(m,n)(A u^2+B v^2) with u,v odd. Since odd squares are 1 mod 8, A+B=2 or 6 mod 8 gives odd valuation one of the parenthesis; A+B=4 gives valuation two, impossible; A+B=0 permits exact zero by the 2-adic square-root criterion -A/B=1 mod 8. This proves the claimed classification.

All branches genuinely occur for primitive integral slopes satisfying cubic cancellation. Four examples, all with the anisotropic active block, are:

| Slopes | m,n | Odd targets |
|---|---|---|
| (1,1,1,5,-4,-4) | 2,2 | none |
| (-3,1,5,5,-6,-2) | 1,1 | all |
| (-23,-3,9,25,-16,-4) | 4,2 | all |
| (-55,33,37,57,-60,48) | 2,4 | none (A+B=4 mod 8) |

**r=2:** the four nonunit slopes have form 2^{w_j} A_j with w_j>=1, A_j odd. Choose a subset I0 of odd size (1 or 3) whose intercepts shall be odd. Let m=min_{j in I0} w_j. Test each integer 0<=L<=m. Force exponent k_j=0 for j in I0. For the other indices optionally choose integer k_j>=1 such that L<=w_j+2k_j<=L+2, or skip the term. In the resulting list ignore forced terms of valuation >L+2; require at least one term of valuation L and

    sum_{listed j} 2^(w_j+2k_j-L) A_j = 0 mod 8.

All odd targets occur iff some subset and some test pass. Necessity follows from the minimum valuation of the actual nonzero terms and odd squares being 1 modulo 8. For sufficiency choose the indicated powers of 2, with skipped entries zero and forced odd entries initially one. Divide by 2^L and vary the odd factor of one minimum term; the required squared value is 1 mod 8, hence has an odd 2-adic square root. This gives an exact zero, preserves the parity pattern, and yields an odd target. The rank-one inverse and unit cube scaling complete the construction.

## 5. Reproduction and remaining scope

The [exact checker](../sims/fixed-slope-low-units-agent34.py) compares the leading valuation tests with independent modular square-sum convolution: 1,483 odd-prime residue cases, 30,720 binary diagonal cases, 1,152 four-unit binary valuation cases, and 400 exact modular block-isometry checks. All pass, including the integral examples. The unbounded valuation classifications are proved analytically above. Together with the previous two manuscripts this decides all fixed-slope unit targets at every prime, but not all nonunit targets for arbitrary fixed slopes, nor the original global integral problem. No verified original-solution count increment.
