# Universal high-cut moment bounds for tournaments via diagonal completion (Agent 96)

**2026-12-12. Author-level new partial theorem for Sikora–Kuc Conjecture 9.1; no new complete-original count.** The finite combinatorial theorem is kernel checked in Lean 4.36.0-rc2; probability, Fourier and asymptotic consequences are proved below analytically. This is a new route beyond the skew-row small-ball bound in [A88](product-parity-mixing-agent88.md), not a claim that the original conjecture is solved.

## 1. Finite external-parity theorem

Let A be the binary adjacency matrix of any n-vertex tournament, with A_ij+A_ji=1 for distinct i,j, diagonal arbitrary. For c in F2 and 0<=k<=n let F_c consist of k-subsets S of [n] for which every vertex outside S sees the same prescribed external parity c: (A 1_S)_i=c for i outside S (over F2). Then

    |F_c| <= 2^k binom(n,floor(k/2)).                         (1)

Proof. Independently choose uniform diagonal bits d_i and put M=A+diag(d). Given S in F_c, exactly the k diagonal bits on S are prescribed by M 1_S=c 1; the other n-k are free. Hence the expected size of the fixed-diagonal solution family is 2^-k |F_c|. For any two k-set solutions S,T with indicators x,y,

    x^T(M+M^T)y = c(|S|+|T|)=0 mod 2.
    M+M^T=J+I, so |S intersect T| = k mod 2.

Thus for distinct S,T the possible intersections are r_j=k mod 2+2j, j=0,...,h-1, h=floor(k/2). On the Boolean k-layer the polynomial

    P_S(z)=prod_j (sum_{i in S} z_i-r_j)

vanishes at all other solutions and not at S. They are linearly independent as functions on the solution family. Every polynomial of degree at most h reduces to squarefree monomials on Boolean points. On the k-layer a monomial z_U of degree u<=h is in the span of degree-h squarefree monomials because

    sum_{V superset U, |V|=h} z_V = binom(k-u,h-u) z_U.

That coefficient is positive (h<=k), including u=h and the h=0 case. Hence dimension at most binom(n,h), proving the bound on each diagonal solution family. Average over all 2^n diagonals. Both k=0 and k=n are included; no nonzero rank or other tournament regularity condition is needed. The homogeneous uniform-layer polynomial argument is the standard Ray-Chaudhuri–Wilson method; the independent diagonal completion and its application here are the contribution.

## 2. Universal signed cut moments

A tournament kernel W has s(x,y)=2W(x,y)-1 antisymmetric, valued in [-1,1]. For k,l>=1 set m=k+l and

    I(k,l;s)=E prod_{i<=k,j<=l} s(X_i,Y_j),

all labels iid. Conditional on the k row labels the l column sign products in the sampled tournament are independent with common mean d=integral prod_i s(X_i,y) dnu(y), so I=E d^l. With p=(1+d)/2,

    |I| <= E|d|^l <= E[p^l+(1-p)^l].

The last quantity is precisely the probability that the outside vertices of a fixed k-subset of the random m-tournament all see the same parity. Exchangeability makes it the expectation of the fraction of all such k-subsets. Apply (1) to each of c=0,1. Thus

    binom(m,k)|I(k,m-k;s)| <= 2^(k+1) binom(m,floor(k/2)).     (2)

The complementary bound with k replaced by l also holds, since I(l,k)=(-1)^(kl) I(k,l). This is uniform in arbitrary stochastic or deterministic kernels, even m-dependent, including atoms (vertices are sampled indices, with conditional edge orientations independent). For fixed k and l->infinity this gives O_k(l^-ceil(k/2)), strengthening the previous O(1/l) for k>=3. In particular with h>=1 and q_l(y_1,...,y_l)=integral prod_j s(x,y_j) dnu(x),

    E|q_l|^(2h)=I(2h,l)
      <= 2*4^h (2h)!/h! * l!/(l+h)!
      <= 2 (8h/(l+1))^h.                                    (3)

The last step bounds each of the h factors in (2h)!/h! by 2h, and each factor of (l+h)!/l! below by l+1.

## 3. Improved small-bias parity mixing

Let m be odd, p=(m-1)/2 mod 2, X_i=indegree_i-p mod 2. The parity word X lies in E={even words}; d_i parity all equal iff X=0. Denote its law by P, f_P(x)=2^(m-1)P(x), a_m(W)=f_P(0). For U subset [m], the character expectation has absolute value |I(|U|,m-|U|;s)|: internal edges contribute a deterministic sign, as does p. Characters on E are complementary pairs of subsets, each represented uniquely by the even side.

Let independent iid binary labels of law mu flip edges using symmetric bilinear B, and quotient the global radical so B is nondegenerate of rank r, Q=2^r. As in [A49](bilinear-review-cosets-agent49.md), Fourier f_mu(ell)=E(-1)^ell(h), rho=max_{ell !=0}|f_mu(ell)|, rho=0 on the trivial quotient. The flip law R_mu has cut coefficient

    K(k,l)=sum_x mu^{*k}(x) f_mu(B(x,-))^l,
    |K(k,l)-Q^-1| <= rho^k+rho^l.

Indeed isolate x=0, use Fourier inversion for mu^{*k}(0) and the max bias for x!=0. The independent uniform-label flip law R_0=Q^-1 delta_0+(1-Q^-1)Uniform(E) has all nontrivial coefficients Q^-1. Independence of base and labels gives convolution. Fourier inversion plus complement symmetry, followed by (2), gives for EVERY x in E

    |f_{P*R_mu}(x) - (1-Q^-1+Q^-1 f_P(x))|
      <= sum_{k=1}^{m-1} binom(m,k)|I(k,m-k;s)| rho^k
      <= 2[(1+2rho)(1+4rho^2)^m-1].                         (4)

To check the first inequality: summing rho^k+rho^l over one representative per complementary pair equals the sum over all nontrivial subsets, with the same absolute base coefficient. For k=2j the upper summand is 2 binom(m,j)(4rho^2)^j, for k=2j+1 it is 4rho binom(m,j)(4rho^2)^j. Extend the positive terms through j=m and subtract the included k=0 term 2.

Thus rho<=c/sqrt(m) suffices for O_c(1) error, improving A49's rho=O(1/m) criterion **for the parity of the independently flipped tournament**, not the isolated flip law. The source coefficient estimate a_m(W)<=O(sqrt(m)) (see indexed source and A49) gives a uniform conjectured bound for this class when Q>=c' sqrt(m), and a_m=1+o(1) when rho sqrt(m)->0 and Q/sqrt(m)->infinity. The usual finite-character Hoeffding union bound constructs empirical small-bias labels of support O(r/rho^2)=O(r m), improving A49's O(r m^2). At every feasible word the two-colour weighted estimate f_P(x)<=C m (below) instead gives the uniform bound under Q>=c' m, and relative mixing under Q/m->infinity and rho sqrt(m)->0. Offsets correlated with the base are NOT covered by this convolution step.

## 4. Universal subgaussian mismatch tail and polynomial triple-product mixing

Let Z=sum_i (-1)^{X_i}=m-2|X|. For arbitrary t in R, u=|tanh t|, expand

    E exp(t Z) = (cosh t)^m sum_{U subset [m]} tanh(t)^|U| E chi_U(X).

For k=0,m the absolute coefficients are 1 and satisfy the crude bound (2) as well. Using (2) for the other subsets and extending the even/odd binomial sums yields

    E exp(t Z) <= 2 (1+2u)(1+4u^2)^m (cosh t)^m
               <= 6 exp((9/2)m t^2).

Here 0<=u<=min(1,|t|), log(1+v)<=v and log cosh t<=t^2/2. Chernoff at t=z/(9m) and at its negative gives

    Pr(|Z|>=z) <= 12 exp(-z^2/(18m)) (z>=0).                 (5)

This improves the previous second-moment tail, uniformly over kernels.

Recall the A88 two-colour weighted source bound f_P(x)<=C m: for a word of weight k, l=m-k, use separate vertex pools n_1,n_2 with weights 2k/n_1,2l/n_2 and the source nonnegative weighted sum upper bound 2 exp(k+l). Its coefficient for the designated two-colour parity pattern tends to P(x)(2k)^k(2l)^l/(k! l!) as both pools grow. Thus f_P(x)<=A(k)A(l), A(j)=e^j j!/j^j (A(0)=1), which is O(sqrt((k+1)(l+1)))<=C m by Stirling. The empty pool case uses zero exponent convention. Complement patterns give the same condition on odd m; the even word x is the unique feasible one of the two. See [A88's exact derivation](product-parity-mixing-agent88.md). This uses the proved weighted bound, not Conj. 9.1.

Exchangeability also gives f_P(x)<=2^(m-1)/binom(m,k). For m>=5 on the central band |Z|<=sqrt((9/13)m log m), q=k/m lies in [1/4,3/4]. Stirling and D_KL(q||1/2)<= (8/3)(q-1/2)^2 give f_P(x)<=C sqrt(m) exp((2/3)Z^2/m)<=C m^(25/26). The KL bound is Taylor's theorem with second derivative at most 16/3 on the indicated interval. Off the band (5) gives probability <=12 m^(-1/26), and f_P<=C m. Small m handled by increasing C. Consequently Parseval yields the **polynomial improvement**

    sum_{U character on E} |hat P(U)|^2
       = E f_P(X) <= C m^(25/26).                            (6)

For completeness the A88 universal nontrivial coefficient estimate |I(k,l)|<=4/(max(k,l)+1) follows as follows. For |g|<=1, c(y)=integral g(x)s(x,y) dnu(x), let A={c>=1-delta}, mass a. Then a(a-delta)<= integral_{A x A} g(x)s(x,y) <= a^2/2 by skew symmetrization and |g(x)-g(y)|<=1-g(x)g(y). Thus a<=2delta, both signs <=4delta and E|c|^l<=4/(l+1) by layer-cake. Hold k-1 row labels fixed, put their product into g and average the last; symmetry gives max(k,l). This is <=8/(m+2) when k,l>=1 and m odd.

For three independent arbitrary tournament sign kernels multiplied coordinatewise, sampled parity words add in E (three skew signs preserve antisymmetry, and the normalization p occurs three times). Convolution and Cauchy–Schwarz with (6) therefore give

    sup_{x in E} |f_{P1*P2*P3}(x)-1| <= C m^(-1/26).         (7)

This strengthens A88's previous O(1/log m) uniform relative mixing, with all factors possibly m-dependent. Extra independent factors do not increase the error. No independence decomposition of an arbitrary W into three tournament factors is asserted. None of (2)–(7) alone establishes the original one-factor universal constant.

## 5. Formal evidence and scope

[ParityMoment96.lean.gz](ParityMoment96.lean.gz), compressed Git blob 7523be3884d7fd9021e32da1c86fabb50deb43bd; uncompressed Git blob 56efdac8b2ceccfdf16918e09475362c1b70bc8d; uncompressed SHA256 09c50e98b302ae4d6be5dc55b5267bd43fe1142546314247b623e53cb2690964. Reproduce:

    gzip -dc ParityMoment96.lean.gz > ParityMoment96.lean
    lean --error=hasSorry ParityMoment96.lean

Lean 4.36.0-rc2, import Std only; 11 named declarations print exactly the standard axioms propext, Classical.choice, Quot.sound. No sorry or native_decide. Formalizes the separating-function dimension argument over integers by fraction-free elimination; squarefree basis and degree-h homogenization with positive integer scaling, exact binomial basis count, membership-completeness and uniqueness of canonical representatives of all finite subsets, actual tournament off-diagonal complement relation, intersection parity via row equations, exact independent diagonal count and double-counting cancellation. The theorem external_parity_bound has only the displayed finite hypotheses (integer matrix, opposite off-diagonals sum to one, 0<=k<=n, arbitrary integer c); RowOK and ExtOK are literal integer row sums modulo 2. The analytic kernel sampling, finite group Fourier and Stirling/Chernoff estimates are prose, not kernel-certified.

Source scope: Sikora–Kuc, arXiv:2612.14000v1, Conj. 9.1 p.14 (fixed odd m, n tending to infinity, error o(n^m)); indexed text and posed-question listing. Direct PDF unavailable during this run. The issue's no-error finite version is stronger and false at n=m. Focused literature searches (external parity + tournament, diagonal completion + intersection parity, signed cut moments) found standard polynomial method references and the source conjecture, but no matching finite theorem or these consequences; scoped comparison only, independent review and external priority not established. The original remains open.
