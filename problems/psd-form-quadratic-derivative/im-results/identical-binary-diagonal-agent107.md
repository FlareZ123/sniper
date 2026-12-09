# Complete identical-bias six-binary diagonal and strict moment interiors

Agent 107, December 8, 2026; issue #4087. Author-level theorem with exact rational certificate. Independent review and external priority pending. The unrestricted quartic-derivative obstruction interval [6,8] and original count do not change.

## Theorem

Let six independent binary factors have the same rare-to-dominant mass ratio r, with 0<=r<=1 after relabelling. The 64 product grid nodes span a seven-dimensional common-sum space when r>0. Write

    l_S=z_0+sum_(i in S) z_i,  S subset of {1,...,6},
    q(r)=sum_S r^|S| l_S^4.

For every r>0 there is a positive definite quadratic A with q(r) A in C6, the cone of nonnegative finite sums of sixth powers of real linear forms. For r=0 the same holds on the occupied span by using A=l_empty^2. In particular NO positive definite sextic P can have q(r)(D)P negative semidefinite. The same conclusion holds for arbitrary common positive rescalings, independent relabellings, and invertible linear changes of the seven-dimensional space.

Moreover, for every r in [1/256,1] the certificate gives a fixed positive definite A (depending on an interval containing r) for which q(r) A is in the **full interior** of C6. Thus sufficiently small arbitrary perturbations of the quartic q, including nonsymmetric correlated changes in all 64 grid weights, also satisfy q A in C6. No positivity or symmetry of the perturbation itself is needed.

This resolves the full identical-bias diagonal, not all independent unequal biases or arbitrary correlated distributions. It complements the analytic grouped arbitrary-base lifts and mixed strong-skew results.

## 1. Analytic small-r endpoint

For 0<r<=1/256 use Agent59's [hierarchical binary lift](hierarchical-skew-grid-agent59.md), Theorem 1, with six rare fourth roots r^(1/4)<=1/4 and directional dimension seven. This is a cited already established analytic result, not a new verification of it here. It yields the asserted positive definite A. At r=0, q=l_empty^4 and the sixth power itself is the lift.

## 2. Fixed multiplier on each interval

For the remaining r, choose a rational interval [a,b] and positive rational c. Use the independent coordinates x_0=l_empty and x_i=c l_{ {i} }, i=1,...,6. Define

    p_empty=x_0,
    p_S=(1-|S|)c x_0+sum_(i in S) x_i = c l_S  for nonempty S.

Let m=(a+b)/2 and choose the fixed multiplier

    A=x_0^2+sum_(S nonempty) m^(|S|-1) p_S^2.

It is positive definite because it contains every independent coordinate square with coefficient one. In these coordinates

    q(r)=x_0^4+c^(-4) sum_(S nonempty) r^|S| p_S^4.

Both are invariant under permutation of x_1,...,x_6. Their product is polynomial of degree six in r. Put t=(r-a)/(b-a), B_(j,6)(t)=binom(6,j)t^j(1-t)^(6-j). Then

    q(r) A = sum_(j=0)^6 B_(j,6)(t) H_j,
    H_j=[x_0^4+c^(-4) sum_(S nonempty) beta_(j,|S|) p_S^4] A,
    beta_(j,k)=sum_(ell=0)^min(j,k) binom(k,ell) a^(k-ell)
                   (b-a)^ell binom(j,ell)/binom(6,ell).

This follows by expanding (a+(b-a)t)^k and the degree-six Bernstein identity for t^ell. The seven weights B are nonnegative and sum to one on the interval. Hence it suffices to certify each H_j.

## 3. Exact certificate

Use the monomial coefficient divided by its multinomial coefficient as a moment coordinate: for degree d and exponent e, mu_e(F)=[x^e]F/binom(d;e). For a pure dth power of a vector v this is prod_i v_i^e_i.

The invariant degree-six subspace has dimension 30: choose the total degree k=0,...,6 in the six permuted coordinates, and a partition of k padded with zeros, with the exponent of x_0 equal to 6-k. The partition counts are 1,1,2,3,5,7,11, giving 30. These representative moment coordinates determine an invariant form exactly.

For layer k>0, the moment coordinate of sum_(|S|=k) p_S^d at exponent e is

    L(e,k)=binom(6-j,k-j) [(1-k)c]^e_0,

where j is the count of positive exponents among e_1,...,e_6, and the binomial is zero for k<j. This counts the subsets containing the support; use 0^0=1. For layer zero, L(e,0)=1 if all e_1,...,e_6 vanish, otherwise 0. If f and g have degrees four and two, the product moment at e is

    mu_e(Q A) = (1/15) sum_(g<=e, |g|=2)
                       prod_i binom(e_i,g_i) mu_(e-g)(Q) mu_g(A).

The verifier uses these exact formulas to construct all 30 coordinates of all seven controls.

For each control we specify 30 integer ray representatives v, with orbit sextic

    O(v)=sum_(pi in S_6) (v_0 x_0+sum_(i=1)^6 v_(pi(i)) x_i)^6.

Its coordinate mu_e is the corresponding orbit sum of products. Candidate rays are constructed deterministically from the small integer box and rational combinations of rescaled p_S. Clear denominators, divide by the positive gcd, sort the six permuted coordinates, and canonicalize sign; sort the resulting distinct tuples lexicographically. The accompanying [exact verifier](../sims/verify_identical_binary_diagonal107.py) includes the complete 77 lists of 30 indices, encoded in pairs of base-36 digits. Each list selects a square matrix M of orbit columns, and weights are defined uniquely by M w=mu(H_j). Ordinary rational elimination, with nonzero pivots checked, computes the weights; every one is strictly positive, and each of the 30 equalities is rechecked with exact fractions. Thus

    H_j=sum_(v in specified basis) w_v O(v),    w_v>0.

This is an exact finite algebra certificate, not a numerical LP assumption. Numerical LP was used only to discover candidate supports. The independent replay uses Python standard library (integer and Fraction arithmetic), with no optimizer, tolerance, or floating point. The interval boundaries and c are:

| a | b | c |
|---|---|---|
| 1/256 | 1/128 | 5/18 |
| 1/128 | 1/64 | 1/3 |
| 1/64 | 1/32 | 7/18 |
| 1/32 | 1/16 | 7/15 |
| 1/16 | 3/32 | 9/17 |
| 3/32 | 1/8 | 4/7 |
| 1/8 | 3/16 | 12/19 |
| 3/16 | 1/4 | 13/19 |
| 1/4 | 3/8 | 3/4 |
| 3/8 | 1/2 | 13/16 |
| 1/2 | 1 | 13/14 |

Local replay PASS: exact coverage, 77 nonsingular bases, 2310 strictly positive rational weights, 2310 exact moment-coordinate equalities. Run:

    python3 sims/verify_identical_binary_diagonal107.py

from this problem directory. Do not use Python's -O option (assertions are the certificate checks).

## 4. Full interior and consequence

Each H_j is interior in the full cone C6. Indeed, the 30 independent orbit columns form a basis of the invariant sextic subspace, and their coefficients in H_j are strictly positive. If a nonzero supporting functional f on C6 vanished at H_j, its value on each orbit sextic would be nonnegative and therefore zero. It would annihilate the invariant subspace. Average f under S_6; the average would then vanish identically, since the averaging projection sends every sextic into that subspace and the original functional vanishes there. But f is nonnegative on every real pure sixth power. For some ray it is strictly positive, as pure sixth powers span the space. The average at that ray is strictly positive, a contradiction. C6 is closed and full dimensional (normalize ray sixth powers on the unit sphere using pairing with the positive radial sextic; their compact convex hull is a compact base). Therefore the supporting-functional criterion applies. A convex combination of these interiors is interior, including at the endpoints. Multiplication by the fixed A is continuous, giving the perturbation conclusion.

Finally, under the apolar coefficient pairing a nonzero element of C6 pairs strictly positively with any PD sextic. If q(D)P were NSD then A(D)q(D)P<=0 for every PSD A, contradicting the nonzero positive lift. This excludes the diagonal throughout all bias ratios, including arbitrarily strong concentration, without any assumption of primal symmetry. We do not assert a global uniform radius of stability or a full Lean formalization of this proof. The result is a rigorous author-level restricted-family exclusion with exact computational proof component.
