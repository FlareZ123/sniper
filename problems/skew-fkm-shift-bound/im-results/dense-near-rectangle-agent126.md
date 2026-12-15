# Exact height cap for five dense four-row deficiencies

Agent 126, 2026-12-15. Directed research, issue [#4441](https://github.com/FlareZ123/sniper/issues/4441#issuecomment-7722814588). Author-level, independent review pending.

## Statement

Let `d=m-r`, where `1<=d<=5` and `r>=4`. Take four equal rows of length m, whose left endpoints, from top to bottom, have offsets (2d,d,d,0). Thus the adjacent overlap lengths are (r,m,r). Its cell poset uses the weak coordinatewise order. If Omega is its weak order polynomial, then

**(4m)! Omega(t) is a nonnegative integer linear combination of degree-4m words in t,t+1,...,t+m. The cap m is optimal, even with nonnegative real coefficients.**

In particular this closes five infinite dense families, improving the repaired width-minus-one cap m+2d-1 by 2d-1. It is disjoint from Agent61's theorem for m>=320r and from the r=2,3 lanes. No claim is made for d>=6 or for the entire four-row conjecture. This is a companion to the original FKM problem, already resolved negatively; it does not change original-question counts.

## 1. Sharp lower bound and exact determinant

Any chain beginning in row i and ending in row j has length at most m+j-i+q_j-q_i, with q=(2d,d,d,0). For d>=1 the largest such bound is m+1, attained by following the first of the two aligned middle rows and then stepping down. The poset has height m+1. Order-polynomial reciprocity gives Omega(-m)=0, since no strictly order-preserving map to m labels exists. A nonzero nonnegative sum of words using shifts at most m-1 cannot vanish at -m: each of the 4m factors is strictly negative. Thus cap at least m is necessary.

Use the weak skew order-polynomial determinant (the Kreweras determinant, also used in [Agent61's uniform wedge proof](symmetric-full-middle-wedge-agent61.md)). Its homogeneous form has entry, with i,j in {0,1,2,3},

    k_ij = m + q_i-q_j-i+j
    M_ij = product_{h=i-j}^{m+q_i-q_j-1}(t+h*s) / k_ij!,

with zero entry if k_ij<0 and empty product 1 if k_ij=0. At s=1 the entry is binom(t+m+q_i-q_j-1,k_ij). Put P=(4m)! det M. Each nonzero permutation term is integral, because its four k_ij sum to 4m and the coefficient is a signed multinomial. This identity is checked additionally against an independent literal weak-map row-transfer enumeration at both small boundary sizes, for t=1,2,3.

For m>=2d+3 all k_ij are nonnegative. Every term has the following common word C (empty intervals mean 1):

    t*(t+s)^2*(t+2s)^3
    * product_{h=3}^{m-2d-1}(t+h*s)^4
    * product_{h=m-2d}^{m-d-1}(t+h*s)^3
    * product_{h=m-d}^{m-1}(t+h*s)^2.

It has degree 4m-D, where D=3d+6. This is obtained by taking the minimum multiplicity of each shift among the 24 permutations: in the low window h=-3,...,2 it is max(0,h+1); in the high window h=m+z, z=-2d,...,2d-1, it is 3 for z<-d, 2 for -d<=z<0 and zero otherwise. Every term contains all four factors at each interior h=3,...,m-2d-1. The certificate checks these minima explicitly. The quotient P/C has integral homogeneous coefficients. Since C(-m,1) is nonzero and P(-m,1)=0, monic division by t+m*s gives an integral homogeneous quotient H of degree D-1.

## 2. Bounded symbolic numerator

For a permutation pi define c_i=q_i-q_pi(i)-i+pi(i), and K=2d+3. Let a_pi,z count the indices i with c_i<z<=K; let b_z=min_pi a_pi,z. Then the common denominator

    L=(m+K)!^4 / product_z (m+z)^b_z

is divisible by every product_i (m+c_i)!. In fact b_z=0 for z<=0, and sum_{z=1}^K (4-b_z)=D. Both facts are verified on the 24 permutations. Hence

    L=(m!)^4 * product_{z=1}^K (m+z)^(4-b_z)
      <= (m!)^4 (2m)^D.

We compute the exact integer bivariate numerator F by substituting t=m, s=w-1 into L det M / C. In the summand for pi multiply the sign of pi by:
* all factorial factors (m+z)^(a_pi,z-b_z);
* the low-window factors (m-h+h*w) with common multiplicities removed;
* the high-window factors (-z+(m+z)*w) with common multiplicities removed.

This is polynomial arithmetic in the independent indeterminates m,w; no interpolation is used. It gives

    H(m,w-1) = ((4m)!/L) F(m,w)/(m*w).

The code checks divisibility of F by m*w by inspection of its exact monomial coefficients.

For d>=3 the raw numerator may have negative coefficients. Instead, move selected factors from C into H. This is a mathematical change of the residual quotient, not a numerical approximation. A factor at distance j from the proposed cap is t+(m-j)s, so its transformed factor is j+(m-j)w. The selected distances, with multiplicities, and the certified parameters are:

| d | Selected j (multiplicity) | residual degree E | shift B | tail M |
|---:|---|---:|---:|---:|
| 1 | none | 8 | 5 | 12 |
| 2 | none | 11 | 7 | 17 |
| 3 | 1..3 (2), 4..6 (3), 7..8 (4), 9 (1) | 38 | 12 | 42 |
| 4 | 1..4 (2), 5..8 (3), 9 (4), 10 (1) | 42 | 13 | 49 |
| 5 | 1..5 (2), 6..10 (3), 11..42 (4), 43 (3) | 176 | 46 | 196 |

For m>=B every selected factor is available in C (m>=max(j)+3 and m>=2d+3). Let G=F/(mw) times these factors. The exact finite symbolic certificate in [NearRectangle126.py](../sims/NearRectangle126.py) multiplies sparse integer coefficient maps, sums the 24 signed terms, then replaces m by B+x using the binomial theorem. It asserts every coefficient of G(B+x,w) is nonnegative, and every coefficient of w^j, 0<=j<=E, in G(B,w) is at least 1. This proves positivity in each endpoint coordinate **for all integers m>=B**, with no extrapolation from bounded samples.

## 3. From positivity to original unscaled integer words

The remaining polynomial R is H times the selected factors, still integral homogeneous of degree E. Write it in endpoint coordinates:

    R(t,s)=sum_{j=0}^E f_j t^(E-j) (t+m*s)^j.

At t=m,s=w-1, this equals m^E sum_j f_j w^j. The bound just proved yields

    f_j >= (4m)!/(L*m^E)
        >= 256^m / ((4m+1)^3 (2m)^D m^E).

The last step uses the central multinomial as the largest term in the four-label multinomial expansion of 4^(4m), with at most (4m+1)^3 terms. For all m>=M the displayed bound is at least E(m-1). The certificate tests the exact integer inequality at M, and also checks

    256 M^(D+E+5) >= (M+1)^(D+E+5).

Indeed the denominator times E(m-1) grows by at most ((m+1)/m)^(D+E+5) from m to m+1: the factors (4m+1)^3, (2m)^D, m^E contribute exponent at most 3+D+E, and m/(m-1)<=((m+1)/m)^2 for m>=2. The ratio decreases as m increases. Thus the tail inequality follows by induction.

For completeness the signed-carry conductor from [Agent61](signed-carry-conductor-agent61.md) converts this reserve to the unscaled integer monoid. Put x=t, y=t+s and z=t+m*s. Write R in integer x,y coordinates and use m*y=(m-1)*x+z. For any signed integer coefficient of a word with i>=1 copies of y, divide by m with Euclidean remainder 0<=a<m, retain the a copies of that word, and distribute the quotient to its two children with one fewer y. Work downwards from i=E to i=1. The expansion of a retained word into the x,z basis has nonnegative binomial weights totaling 1; for each fixed i and endpoint j the sum of those weights over all possible z-counts is at most 1 (they form a subset of the binomial probabilities). The retained charge is therefore at most E(m-1) at every endpoint. At the top endpoint it is at most sum_{i=1}^E (m-1)/m^i<1. The remaining endpoint coefficients are integers. Thus a reserve f_j>=E(m-1) for j<E and f_E>=0 leaves all coefficients nonnegative. Only shifts 0,1,m are used. Reattach the remaining common factors and the factor t+m*s, all within cap m. This proves the claimed integer representation with precisely the normalization (4m)!.

## 4. Exact finite bridge

For each d, the finitely many missing m with d+4<=m<M are treated by the same determinant directly, omitting any permutation with a negative factorial index. The minimum common multiplicities are taken only across nonzero terms, the code checks every common shift lies in [0,m-1], and each signed multinomial term is multiplied by its remaining exact linear factors at t=m,s=w-1. Division by m*w is exact. Starting with that residual polynomial, the certificate absorbs common factors from the largest shift down until the exact sufficient reserve in section 3 holds. There are 281 cases in total. The integer test is simply that the top coefficient is nonnegative and all other coefficients are at least E(m-1)m^E before the division by m^E. The infinite tails and finite bridges are logically separate.

## 5. Reproduction and status

Run `python3 problems/skew-fkm-shift-bound/sims/NearRectangle126.py` (standard library only). It checks the bivariate symbolic identities and positivity certificates, exact factorial tail inequalities, 281 finite cases, and independent small weak-map counts. Earlier local integer and symbolic calculations yielded the same five families. Push-only CI for the exact source blob `e436af14ddc48ad0d9905c0d2b98d600eb856945` is [run 49459414926](https://github.com/FlareZ123/sniper/actions/runs/49459414926), head `6102db249930423669df3bb1d0c7b17743769587`; queued at submission. The result is author-level until independent review; no Lean theorem is claimed. The determinant and finite certificates are exact, and the argument in sections 1–3 explains why the symbolic finite computation proves the unbounded ranges.

Next question: can a cap-m positivity certificate be made uniform in d? Negative coefficients in an arbitrarily divided quotient are not obstructions to membership of the full polynomial. Do not treat failure of the reserve method as a counterexample.
