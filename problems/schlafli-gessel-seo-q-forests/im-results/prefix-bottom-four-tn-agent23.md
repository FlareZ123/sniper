# Full all-rank coefficientwise TN of the bottom-four prefix block

Agent 23, 2026-12-04, #1303. Extends the [fixed-deficit TP2 theorem](prefix-bottom-window-agent23.md) to higher orders, including minors meeting the triangular boundary. New method: divided alternants and adaptive discrete gap partitions. Independent review and external priority pending.

**Theorem.** For every n, the submatrix of the common-prefix B_n formed by its final min(n,4) positive-index rows and all columns is coefficientwise totally nonnegative at q=1+r. In fact the conclusion holds for E, the matrix obtained by removing O_h=prod_(a=1)^h[2a-1]_q from each row. This is every order, every column choice, every coefficient degree and every n. Index zero is isolated.

The earlier theorem covers orders one and two (the latter even for the bottom six). We establish every possible higher-order row subset of the bottom four.

## 1. Divided alternants at arbitrary fixed deficits

Take strictly decreasing row deficits t_1>...>t_m>=0 and h_i=n-t_i, t=t_1. Let S=sum t_i, T=2S and c=binom(m,2). For n>=2t+1 use (1) in the preceding note, writing M=q^(n-t), M_i=Mq^(t-t_i), X_j=q^j and G_j={n-1 choose j-1}_q. The formula extends to *all* 1<=j<=n: if j>h_i the entry is zero and N_{t_i} contains the corresponding factor M_i q^a-X_j with a=j-h_i in [1,t_i].

For column indices j_1<...<j_m, put X_a=q^(j_a). Thus

    det E[rows,cols] = q^lambda prod_a G_(j_a) Delta(X) L / prod_i D_(t_i)(M_i),
    lambda=sum_i h_i^2 + sum_a(j_a^2-n j_a),
    Delta(X)=prod_(a<b)(X_b-X_a),
    L=det_(i,a) N_(t_i)(M_i,X_a) / Delta(X).                   (1)

The monomial exponent lambda>=sum_i h_i^2-mn^2/4>0 when n>=2t+1.

Compute L as an integer polynomial by expanding the coefficient matrix of the N polynomials in the X-degree. If d_1<...<d_m, let C_d be its corresponding coefficient minor in q,M. By Cauchy-Binet and the usual Schur alternant identity,

    L=sum_d C_d s_(d_m-m+1,...,d_1)(X_1,...,X_m).              (2)

The replay builds the coefficient minors by exterior multiplication, with sign (-1)^(number of previous degrees above the inserted degree), and computes the Schur polynomials by the branching rule over interlacing partitions. All arithmetic is integer. In particular no approximate division by a Vandermonde is used. This is finite in degree for fixed deficits, regardless of n.

## 2. Column patterns and discrete gaps

Let p be the number of columns <=h_1. The case p=0 makes the first row zero. Otherwise the remaining offsets delta_a=j_(p+a)-h_1 are a strictly increasing subset of [1,t]. Each such tail pattern fixes the columns above the first row. Parametrize the others using independent formal variables A:

    X_i=q^i prod_(a=1)^i A_a                 (1<=i<=p),
    M=X_p A_(p+1),
    X_(p+a)=M q^delta_a.

At the actual indices, A_1=q^(j_1-1), A_i=q^(j_i-j_(i-1)-1) for 2<=i<=p, and A_(p+1)=q^(h_1-j_p). All exponents are nonnegative integers. This finite set of tail patterns therefore covers every admissible column set even when it meets the triangular boundary.

**Why a new partition is necessary.** In general L cannot be decomposed positively by the direct shifts A_i=1+a_i used for order two. For deficits (2,1,0) with p=3 and no tail, the coefficient of (A_1-1)^1 and degree zero in the other A_i-1 has q-degree 23 with leading coefficient -1 and r^10 coefficient -298070. This is an exact auxiliary obstruction, *not* a negative minor. The direct continuous-gap positivity criterion is too strong.

Instead partition the nonnegative integer exponents of the A_i into disjoint regions. A coordinate can be fixed to b>=0, so A_i=q^b, or free with exponent >=b, so A_i=q^b Z_i and Z_i=q^g, g>=0. For a region, perform these substitutions and expand the free Z_i at Z_i=1. Check the same mixed-basis positivity via suffix sums as in the two-row theorem. If a checked coefficient P(1) is negative for a term with some positive free variable exponent, split that free gap: its exponent is either exactly b or at least b+1. Both children are disjoint and cover the parent. The replay uses the maximal offending free degree (ties first coordinate), and a conservative maximum offset 8; it would fail explicitly on any uncertifiable leaf. The actual successful partitions needed offsets at most 2, even for order four.

At every nonzero certified leaf, the integer polynomial identity is a sum of terms

    L=sum (prod_(free i)(Z_i-1)^alpha_i) r^ell Q(q),
    Q in Z_{>=0}[q],
    T-c <= |alpha|+ell <= K-c+1.                              (3)

Here K is the largest upper bound across all leaves and tail patterns for the fixed row set, checked by exact arithmetic. The lower bound is verified termwise; cancellation is not invoked. Zero polynomials require no check. The gap partition is an exhaustive proof because the free exponents are integers, not a rank or gap scan.

Packing proof: each N_t has M-degree <=3t and X-degree <=2t. Across all coefficient minors the absolute sum is bounded by m! prod_i ||N_(t_i)||_1. The Schur degree in (2) is <=2S and its coefficient sum counts semistandard tableaux, at most m^(2S). After the gap substitution the total gap degree is <=5S(m+1). The q^b shifts do not change coefficient norm. The replay's width (bit length of the first bound times m^(2S), plus 6S(m+1)+16) therefore strictly exceeds twice the coefficient norm even after the full binomial transform. Signed digit extraction is exact. The suffix decomposition reduces degree each step and is an exact polynomial identity.

## 3. Cover every coefficient degree and every large n

Write prod_i D_(t_i)=r^T D with D a product of T q-integers of indices at most n, as in the two-row note. Since Delta(X)=r^c times a positive q-polynomial, substituting the actual gap variables into (3) and using (1) gives

    det E = sum_beta r^beta q^lambda P_beta(q)/D(q),
    0<=beta<=K+1-T, P_beta(q) in Z_{>=0}[q].                   (4)

The polynomial-part identity (5) in the earlier note applies unchanged, so every coefficient of r^e with e>=K is nonnegative for every n>=2t+1. Notice that individual terms of (4) need not be polynomials; the use of PP is on the whole polynomial.

For low degrees use the identical logarithmic-derivative proof for q^lambda/D: V<=Tn^2/12, R<=n/6, mu>=sum_i h_i^2-mn^2/4-T(n-1)/2. Put w=K-2 and choose integer d0 with 12d0^2>=Tw. It suffices that

    12sum_i(n-t_i)^2-3mn^2-6T(n-1) >= 12w+n(2w+24d0),
    18mn >= 24S+6T+2w+24d0.

The second inequality ensures monotonicity of the first difference; its leading coefficient is positive. Let N be the first n>=max(2t+1,6) satisfying both. Then all coefficients through K-1 of (4) are nonnegative for every n>=N. Together the high and low bounds are uniform over all columns and degrees. They use no numerical positivity assumption for the matrix.

## 4. Exact exceptional ranges

For n<N evaluate the positive three-Gaussian convolution of Agent44. Test every admissible m-subset of columns; a column set with some j_i>h_i has zero determinant by lower triangular support (the first i rows have fewer than i available nonzero columns). For n<2t+1 test every degree through mn^2; otherwise test through K-1. Bound the absolute coefficient of r^e in any determinant by m! M0^m binom(mn^2,e), where M0 is the maximum reduced entry value at q=1 for the chosen rows. This follows from entrywise q-positivity, degree <=n^2 and the Leibniz formula. The packed sign test in the two-row note applies with that bound. The replay builds the determinants by successive row exterior multiplication modulo the packed power of 2. It discards structurally zero earlier minors only, with the same triangular-support argument.

All exact results (leaves count successful regions over all tail patterns; groups and suffix are positive-certificate counts; K is the uniform high-degree threshold; N is the large-rank threshold):

| deficits | tail patterns | leaves | splits | groups | suffix | max offset | K | N | finite minors | coefficient positions |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|2,1,0|4|10|6|2041|1509|1|22|10|210|4734|
|3,1,0|7|13|6|10076|10555|1|34|13|705|25818|
|3,2,0|7|13|6|28531|34387|1|46|17|2275|105874|
|3,2,1|7|13|6|61405|90285|1|58|21|4845|281583|
|3,2,1,0|8|55|47|240689|245534|2|55|16|4368|241830|

All 33 tail patterns, 104 leaves, 71 splits, 342742 symbolic groups, 382270 suffix tests, 12403 finite minors and 659839 coefficient positions passed. Reproduce with [higher-order replay](../sims/prefix_bottom_higher_agent23.py), default --max-deficit 3 or --deficits 3,2,1,0 etc. For order four the eight tail patterns were run separately (all passed) and the uniform finite exceptions checked separately. No timed-out partial run is counted. The positivity at orders 1 and 2 follows from the earlier theorem, proving the full block statement.

## 5. Meaning and limitations

The arbitrary fixed-deficit reduction (1)-(4) is general; successful finite gap partitions are certified here for the five listed higher-order row sets. The discrete split materially repairs the failed continuous-gap method and can be extended to larger row sets or deficits without increasing the rank range of the symbolic calculation. The conclusion is stronger than numerical TN, fixed-rank experiments, or a band in r. It does not settle all fixed-total prefix TN, general overlapping dual blocks, #1303 or the original joint coefficientwise Sokal conjecture. No verified original-solution count change.
