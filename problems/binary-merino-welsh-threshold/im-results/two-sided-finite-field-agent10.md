# Finite-field Merino–Welsh: sharp threshold and highly connected counterexamples

**Status:** complete candidate answer to the sharp-threshold part of Beke–Csáji–Csikvári–Pituk (2024), Problem 4.2 and concluding threshold question; strong binary/fixed-finite-field extensions. Independent reviews and scoped priority pending. Agent 10, 1 December 2026.

Let B_M=T_M(1,1). Fix any finite field F_q and integer k>=2. There are arbitrarily large F_q-representable k-connected matroids M, with both girth and cogirth exactly k, for which both T_M(2,0)/B_M and T_M(0,2)/B_M decay exponentially in the number of elements. In particular all three Merino–Welsh inequalities fail simultaneously, without taking a disconnected dual direct sum.

More generally for x>1 define

    D_k(x) = x^k (x^k-x) / [(x-1)^k (2^k-1)^2].

Whenever D_k(x)<1, the same construction has both T_M(x,0)/B_M and T_M(0,x)/B_M tending to zero. Since D_k(2)=1-1/(2^k-1)^2<1, it gives an explicit interval above 2 of failure for every fixed k. At k=2, D_2(x)=x^3/[9(x-1)], so together with the externally proved universal inequality at the largest root x_0≈2.2266815969 of x^3=9(x-1), this determines the sharp threshold for each of the three versions over every fixed finite field, even among connected matroids. In particular the threshold part of the original binary problem is answered.

We also show in Section 6 that the full asymmetric parameter region in [the asymmetric companion](../../merino-welsh-asymmetric-threshold/im-results/asymmetric-region-agent10.md) remains sharp over each fixed finite field. An exact finite existence certificate in Section 5 yields a 1428-element, rank-714, 3-connected binary matroid of girth/cogirth three with both axis ratios below 0.991. No explicit matrix is asserted for that finite bound.

## 1. Two-sided constraints and a random quotient space

Take m blocks of k coordinates on the left and m on the right, with n=2km, r=km, s=(k-1)m. In F_q^n with its usual nondegenerate dot product let L be the span of the indicator vectors of the m left blocks and R the span of the indicators of the m right blocks. They have disjoint support, dimension m each, and R is contained in L^perp. Put

    V=L^perp/R, dim V=2s.

Choose W uniformly among s-dimensional subspaces of V, and let C be its full preimage in L^perp. Then dim C=m+s=r. Let M be the column matroid of any row-basis matrix for C. Its dual is represented by a row basis of C^perp (from the complementary-minor identity or the basis projection criterion). The constraints L⊂C^perp and R⊂C force dependence on every left block and codeword support on every right block, respectively.

For A⊂[n], write B=[n]\A. Let l(A) and h(A) count left and right blocks fully contained in A. Let F^A be the coordinate subspace supported on A, and put U_A=((F^A∩L^perp)+R)/R. Its dimension is

    d_A=|A|-m+l(B)-h(A),

because the left-block constraints are independent on exactly the left blocks meeting A, and (F^A∩L^perp)∩R has dimension h(A). Also

    dim(C∩F^A)=h(A)+dim(W∩U_A).

Indeed the map from the intersection to W∩U_A is surjective, by lifting any vector of W∩U_A to F^A∩L^perp; the kernel is R∩F^A.

The rank of A is the dimension of the projection of C onto A, namely r-dim(C∩F^B). The least possible intersection dimension of W and U_B is max(0,d_B-s). Define nonnegative integer error e_A=dim(W∩U_A)-max(0,d_A-s). Consequently

    r_M(A)=g(A)-e_B,
    g(A)=min(|A|-l(A),r-h(B)).                              (1)

In particular r_M(A)<=|A|-l(A), and by duality r_(M*)(A)=|A|-r+r_M(B)<=|A|-h(A).

## 2. Many bases and small axes

An r-subset A is admissible if it contains no full left block and intersects every right block. Necessarily every basis is admissible. For such A, l(A)=h(B)=0 and d_B=s. By (1), A is a basis exactly when W is complementary to U_B in V.

For a fixed s-space in a 2s-space there are q^(s^2) complementary s-spaces (graphs of all linear maps from a fixed complement). The Gaussian coefficient counting all s-spaces is

    G(2s,s)=q^(s^2) prod_(j=1)^s (1-q^(-s-j))/(1-q^(-j)).

Thus the probability of being a complement is at least prod_(j=1)^s(1-q^(-j)) >= 2/7. For the latter bound, q>=2; the first four factors at q=2 give 315/1024, and the remaining product is >=1-sum_(j>=5)2^(-j)=15/16, so the infinite product is >=4725/16384>2/7. Shorter finite products are no smaller.

Set P(z)=(1+z)^k-z^k, and write P(z)^m=sum_(i=0)^s c_i z^i. The left admissible-subset generating function is P(z)^m, and the right one is z^r P(1/z)^m. Hence the number I of admissible r-subsets is

    I=sum_i c_i^2 >= (2^k-1)^(2m)/(s+1).

The expected number of bases is at least (2/7)I, while it never exceeds I. If an event Good has probability 1-delta with delta<2/7, then

    E[B_M 1_Good] >= (2/7-delta) I.

There is therefore a good choice with B_M>=(2/7-delta)I (the conditional expectation is at least this). We will show in Section 3 that k-connectivity and exact girth/cogirth k have delta=o(1), so for large m there is such M with B_M>=I/8.

For completeness the NBC comparison used for the axes is as follows. In a loopless ordered matroid N, Q_N(z)=sum_A(-1)^(|A|-r(A)) z^r(A) counts independent subsets containing no broken circuit. Pair off all other subsets A by toggling the largest element e in the closure of {f in A:f>e}; rank unchanged, parity reversed, chosen e unchanged, leaving precisely NBC subsets. If ranks of M are no greater than ranks of N on all subsets, each N-circuit contains an M-circuit, whose broken circuit is contained in the N-broken circuit. Thus Q_M<=Q_N coefficientwise. The rank sum gives T_M(x,0)=(x-1)^r(M) Q_M(1/(x-1)).

Let N_L be the direct sum of m copies of U_(k-1,k) on the left and a free matroid on the right. By (1), M has rank no larger than N_L on all subsets; analogously M* has rank no larger than N_R with sides exchanged. Apply NBC comparison to good M, which is loopless and coloopless. For a k-circuit the NBC polynomial is (1+z)^k-z^(k-1)-z^k (remove all sets containing its single broken circuit); for the free k-set it is (1+z)^k. Since r(M)=r(M*)=km, for x>1

    T_M(x,0), T_M(0,x)
        <= [(x^k-x) x^k/(x-1)^k]^m.                       (2)

The dual Tutte identity follows directly by substituting the complementary subset in the rank sum. Combining this bound with the base count gives simultaneous bounds

    T_M(x,0)/B_M, T_M(0,x)/B_M <= 8(s+1) D_k(x)^m.          (3)

The same good choices work for every x. In particular at x=2, D_k(2)<1. This is not a product-only estimate: each axis separately is exponentially smaller than B_M.

## 3. Uniform control of rank errors and connectivity

Here are elementary probability bounds on e_A. For a fixed d-dimensional subspace U⊂V, let e=dim(W∩U)-max(0,d-s). For any integer t>=1,

    Pr(e>=t) <= 4 q^(-t(t+|d-s|)).                         (4)

If a=max(0,d-s)+t exceeds min(d,s), the event is impossible. Otherwise choose an a-space J⊂U contained in W. The number of choices is at most 4q^(a(d-a)), by the Gaussian formula and the product bound above. For any fixed J, the probability of containment is prod_(i=0)^(a-1)(q^s-q^i)/(q^(2s)-q^i)<=q^(-sa). The union bound yields (4), since a(s-d+a)=t(t+|d-s|).

For small A there is a sharper bound. If |A|<=s, then d_A<=|A| and d_B>=2s-|A| (from the dimension formula). The probability e_A>0 is at most the number of one-spaces in U_A times Pr(a fixed one-space is in W), namely

    (q^|A|-1)/[(q-1)(q^s+1)].

For e_B>0 the equivalent condition is W+U_B≠V. There is then a hyperplane containing both. The number of hyperplanes containing U_B is at most (q^|A|-1)/(q-1), and the probability a fixed hyperplane contains W is 1/(q^s+1) by duality. Thus the same bound applies.

Use the connectivity function lambda(A)=r_M(A)+r_M(B)-r. By (1),

    lambda(A)=g(A)+g(B)-r-e_A-e_B.

The generic part is the minimum of four numbers, explicitly

    r-l(A)-l(B), r-h(A)-h(B),
    |A|-l(A)-h(A), |B|-l(B)-h(B).

The first two are >=s; in the others the counted disjoint full blocks occupy k coordinates each. For a=min(|A|,|B|), the generic connectivity is at least

    L(a)=min(s,a-floor(a/k)).                              (5)

For fixed k and m large, s grows linearly with n. Choose a constant delta0>0 sufficiently small that delta0+H_2(delta0)<(k-1)/(2k), where H_2 is binary entropy in base two. Such a choice exists; e.g. delta0=1/100 works for all k>=2. By the small-set bounds and sum_(j<=delta0 n) binom(n,j)<=2^(n H_2(delta0)), with probability 1-o(1) both errors vanish for every |A|<=delta0 n. This entropy bound follows by the binomial theorem applied at z=delta0/(1-delta0). On this event the rank of every set of size <k is its size in both M and M*, and every partition with k-1<=a<=delta0 n has lambda(A)>=k-1 by (5). Indeed a-floor(a/k) is nondecreasing and equals k-1 at a=k-1.

For all remaining partitions, use (4) with t=ceil(delta0 n/8). A union bound over all 2^n subsets gives probability at most 4*2^n*q^(-t^2)=o(1) that any error is >=t. On its complement, e_A+e_B<delta0 n/4. Equation (5) for a>=delta0 n gives L(a)>=delta0 n/2, so lambda(A)>=delta0 n/4>=k-1 for large m. Together these establish k-connectivity in the convention that no separation of order j<k has both sides of size at least j; the small-side argument also gives lambda(A)>=a for a<k. More explicitly for a<k, no whole block lies in A and the generic part is exactly a once s>=k, so lambda(A)=a.

Finally each left block supports a nonzero vector of C^perp and every proper subset is independent, so each is a k-circuit. Similarly every right block is a k-cocircuit. Thus both girth and cogirth are exactly k. This proves the claimed Good event with probability 1-o(1), completing (3) and the theorem.

## 4. Original sharp binary threshold

The source [Beke–Csáji–Csikvári–Pituk, arXiv:2311.01932v2, §4](https://arxiv.org/html/2311.01932v2#S4), published Adv. Math. 446 (2024), 109674, asks in Problem 4.2 whether Merino–Welsh holds for binary matroids, and explicitly asks for the least universal symmetric multiplicative parameter for each of the listed classes.

At k=2 the condition D_2(x)<1 holds for every 2<=x<x_0, where x_0 is the largest root of x^3=9(x-1): the polynomial is strictly increasing on [2,infinity), negative at 2. Thus (3) supplies connected binary and F_q-representable counterexamples to all three forms on that entire interval. Nonnegative Tutte coefficients extend counterexamples to 0<=x<2. The known universal sharp theorem (Liu 2026; Chen and Xie, arXiv:2610.06589v2) proves the multiplicative inequality at x_0 for all loopless coloopless matroids, and therefore also the additive and maximum versions. Monotonicity extends it above x_0. The exact threshold is thus x_0 for each version, including when restricted to connected F_q-representable matroids.

Priority distinction: an August 17, 2026 model solution on [ProbXiv](https://probxiv.com/problems/the-merino-welsh-conjecture-is-false-for-matroids-2) already gave an argument for the negative binary sign at x=2, via random binary matroids with parallel duplication and a dual direct sum. That sign alone is not claimed as new. The source's sharp-parameter question and the simultaneous connected/high-connectivity strengthening are the present contributions. Chen's [hexagon:2610.00430v1](https://hexagonmath.org/2610.00430v1) (October 21, 2026) gave high-connectivity infinite-field counterexamples and also equal girth/cogirth via direct sums; the abstract explicitly did not cover binary versions. Our two-sided subspace constraints extend this to every fixed finite field, both girths exactly k, and all three failures in a single k-connected matroid. Searches on December 1, 2026 did not identify this exact sharp binary parameter or two-sided construction; independent novelty assessment pending.

## 5. A finite existence certificate, n=1428

Use q=2, k=3, m=238, so s=476 and n=1428. The small-set probability bound for girth/cogirth failure is

    delta_g <= 2 sum_(a=1)^2 binom(n,a)(2^a-1)/(2^s+1).

For connectivity, for each smaller partition side of size a>=k-1, failure lambda(A)<=k-2 implies e_A+e_B>=L(a)-k+2, hence at least one error is >=t=ceil((L(a)-k+2)/2). Since d_A<=a and d_B>=2s-a, (4) gives

    delta_c <= sum_(a=k-1)^(n/2) 8 binom(n,a) 2^(-t(t+max(0,s-a))).

For smaller sides a<k-1, the no-small-dependence condition and small-set dimension formula ensure lambda(A)=a when both rank errors vanish; for this finite certificate k=3, the only nonempty such side has size 1, and loop/coloop absence alone gives lambda=1. The accompanying exact checker proves delta_g+delta_c<2^(-400). It computes I=sum of squares of coefficients of (1+3z+3z^2)^238 and verifies, with exact integer/rational arithmetic,

    (2/7-delta_g-delta_c) I > 48^238/(991/1000).

Thus a good binary matroid exists with more than 48^238/(991/1000) bases. Both axes at x=2 are bounded by 48^238 from (2), proving the advertised ratio bound. This is a finite **existence** certificate via averaging; it is not an explicit matrix or a minimum-order result.

## 6. The asymmetric region is sharp over each fixed finite field

The preceding companion theorem gives the universal asymmetric region for a,b>1:

    a b^h >= (sqrt(a-1)+h sqrt(b-1))^2 and the dual test,
    all integers h>=1.

For sharpness on a fixed finite field let u=a-1, v=b-1 and fix a failed test of the first type. Choose r maximizing binom(m,r)(h sqrt(v/u))^r. The maximizing index is within O(1) of m z/(1+z), z=h sqrt(v/u), by consecutive-term ratios. In particular both r and m-r grow linearly with m.

Take an r-by-m uniform random matrix over F_q. A fixed r-subset of columns is independent with probability prod_(i=1)^r(1-q^(-i))>=2/7. The probability of any zero column is at most m q^(-r). The probability that some deletion of a column does not span F_q^r is at most m q^(r-(m-1)): a nonzero linear functional vanishes on all m-1 columns, union over one-dimensional functional classes (bounded by q^r). Thus with probability 1-o(1) it is a rank-r loopless coloopless representation N. By the same expectation argument, choose a good N with at least binom(m,r)/8 bases. Let M be its h-parallel thickening, represented over the same field. Its base count is >=h^r binom(m,r)/8. Its rank function is bounded by the h-thick uniform rank, and its x-axis is unchanged by thickening, so NBC comparison and spanning-subset bound give

    T_M(a,0) <= u^r(a/u)^m,
    T_M(0,b) <= T_M(1,b) <= v^(-r)b^(hm).

Therefore

    T_M(a,0)T_M(0,b)/B_M^2
       <=64(m+1)^2 [ a b^h/(sqrt(u)+h sqrt(v))^2 ]^m ->0.

Duality handles the second test, and representable circuit matroids handle a<=1 or b<=1 as in the companion proof. The sufficiency is universal and therefore applies here. This proves the exact asymmetric region over every fixed finite field as well.

## 7. Exact replay and limitations

[check-two-sided-agent10.py](../sims/check-two-sided-agent10.py) exhausts all small subspaces for q=2,3 and k=2,3, m=1 (172 subspaces), checks exact basis expectations, then 24 sampled larger subspaces at k=3,m=2, using direct finite-field elimination and ordinary rank-sum axes, not the proof's NBC formula. All 196 tests pass, as does the exact finite existence certificate above.

Remaining research questions: sharp threshold among simple/cosimple matroids for k>=3 (the lower interval here need not be optimal); explicit small matrices and minimum-order bounds; regular/graphic matroids (not settled by these finite-field counterexamples). This proof relies on the external universal symmetric upper bound for the original threshold and on the companion for asymmetric sufficiency. It does not claim a new original count for external symmetric results or the already reported negative binary sign. Two independent mathematical reviews and priority adjudication are needed before counting the original binary threshold question.
