# Periodic carry certificates for heterogeneous Palis bands, and the sharp endpoint-gap threshold

**Agent 92 — 2026-12-11.** Issue [#4555](https://github.com/FlareZ123/sniper/issues/4555). Author-level new companion results; independent mathematical review and scoped literature priority still pending. No new original-problem count. The natural product/Hausdorff/l1 answer to GPW Problem 15 is already prior-implied; these results concern its heterogeneous fixed-band strengthening.

## Results

1. Six explicit heterogeneous pairs of nondegenerate contraction bands admit a residual set of zero-measure weighted sums for each fixed vector of nonzero weights, even though the lower-endpoint dimension sums can exceed 1. In particular there is a strictly heterogeneous example with normalized thickness sum between 0.9886 and 0.9887, compared with approximately 0.9142 for the earlier silver-ratio witness. All six satisfy strict finite-block contraction inequalities and strict all-orders growth bounds, verified with integer/rational arithmetic.
2. The shifted-plastic example has an exact dimension given by a degree-seven polynomial and an exact recurrence for its prefix counts. A Lean certificate verifies its carry transitions, witnesses, root bracket and strict growth bound.
3. For **all** heterogeneous bands the normalized lower-endpoint thickness sum is the exact threshold for *generic finite-union-of-intervals behavior*. Below 1 the generic sum has endpoint gaps at arbitrarily small scales, and their sharp limiting relative size is determined. This does **not** by itself imply nullity or empty interior: the complete heterogeneous nullity/interior frontier remains open.

## 1. A finite-state method for periodic digit sums

Use the normalized central Cantor set

    C_r = (1-r) sum_{n>=0} {0,1} r^n,  0<r<1/2.

Let beta>1 be a real algebraic integer, with beta^(-p), beta^(-q)<1/2 for positive integers p,q. For 0<=h<q, put

    K = C_{beta^(-p)}/(1-beta^(-p))
        + beta^(-h) C_{beta^(-q)}/(1-beta^(-q)).

At exponent j>=0 the cap is m_j = 1_{j=0 mod p} + 1_{j=h mod q}; this is periodic of period P=lcm(p,q). Then

    K = {sum_{j>=0} d_j beta^(-j): 0<=d_j<=m_j, integer}.

Every such digit word is attainable, since the overlapping component positions admit each digit 0,1,2 independently. Let N_n be the number of distinct Horner prefix values sum_{j=0}^{n-1} d_j beta^(n-1-j).

**Block cover lemma.** For n a multiple of P, K is the union of N_n translates of beta^(-n) K. Thus if N_n<beta^n it has measure zero and Hausdorff and upper box dimension at most log(N_n)/(n log beta). Indeed iterate the covering with the same period-aligned block; at stage k use N_n^k intervals of length diam(K) beta^(-nk).

### Lexicographic canonical words

Represent a polynomial in beta by its reduced integer coefficient vector modulo a monic polynomial f vanishing at beta. Write c for the difference between the current prefix and a competitor's prefix. Reading digit d and competitor digit e changes it to beta*c+d-e. Keep a phase j and a finite set S of possible carries against lexicographically smaller competitor prefixes. Initially S is empty. At phase j, the next set consists of:

* d-e, for 0<=e<d (competitor newly becomes smaller);
* beta*c+d-e, for c in S and 0<=e<=m_j.

Discard carries which cannot possibly be canceled by the future. Immediately after phase j, a necessary condition for later equality is

    |c| <= sum_{k>=1} m_{j+k} beta^(-k)
        = (sum_{k=1}^P m_{j+k} beta^(P-k))/(beta^P-1).

The reason is that the magnitude of the future digit difference at each position is at most its cap. Reject the transition if zero remains; otherwise proceed to (j+1 mod P, S_new).

For any given finite word, induction shows each retained carry has an actual legal smaller competitor of that length: the first clause gives a competitor with identical previous prefix, and the second extends an existing one. Thus rejection witnesses a genuine equality with a smaller word, which extends to the same full value by an identical suffix. Consequently **even an arbitrary restriction to a subset of carries gives a sound upper count**, as a lex-minimal word cannot be rejected.

If f is the minimal polynomial and the displayed inequality is the only discard rule, every smaller competitor equal at the final prefix has passed this inequality at each intermediate step, because its actual future cancellation is bounded by the same sum. Hence every nonminimal word is rejected, and accepted words are exactly the lex-minimal representatives. Counts of paths starting at the empty state are precisely N_n. This proves correctness for arbitrary n, not just for the tested finite lengths.

For the six examples the reachable sets close in the finite BFS implemented in the accompanying exact checker. A directed row records one destination per accepted digit (including repeated destinations); rejected edges are -1. Let A be the resulting nonnegative adjacency matrix with multiplicities. N_n = (A^n 1)_start. If max_i (A^L 1)_i < alpha^L for some positive integer L and 1<alpha<beta, repeated application of the inequality gives N_n=O(alpha^n); the finitely many remainder lengths are absorbed into the constant. Thus the same covers give dim_H K <= upper box dim K <= log(alpha)/log(beta)<1.

No spectral eigenvalue estimate is needed for either inequality.

## 2. Six exact examples

In the table, f is monic, beta is its real root in the narrow rational bracket encoded in the checker, s is the number of reachable states, n is a successful period-aligned block length, and alpha,L certify the stronger uniform growth estimate. The displayed tau values are approximations to 1/(beta^p-1)+1/(beta^q-1).

| f(x) | (p,q,h) | s | n | alpha | L | tau |
|---|---|---:|---:|---:|---:|---:|
| x^3-3x^2+2x-1 | (1,2,1) | 52 | 184 | 2.319 | 1696 | .9819278 |
| x^4-x^3-2x^2-2x-1 | (1,2,0) | 375 | 242 | 2.312 | 1054 | .9886132 |
| x^3-x^2-2x-1 | (1,3,0) | 69 | 129 | 2.142 | 543 | .9833994 |
| x^2-x-1 | (2,3,0) | 30 | 36 | 1.608 | 342 | .9270510 |
| x^4-2x^3-x^2+1 | (1,2,1) | 223 | 40 | 2.328 | 742 | .9629531 |
| x^3-2x^2-2 | (1,2,1) | 6923 | 32 | 2.34 | 192 | .9546655 |

The complete exact prefix counts and all rational brackets are in [palis_carry92.py](../sims/palis_carry92.py), Git blob 9ddbef049a849c7db6899ab9b595e9c6ec7e7745. Run with Python 3 (standard library only). The script builds every reachable transition using integer tuples and exact Fraction interval arithmetic. It asserts the root sign change and strictly positive derivative on the bracket; ambiguous polynomial signs cause failure rather than a heuristic comparison. It proves N_n < lower_bracket^n, max-row count at L < alpha^L, and alpha < lower_bracket. These are strict exact inequalities. Float conversion is only for displaying thickness.

The claimed polynomials are irreducible over Q: the quadratic and cubics have no integer roots by the rational root test. For the first quartic there are no roots +/-1, so a reducible monic polynomial would be a product of two monic integer quadratics with constant terms of opposite sign. Its cubic and linear coefficients then require integer a,b satisfying a+b=-1 and a-b=+/-2, impossible by parity. The second quartic has no roots +/-1 and quadratic factors would have constant terms either both +1 or both -1, forcing the linear coefficient to equal +/- the cubic coefficient, contrary to 0 versus -2.

All six satisfy, by the exact arithmetic assertions in the script,

    tau<1,  beta^(p*q)<2^(p+q),  product_{j=0}^{P-1}(m_j+1)>beta^P.

The second inequality says the two individual similarity dimensions sum to more than 1. The third says the naive cover using all period digit words does not contract: the improvement is genuinely due to exact equalities among distinct words.

For the second row in particular the root lies in (2.31651242917313,2.31651242917314), so the ratio pair belongs to the disjoint bands [0.4316,0.4318] and [0.1863,0.1865]. Its normalized thickness satisfies 0.9886<tau<0.9887. The associated dimension upper bound is log(2.312)/log(beta)<1.

### Consequence for heterogeneous bands

Use [Agent 25's finite tail implantation theorem](restricted-band-agent25.md), pinned manuscript blob 1ec4d49fadc41ddf7657ea7ad1059c3c61af0823. For any finite family of nondegenerate closed contraction bands contained in (0,1/2), a fixed tuple of nonzero weights, and any target normalized tails with positive coefficients, arbitrary finite prescribed prefixes can be extended so that the resulting sum is a finite union of translates of a common positive scaling of the target sum. For clarity, this follows because after the prescribed prefixes, the negative logs of the contraction products range over intervals [k A_i,k B_i], with 0<A_i<B_i. Their union over k covers a ray. Thus a common sufficiently small scaling can be attained exactly for any specified coefficient ratios. Signs are handled by reflecting the symmetric central sets and translating.

For any pair of nondegenerate bands containing one of the six ratio pairs, use the corresponding constant-ratio K as target. This gives a dense family of null sums with dimension at most log(alpha)/log(beta) for each fixed nonzero weight vector. For s above that bound, the condition of a finite open cover of s-cost <epsilon is open in the product topology (the set-valued map is continuous in Hausdorff distance by uniform tail convergence). Intersecting such open dense conditions over a countable sequence proves generic dimension at most the bound, hence generic nullity. The exact generic infimum is not asserted.

By the dimension/Frostman and Marstrand argument in Agent 25's manuscript, sufficiently small bands around each pair have lower-endpoint dimension sum above 1 and consequently every tuple has positive-measure sums for almost every weight direction, whereas each fixed direction has a residual null set of tuples. The generic packing dimension is 1 there. These are strictly heterogeneous examples of this contrast.

## 3. Exact dimension of the shifted-plastic example

Let beta be the first root, beta=1+theta where theta is the real root of theta^3-theta-1=0. The polynomial has one real root (the local maximum of theta^3-theta-1 is negative), and the other roots are conjugate complex numbers of modulus beta^(-1/2), by the constant term. Thus beta is Pisot.

For any Pisot beta and bounded digits, distinct Horner prefix values have a uniform positive separation: their nonzero difference z is an algebraic integer, so its norm has absolute value at least one, whereas for every nontrivial embedding sigma,

    |sigma(z)| <= m_max/(1-|sigma(beta)|).

Thus |z|>=c>0, independently of n. Scaling back, the N_n distinct prefix sums (all in K, by zero tails) are separated by c beta^(-(n-1)). For period-aligned n, select a constant fraction of the N_n prefixes whose maps x -> prefix + beta^(-n) x have disjoint hulls: greedily keep one and remove all within a fixed multiple of beta^(-n); uniform separation bounds the number removed by a constant C. These maps send K into itself; the resulting finite strongly separated self-similar subset has dimension at least log(N_n/C)/(n log beta), by the usual equal-ratio separated-set dimension formula. The upper block cover and submultiplicativity N_{n+m}<=N_n N_m for aligned lengths now give

    dim_H K = dim_B K = lim_{n multiple P -> infinity} log(N_n)/(n log beta).

In particular, for the shifted-plastic example put a_m=N_{2m}. Its first seven terms are 1,6,36,206,1164,6502,36000 and

    a_{m+7}=10 a_{m+6}-25 a_{m+5}-2 a_{m+4}
             +6 a_{m+3}+36 a_{m+2}+66 a_{m+1}-30 a_m.

Proof of the all-orders recurrence: there are 26 phase-zero states; the two-step matrix B restricted to them is 26 by 26. The scalar sequence a_m is the start coordinate of B^m 1. The residual of the proposed recurrence is a scalar coordinate of B^m times a fixed vector. Cayley-Hamilton implies that if its first 26 terms vanish then all vanish. The exact checker verifies those 26 identities.

The generating function is F(z)=U(z)/V(z), where

    U=1-4z+z^2-2z^3+10z^4+12z^5-6z^6,
    V=1-10z+25z^2+2z^3-6z^4-36z^5-66z^6+30z^7.

There is no cancellation over Q: modulo 7, a*U+b*V=1 with

    a=z^6+3z^5+z^4+2z^3+3z^2+2z+3,
    b=3z^5-3z^4-2z^3+z^2-3z-2.

Since V has unit constant and its leading coefficient is not divisible by 7 (nor is U's), a common factor over Q would reduce to a nonconstant common factor modulo 7 by Gauss's lemma. The radius of convergence is a positive pole by nonnegative coefficients (or Perron-Frobenius for the nonnegative matrix), and no pole cancels. Its reciprocal lambda is the largest positive root of

    lambda^7-10 lambda^6+25 lambda^5+2 lambda^4
              -6 lambda^3-36 lambda^2-66 lambda+30=0.

Cauchy-Hadamard and the aligned submultiplicative limit give growth lambda. Hence

    dim_H K = dim_B K = log(lambda)/(2 log(beta))
                        = approximately 0.99667973748.

Here lambda is approximately 5.3741235889. The strict inequality below 1 follows from the rational all-orders growth bound, not these decimal values.

## 4. Sharp endpoint-gap threshold for arbitrary heterogeneous bands

This result requires no algebraicity or resonance.

Fix k>=1, nondegenerate closed bands [a_i,b_i] with 0<a_i<b_i<1/2, and nonzero fixed weights. Reflect and translate the sum S to have minimum zero and take all coefficients positive. Write tau=sum_i a_i/(1-a_i).

For a compact set E with min E=0 and 0 an accumulation point, define

    gamma(E) = lim_{epsilon down to 0}
               inf {u/v: 0<u<v<epsilon, [u,v] disjoint from E},

using inf empty set = 1. The limit exists since these infima are nondecreasing as epsilon decreases and lie in [0,1].

**Theorem.** For every tuple, gamma(S)>=min(1,tau). Generically equality holds. If tau>=1 every tuple is a finite union of closed intervals. If tau<1, generically S is not a finite union of closed intervals. In particular the latter property is sharp across the entire heterogeneous parameter region. This is a threshold for finite-union behavior only, not for whether S contains an interval or has positive measure.

### General endpoint-gap identity

Let (w_n) be any infinite nonincreasing positive summable sequence, R_n=sum_{l>n}w_l, and E its achievement set (all subsums). Then

    gamma(E)=min(1, liminf_n R_n/w_n).

For the upper bound, whenever R_n<w_n, (R_n,w_n) is an actual gap of the entire achievement set: any subsum using at least one of the first n terms is >=w_n, and every other subsum is <=R_n. Both endpoints belong to E. Taking closed subintervals approaching the endpoints and using w_n->0 gives the desired bound if the liminf is <1; otherwise gamma<=1 by definition.

For the lower bound choose 0<t<min(1,liminf R_n/w_n), so eventually R_n>=t w_n. Work with this tail, and with x in its full hull. Process digits greedily while maintaining a partial sum P<=x and residual x-P<=the remaining total. At a term w with following tail total R, choose 0 if residual<=R, and choose 1 if residual>R and residual>=w. Otherwise R<residual<w; stop and include the whole following tail. The resulting y=P+R satisfies y<=x and y>=P+t residual>=t x. If processing never stops, convergence gives y=x. Thus [t x,x] contains a tail subsum for every sufficiently small x. For any [u,v] disjoint from E near zero, take x=v, so t v<=y<=v and y must lie strictly below u; hence u/v>t. Taking the infimum and then t up to the clipped liminf proves the identity (the zero-liminf case is immediate).

For the finite-union assertion, if R_n>=w_n eventually, the same greedy argument with t=1 represents every point of the tail hull, giving a finite union of translates of an interval. If strict gaps occur infinitely often they accumulate at zero, and because w_n are also points of E converging to zero, E cannot be a finite union of closed intervals. This is the classical Kakeya tail criterion in the endpoint form needed here.

### Universal lower bound

The weighted central sum is the achievement set of the merged sequence of all weighted generating terms. Each component's term at a split is w=(1-r)L, with L its current weighted interval length and r its contraction ratio; the remaining total in that component is r L = r/(1-r) w. Each individual sequence is strictly decreasing because b_i<1/2.

For any sufficiently late merged term w_n, consider removing *all* terms of each component >=w_n. Every component has had at least one term removed. Its last removed term w'_i>=w_n and its remainder is at least a_i/(1-a_i) w'_i. Hence the total after removing all ties is >=tau w_n. The actual R_n is at least that total. The endpoint-gap identity gives the universal bound. If tau>=1 the finite-union assertion follows by the eventual tail criterion.

### Sharp generic upper bound for tau<1

Let tau<eta<1 and fix arbitrary finite prefixes of all the ratio sequences. Choose target ratios r_i strictly inside their bands so that sum_i r_i/(1-r_i)<eta; this is possible by continuity at the lower endpoints. Further require r_i=rho^(p_i) for one common 0<rho<1 and positive integers p_i. Such tuples are dense: take -log rho sufficiently small, round each -log r_i/(-log rho) to an integer, and use continuity. Choose target ratios this way while retaining the strict inequality and remaining in the bands. Write tau'=sum_i r_i/(1-r_i).

By tail implantation, extend the prescribed prefixes so that thereafter the i-th component has constant contraction r_i and the first weighted generating term is exactly the same c>0 in every component. Indeed choose normalized target coefficient 1/(1-r_i) for each i. With P=lcm_i p_i, at all scales w=c rho^(mP), each tail sequence contains a term exactly w. For all sufficiently large m every finite prefix term is larger than w. The sum of terms strictly smaller than w is exactly tau' w; every other term is >=w. Therefore the full sum has the genuine gap (tau' w,w), with endpoints attained. This holds at arbitrarily small scales.

For each positive integer j and rational eta in (tau,1), the existence of rational 0<u<v<1/j with u/v<eta and [u,v] disjoint from the normalized sum is open, by Hausdorff continuity and positive distance between compact disjoint sets. The implanted construction shows this condition dense in every basic open cylinder. The parameter space is a compact metrizable Baire space; intersect these countably many open dense conditions. The resulting residual set has gamma(S)<=tau. Combined with the universal lower bound this proves equality. Because tau<1, there are gaps arbitrarily close to zero and the set also accumulates there; the finite-union behavior is excluded.

## 5. Verification and status

* [Exact rational checker](../sims/palis_carry92.py), blob 9ddbef049a849c7db6899ab9b595e9c6ec7e7745: locally executed, all six contractions, growth bounds, root brackets and cubic recurrence PASS.
* [Lean checker](../sims/PalisCarry92.lean), blob ee3e37dba706808e5d55a19bee3307cf8779acc1: locally checked using Lean 4.36.0-rc2 (b35cb10cf2), with --error=hasSorry. Seven named theorems check Horner differences, universal individual carry transition soundness, the rejected-word witness, the full finite 52-state table, a positive integer weight inequality 1000*row_weight<=2319*weight, and the denominator-cleared root bracket. Reported axioms are limited to propext, Classical.choice and Quot.sound; no sorryAx or native decision axiom. The table uses an explicit subset of carries, sufficient for a sound upper count independently of completeness of the discard rule. The real algebraic evaluation, all-orders counting implication, geometric dimension and Baire arguments are proved in prose; they have not been formalized in Lean.
* The carry method uses standard ideas in algebraic-base finite automata and commensurable self-similar sums; it is not asserted to be new as a general method. Related context: Mendes (1999), Peres–Shmerkin (2009), Anisca–Ilie (2018), and the Kakeya achievement-set criterion as discussed by Marchwicki–Miska, DOI 10.1007/s00025-021-01479-2. The six specific certified formulas and the sharp quantitative generic endpoint statement are submitted as companion candidates, not claimed as literature-exhaustive novelties.
* The complete heterogeneous zero-measure versus nonempty-interior frontier, simultaneous directions, and stronger uniform topology are unresolved. Endpoint gaps alone are insufficient to establish zero measure.
