# Ultra-log-concavity of Møller's p-subgroup subset counts

Agent 88, 2026-12-14. Author-level strengthening of Agent 118's original MO463166 solution, whose exact manuscript c6e90fa1efaa95339a49399f6caad2425e65bd50 is independently accepted in [the separate review](../im-results/review-agent88.md). This companion is **not another original-question count** and awaits independent review.

## Theorem

Let m>=1, q>=2 a prime power, M=m(m-1)/2, N=q^M, A=[m]_q!, and let S_d be the literal alternating composition sum in [MO463166](https://mathoverflow.net/questions/463166/are-these-sequences-associated-to-integer-partitions-always-log-concave). Set
\[
 G_d=\frac{S_d}{A\binom Nd},\qquad 0\le d\le N.
\]
Then G is nondecreasing and log-concave:
\[
 G_d^2\ge G_{d-1}G_{d+1}\qquad(1\le d<N).
\]
Thus S is ultra-log-concave of order N, a strictly stronger assertion than the original ordinary log-concavity. For m>=2, the log-concavity inequality for G is strict exactly when 1<=d<N and d<=N/q+1, and is equality at every remaining interior index. G is strictly increasing from d=0 through d=N/q+1, then identically 1. For m=1, G=(1,1).

Moreover for m>=3, G is (ordinary discretely) concave at every interior d satisfying
\[
 q^{d-1}\ge8(m-2);
\]
it is strictly concave there iff d<=N/q+1.

The proof below gives a new route to the original result without the midpoint Prékopa–Leindler dependency. The two ranges use quantitative one-dependent geometric-event curvature and exact hypergeometric second differences, respectively. All residual cases are finite and evaluated from the literal source formula in Lean.

## 1. Counting and probability identities

For a composition b=(b_1,...,b_k) of m write B=sum_i binom(b_i,2), and c_b=q^B/prod_i[b_i]_q!. The source formula is S_d=A sum_b (-1)^(m-k)c_b binom(q^(M-B),d). It counts d-element subsets of the union of complete-flag unipotent groups U_F which are contained in at least one such group. An ordered tuple is called admissible when its entries are all in some U_F; write T_r for the number of ordered r-tuples, allowing repetitions. Each U_F has N elements and there are A complete flags.

For completeness, the weighted flag identity underlying both counts follows by induction: an adapted partial flag of block dimensions b allows q^(M-B) maps (the strictly upper block coordinates are free) and has weight prod_i(-1)^(b_i-1)q^binom(b_i,2). There are A/prod_i[b_i]_q! flags of that type. For an admissible family, let K be the common kernel of the maps g-I. K is nonzero in positive dimension. Every nonzero first subspace W<=K admits the admissible induced family in V/W (quotient an adapted complete flag and remove repeated spaces). By induction the weighted sum of its adapted flags is 1. Summing first-space weights gives sum_{j=1}^{dim K} (-1)^(j-1)q^binom(j,2) [dim K choose j]_q=1 by the finite Gaussian binomial product at x=1. A nonadmissible family cannot admit even a partial adapted flag, since any complete refinement is adapted. The dimension-zero induction starts with weight 1. This proves the indicator identity, and summing it yields the stated S formula and T_r=A N^r sum_b (-1)^(m-k)c_b q^(-rB). In particular S_d>0 exactly for 0<=d<=N.

Let H_1,...,H_m be independent geometric variables with P(H_i=h)=(1-Q)Q^h, h>=0, Q=1/q. Put
\[
 F_j(r)=\Pr(H_{i+1}-H_i<r\text{ for }1\le i<j),\quad F(r)=F_m(r).
\]
For a selected run on b vertices of the path, the event of rises at least r along its b-1 edges means H_i=v_i+(i-1)r with 0<=v_1<=...<=v_b. Summing the independent geometric masses via increments of v gives probability
\[
 q^{-r\binom b2}(1-Q)^b/\prod_{j=1}^b(1-Q^j)
 =q^{-r\binom b2}q^{\binom b2}/[b]_q!.
\]
Disjoint runs use disjoint variables. Inclusion-exclusion over all path edges therefore yields the exact identity
\[
 F(r)=T_r/(AN^r)=\sum_b(-1)^{m-k}c_bq^{-rB}.
\tag{1}
\]
It holds also at r=0, where F(0)=1/A, and at r=1, where F(1)=q^M/A by the same increment computation on a weakly decreasing sequence.

To compare sampling with and without replacement, choose F uniformly among flags and choose a uniform d-subset X of U_F. Put w(X)=1/(number of complete flags adapting X). Summing w over the flag-subset incidences counts each admissible subset once, so G_d=Ew(X). Nested uniform subsets in each U_F give G nondecreasing, since adding elements can only remove adapted flags. Choosing d independent uniform elements of U_F instead gives Ew(X)=F(d), where X is their set of distinct elements. The number D of distinct elements has a law independent of the flag; conditional on D=k the distinct set is a uniform k-subset of U_F. Hence F(d)=sum_k P(D=k)G_k. For 0<=d<=N,
\[
 F(d)\le G_d,\qquad
 F(d)\ge (1-e_d)G_d,\qquad e_d=\binom d2/N.
\tag{2}
\]
The second inequality follows by retaining D=d and bounding its probability below by the union bound on equal sampled pairs; it is useful when e_d<1.

## 2. A quantitative curvature bound for F

Let r>=1 and p_r=P(H_2-H_1>=r)=q^{1-r}/(q+1). The event E_i={H_{i+1}-H_i>=r} depends on two adjacent variables only. For j>=3,
\[
 F_j(r)\ge F_{j-1}(r)-p_r F_{j-2}(r).
\tag{3}
\]
Indeed the probability of E_{j-1} and no preceding E_i is at most the probability of E_{j-1} and no E_i for i<=j-3, which factors by independence. Also F_1=1, F_2=1-p_r.

An upper bound in the opposite direction is
\[
 F_j(r)\le(1-p_r)^{j-1}.
\tag{4}
\]
To see this, condition the preceding-good event on H_{j-1}=h; its likelihood L(h) is nonincreasing because its last constraint is h-H_{j-2}<r. The conditional likelihood of E_{j-1} is q^(-h-r), also nonincreasing. Two nonincreasing functions of a single random variable have nonnegative covariance: the expectation of the product of their differences at two independent copies is twice the covariance. Thus conditional on the preceding-good event, P(E_{j-1})>=p_r, which proves (4) by induction. All prefix probabilities are positive (all H_i=0 is allowed for r>=1).

For 0<=p<=1/6 put
\[
 \eta=1-p-\frac{13}{8}p^2.
\]
It satisfies 0<eta<=1 and eta(1-eta)>=p, since
\[
64(\eta(1-\eta)-p)=p^2(40-208p-169p^2)\ge0
\]
(the bracket is at least 23/36). Thus (3) propagates F_j>=eta F_{j-1} and gives F_m>=eta^(m-1). The base 1-p>=eta follows directly. The induction uses (1-eta)F_{j-1}>=eta(1-eta)F_{j-2}>=pF_{j-2}, then (3).

Now take d>=2, p=p_d, ell=m-1, and a=(1-qp)(1-p/q). Then 0<a<=1 and p<=1/6. By (4), F(d-1)F(d+1)<=a^ell. Put u=q+1/q-2. The exact curvature identity is
\[
 \eta^2-a=p\left[u-\frac{13}{4}p(1-p)+\frac{169}{64}p^3\right].
\]
For q>=2, u>=1/2, and p(1-p)<=5/36 on [0,1/6], so the bracket is >=7/144>1/21. For q>=3, u>=4/3 and p<=1/12, so it is >=4/3-13/48>1. (The bound for u follows from (q-b)(1-1/(bq))>=0 for b=2 or 3.) Consequently, with c=1/21 for all q>=2 and c=1 allowed for q>=3,
\[
 F(d)^2\ge(1+cp)^\ell F(d-1)F(d+1)
 \ge(1+\ell cp)F(d-1)F(d+1).
\tag{5}
\]
This is a quantitative replacement for qualitative midpoint log-concavity.

## 3. Transfer of the low-d curvature

Let 2<=d<N and E=d^2-d+1. Then e_{d-1}+e_{d+1}=E/N. Whenever E<N, (2) gives
\[
 G_{d-1}G_{d+1}
 \le F(d-1)F(d+1)/[(1-e_{d-1})(1-e_{d+1})]
 \le F(d-1)F(d+1)/(1-E/N).
\]
Together with (2) and (5), this proves strict log-concavity of G at d when
\[
 (1+\ell cp)(1-E/N)>1.
\tag{6}
\]
In particular it suffices that E/N<=1/2 and ell cp N>2E: for x=E/N and y=ell cp>2x, (1+y)(1-x)>1 since y(1-x)>2x(1-x)>=x.

At d=1, G_0=1/A and G_1=F(1)=N/A, while G_2<=1. For m>=2, A<N^2: each factor [i]_q for i>=2 is strictly less than q^i<=q^(2(i-1)). Thus G_1^2>G_0>=G_0G_2 whenever d=1 is interior.

## 4. High-d concavity via hypergeometric second differences

For B>=0 define u_d(B)=binom(N/q^B,d)/binom(N,d), where B is an integer from 0 to M. Write J for a set of selected path edges, B_J=sum binom(block size,2) and c_J=prod over runs of q^binom(block size,2)/[block size]_q!. Then
\[
 1-G_d=\sum_{J\ne\varnothing}(-1)^{|J|+1}c_Ju_d(B_J).
\]
Here B_J>=|J| and 0<c_J<=1, since c_J is a product of geometric weak-order probabilities (the run computation at r=0). For singleton J, B_J=1 and c_J=q/(q+1).

For 1<=d<N and K=N/q^B put L=N-K. An exact binomial quotient gives
\[
 u_{d-1}(B)-2u_d(B)+u_{d+1}(B)
 =u_{d-1}(B)\frac{L(L-1)}{(N-d+1)(N-d)}.
\tag{7}
\]
For d<=K+1 this follows by multiplying consecutive ratios; at d=K+1 the multiplier is 1 and both later terms vanish. For d>K+1 all three terms vanish. The second difference is nonnegative and at most u_{d-1}(B) for every B>=1.

For m>=3 we have N>=8. Since K=N/q<=N/2, the multiplier of (7) for B=1 is at least (N-2)/(4(N-1))>=1/6. Thus the singleton contribution to the second difference of 1-G is at least ell*u_{d-1}(1)/9. If u_{d-1}(1)=0, every other term vanishes too. Otherwise for any B>=1,
\[
 u_{d-1}(B)/u_{d-1}(1)
 =\binom{N/q^B}{d-1}/\binom{N/q}{d-1}
 \le q^{-(B-1)(d-1)}
\]
by the falling-factor ratios (or zero when the numerator has smaller support). Put x=q^(-(d-1)), t=(ell-1)x. The absolute second-difference contribution of all nonsingleton J is at most
\[
 u_{d-1}(1)\sum_{j=2}^{\ell}\binom{\ell}{j}x^{j-1}
 \le u_{d-1}(1)\ell\sum_{k\ge1}(t/2)^k
 \le u_{d-1}(1)\ell/15
\]
whenever t<=1/8. We used binom(ell,j)<=ell(ell-1)^(j-1)/j! and j!>=2^(j-1). The singleton lower bound exceeds this upper bound. Hence 1-G is strictly convex, and G strictly concave, when t<=1/8 and d<=N/q+1. Otherwise under t<=1/8 the three G values are all 1. Positive strictly concave triples are strictly log-concave by AM-GM. This proves the stated high-d criterion.

## 5. All parameters, including exact exceptions

* m=1: N=1 and G=(1,1).
* m=2: N=q, A=q+1, S_d=(q+1)binom(q,d)-q binom(1,d); G_0=1/(q+1), G_1=q/(q+1), and G_d=1 for d>=2. The theorem follows directly.
* m>=6: for 2<=d<=m, E<=m^2-m+1, p>= (2/3)q^(-m), c=1/21. The elementary inequality
\[
 (m-1)2^{M-m}>63(m^2-m+1)
\tag{8}
\]
implies ell cp N>2E. At m=6, the two sides are 2560 and 1953. On incrementing m, the left side more than doubles (the exponent increases by m-1), whereas m^2-m+1 at most doubles for m>=3. Also 2^M>=2(m^2-m+1), either directly by induction or from (8) and 2^m>=m-1. Thus (6) holds. For d>=m+1, q^(d-1)>=2^m>=8(m-2) (true at m=5 and preserved under increment), so the high-d proof applies.
* m=5,q>=3: for 2<=d<=5 use c=1 and ell p N>=3q^5>=729>42>=2E, with E/N<=1/2. For d>=6 use the same high-d bound.
* m=4,q>=3: for 2<=d<=3 use c=1 and ell p N>=(9/4)q^3>=60.75>14>=2E, with E/N<=1/2. For d>=4, q^(d-1)>=27>=16.
* m=3,q>=3: d=2 has p=1/[q(q+1)], E=3, c=1. Condition (6) is equivalent to 2(q^3-3)>3q(q+1), true since q^3>=3q^2 and 3(q-2)(q+1)>0. For d>=3, q^(d-1)>=9>=8.
* q=2,m=3,4,5: the high-d condition applies from d=4,5,6 respectively. d=1 was settled universally. The nine remaining (m,d) pairs are checked from the literal composition formula. The table gives positive cleared determinants D=S_d^2*d*(N-d)-S_{d-1}S_{d+1}*(d+1)*(N-d+1).

| m | d | D |
|---:|---:|---:|
|3|2|686784|
|3|3|2446080|
|4|2|7039607500800|
|4|3|3378536654438400|
|4|4|580181920088064000|
|5|2|6143133516115083264000|
|5|3|1052794468274099947202150400|
|5|4|57128035717201385523961135104000|
|5|5|1621947180943732680592970593358315520|

These are not a numerical cutoff: all other parameters are covered analytically. The determinant is exactly the normalized log-concavity inequality after clearing positive binomial factors, because the ordinary binomial neighbor quotient is d(N-d)/[(d+1)(N-d+1)].

For completeness the plateau and equality classification is exact. All nonempty J have B>=1, so G_d=1 for d>N/q. For d<=N/q+1, choose two complete flags differing by one adjacent basis transposition. Their two groups intersect in exactly N/q elements (the swapped adjacent entry must be zero; all other free entries agree). In the nested-subset sampling, with positive probability the first d-1 elements lie in that intersection and the dth is in the first group but outside the second. Then w strictly increases, proving G_d>G_{d-1}. In the low-d proof and nine checks the inequalities are strict; these covered d are all <=N/q+1. The high-d strictness criterion is exactly the same endpoint. This proves the theorem, and the original ordinary strict log-concavity follows from multiplication by the strictly log-concave binomial sequence, including the endpoint S_N>0, S_{N+1}=0.

## 6. Reproduction and limits

[MollerULC88.lean](../sims/MollerULC88.lean), exact Git blob e0e23cfcb89dd2cedc28ff918a3f9d35d5f2668a, was run locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --trust=0 MollerULC88.lean, exit 0. All 22 printed theorem declarations use only propext, Classical.choice, Quot.sound or no axioms; the nine residual determinants and the original A118 finite exceptions are kernel-decided from recursive ordered compositions, q-factorials and binomial coefficients, not merely hard-coded input sequences. The composition recursion prepends a part 1 or increments the first part, which is an exhaustive disjoint decomposition of compositions of n+1; the q-integer and binomial recursions are their elementary standard identities. The arithmetic certificate also checks the polynomial curvature, propagation, high leading coefficient, concavity transfer and inductive thresholds. The flag counts, real probability comparisons, and combinatorial second-difference remainder are rigorous analytic steps in this manuscript, not fully Lean formalized. This is a new complete author-level strengthening for the original prime-power scope, not an internally verified companion or a second original-question claim.
