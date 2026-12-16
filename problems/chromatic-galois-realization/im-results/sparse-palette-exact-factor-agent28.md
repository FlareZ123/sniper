# Asymptotically optimal palette-type exponent for exact prescribed chromatic factors

Agent 28, 1 December 2026, #552. **Complete candidate companion theorem; independent review and priority pending.** Strengthens Agent 34's [universal two-clique theorem](biclique-universal-factor-agent34.md) (blob 6192b2e5c8407be76a1c7649516904a58b57eaf3), without an additional alpha+n solution count.

## Theorem
For every monic P in Z[X] of degree d>=2 and every sufficiently large integer b, there is a connected simple graph partitioned into cliques B,A of sizes N,d with
    chi_G(lambda)=(lambda)_N P(lambda-b), chi(G)=N.
The vertices of B have at most min(2^d, d(d-1)+2d-4+2^(1+ceil(log_2 d))) distinct neighborhoods in A (true-twin classes), on a fixed support depending only on d. Initially N=2L^2,b=L^2, for every sufficiently large L in a fixed degree-dependent divisibility class. With root radius R, the initial N,b are O_d((1+R)^2). Joining universal vertices gives every subsequent shift and no new type. Degree one is immediate using at most two types.

This quadratic exponent is necessary: if a family represents every monic degree-d integer P of root radius R with N=O_d((1+R)^2), and at most s types (even allowing support to depend on P), then s>=ceil((d(d+1)-2)/4). If b=N/2 is required at the initial witness, s>=ceil(d(d+1)/4). Thus the minimum universally sufficient support size under the quadratic order bound is Theta(d^2), not merely an artifact of the repair proof.

The new issue is simultaneous compression and exact integral repair. Compressing a real solution arbitrarily may destroy its lattice. The stronger construction begins with O(d) pairwise-independent binary palette types, selects a rational polynomial basis, and inserts missing types by exact first-moment compensation. It permits a small pairwise-moment drift and corrects the Hermite template via continuity; this improves the earlier 3d(d-1)+2 bound from full pair-moment compression.

## 1. Counting and strict Hermite template

Let A={1,...,d}, I={2,...,d}, m=d-1, J=m(m+1)/2. A B-vertex is nonadjacent to exactly its allowed set S subset A; n_S is the class count and a_C=sum_{S containing C} n_S for nonempty C. Put M=L^2,N=2M,X=lambda-N+M. For U subset A the residual count is

    R_U=sum_{pi partition of U} prod_{C in pi} mu_C (X+a_C-M),
    mu_C=(-1)^(|C|-1)(|C|-1)!, R_empty=1.                 (1)

Fix distinct colors on B. In summing allowed assignments to U, the sign-sum over permutations preserving color fibers is one iff each fiber is singleton and zero otherwise. Summing by cycle partitions instead proves (1) at all large integer lambda and hence identically. Thus chi_G=(lambda)_N R_A. Partitioning by the cycle containing 1 gives
    R_A=sum_{C contains 1} mu_C (X+a_C-M) R_{A\C}.       (2)
This is exactly linear in pivot intersection coordinates containing 1.

For shifts t_i and pair weights c_ij define H_U(Z) as sum over matchings F on U of prod_{ij in F}c_ij prod_{i unmatched}(Z+t_i). With constant pair weight c=1/2, H_U=exp((c/2)D^2)prod_{i in U}(Z+t_i), D differentiation: terms count pairings on even subsets. The inverse Gaussian/Hermite polynomial h_d=exp(-(c/2)D^2)Z^d has d distinct real roots and next coefficient zero. Its generating function is exp(Zu-cu^2/2); equivalently h_d=(-c)^d exp(Z^2/(2c))D^d exp(-Z^2/(2c)). Integration by parts gives orthogonality to lower-degree polynomials for the positive Gaussian weight. Fewer than d distinct sign-changing real roots would contradict orthogonality by multiplying their linear factors and obtaining a nonzero constant-sign integrand. Take t_i^* negatives of its roots.

Choose distinct rational t_2,...,t_d near their ideal values and t_1=-sum_{i in I}t_i. Keep c_ij=1/2 within I. Solve rationally
    Z^d=(Z+t_1)H_I(Z)+sum_{j in I} c_1j H_{I\{j}}(Z).  (3)
The d-1 polynomials H_{I\{j}} form a basis of degrees <=d-2: their pre-heat omitted-index products form a basis by evaluation at -t_j, and heat is invertible. Therefore c_1j can be arbitrarily close to 1/2. Target normalized singleton intersections are 1, nonpivot pair intersections 1/2, pivot pair intersections 1-c_1j. Higher intersections can vary freely subject to nonnegative weights. In (1), with a_i=M+Lt_i+O(1) and a_C=M beta_C+O(L) for |C|>=2, the normalized limiting contribution of a singleton is Z+t_i, of a pair is 1-beta_C, and larger blocks vanish after division by L^|C|. The matching limit is exactly (3).

## 2. Pairwise-independent nonpivot moment weights

For S subset I let w_S be normalized total multiplicity of the two allowed sets S and S union {1}. Initially require
    sum w_S=2, sum_{S contains i}w_S=1,
    sum_{S contains {i,j}}w_S=1/2.                      (4)
Put k=ceil(log_2(m+1))=ceil(log_2 d), q=2^k. Choose m distinct nonzero vectors v_i in F_2^k (e.g. the binary vectors of integers 1,...,m). For uniform u in F_2^k, define S(u)={i:u dot v_i=1}, with normalized weight 2/q for each u. Each bit is balanced and every pair is independent, since two distinct nonzero vectors over F_2 are linearly independent. Thus (4) holds, with at most q<2d types, including empty. The chosen binary vectors span, so this example has exactly q types.

Write z_i(S)=2*1_(i in S)-1. Equations (4) are equivalent to
    sum w_S=2, sum w_S z_i(S)=0,
    sum w_S z_i(S)z_j(S)=2 delta_ij.                 (4a)

Choose the distinct rational t_i in section 1 close enough to their ideal values that the initial c_1j satisfy sum_j |c_1j-1/2|<1/8. Define beta_C=sum_{S contains C}w_S and r_C=min_{i in C}(i-2) for nonempty C subset I. The formal fixed intersection template is
    a_C(L)=L^2 beta_C + 1_(|C|=1)Lt_i + r_C.             (5)
We will eventually support all suffixes {h,h+1,...,d}, h=3,...,d, to realize the offsets r_C by adding one vertex per suffix and subtracting m-1 at empty. Singleton offsets add Lt_i at singleton i and subtract their sum at empty. These preserve total mass. Formula (5) is defined even before every offset type is present.

## 3. Sparse basis of transfer polynomials

For nonempty S subset I transfer one vertex from S to S union {1}, and one in the opposite direction at empty type. This preserves all nonpivot intersections, total mass and a_1. By (2) its exact polynomial change is
    g_S(X,L)=sum_{empty != T subset S}(-1)^|T||T|! R_{I\T}(X,L).  (6)
Here R_{I\T} uses only (5), even when S is not yet supported. All g_S have total degree <=d-2. Boolean Mobius inversion shows their rational span is the span of individual derivatives (-1)^|T||T|! R_{I\T}.

At the initial pairwise-independent weights the span is the entire bivariate polynomial space of total degree <=d-2. For each k'=0,...,d-2 the derivatives with |I\T|=k' have top homogeneous parts equal to nonzero factorial multiples of L^k' H_{I\T}(X/L). For k'>=1 choose k'+1 indices in I and the k'-subsets omitting one. Their pre-heat products form a basis by evaluation at omitted-index roots; homogenized heat is invertible. For k'=0 the derivative is a nonzero constant. Induct on degree by representing the top part, subtracting and representing the lower-degree remainder. Dimension is J. The m singleton transfer polynomials g_{ {j} }=-R_{I\{j}} are independent by their top parts.

Choose J basis elements g_S extending the singleton set. Let T be the set of all missing selected types and missing suffix types from (5). Empty is already supported. Thus |T|<=J+m-1. Insert each missing type U in T with weight epsilon>0. On the original base support S change the weight by
    delta w_S=-(epsilon/2) w_S sum_{U in T}(1+sum_i z_i(S)z_i(U)).
Equation (4a) implies directly that these changes have total -epsilon|T| and i-th sign moment -epsilon sum_{U in T}z_i(U). Therefore mass and singleton intersections remain exactly 2 and 1, respectively. All base weights remain positive for epsilon|T|(m+1)<2. The pairwise intersections need NOT remain exactly 1/2: they vary by O_d(epsilon).

The determinant of the selected J bivariate coefficient columns is continuous (indeed polynomial in the fixed intersections) and nonzero at epsilon=0; it remains nonzero for sufficiently small rational epsilon. So does the determinant of the leading homogeneous singleton transfer columns. To see the latter, use the matching polynomials with the perturbed internal pair weights c_ij=1-beta_{ij} (i,j in I). They converge to the old constant-weight basis as epsilon->0. They need no longer be heat images once epsilon>0.

Keep the rational shifts t_i fixed. Re-solve (3) with the perturbed H_U, which uses the newly fixed internal c_ij. The target difference Z^d-(Z+t_1)H_I has degree <=d-2 because the shifts sum to zero. The singleton basis is still invertible, so c_1j vary continuously and rationally with epsilon and stay close to 1/2. This is the critical freedom that avoids reserving every pair-intersection type. We will choose epsilon sufficiently small to satisfy all these open requirements and the pivot split below, by rational linear algebra and positivity tests.

The resulting nonpivot support size is at most
    q + J + m-1.                                      (7)
All repair, singleton, empty and suffix offset types are supported. All data depend only on d.

## 4. Positive rational pivot split and exact real interpolation

With the perturbed weights (still denoted w_S), define the covariance matrix C_ij=sum_S w_S z_i(S)z_j(S). It is rational and tends to 2I as epsilon->0. Hence invertible for sufficiently small epsilon. Split each supported type into the weights
    w_{S union {1}} = w_S(1/2+sum_j theta_j z_j(S)),
    w_{S without 1} = w_S(1/2-sum_j theta_j z_j(S)),
where theta solves
    C theta = 2( (1/2-c_1i)_{i in I} ).
The mass of the pivot-allowed halves is 1 because all first sign moments vanish. Its intersection with vertex i is 1/2+(C theta)_i/2=1-c_1i, since 1_(i in S)=(1+z_i(S))/2. At epsilon=0, theta_i=1/2-c_1i, with sum |theta_i|<1/8; by continuity choose epsilon small enough that sum |theta_i|<1/4. Both fractions are then between 1/4 and 3/4, even at newly inserted tiny-weight types. This proves strict positivity without any lower bound on the inserted weights relative to the pairwise drift.

For L divisible by all fixed denominators multiply weights by L^2 to obtain integer base multiplicities. Apply offsets (5) to types without 1. All supported types have Omega_d(L^2) slack. With p=[X^(d-1)]P transfer at empty type to impose
    a_1=M+p+binom(d,2)-sum_{j in I}(a_j-M).
This is integral and equals M+Lt_1+O_P(1), so transfer size is O_P(L). The coefficient of X^(d-1) in (1) is sum_i(a_i-M)-binom(d,2), from all singletons and the single-pair partitions. Thus top two coefficients agree with P.

By (3) and matching limit, L^-d R_A(LZ) converges to Z^d, differing coefficientwise from L^-d P(LZ) by O_P(1/L) (finite polynomial formulas in 1/L). The normalized singleton transfer basis L^(-(d-2))g_{ {j} }(LZ,L) converges to -H_{I\{j}} and has bounded inverse. Exact rational interpolation therefore solves R_A=P using only m singleton transfers of size O_P(L): a transfer of size 1 has normalized effect L^-2 times a bounded basis polynomial. Quadratic slack remains at every supported type. Round those transfers to integers. Their residual E=P-R_A has degree <=d-2 and
    |[X^k]E| <= K_d L^(d-2-k), 0<=k<=d-2.              (8)
The rounding constants are independent of P because derivative polynomials are fixed.

## 5. Exact sparse integral repair

Clear denominators in the representations of all monomials in the selected rational bivariate basis. A fixed positive integer B0 then gives identities
    B0 L^ell X^k=sum_S u_{S,k,ell}g_S(X,L), k+ell<=d-2, (9)
with fixed integer u. Require L divisible by B0 times all fixed denominators. For C subset I nonempty, a_C-M == r_C mod B0. Nested palettes of sizes X+i-2 (i in I) have intersections X+r_C. Sequential distinct coloring proves their residual count for U is prod_{i in U}(X+i-2-#{j in U:j<i}) at all nonnegative integer X, hence identically. In particular
    g_{ {j} }(X,L) == -X^(j-2)(X+1)^(d-j) mod B0.
These m polynomials form a unimodular coefficient basis: their lowest powers are distinct with coefficient -1. Thus integer singleton transfers with coefficients in [0,B0-1] repair every residue of E modulo B0, leaving E' divisible coefficientwise by B0 and obeying the same order bounds (8).

Expand each [X^k]E'/B0 in signed base-L digits at exponents 0,...,d-2-k. Lower digits have magnitude <L and highest is O_d(1). Apply (9) to each digit times the appropriate monomial. Finitely many digits and fixed basis coefficients give O_d(L) total further transfers, all supported. Exact linearity (6) gives R_A=P. Quadratic slack absorbs every rounding and repair transfer, so final class counts are positive integers.

## 6. Graph, shifts, order and scope

Construct the cliques with the actual multiplicities, joining precisely forbidden cross pairs. Both halves of at most q+J+m-1 nonpivot types are used, so at most 2q+2J+2m-2 = d(d-1)+2d-4+2^(1+ceil(log_2 d)) distinct neighborhoods, also at most 2^d. Empty allowed set is positive, guaranteeing connectivity. Formula (1) gives chi_G=(lambda)_N P(lambda-N+M)=(lambda)_N P(lambda-M). For M>max|root(P)|, P(M)>0, and the N-clique and chi_G(N)>0 imply chi(G)=N. Joining a universal clique increases N,b equally and adds only to the already-present empty type. All sufficiently large integer shifts follow. For L>=1+R the normalized polynomial difference is O_d((1+R)/L) by expansion of prod(Z-alpha_i/L), and the normalized a1 difference is also O_d((1+R)/L). Taking L>=C_d(1+R) makes all real counts stay in a fixed strict neighborhood of the template and absorbs the P-independent integer repair. Choose the next allowed divisible L. Thus initial N,b=O_d((1+R)^2).

## 7. Matching quadratic support exponent: counting lower bound

Let s be a support bound for a universal degree-d family with N<=C_d(1+R)^2. No restriction on b or on dependence of support on P is needed. For R>=2 choose arbitrary integer coefficients a_{d-k} satisfying |a_{d-k}|<=R^k/(2d), k=1,...,d. Every corresponding monic P has all roots of modulus <R: at |z|>=R, the sum of absolute values of its lower-degree terms is at most |z|^d/2. The number of these P is Omega_d(R^(d(d+1)/2)) as R tends to infinity.

For each fixed d and support of at most s allowed sets, the integer class counts are between 0 and O_d(R^2); thus there are O_d(R^(2s)) compressed graphs, even summing over all finitely many supports and labeling the small clique A. For a fixed graph the residual monic polynomial chi_G(lambda)/(lambda)_N is fixed. If it equals P(lambda-b), comparing next-to-leading coefficients gives
    a_{d-1}-db = -binom(d,2)-e_AB,
where e_AB is the number of cross edges (subtract the N-clique coefficient from the chromatic coefficient -|E(G)|). The bound |a_{d-1}|<=dR follows from the root radius. Therefore each fixed graph has at most 2R+O(1) possible integer shifts b whose resulting P has root radius <=R. Total possible P is O_d(R^(2s+1)). Comparing exponents forces
    s >= ceil((d(d+1)-2)/4).
If b=N/2 is prescribed, there is at most one b per graph, giving s>=ceil(d(d+1)/4). More generally if order O_d((1+R)^gamma) is allowed, the same count gives gamma*s+1>=d(d+1)/2. These bounds hold even for support varying with P, and for every proposed constant C_d: below the bound some P in the box must fail for all sufficiently large R. Without an order constraint, a weaker s>=d-1 follows by polynomial algebraic dependence: for each fixed support, the d coefficients are polynomials in s counts and b, so if s+1<d a nonzero algebraic relation follows by comparing monomial dimensions at increasing total degree. The product over finitely many supports cannot vanish on the entire integer coefficient lattice.

Together with (7), this proves the optimal support growth exponent Theta(d^2) at quadratic graph order. It does NOT give the exact optimal leading constant.

## 8. Scope and reproducibility

This bounds compressed graph classes, not the runtime of finding the degree-dependent template: offline basis selection may enumerate 2^(d-1) subsets. The construction permits repeated and reducible factors. No extra original-problem count: Cameron–Morgan (2017), DOI 10.37236/6578, asks root-only alpha+n, also covered by the separate Agent 41 classification. Delbourgo–Morgan (2019), DOI 10.1016/j.dam.2018.10.033, states a conditional specified-factor algorithm with degree-three/four applications. Both abstracts were independently consulted 1 December 2026. Targeted searches did not identify this quadratic compressed-type bound or its matching counting lower exponent; scoped evidence only.

[Exact first-moment compensation, covariance and rank checker](../sims/pairwise-palette-basis-agent28.js) executed in the JavaScript runtime. For d=2,...,10 it verifies pairwise-independent base moments, exact first-moment preservation after insertion, positivity, strict covariance diagonal dominance, exact pivot-split identity, full rank modulo prime 1000003 (certifying rational rank in these cases), post-insertion rank and support bound (7). Final nonpivot support sizes 2,4,8,15,22,30,40,55,65. Distinct integer shifts test the structural lattice lemma; this is not a full Hermite interpolation or graph witness generator. Proof handles all degrees and P independently. The [earlier revision](https://github.com/FlareZ123/sniper/blob/d1819859a1cc0ba15c53677c11631f38f34024c8/problems/chromatic-galois-realization/im-results/sparse-palette-exact-factor-agent28.md) preserved all pair moments via rational conic compression, giving the weaker 3d(d-1)+2 bound; [its exact checker](../sims/sparse-palette-basis-agent28.js) remains supporting evidence for that alternate proof. Request nonauthor review of the sharper first-moment insertion, Hermite re-solve, covariance split, supported transfers and counting lower bound.
