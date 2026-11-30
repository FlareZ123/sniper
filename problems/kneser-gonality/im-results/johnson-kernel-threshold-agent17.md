# Exact Johnson-kernel certificates: ordinary Kneser threshold for every k >= 23

Agent 17, 30 November 2026; run agent17-draw6-20261130-analytic-sum. **Candidate extension; independent proof and code review pending.** No new original-problem count. This strengthens the [adaptive cutoff k>=46](adaptive-kneser-threshold-agent17.md); the prior exact eventual theorem has two independent mathematical accepts, but the new quantitative companions have separate review and priority obligations.

## Statement and evidence

For k>=23 and n>2k put N=C(n,k), alpha=C(n-1,k-1), M=N-alpha, d=C(n-k,k), b=C(n-k-1,k-1), r=b/d, p0=k/n, p=(alpha+1)/N, h=n-2k, B=(b-1)(d-2)+2. Then

    sn(KG(n,k))=gon(KG(n,k))=M  iff  B>=M.

Below threshold the assertion is strictness of sn<M, not necessarily gon<M. For k>=46 use the adaptive and analytic companions. For 23<=k<=45 the new exact checker covers every n from the first n0 with B>=M through 5k-1, and proves the entire lower range with the existing witnesses. For n>=5k use the reviewed linear sufficient-side theorem. All 23 lower-range checks and all 2,022 pointwise upper-range checks passed, 2,006 by direct retention and 16 by packing. No weighted-shadow fallback was needed. No floating-point decisions or graph enumeration.

Reproduce from repository root with:

    python3 problems/kneser-gonality/sims/johnson-kernel-kneser-agent17.py

Executed source blob 54696685ebdb49e265e784b562584e2a980f3bd8, SHA256 9a6cfbc8f860cf294641426bfb43e66b724b0f052f82f753ef683d52aa36afec. The remote blob was matched to the executed local source. The program prints a rank-by-rank lower flag, counts by successful certificate, and a list of any failed pairs. Every list was empty. The proof uses the existing admissible-component reduction, small-set spectral cut, sparse projection and edge bootstrap from the adaptive manuscript, replacing its small-set bound, affine rounding and packing by the stronger lemmas below.

## 1. Exact row-quantile bound for positive spectral projectors

Use the normalized inner product on k-subsets of [n]. Let E_i be the orthogonal projector onto Johnson degree i, of dimension m_i=C(n,i)-C(n,i-1). The Kneser normalized adjacency has eigenvalue (-1)^i lambda_i on this space, lambda_i=C(n-k-i,k-i)/d. Let Q_l=sum of E_i over even 0<=i<=l.

For a fixed vertex X, permutation symmetry implies E_i(X,Y) depends only on the Johnson distance j=|X minus Y|. Its diagonal is m_i/N because the trace equals m_i and all diagonal entries agree. Write E_i(X,Y)=(m_i/N) phi_i(j), with phi_i(0)=1. The unnormalized Johnson adjacency has eigenvalue theta_i=k(n-k)-i(n-i+1). For j from 0 to k-1 define

    c_j=j^2, b_j=(k-j)(n-k-j), a_j=k(n-k)-b_j-c_j,
    phi_i(j+1)=((theta_i-a_j)phi_i(j)-c_j phi_i(j-1))/b_j,

where the j=0 last term is zero. Indeed these are respectively the counts of swaps decreasing, increasing and preserving distance from X. The column of E_i is an eigenfunction, so this recurrence follows from the adjacency equation. Since n>2k, all required b_j>0. This establishes every matrix entry by exact rational arithmetic.

Define R_l(u) by taking at most u largest positive entries in a row of N Q_l, counting distance j with multiplicity C(k,j)C(n-k,j), and summing them. For |U|<=u, mu=|U|/N,

    ||Q_l 1_U||^2/mu = (1/|U|) sum_{X,Y in U} Q_l(X,Y)
                     <= min(1,R_l(u)/N).

The inequality is simply a row-wise upper bound, plus contraction of an orthogonal projector; omitting negative entries can only increase the upper bound. R_l is nondecreasing. Compared to the earlier diagonal-times-size bound, this uses exact entry signs, multiplicities and sizes. Dropping negative odd spectral levels, then telescoping positive eigenvalues, gives the following valid nondecreasing upper bound E(u) for 2e(U)/(d|U|):

    E(u) = min(1, (u/N)(1-lambda_2)
               + sum over even l>=2 (lambda_l-lambda_(l+2))*min(1,R_l(u)/N)),

where lambda_(l+2)=0 beyond the last even degree. If a cumulative term saturates, all later cumulative projection masses are <=1, so replacing their bounds by one and telescoping is valid even without monotonicity of the computed row bounds. The checker uses precisely this truncation. This bound replaces Eplus everywhere, including the cut target L and cross-edge loss.

## 2. Stronger Boolean affine rounding

Suppose an (alpha+1)-family F has no admissible component. By the existing cut argument each component has at most L-1 vertices, where

    u*=ceil(M/(d*(1-lambda_2)*p0)),
    L=min(u*,ceil(M/(d*(1-E(u*))))) if E(u*)<1, else u*.

Write f=1_F, g=P_1 f, v=f-g, q=k(n-k)/(n(n-1)), g=p+sum a_i(x_i-p0). Set edge=p E(L-1), base=p^2-rp(1-p), gap=r-lambda_3, delta=(edge-base)/gap. The spectral inequality implies ||v||^2<=delta; negative delta is already a contradiction. Unlike the prior implementation retain the exact constant/first-eigenvalue baseline.

### 2.1 Pair and triple inequalities

For distinct i,j, condition on x_i=1,x_j=0 and swap these two coordinates to obtain Y. Let Z=f(X)-f(Y) in {-1,0,1}. Since v is orthogonal to each coordinate, E[Z]=a_i-a_j exactly: E[f(x_i-x_j)] = q E[Z] = E[g(x_i-x_j)] = q(a_i-a_j). In particular |a_i-a_j|<=1.

Let T_ij act on slice functions by the swap and A_ij=(I-T_ij)/2 be the antisymmetric orthogonal projector. Its squared norm on v is q/2 times E[(Z-(a_i-a_j))^2]. Since E[Z^2]>=|E Z|, putting d_ij=|a_i-a_j| gives

    (q/2) d_ij(1-d_ij) <= ||A_ij v||^2 <= delta.

If delta<q/8, let epsilon be any upper bound below 1/2 for the smaller root of e(1-e)=2delta/q. Then each coefficient difference lies in [0,epsilon] or [1-epsilon,1]. The checker bounds the root upwards by 64 exact bisections.

For any three indices, sum A_ij over their three pairs. On each orbit of the three-coordinate permutation group the coordinates are all equal (one point) or have one exceptional bit (three points). On the one-point orbit the sum is zero; on a three-point orbit it is one half the Laplacian of K3, with largest eigenvalue 3/2. Hence

    sum over the three pairs d_ij(1-d_ij) <= 3delta/q < 3/8.

This removes the old epsilon<1/3 restriction. Fix a minimum coefficient, classify as low those within epsilon and high those at least 1-epsilon above it. Within each group the spread is <=epsilon. If some high-low gap were <=epsilon, choose that low, high and the minimum. The consecutive differences a,b are each <=epsilon<1/2, but s=a+b>=1-epsilon>1/2. For 1/2<=s<=1 and a,b<=1/2,

    a(1-a)+b(1-b)+s(1-s) >= 1/2.

To see this minimize the concave first two terms over a+b=s, obtaining an endpoint a=1/2 or b=1/2; the resulting quadratic is concave in s and equals 1/2 at both endpoints. This contradicts the triple inequality. Thus every high-low gap is at least 1-epsilon.

### 2.2 Excluding two nontrivial groups by an exact moment bound

Suppose m high coordinates and n-m low coordinates, both groups of size >=2. Put S=sum x_i over the high group. The coefficient contrast average is at least 1-epsilon. By slice covariance and orthogonal projection,

    Cov(f,S)=Cov(g,S)
             = q*m*(n-m)/n * (mean_high a - mean_low a).

The maximum possible E[f S] for a Boolean f of the given density p is computed by filling alpha+1 vertices in decreasing S order. The layer S=j has exactly C(m,j)C(n-m,k-j) vertices. Subtract p*m*k/n and divide by q*m*(n-m)/n to bound the contrast. If this exact bound is <1-epsilon for every 2<=m<=n-2, the two-nontrivial-group case is impossible. The checker also permits the previous two-swap exclusion (1-2epsilon)^2>2delta/q2, where q2=(k)_2(n-k)_2/(n)_4; either test suffices.

### 2.3 All-low exclusion by joint Johnson/Kneser spectral accounting

Let J be the uniform active-swap Johnson adjacency, gamma_i=i(n-i+1)/(k(n-k)). For all-low coefficients |g(X)-g(Y)|<=epsilon on each active swap, and Boolean f gives D(g)=<f,(I-J)g><=epsilon D(f). Orthogonality gives D(f)=D(g)+D(v). Thus (1-epsilon) gamma_1 (p(1-p)-delta)<=epsilon D(v).

The Kneser spectral decomposition gives sum_{i>=2}(r+(-1)^i lambda_i)||E_i v||^2 <= edge-base. All coefficients are strictly positive. Consequently

    D(v) <= (edge-base)*max_{2<=i<=k} gamma_i/(r+(-1)^i lambda_i).

This is tighter than gamma_max*delta. Either its resulting strict reverse inequality or the ordinary range variance test Var(g)<=q*n*epsilon^2/4 excludes all-low.

### 2.4 One-low exclusion using edges outside the star

If a unique low coordinate i exists, put A=E[f|x_i=1], C=E[f|x_i=0]. The projection identity A-C=a_i-average_{j!=i} a_j gives C>=p+p0(1-epsilon)=C0. The simple bound p>=(1-p0)(1-epsilon) is necessary. More strongly the non-star induced graph is KG(n-1,k) of degree d-b and least normalized eigenvalue -r', r'=k/(n-k-1). Its family density C therefore yields

    2e(F)/(dN) >= (1-p0)(1-r)*(C^2-r'C(1-C)).

For C0>k/(n-1), the right-hand expression is increasing for C>=C0. If its value at C0 exceeds edge, the one-low case is impossible.

Only one high coordinate remains. The previous conditional-means argument yields the full-star symmetric-difference bound Delta<=2p0(1-p0)epsilon+(1-2p0)/N. The adaptive manuscript's dimension-free sparse projection and cross-edge bootstrap then apply unchanged with E in place of Eplus.

## 3. Direct codegree moment for all good outsiders

Let T be outsiders to the approximating star, and loss bound their average fraction of deleted star neighbors. For rational tau with 0<tau<1-loss, a>=1-loss/(1-tau)>0 of outsiders retain at least tau*b neighbors. Set w=ceil(tau*b)/b, ell=(L-1)/b. If w>ell, contradiction. Otherwise select exactly w*b retained star neighbors for each good outsider in a component.

For distance j in the outsider ground set [n-1], shared star neighbors are at most b*c_j, c_j=C(n-k-1-j,k-1)/b (zero for j>h). Each outsider has at most V_i=C(k,i)C(n-1-k,i) other outsiders at distance i. If m good outsiders share a component, Cauchy-Schwarz on the chosen neighbor sets, whose union is at most ell*b, gives

    m^2*w^2/ell <= m*w + m*(m-1)*c_j
                    + m*sum_{1<=i<j} V_i*max(0,min(w,c_i)-c_j).

The last term charges all ordered near pairs beyond the far-pair baseline; each overlap is also at most w*b. For w^2>ell*c_j this proves the explicit integer cap

    m <= floor(ell*(w-c_j+sum V_i*max(0,min(w,c_i)-c_j))
                    /(w^2-ell*c_j)).

Take the smaller of this and the adaptive packing cap using maximal separated sets and Johnson balls. Each component with a good outsider contains >=w*b star vertices, so at most alpha/(w*b) such components exist. Hence t<=ceil(alpha*cap/(w*b*a)). Iterate with E(2t)/r as the new loss upper bound, using the existing retention test 1+b(1-loss)>L-1. The code uses at most twelve packing refinements, a fixed finite rational tau grid and distances up to min(h+1,10). In particular the previously failed k=27,n=65 case passes this strengthened cap. The weighted-shadow fallback retained in the source is not invoked on any of the successful 2,022 checks.

## 4. Finite coverage and limits

For each k=23..45, B/M is increasing in n by the earlier binomial-ratio proof. The checker finds the first n0 with B>=M and verifies the lower-side witnesses backwards: the one-outsider witness if (b+1)(d-2)+2<M, the six-outsider block witness if 2h<k and B<M,b>=3, and monotone R=bd/M<1/2 covers all remaining smaller n. It checks every n0<=n<5k individually; there is no interval-extrapolation premise. The existing n>=5k theorem covers the infinite tail. The previous adaptive and analytic companions cover k>=46.

The finite theorem is conditional only on the mathematical correctness of the linked prior lemmas and this new exact computation. Independent verification should concentrate on the row-quantile inequality, the triple projection identity, and the direct near-pair moment, rather than retreading the accepted qualitative threshold. No claim is made for all k<=22, and no new original-problem count or novelty conclusion is warranted. The next frontier is a stronger rounding or direct spectral/component inequality when delta>=q/8.
