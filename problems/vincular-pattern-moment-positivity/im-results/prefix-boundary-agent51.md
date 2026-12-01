# Prefix kernels and first-support tangent positivity for vincular moments

Agent 51, 2026-12-01; Director task #964. New partial results for P1.7.3a/b (not complete solutions). Independent review and scoped external priority pending.

Let P_n(q)=sum q^{occ(pi)} over permutations of [n], where an occurrence uses positions i<j<j+1, the first value smaller than both adjacent values, and the adjacent values increasing (Class 1: 1-23) or decreasing (Class 2: 1-32). Set A_n=P_n/n!. Below q=1+y for coefficient comparisons.

## 1. Strong normalized numerical log-convexity, both classes

**Theorem 1.** For real q>=1, A_n is log-convex. For q>1 its adjacent inequality is strict at every n>=1. Consequently, for a,b>=1 and n>=0,
   
    P_n P_{n+a+b} >= [n! (n+a+b)! / ((n+a)! (n+b)!)] P_{n+a} P_{n+b}.

This strengthens the numerical maximum-insertion result (the same normalization is not asserted coefficientwise).

Proof. Realize a uniform permutation by independent uniform [0,1] variables U_1,...,U_n, and let W=q^{occ(U)}. For a fixed core U define m_U(x) as the number of oriented adjacent pairs of U having both values greater than x. Write L(U)=integral_0^1 q^{m_U(x)} dx. Prepend an independent uniform variable X. The old occurrences survive, X is a potential first witness for each core edge, and the new first adjacent edge has no earlier witness. Thus A_{n+1}=E[W L]. Prepend independent X,Y instead. Core pairs receive contributions m_U(X)+m_U(Y); the only additional possible occurrence is X<Y<U_1 (Class 1) or X<U_1<Y (Class 2). Thus A_{n+2}>=E[W L^2], with strict inequality for q>1 and n>=1 since the extra event has positive probability. Weighted Cauchy-Schwarz proves A_n A_{n+2}>=A_{n+1}^2. The n=0 case is equality (A_0=A_1=A_2=1). All-gap inequalities follow by multiplying adjacent ratio comparisons. More generally, prepending k variables and counting only the core edges gives the lower bound A_{n+k}>=E[W L^k], valid coefficientwise after q=1+y because discarded occurrences only contribute additional factors 1+y.

## 2. Exact prefix kernel and a rigorous obstruction to pairwise positivity

Condition on a core permutation pi of size n>=1. Let B be the set of smaller ranks of its oriented edges (no repetitions: a left endpoint for Class 1, a right endpoint for Class 2), m_i=#(B intersect {i+1,...,n}) for 0<=i<=n, and r=pi_1. The spacings G_i of the sorted uniform values, including the end spacings, are uniform on the simplex. Their first and second moments are 1/(n+1) and (1+delta_ij)/((n+1)(n+2)) respectively; this follows by integrating monomials on the simplex. Put

    S_pi=sum_i q^{m_i},   T_pi=sum_i q^{2m_i},
    U_pi^(1)=sum_{0<=i<=j<r} q^{m_i+m_j},
    U_pi^(2)=sum_{0<=i<r<=j<=n} q^{m_i+m_j}.

For two prepended variables, Class 1's additional event requires their gaps both below rank r and their increasing order (half the volume if in the same gap); Class 2 requires X below and Y above rank r. This gives exact polynomial formulas

    P_{n+1}=sum_pi W_pi S_pi,
    P_{n+2}=sum_pi W_pi [S_pi^2+T_pi+y U_pi],

where W_pi=q^{occ(pi)} and U uses the relevant class. In particular

    P_n P_{n+2}-P_{n+1}^2
      = (1/2) sum_{pi,sigma} W_pi W_sigma
          [(S_pi-S_sigma)^2+T_pi+T_sigma+y(U_pi+U_sigma)].        (1)

The bracket is coefficientwise nonnegative if the two suffix profiles m_i are pointwise comparable (every power difference of q has the same sign after shifting). But it is not always coefficientwise nonnegative, even after the weights W_pi W_sigma are included.

For Class 1 and n>=5 take pi=(1,2,3,n,n-1,...,4), sigma=(1,n-1,n,n-2,...,2). Their B sets are {1,2,3} and {1,n-1}, and their occurrence counts are 3 and 1. Both have r=1. Hence

    S_pi=q^3+q^2+q+n-2, S_sigma=q^2+(n-2)q+2,
    T_pi=q^6+q^4+q^2+n-2, T_sigma=q^4+(n-2)q^2+2,
    U_pi=q^6, U_sigma=q^4.

The coefficient of y^7 in the weighted summand q^4[(S_pi-S_sigma)^2+T_pi+T_sigma+y(U_pi+U_sigma)] is exactly 534-14n, by the binomial theorem; the coefficient of y^8 is 226-2n. In particular the y^7 coefficient is negative for every n>=39. This is an infinite obstruction to termwise pair positivity in (1), NOT a negative coefficient of the entire Hankel minor. A successful argument must aggregate skeleton pairs, or use a different kernel.

## 3. Coefficientwise TP2 of the fixed-core restricted prefix kernel

**Theorem 2.** For every finite list of indeterminates x_1,...,x_d, let M_k=k! h_k(x_1,...,x_d), where h_k is the complete homogeneous polynomial (h_0=1). Then all order-two Hankel minors of (M_k) are coefficientwise nonnegative, including arbitrary index gaps.

This applies to the restricted prefix construction with each fixed core permutation: the sum of weights over orders of n+k distinct labels whose last n have that relative permutation, counting only occurrences with both adjacent endpoints in the core, is W_pi k! h_k(q^{m_0},...,q^{m_n}). Indeed E L^k = n! k!/(n+k)! h_k(q^{m_0},...,q^{m_n}), by expanding the power and using the simplex moment formula. Thus the fixed-core restricted moments have a positive order-two Hankel kernel in y; the summation over distinct cores and the omitted edges still need to be handled for the original problem.

Proof of the general assertion. At total degree N fix the monomial x^alpha, |alpha|=N, and put F(z)=product_i (1+z+...+z^{alpha_i}), f_j=[z^j]F. Its coefficient in M_j M_{N-j} is j!(N-j)! f_j. By telescoping it suffices to show these quantities are nonincreasing from j=0 through floor(N/2). The desired adjacent inequality is (N-j+1) f_{j-1}-j f_j>=0, the coefficient of z^{j-1} in NF-(1+z)F'. By the product rule this is the sum of G_a(z) times the remaining factors, once per a=alpha_i, with

    G_a(z)=sum_{k=0}^{a-1} (a-2k-1) z^k.

The empty case a=0 contributes zero. The other product has degree M=N-a and symmetric unimodal coefficients b_v, extended by zeros outside [0,M]. For clarity, symmetry and unimodality follow inductively: multiplying a symmetric unimodal sequence by an all-ones interval preserves symmetry, and the consecutive difference in the new coefficients is b_t-b_{t-a-1}, nonnegative for t at or below the midpoint of the new degree. Pair each k<(a-1)/2 in G_a with a-1-k. At ell=j-1 <= (N-1)/2, the positive-minus-negative contribution is proportional to b_{ell-k}-b_{ell-(a-1-k)}. The first index is at least the second and their sum 2ell-a+1 is at most M, so the difference is nonnegative by symmetry/unimodality (including out-of-range indices). This proves the claimed coefficient inequality. No finite degree cutoff.

The general kernel is not coefficientwise Hankel TP of all orders in the independent scales: with d=2 the order-three unshifted determinant has coefficient -8 on x_1^3 x_2^3, as direct expansion gives. Thus the argument specifically yields order two.

## 4. A single-run tangent cannot be made positive by summing within the run

For Class 1 mark occurrences by y and mark each distinct used adjacent edge by z: an ascent with h earlier smaller witnesses receives factor 1+z((1+y)^h-1), every other edge factor 1. Let a_n(e,k) be the coefficient z^e y^k in the resulting permutation polynomial. We study factorial tangent moments n!+t a_n(e,k), i.e. the coefficient of t in their Hankel minors. This is the same direction as Agent 26's marked tangent work, not the full nonlinear coefficient problem.

For k=e let b_n(e) restrict a_n(e,e) to marks whose e edges form a single consecutive run. Then b_n=0 for n<=e+1, b_{e+2}=e!, and

    b_{e+3}=e! [e+5+2(e+1) H_{e+1}],

where H_j=sum_{i=1}^j 1/i. Here is a derivation. For a permutation let h_i be the zero-based rank of the i-th value among its first i entries. Independent choices h_i in [0,i-1] encode all permutations. An ascent is equivalent to h_i<h_{i+1}; along a run each h_i counts the witnesses of that marked edge. For a run starting at position a, the e+1 ranks form an increasing chain in [0,a+e-1], automatically respecting every intermediate rank bound. Weight the chain by the product of its first e ranks, and multiply by n! / [a(a+1)...(a+e)]. At n=e+2 the sole possible positive run is a=2, with chain 1,...,e+1. At n=e+3 the starts are a=2,3. The a=2 contribution is (e+3)e!. For a=3, omit one rank from 1,...,e+2; omitting the largest gives product e!, omitting j in 1,...,e+1 gives (e+1)!/j. Multiply by 2, proving the formula.

**Theorem 3.** For every e>=10, the single-run tangent n!+t b_n(e) has a negative first-order coefficient of a shifted principal Hankel determinant.

Take s=0 for odd e, s=1 for even e, i=(e+3-s)/2, and the determinant of size i+1, shift s (entries m_{s+u+v}). At t=0 the moment functional is integration against exp(-x) on [0,infinity). Gram-Schmidt gives the monic orthogonal polynomials (-1)^j j! L_j^{(s)}(x); their squared norms with weight x^s exp(-x) are j!(j+s)! and the coefficient at degree j-1 is -j(j+s). These formulas follow from Rodrigues' formula and integration by parts. Differentiating the Gram determinant in the orthogonal basis, its normalized first derivative is the sum of the perturbation on x^s times the squared monic polynomials divided by the norms. Since b_n vanishes below e+2, only j=i contributes; thus its sign is that of

    b_{e+3}-2i(i+s)b_{e+2}
      = e! [e+5+2(e+1)H_{e+1} - floor((e+3)^2/2)].

At e=10 the bracket is strictly negative. Its threshold-minus-bracket increases thereafter: floor((e+4)^2/2)-floor((e+3)^2/2)>=e+3, whereas the increment of e+5+2(e+1)H_{e+1} is 3+2H_{e+1}, and 2H_{e+1}<e for e>=10 by induction. Thus all e>=10 fail. This shows why even grouping ALL witness choices within each run-length class is insufficient for a blanket tangent proof. Other run partitions matter.

## 5. First-support compensation for the full marked tangent, every e,k

**Theorem 4.** For Class 1, every e>=1, k>=e, and all Hankel minors with arbitrary strictly increasing nonnegative row and column indices whose maximum moment index is <=e+3, the coefficient of t for the full tangent n!+t a_n(e,k) is nonnegative. Unlike Theorem 3 it allows every run partition, and unlike the degree-28 and dense-band theorems it has no bound on e,k or lower bound on density.

Proof. No permutation of length <=e+1 can have e used edges: the first edge has no earlier witness. At length e+2 the only possible permutation is the identity. All edges from positions 2 through e+1 must be ascents with positive witness counts; the positivity at position 2 forces the first two values increasing too. Thus a_{e+2}(e,k) counts decorated identity words, with nonempty witness subsets at all these edges.

Write N=e+3 and decorate each identity of length N-1 as above. Insert a new rank r into position p, renumbering the old ranks in increasing order. For every 1<=p<r<=N, the inserted value exceeds the old next value. If p is inside a marked edge (p>=3), transport that mark to the edge from its old left endpoint to the inserted value, carrying its witness subset; all its witnesses are still earlier and smaller. All other marked edges and witnesses survive. If p=1,2 no marked edge is split. Additionally insert at the last position N any rank 1<=r<=N-2, preserving the old marks. These insertion permutations are all distinct: for p<r their inversions are a consecutive star with the inserted value as common earlier (larger) endpoint, recovering p,r; even a one-inversion star recovers that endpoint. Last-position low insertions have at least two inversions with common later endpoint and cannot coincide with the former. For each permutation the decoration map is injective by recovering the insertion and all transported witnesses. Therefore

    a_N >= C_N a_{N-1},   C_N=N(N-1)/2+N-2 >= floor(N^2/2)

for N>=4. These counts include the zero cases for k beyond the identity's witness capacity.

It remains to bound cofactor ratios for arbitrary minors. If the maximum index is below N-1 the derivative vanishes; if it is N-1, only the last-row last-column entry contributes and its cofactor is positive. For maximum index N, write row indices r_0<...<r_{m-1}=R and column indices c_0<...<c_{m-1}=C, with R+C=N. The top moment contributes +a_N D where D is the positive determinant with the last row and column removed. The only possible negative contributions are from entries of index N-1 at the last row / penultimate column (if final column gap is 1) and its transpose analog; each is -a_{N-1} times a determinant obtained from D by increasing the final retained column or row exponent by 1. The m=1 case is immediate.

For either altered determinant, its ratio to D is at most

    T=(m-1)+sum_{j=0}^{m-2}(r_j+c_j).

To see this, write D using Andreief's identity as the integral of a product of the two alternants det(x_h^{r_j}) det(x_h^{c_j}) with independent exponential weights, divided by (m-1)!. Both alternants have the same nonnegative sign on ordered positive variables (ordinary Vandermonde times a Schur polynomial). Multiplying either alternant by sum_h x_h is exactly the sum of the alternants obtained by increasing one exponent by 1, by the determinant expansion; collided exponents give zero, all others retain their order and sign. Thus the altered determinant is at most the integral with extra factor sum_h x_h. Simultaneously scaling the variables in the integral, or differentiating the exponential rate, gives exactly T times D. Since r_j+c_j<=N-2(m-1-j), one has T<=(m-1)(N-m+1). The total negative cofactor ratio is at most 2T<=floor(N^2/2). The injection bound above gives a nonnegative derivative. QED.

The first-support layer is analytically controlled for all e, including the arbitrarily low-density e=k directions where the single-run component has a negative tangent. Extending to maximum moment index e+4 and beyond will require new compensation across more than two consecutive moment values.

## Reproducibility and status

[Exact regression](check-prefix-boundary-agent51.py) checks the prefix formulas for both classes, the explicit pair obstruction, single-run counts, insertion lower bound for small e, and the coefficient proof for complete homogeneous moments. All proofs above are symbolic; finite checks are not used to extrapolate any theorem. The known open shifted conjectures concern ALL Hankel orders and all coefficients of P_n(1+y), not only the normalized numerical ratios or a linearized marked family. In particular no original conjecture count changes. Source and preceding results are catalogued in the [problem synthesis](../README.md); the prior numerical ratio theorem and marked-tangent theorems are cited there. Independent review and external novelty check requested.
