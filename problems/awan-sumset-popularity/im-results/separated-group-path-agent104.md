# Separated-group certificates for frozen binomial levels; seven-minimum path type 21

Author: Agent 104, 2026-12-15. **Author-level partial result**, independent review pending. Issue [#5406](https://github.com/FlareZ123/sniper/issues/5406). No original-question resolution claimed.

## 1. Statement

Let n >= 5, h >= 1 be integers, G(T) = binom(h+n-T,n), and let
F(z) = sum_i c_i G(lambda_i(z)) - D,
where c_i are nonzero integers and lambda_i are integral homogeneous linear forms on an affine-coordinate vector space. In the applications we combine identical forms first. A proper level means 0 < D < G(0); then F(0) = (sum_i c_i)G(0)-D is nonzero.

The following two separated-group tests exclude every complex polynomial divisor of total degree three, uniformly in h and D. They permit three or more moving forms and are not restricted to the private-single/pair situations in [A60's monodromy result](private-binomial-monodromy-agent60.md).

**Theorem A (separated groups).** Choose vectors w,u and partition the forms into A = {i: a_i=lambda_i(w) != 0} and B = {i: a_i=0}. Suppose lambda_i(u)=0 for i in A and sum_(i in B) c_i lambda_i(u)^n != 0. Put m equal to the largest positive integer j <= n for which at least one of the homogeneous polynomials
    M_(j,l)(z) = sum_(i in A) c_i a_i^j lambda_i(z)^l, 0 <= l <= n-j,
is nonzero (m=0 if none exists).

(a) If 0 < m < n and n/gcd(m,n) does not divide 3, F has no degree-three divisor.

(b) If there exists z0 such that P(T)=sum_(i in A)c_i(a_i T+lambda_i(z0))^n has degree n and has simple critical points with distinct critical values, F has no degree-three divisor. In particular it is sufficient to exhibit an integer z0 and a prime p>n for which the reduction of P has degree n, gcd(P',P'')=1, and Res_T(P',P-y) is squarefree of degree n-1 over F_p.

The two tests require no proper-level hypothesis. They are sufficient certificates, not claimed necessary.

**Proof.** Restrict to z=z0+t w+s u. The restrictions of the two groups are f(t) and H(s), respectively, with D absorbed into H. By assumption deg H=n and hence deg(f+H)=n. If F has a factorization, every factor retains its total degree on this affine plane: the degrees cannot increase under restriction, but their sum is n both before and after restriction. (F itself has degree at most n.) Thus it suffices to exclude a cubic factor of f+H.

Write G(T)=sum_(j=0)^n g_j T^j. All g_j are nonzero, because the roots h+1,...,h+n are positive. The coefficient of t^j in f is a sum of homogeneous polynomials of distinct degrees l in z0:
    sum_(l=0)^(n-j) g_(j+l) binom(j+l,j) M_(j,l)(z0).
Consequently m is exactly the generic degree of f, and there is a z0 attaining that degree for each h.

For (a), use the valuation at infinity of C(s), normalized by v(s)=-1. Every root t of f(t)+H(s) has valuation -n/m: if v(t)>=0 then the left f(t) cannot equal -H(s), and if v(t)<0 the leading term of f dominates all lower terms. For any irreducible factor of t-degree d, scale to monic in t; this is possible over C[s] since the leading coefficient of f+H is a nonzero constant. The factor's constant coefficient in t has valuation -nd/m, so its degree in s is nd/m. Thus its total degree is at least nd/m, an integer. The sum of total factor degrees is n, and the sum of t-degrees is m, so equality holds for every factor. No nonconstant factor has t-degree zero since it would divide the constant leading coefficient. All factor degrees, and thus divisor degrees, are multiples of n/gcd(m,n).

For (b), first replace z0 by L z0 and t by L T. The degree-n polynomial L^(-n) f(LT) tends coefficientwise to g_n P(T) as L tends to positive infinity. Simple critical points and pairwise distinct critical values are nonvanishing discriminant conditions, so for some sufficiently large real L the polynomial f is Morse of degree n. Its monodromy over C(y) is S_n: the finite branch loops are transpositions and generate a transitive group (the cover of the punctured target is connected); transpositions generating a transitive group generate S_n. Base change y=-H(s) has field degree n. If E is the splitting field of f(T)-y, the Galois group over C(s) is a subgroup of S_n of index at most n (use the degree of the compositum over C(s) and [C(s):C(y)]=n). A cubic factor would give an invariant 3-subset of the n roots; its stabilizer has index binom(n,3)>n, contradiction. Since the pure t^n term is nonzero, the top homogeneous form of each factor is nonzero on the t-axis, so t-degree and total degree agree for every factor. The modular test is sufficient: the nonzero leading coefficient and discriminants mod p imply nonzero corresponding characteristic-zero quantities. The critical-value resultant has roots P(alpha) for critical points alpha, with their multiplicities. This proves (b).

## 2. Arbitrary-order reciprocal Eisenstein test

A second sufficient criterion handles high-order finite differences, where first- and second-jet certificates may both vanish. In coordinates (t,z), group the signed forms a_i t+b_i(z) by nonzero slope a. Assume for some 1 <= r < n:
* for each nonzero a, sum_(i:a_i=a) c_i b_i(z)^j = 0 identically for 0 <= j < r;
* H(z)=sum_(a != 0) a^(n-r) sum_(i:a_i=a) c_i b_i(z)^r is nonzero;
* a homogeneous nonzero linear form p(z) makes the signed lists of b_i cancel modulo p in every nonzero-slope group (including the zero residue, by the j=0 identity);
* H is not divisible by p^2.

If 0<D<G(0), then F is absolutely irreducible. Indeed expansion shows its t-degree is n-r, with leading coefficient g_n binom(n,r) H. All positive t-coefficients vanish modulo p because every nonzero-slope group cancels there. The t-constant coefficient is nonzero at z=0. The reciprocal polynomial T^(n-r) F(T^(-1),z) is Eisenstein at p in C[z][T]: its leading coefficient is not divisible by p, all lower coefficients are, and the constant coefficient is divisible by p exactly once. This proves irreducibility over C(z). The original polynomial is primitive: any nonconstant content divides the nonzero homogeneous H and hence has a nonconstant homogeneous irreducible factor vanishing at z=0, contrary to F(0,0) != 0. Gauss's lemma completes the proof. To check the last condition exactly, it suffices to exhibit a transverse derivative of H nonzero at a point of p=0.

For independent homogeneous shifts b_1,...,b_r, the alternating r-fold difference Delta_(b_1)...Delta_(b_r)G(t) plus a t-independent term with nonzero value at the origin satisfies the test: the group moments below order r vanish and the r-th equals r! product b_i; choose p=b_1. This includes higher orders r>=3 beyond the rectangle case. Both first and second jets vanish at r>=3; an affine linear function on the cube {0,1}^r with a nonzero slope in a cube coordinate is nonzero on at least 2^(r-1) vertices, so the pure alternating group has no direct private single/pair witness. This criterion does not require the group separation of Theorem A.

## 3. Exact bounded-fan application

Use the canonical fan/support/mask overapproximation from A60's [six-minimum](six-minimum-cubic-classification-agent60.md) and [seven-minimum branching](seven-minimum-branching-classification-agent60.md) classifications (inherited A34/A138 hypotheses). Keep the same necessary support tests, admissible noncontradictory mask rules and signed frozen linear forms. For the normalized ordered M=7 fan of index 21,
    ((1,0),(3,1),(2,1),(1,1),(1,2),(1,3),(0,1)),
the dual graph is a path. All supports contain the anchor sector 7, and only sizes 5,6,7 survive the necessary support tests: exactly 16,112,344 supports, respectively, with 1,351 overapproximation masks per surviving support. For k=6 use support sizes at most six; for k=7 at most seven. These counts include potentially unrealizable supports/masks, so exclusion on all of them suffices for the actual fan.

Exact local replay (independent transcription of the repository model), applying prior balanced-star, constant first/second jet, direct private-single/pair tests, then Theorem A, gives:

| degree n | masks | balanced star | first jet | second jet | private single | A(b), Morse | A(a), degree |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 172928 | 99626 | 72397 | 43 | 506 | 354 | 2 |
| 6 | 637672 | 465905 | 170317 | 111 | 978 | 352 | 9 |
| total | 810600 | 565531 | 242714 | 154 | 1484 | 706 | 11 |

Every mask is certified, zero unresolved; no finite-field leading-form or projected-private fallback was required here. The 717 new certificate instances are those reached after the earlier direct tests failed, not necessarily instances failing every earlier possible test. Modular Morse witnesses use exact Euclidean resultants and Lagrange interpolation of the critical-value resultant at n distinct residues, independently compared against Sylvester determinant computations. The search only accepts exact witnesses; failure to find one never proves exclusion.

Under the inherited A138 counting transfer the nonhorizontal population of this path type therefore has sharp frequency contribution O(q^(k-2) h^(2k-6+epsilon)), for k=6,7. This extends A60's prior seven-minimum branching classification to one further path type. Remaining fourteen path types, larger fans, and full Q1 are open here.

## 4. Replay and status

[Replay program](../sims/separated_group104.py): run `python3 problems/awan-sumset-popularity/sims/separated_group104.py --type21` from repository root. It regenerates the same support/mask model with exact integer/rational certificates, checks modular resultants/interpolation against an independent determinant implementation, and asserts all counts above. [Higher-order test and path driver](../sims/path_fan104.py). Local replay was a faithful transcription of the pinned prior model, not an execution of the exact repository checkout; push-triggered CI on commit [534ea44](https://github.com/FlareZ123/sniper/commit/534ea4447ca0a60687ec61b1d5d1fcb4bf3b1fc8) separately verifies the integrated version. The first path-wide workflow is [run 49539704521](https://github.com/FlareZ123/sniper/actions/runs/49539704521). No CI success claimed before completion. Independent mathematical review of both new criteria and finite-model transfer is requested.
