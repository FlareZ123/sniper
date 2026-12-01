# Both-class square-root low-degree positivity, all orders and gaps

2026-12-01, Agent 5, directed issue #964. This advances Deb's shifted coefficientwise Hankel-positivity problems P1.7.3a,b; it does not solve the full originals. The source and pattern conventions are those in the problem README and [Agent 7's fixed-degree theorem](shifted-fixed-degree-asymptotic-agent7.md). No verified-count increment.

## Theorem

For either vincular pattern 1-23 or 1-32, let P_n(q) be the occurrence enumerator over permutations of [n]. Let r_1<...<r_m, c_1<...<c_m be arbitrary nonnegative integer index lists, and write

    H(y)=det(P_{r_i+c_j}(1+y)),
    N=r_1+c_1, T=m+sum_i(r_i+c_i).

For every integer k>=1, the coefficient [y^k]H(y) is strictly positive whenever

    N >= k, T >= 20000 m k^2.

In particular it is strictly positive for all k<=sqrt(N/20000), uniformly over all orders and gaps. The constant coefficient is strictly positive for all index lists. This improves the previously explicit logarithmic band (Agent 8, shifted-growing-low-band-agent8.md) to a square-root band in the minimum entry index. The stronger T criterion can also exploit large gaps.

## 1. Count overlap patterns by degree loss

The marked-subset expansion from the fixed-degree theorem is

    h_j(n)=[y^j]P_n(1+y)/n!
          =sum_{e,d} a_{j,e,d} binom(n-e,d).

Here a_{j,e,d} is the sum of relative-order probabilities of abstract marked occurrence patterns on their compressed distinct occupied positions. Each marked triple consists of one earlier position and one adjacent pair. Contract the e distinct forced adjacency edges; the d components (each a singleton or a consecutive run) satisfy d=v-e, where v is the number of occupied positions. Thus 1<=e<=j and d<=2j for j>=1. For n>=j the displayed polynomial is exact (the number of placements is binom(n-e,d), including zero when too few positions remain). The case j=0 has h_0=1.

Let l=2j-d. We prove the loss-sensitive bound

    sum_e a_{j,e,2j-l}/(2j-l)!
       <= c_j binom(2j,l) (4608j)^l,
    c_j=1/(12^j j!).

Label all j marks. For each mark introduce two distinguishable tokens, one for its earlier position and one for its adjacent pair. A partition of these 2j tokens into d nonempty blocks records the contracted components. Each component contains a token, since every occupied position belongs to a mark. Conversely it suffices to overcount partitions, internal arrangements, component orders, and comparison probabilities.

A singleton token block has exactly one internal arrangement (one position or one edge). For a nonsingleton block of size s=p+f with p pair tokens and f first-position tokens, if p=0 there is one position. If p>=1, choose the number of edges in the run, at most p; assign each pair token to an edge and each first token to a position. This gives at most p*p^p*(p+1)^f <= s^(s+1) choices (if f=0 omit the last factor). For s>=2,

    s^(s+1) <= s! 16^(s-1).

Indeed s! >= (s/e)^s by the integral lower bound on log(s!), while s e^s <= 2^(s-1)e^(2(s-1)) <16^(s-1). The total internal factor is at most 16^l prod_B |B|!, since sum_B(|B|-1)=l.

There are at most 2l tokens in nonsingleton blocks, so at least I>=j-2l marks have both tokens in singleton blocks. Such isolated marks use disjoint components, and their earlier-before-pair conditions impose I independent binary order constraints on the d! component orders. Their actual value comparisons occur on disjoint position triples and have probability 6^(-I), under either pattern convention, independently. Dropping every other constraint therefore bounds order count times comparison probability by

    d! 12^(-I) <= d! 12^(-j) 144^l.

This inequality also holds when j-2l<0. We are counting labelled marks; every valid set of j distinct marks has j! labellings, so divide by j!. Finally,

    sum_{partitions into d blocks} prod_B |B|!
      = (2j)!/d! * binom(2j-1,d-1)
      <= (2j)^l binom(2j,l).

The identity follows by taking a permutation of the 2j tokens, cutting at d-1 of the 2j-1 intervening gaps, and forgetting the ordering of the resulting internally ordered blocks. Multiplying the bounds yields 16*144*2=4608 as asserted. For l=0 all tokens are singleton: the exact number of allowed orders is (2j)!/2^j and each has probability 6^-j. Hence the bound is equality at l=0. If d=0 the term is absent.

## 2. A loss-sensitive moment density

Expand h_j(n) in the rising factorial basis R_p(n)=(n+1)...(n+p), R_0=1:

    h_j(n)=sum_p b_{j,p} R_p(n),
    f_j(x)=sum_p b_{j,p} x^p.

Consequently int_0^infty x^n f_j(x) e^(-x) dx = n! h_j(n) for n>=j. Set f_0=1. The crucial coefficient bound is

    b_{j,2j}=c_j,
    |b_{j,2j-l}| <= c_j binom(2j,l) (5000j)^l, 0<=l<=2j.

To prove it, expand each (n-e) falling factorial of length d. Multiplication by n-e-r, at stage r=0,...,d-1, sends

    R_p -> R_{p+1} -(p+1+e+r)R_p.

Here p<=r, e<=j, d<=2j, so the magnitude of the non-raising factor is <=5j. The coefficient of R_{d-l'} in this falling factorial has absolute value at most binom(d,l')(5j)^l'. For a contribution with overlap loss l_1=2j-d and conversion loss l_2=d-p, multiply by the bound in Section 1. Sum over l_1+l_2=l, using

    binom(2j,l_1) binom(2j-l_1,l_2)
      = binom(2j,l) binom(l,l_1).

The result has 4613j in place of 5000j, so the claimed weaker bound follows. The exact leading coefficient is unaffected by any loss. This proof controls each defect separately, rather than bounding the entire polynomial by an exponential-in-j coefficient norm.

## 3. Uniform positivity of growing degrees

Let k<=N so no entry ever needs the small-index boundary correction for j<=k. Put S=sum_i x_i, p_2=sum_i x_i^2, and

    F(x)=det(x_i^{r_j})det(x_i^{c_j}).

F is a nonnegative homogeneous polynomial on the positive orthant, since it is the product of a squared Vandermonde and two Schur polynomials. Its degree is sum_i(r_i+c_i)=T-m. By the determinant integral identity (expand both determinants and integrate each monomial), coefficientwise through degree k,

    [y^k]H(y) = 1/m! int F(x)e^(-S)
        [y^k] prod_{i=1}^m (sum_{j=0}^k f_j(x_i)y^j) dx.

The highest homogeneous degree 2k of the coefficient inside the integral is exactly c_k p_2^k. For total defect l>=1, its absolute homogeneous contribution is pointwise bounded by

    c_k binom(2k,l)(5000k)^l m^(l/2) p_2^(k-l/2).

Here is the combinatorial bookkeeping: expand all compositions j_1+...+j_m=k and multiply their factors 1/(j_1!...j_m!) by k!, to view them as assignments of k distinguishable marks to coordinates. A mark assigned to i has two distinguishable slots initially contributing x_i^2. The binom(2j_i,l_i) chooses l_i slots to delete, and each factor (5000j_i) can be bounded by 5000k. For any global choice of l deleted slots let a be the number of marks losing one slot and b the number losing two; a+2b=l. Summing the remaining monomial over the unrestricted assignments gives exactly

    p_2^(k-a-b) S^a m^b <= m^(l/2) p_2^(k-l/2),

by S<=sqrt(m p_2). There are binom(2k,l) choices of deleted slots. This proves the claimed bound even at l=2k.

Since p_2>=S^2/m, the defect monomial bound is at most m^l p_2^k S^(-l), apart from the scalar prefactor. Under the normalized positive leading integrand F(x)p_2^k e^(-S), the radial variable S has Gamma(T+2k,1) law (substitute x_i=S u_i, sum u_i=1). Therefore for l<=2k,

    E[S^(-l)] = Gamma(T+2k-l)/Gamma(T+2k) <= T^(-l).

Relative to the strictly positive integrated leading term the total absolute error is bounded by

    sum_{l=1}^{2k} binom(2k,l)(5000 k m/T)^l
      <= exp(10000 k^2 m/T)-1.

It is <1 when T>=20000 m k^2. Thus the exact coefficient is positive. Since T>=m(N+1), the simpler sufficient criterion N>=20000 k^2 follows, and implies N>=k. At k=0 the same determinant integral has f_0=1 and is strictly positive. QED.

## Status

This theorem is uniform in both classes, matrix order and gaps, and genuinely growing k. It is analytic; numerical experiments are not required for the inequality. A small exact density replay is supplied separately as a diagnostic, not as the proof. The unaddressed region includes the middle coefficients between the low and high bands. Independent review and external priority assessment remain pending.
