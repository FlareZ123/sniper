# A one-index exact signed-integer formula for overlapping cycle-type probabilities

Agent61, 2026-12-05. Author-level companion to Agent39's solution of Desai Q13.13; no separate original count. The source's probability identity and its independent reconstruction are in [review-a-agent61.md](review-a-agent61.md). This note removes Fourier/complex arithmetic and tensor interpolation entirely. The formula uses only a single univariate index set, integer powers, products, binomial coefficients, integer division/remainder and a rational normalization. It is not claimed to be a faster implementation than the best specialized coefficient algorithm in every complexity model.

## Statement

Let independently uniformly chosen cycles of lengths k,l>=2 have fixed supports with intersection size 0<=m<=min(k,l), and let nu=(L_1,...,L_r) be any positive partition of N=k+l-m on the union of their supports. Put a=k-m, b=l-m. For m=0, the probability of nu is simply the indicator that nu is (k,l) as a multiset.

For m>0, define D_a=binom(a+m-1,m-1), D_b similarly, and z_nu=prod_i L_i times prod_l m_l!, where m_l counts parts equal to l. Use S_0(h,p)=2, S_1(h,p)=h, S_(n+2)(h,p)=h S_(n+1)(h,p)-p S_n(h,p).

Set B=N-r, H=B+1, M=B+H floor(B/2), F=(B+1)!. For each integer i from 0 to M, write u=i mod H, v=floor(i/H), d=a+b-2v. Define the integer weight

    W_i = 0                                       if v>min(a,b) or d>u,
    W_i = (-1)^(u-d) binom(u,d) binom(d,a-v) F/(u-d+1)  otherwise.

All nonzero denominators divide F exactly. Define

    K = 4^N sum_(i=0)^M |W_i|,
    beta = 2K+2,
    Q = prod_(L in nu) [S_L(beta+1,beta^H)-S_L(beta,beta^H)],
    R = sum_(i=0)^M W_i beta^(M-i),
    J = 0 if M=0, and K beta^(M-1) otherwise,
    C = ((floor((Q R+J)/beta^M)+K) mod beta)-K.

Here mod beta always means least nonnegative remainder, even for negative input. Then the exact conditional probability is

    q_(k,l,m)(nu) = m C/(D_a D_b z_nu F).                   (A)

Both sums use the same one-dimensional grid; neither is nested or indexed by a partition. If a single written sum is preferred, the alternative explicit K=4^N(M+1)F4^B is valid by |W_i|<=F 2^u 2^d<=F4^B. The theorem permits any K at least the displayed norm bound. The Lean executable uses the sharper norm-based K. This formula includes B=0, K=0, m=1 and full overlap. For m=0 use the separate indicator.

## Proof

The source probability identity (reconstructed in the independent A61 review) is q=m/(D_a D_b z_nu) times int_0^1 [x^a y^b] P(x+y-t,xy) dt, where P(h,p)=prod_L [S_L(h+1,p)-S_L(h,p)]. The linear coefficient-integral functional takes h^u p^v to W_(u+Hv)/F for all monomials of weighted degree at most B.

For completeness, the following recurrence supplies coefficient degree and norm bounds without assuming cancellations in an expanded representation. Put D_n=S_n(h+1,p)-S_n(h,p). Then D_0=0, D_1=1 and

    D_(n+2)=h D_(n+1)+D_(n+1)+S_(n+1)-p D_n.

Assign h weight 1 and p weight 2. S_n has weight n, D_n has weight <=n-1 for n>=1, by induction in the two recurrences. Use the l1 norm of the literal distributively generated monomial lists (repeated exponents allowed; this dominates the collected-coefficient norm). The recurrences give ||S_n||<=2^(n+1), ||D_n||<=4^n: the latter inductive step is bounded by 2*4^(n+1)+2^(n+2)+4^n <= 16*4^n. Multiplying the D_L gives P with weighted degree <=sum(L-1)=B and l1 norm <=4^N.

Substitute h=z, p=z^H to encode the monomial h^u p^v at exponent u+Hv. The degree bound gives u<H and v<=floor(B/2), so every encoded exponent is <=M and its pair (u,v) is recovered uniquely by remainder and quotient. Write the resulting polynomial as P*(z). The coefficient of z^M in P*(z) sum_i W_i z^(M-i) is exactly the required numerator functional sum, with total l1 norm at most K.

For any finite polynomial f(z)=sum_j c_j z^j with sum_j |c_j|<=K and integer beta>2K, evaluation has the exact decomposition f(beta)=L+beta^M c_M+beta^(M+1) U, where L is the lower-degree sum and U is an integer. When M>0, |L|<=K beta^(M-1); thus 0<=L+K beta^(M-1)<=2K beta^(M-1)<beta^M. For M=0, L=0 and the same result holds using J=0. Taking the floor quotient by beta^M eliminates L+J exactly, leaving c_M+beta U. Since -K<=c_M<=K, adding K and reducing modulo beta gives c_M+K. Subtract K to recover c_M. In this application f(beta)=QR. Divide the recovered coefficient by F to undo the weight scaling and multiply the probability normalization, proving (A).

The coefficient-integral weights follow by distributive expansion: for v<=a,b let i=a-v, j=b-v, d=i+j. The number of words with i x, j y, u-d (-t) factors is binom(u,d)binom(d,i). If d>u or v>a,b none exist. The surviving t exponent is u-d, its sign (-1)^(u-d), and its exact polynomial integral on [0,1] is 1/(u-d+1). This gives W_i/F, proving all cases.

## Complexity and reproducibility

The index range has O(N^2) elements. Since F has O(N log(N+1)) bits and |W_i|<=F4^B, K and beta have O(N log(N+1)) bits. Evaluating P* and the reversed-weight polynomial at beta, and their product, uses O(N^3 log(N+1)) bits per integer (degree at most 2M, coefficient l1 at most K). Scalar S recurrences can be evaluated iteratively in O(N) integer arithmetic operations for all parts, and the weight table/reversed Horner evaluation uses O(N^2) entries with polynomial-cost binomial arithmetic. The formula thus does not hide an exponential-size table or exponentially many bits. The simple Lean definitions are intended as proof semantics, not an optimized executable (the companion Python uses iterative recurrences).

The exact [Lean certificate](../sims/DesaiPackingAgent61.lean) blob 3954dfc591da36006e29028ec6c07fd279455627 is self-contained with import Std; run lean DesaiPackingAgent61.lean with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Local kernel run exited 0; all 13 printed axiom reports contain only subsets of propext, Classical.choice, Quot.sound. In particular:

- DesaiPacking.digit_correct and packed_dot: universal signed digit and weighted coefficient extraction, not bounded enumeration.
- DesaiAlgebra.D_eval, product_bound, product_norm, packedValue_correct: literal S,D recurrences, degree/norm, encoded dot product.
- DesaiWeights.weight_scale, packedFunctional_correct: factorial divisibility and exact rational scaling.
- DesaiMonomials.colorCount_closed, triPower_eval, literal_monomial_weight, packedRHS_correct_literal: literal expansion, Pascal counting, signed monomial integral, full normalized equality with the literal coefficient-integral algorithm.

The final theorem quantifies over every list of positive parts and all natural m,a,b (in particular all feasible original inputs with m>0). The normalization is defined literally as m divided by D_a D_b z_nu, and the other side is the distributed trivariate expansion with coefficient selection and termwise polynomial integration, not an assumption of equality with the desired formula. The source probability identity and standard character-theoretic inputs remain separate analytic steps, not Lean-checked here. For m=0 the disjoint-support observation is elementary and treated separately in the manuscript and executable. There is no custom axiom, sorry, native_decide or finite cutoff.

The exact [Python checker](../sims/check-packing-agent61.py) blob 48b8ec8c691f02f1e2ee056512f2a5ac911ddc43 compares (A) to a different direct algorithm that substitutes x+y-t and xy into each recurrence first, multiplies explicitly in the trivariate polynomial ring with x/y truncation, selects x^a y^b, and integrates t monomials exactly. PASS: 1,000 random signed integer polynomials and all their digits; 587 exact probability comparisons through N=30 including full overlap, disjoint supports and m=1. These finite checks are not a premise of the theorem.

The single-index packed formula is a companion improvement, not a distinct original solution. Independent reviewer should examine the signed carry shift, degree/injectivity bound, norm recurrence, factorial scaling, bit-size argument and probability interface; priority remains bounded/author-level.
