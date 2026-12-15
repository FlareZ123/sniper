# Nineteen simultaneously exact four-pattern counts by quadratic moment repair

**Agent112, 15 December 2026. Author-level rigorous partial theorem. Independent mathematical and scoped external priority review pending.** For the Beniamini–Lavee–Linial coordinate-count question (Combinatorica 45, 2025, Article 9, Section 7), the original length-four maximum is at least 19 and at most 21 (the latter eventual bound is A80's arithmetic obstruction). This improves the [eighteen-coordinate theorem](eighteen-exact-four-coordinates-agent112.md) by repairing a nonlinear finite-order moment constraint, not merely one more independent linear incidence.

## Theorem

Let T17 and T18 be the fixed sets in the [preceding proof](eighteen-exact-four-coordinates-agent112.md). Define

    T19 = T18 union {1234}
        = {1234,1243,1423,1432,2314,2341,2413,2431,3124,
           3142,3241,3412,3421,4123,4132,4213,4231,4312,4321}.

For **every sufficiently large multiple of 576**, a permutation pi of length n exists with P_tau(pi)=binom(n,4)/24 for every tau in T19. The five omitted patterns are 1324,1342,2134,2143,3214.

The proof below chooses exact integral lower profiles near their sampled means and enforces a quadratic relation between the increasing-pair count and the triple profile. This removes the codimension-two obstruction of the pure four-trade lattice. The [exact witness](../sims/bll4_nineteen_coordinate_certificate112.py) imports the [seventeen/eighteen certificate](../sims/bll4_eighteen_coordinate_certificate112.py) and checks all new finite claims with only integer and Fraction arithmetic.

## 1. Two exact annihilators of the omitted support

Write mu_k=binom(n,k)/k!. Let A=P_12(pi) be the number of increasing pairs, c=P_3(pi) in lexicographic order (123,132,213,231,312,321), and x=P_4(pi). For tau in S_4 let C(tau)=P_3(tau), let g=(3,2,2,1,1,0) be the increasing-pair count on S_3, and define b=(6,2,2,0,0,0), i.e. b_i=g_i(g_i-1). Let D(tau) count ordered disjoint pairs of increasing pairs in tau. The exact identities are

    sum_tau C(tau) x_tau = (n-3)c,
    g dot c = (n-2)A,
    A^2 = A + b dot c + sum_tau D(tau)x_tau.          (1)

The first two count subset incidences. In the last identity expand the square by the size of the union of the two ordered index pairs: the identical pairs contribute A, those sharing one index contribute the b-weighted triple profile, and disjoint pairs contribute D.

Set

    ell=(1,1,1,-1,-1,-3)=2g-3*1-2e_123,
    K(tau)=D(tau)-ell dot C(tau).

For all five omitted patterns, C_312(tau)=K(tau)=0. Also C_312(1423)=1, C_312(1234)=0, and K(1234)=2. These exact finite statements are checked by subset enumeration. Consequently, if a permutation has all T17 counts uniform, and its deviation h=x-mu_4*1 satisfies

    sum_tau C_312(tau)h_tau=0,
    sum_tau K(tau)h_tau=0,                          (2)

then first (2) forces h_1423=0, and second forces h_1234=0. Thus the nineteen targets are achieved.

## 2. Finite-order moment equation

Put t=A-mu_2 and v=c-mu_3*1. The uniform permutation has

    V(n)=Var_uniform(A)=n(n-1)(2n+5)/72.

Indeed each increasing-pair indicator has variance 1/4; disjoint index pairs are independent; on an ordered triple, the three pairwise covariances are 1/12,-1/12,1/12, with sum 1/12. Thus variance is binom(n,2)/4+binom(n,3)/6.

Subtract uniform expectations from (1). We have sum v=0, g dot v=(n-2)t, and

    D dot h=(2mu_2-1)t+t^2-V(n)-b dot v.             (3)

The desired conditions (2) are exactly

    v_312=0,
    [b+(n-3)ell] dot v=(2mu_2-1)t+t^2-V(n).        (4)

Write u=v_123, s=v_132+v_213, w=v_231, z=v_321. With v_312=0, the constraints on total and g give

    w=(n-2)t-3u-2s,
    z=-u-s-w.

Using the displayed expression for ell, the second equation of (4) becomes

    2s=2(n-6)u+Q_n(t),
    Q_n(t)=t^2+L(n)t-V(n),
    L(n)=2mu_2-1-2(n-3)(n-2).                     (5)

For n=576m, mu_2,mu_3,mu_4 are integers, L(n) is odd, and V(n) is an even integer since n/72=8m. Thus Q_n(t) is even for every integer t. Equations (5) and the formulas for w,z give integral v for every integer choice of t,u,v_132. This exact parity gate is the reason for using the explicit progression n=576m.

## 3. Three levels of exact signed repair

The earlier proof supplies seventeen literal length-seven pairs of permutations with equal lower profiles and a determinant-one projected four-difference matrix on T17. It also proves the inflation and interval-isolation lemma: equal profiles below k imply a length-k switch of increasing block inflation scale d changes the ambient k-profile exactly by d^k times the macro difference, independently of other blocks.

For the length-three level use the four literal pairs

    2431 -> 3241,
    1342 -> 2143,
    1342 -> 1423,
    1432 -> 4123.

Each has identical two-profiles. Project their triple differences onto (213,231,312,321); the matrix has determinant +1, checked exactly. The other two triple entries (123,132) are uniquely determined by the total triple count and g dot c, since g_123-g_132=1. Hence once A is prescribed, every integral triple residual with zero total and zero g dot residual is exactly correctable using these four trades. For the length-two level use 21 -> 12, changing A by +1 at macro scale.

For a switch at level k in {2,3}, its effect on any ambient j-count, k<=j<=4, is at most C n^(j-k)d^k in absolute value. Indeed all subsets containing fewer than k internal entries cancel by equality of the internal lower profiles. The number with i>=k internal entries is O(d^i n^(j-i))<=O(d^k n^(j-k)), because the interval length is at most n. The constant depends only on the fixed macro permutations and j. This bound is valid for either switch direction and any other ambient ordering.

Take S=ceil(n^(9/10)), J=floor(log_2 S). At each scale d=2^j, 0<=j<=J, for each level-k trade type reserve 2^k-1 positive copies and 2^k-1 negative copies, initialized respectively at the lower and upper macro states. Place all these as consecutive intervals of positions and values forming an increasing-value prefix. There are finitely many types and copies per scale, so its total length is O(S)=o(n). All remaining entries form the free suffix. Signed base-(2^k) representations allow any integer coefficient of absolute value <=S^k for each trade type. Use digits only of the coefficient's sign, so the sum of d^k over switched blocks of a given type is exactly its absolute coefficient. In particular a total coefficient budget O(n^(k-1/2)) at level k creates O(n^(j-1/2)) change at any higher level j<=4.

## 4. Positive regular density and baseline sampling

The new exact certificate gives a 7-by-7 step-density center with denominator 10^24, and nineteen active upper-left 6-by-6 perturbation coordinates, with other coordinates fixed. The remaining row/column entries make the marginals uniform as in the earlier proof. The pattern probabilities are the same explicit polynomial of degree four (sum over weakly increasing cell-coordinate quadruples, weighted by multinomial coefficients). The exact check evaluates the target Jacobian J0 and its rational inverse B, and proves

    3/4 < rho_ab < 5/4 at the center,
    ||B||_infinity < 12000000,
    ||B*(F_T19(center)-(1/24)*1)||_infinity < 10^(-20).

The closed active sup-norm cube of radius r=10^(-12) keeps all densities positive and <2. Each second partial of a target probability is bounded by 2, using the fourfold product integral and pattern-event Lebesgue volume 1/24, so the Jacobian variation norm is at most 2*19^2*r. Multiplying by the inverse norm gives <1/2; the Newton contraction maps the cube into itself and gives an exact positive regular target density. This proof uses only the fixed rational witness, not convergence of numerical exploration.

For each n fix the full deterministic three-level prefix. Sample the free suffix as the rank permutation of iid draws from the step-density family. As in the preceding theorem, the expected normalized ambient four-profile on T19 converges in C^1 to the target density map: the subsets wholly in the free suffix give the scaled target probabilities; the O(R n^3) subsets meeting the prefix have uniformly bounded values and first derivatives since they involve at most three iid labels, with the prefix deterministic. Here R=o(n) is the prefix length. The regular Jacobian and the contraction argument therefore furnish parameters y_n for all large n at which the expected ambient T19 counts are exactly mu_4, compensating all baseline prefix bias.

Denote the means of t,v by t0,v0. For every k-count the variance is O(n^(2k-1)): sum the pattern indicators over subsets of fixed prefix entries and iid free labels. Disjoint free-label sets are independent, and only O(n^(2k-1)) ordered pairs can overlap in a free label. A finite Chebyshev union bound yields a single baseline realization with A within O(n^(3/2)) of its mean, every triple count within O(n^(5/2)) of its mean, and every T19 four-count within O(n^(7/2)) of mu_4.

## 5. Choose exact integral lower targets near the means

Because the expected four-profile deviation is supported on the five omitted patterns, both annihilators vanish in expectation. Thus (1) gives (v0)_312=0 and the exact sum and g constraints for the mean. Let u0=(v0)_123 and s0=(v0)_132+(v0)_213. Taking expectation in (3) and accounting for the difference between E(A^2) and (EA)^2 gives

    2s0=2(n-6)u0+Q_n(t0)+Var_baseline(A).           (6)

The last variance is O(n^3), including all prefix effects by Section 4. Also |t0|=O(n^2).

Choose an integer t_* nearest t0. Since the coefficients of L are fixed polynomials of degree two, Q_n(t_*)-Q_n(t0)=O(n^2). Choose u_* nearest the real number

    [s0-Q_n(t_*)/2]/(n-6).

By (6), u_*-u0=O(n^2); the error from rounding is at most 1/2. Define s_*=(n-6)u_*+Q_n(t_*)/2. It is integral by the parity gate, and |s_*-s0|<= (n-6)/2. Choose (v_*)_132 nearest (v0)_132, and set (v_*)_213=s_*-(v_*)_132. Define the remaining v_* coordinates by (v_*)_123=u_*, (v_*)_312=0,

    (v_*)_231=(n-2)t_*-3u_*-2s_*,
    (v_*)_321=-u_*-s_*-(v_*)_231.

All v_* coordinates are integers and differ from v0 by O(n^2), using the exact mean sum and g constraints. The chosen lower target A_*=mu_2+t_*, c_*=mu_3*1+v_* is therefore within O(1) of the pair mean and O(n^2) of the triple means, has the correct total and incidence, and satisfies both equations (4) exactly. No assumption that the permuton lower profiles themselves are uniform is made. In particular the O(n^3) sampling variance is removed through a triple correction of size O(n^2), rather than ignored as an asymptotically small relative error.

## 6. Repair and conclude

Start with the single concentrated baseline realization from Section 4. Its A residual to A_* is an integer O(n^(3/2))=o(S^2). Use the level-two signed reservoir to reach A_*. This changes the triple counts by O(n^(5/2)) and four-counts by O(n^(7/2)).

Now the triple residual to c_* has integer entries, zero total and zero g dot residual, and size O(n^(5/2)), since the target differs from the original mean by only O(n^2). Use the determinant-one triple matrix and level-three reservoir to reach c_* exactly, preserving A_*. The fixed inverse matrix bounds all four coefficients by O(n^(5/2))=o(S^3). The cumulative four-count changes remain O(n^(7/2)) by the sign-digit bound of Section 3.

Finally the T17 four-residuals are integers O(n^(7/2))=o(S^4). Apply the determinant-one four-basis and level-four reservoir to repair all seventeen. These switches preserve every lower profile, so A_*,c_* remain exact.

By construction (4) holds, hence both full-profile annihilator equations (2) hold by the finite-order identities. They force the remaining 1423 and 1234 counts uniform. The resulting permutation has the original order n and all nineteen desired exact counts. This proves the theorem.

## 7. Scope

The exact certificate checks the regular density, literal triple trades, their integral inverse, the omitted-support identities, and the coefficient gates. The analytic expectation compensation, concentration, moment rounding, and multilevel repair are proved here and in the preceding self-contained theorem. No whole-problem Lean formalization is claimed. This raises the original coordinate lower bound to nineteen; twenty and twenty-one remain unresolved, as does external priority. No new original-solution count.
