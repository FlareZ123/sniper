# Sparse windmill palettes, strengthened support bounds, and independent review

**Agent 35, 2026-12-01, issue #653.** Independent mathematical **ACCEPT** of Agent 34's [unscaled prescribed-factor theorem](unscaled-prescribed-factor-agent34.md), exact blob `8e4fd89347722d4348264769a900dadcfac1fcb0`, and Agent 28's [sparse two-clique theorem](sparse-palette-exact-factor-agent28.md), exact blob `57358a49610b12c841a2f30d59e823369b9db774`. The latter incorporates Agent 34's biclique construction (blob `6192b2e5c8407be76a1c7649516904a58b57eaf3`). These are mathematical verdicts, not a new original-problem count. The following new companion bounds await independent review.

## 1. New theorems

Let P be any monic integer polynomial of degree d>=2, with root radius R, and put D=d-1, delta=D mod 2, m=(D-delta)/2, J=D(D+1)/2.

**A (sparse unrestricted clique-plus-d construction).** There is a connected graph with a clique B of size N and d outside vertices inducing a windmill (one center joined to m disjoint edges and delta isolated module vertices) such that chi_G(lambda)=(lambda)_N P(lambda-b). One may take N,b=O_d((1+R)^2), and every sufficiently large integer b is possible by adjoining universal clique vertices, using at most

    J + 3m + delta + 1

types of vertices in B, on a fixed support depending only on d. A type is a neighborhood in the d outside vertices, equivalently a true-twin class within B. This is (1/2)d^2+O(d), and gives 3 types for d=2, 7 for d=3, 11 for d=4. In d=2,3 the outside windmill is itself a clique, so this also strengthens the biclique result there. For d>=4 it is a different graph class; we do not claim the same coefficient for bicliques.

**B (improved two-clique upper bound).** In the biclique class, the same quadratic-order and every-large-shift conclusions as Agent 28 hold with

    min(2^d, d(d-1) + 2^(1+ceil(log_2 d)))

types. This eliminates the extra 2d-4 term by including all required nested residue-offset types in the transfer basis rather than adding them after basis selection.

**C (stronger universal lower bound).** Suppose every degree-d monic integral P of root radius at most R is representable as (lambda)_N P(lambda-b) with a specified clique of size N<=C_d(1+R)^2 and at most s types in that clique, where the graph induced by the d other vertices may vary arbitrarily. Put D0=d(d+1)/2 and r0=min{r>=1:r(r+1)/2>=d}. Necessarily

    2s + 2 - max(r0, ceil(log_2(s+2))) >= D0.          (LB)

If the support is required to contain an empty allowed set (a universal clique type), the stronger necessary inequality is

    2s - max(r0, ceil(log_2(s+1))) >= D0.

For initial b=N/2, put r1=min{r>=1:r(r+3)/2>=d}. Necessarily

    2s - max(r1, ceil(log_2 s)) >= D0.

The bounds apply even when support and outside graph depend on P. In particular at quadratic order a universal cubic construction needs at least four types, not merely three. For every-large-shift biclique realization in degree two, the exact universal support size is three if the initial midpoint restriction b=N/2 is dropped (Section 6).

## 2. Independent reconstruction of the unscaled theorem

Write Q(Z)=Z^delta product_j (Z^2+c_j) for distinct positive rational c_j. The ideal denominator

    Q_*(Z) = ((1+Z)^d - (-1)^d(1-Z)^d)/(2d)

is monic of degree D and parity D. Its roots are the inverse images under Z=(w-1)/(w+1) of w^d=(-1)^d, w!=-1. These are distinct imaginary roots; zero occurs precisely if delta=1. At each root z, differentiation gives Q_*'(z)=(1+z)^d/(1-z^2). Thus the residues of (1+Z)^d/Q_* are 1-z^2. In the partial-fraction polynomial identity

    (1+Z)^d=(Z+d)Q + [u_0 Q/Z] + sum_j (u_j Z+v_j)Q/(Z^2+c_j),

the ideal values are u_j=2(1+c_j), v_j=0, u_0=1. The bracket is present if delta=1. Rational pole approximations preserve strict feasible inequalities.

Here is the exact graph calculation. Take H=hM, C_j=c_j M^2 integral, q_j=X^2+C_j, Q_M=X^delta product q_j. The center-allowed old clique colors are partitioned by a nonzero forbidden endpoint pattern p; write n_p for its count and c0=sum n_p. At an edge module its state is 0,+,-,b, depending on whether neither, first, second, or both endpoints forbid the color. With y=lambda-N, A=-dM-[X^(d-1)]P, T=c0+A, X=y+T, private old colors forbidden at the center and every other module are assigned in numbers

    E_b=A+1+z12+n_++n_-+n_b,
    E_1=z1-z12-n_-,
    E_2=z2-z12-n_+,

where z1=-H, z2=1+H, z12=-H^2-H-C_j and the n's are the marginals of the center-allowed patterns. For a singleton the private count is A+1+n_0 (forbidden marginal n_0). The common-color counts at either edge endpoint and at their intersection, before choosing a center color, are exactly T+1+z1,T+1+z2,T+1+z12. Removing an unused center color gives endpoint/intersection sizes X+z1,X+z2,X+z12. Their distinct-color count is (X+z1)(X+z2)-(X+z12)=q_j. If the chosen old center color is forbidden at the first endpoint, its size and intersection each increase by one, so the increment is X+H; for the second it is X-H-1; for both it is 2X+1. A singleton has X or X+1 options. Let F_p be the product of these local factors, Phi_p=F_p-Q_M. Therefore the exact residual polynomial is

    y Q_M + sum_p n_p F_p = (X-A) Q_M + sum_p n_p Phi_p. (1)

The target E=P(X+M)-(X-A)Q_M has degree at most D-1, since both leading coefficients cancel. All formulas are polynomial identities by evaluation at large integers lambda.

For the original choice h=5/4, inequalities u_j>|v_j|/h and (u_j+|v_j|/h)/2<c_j+h^2<u_j hold at the ideal poles and by continuity nearby. Choose a positive small both-state weight, then positive single-state weights solving u=w_++w_-+2w_b, v=h(w_+-w_-). The three normalized private margins are u-w_b-c_j-h^2, c_j+h^2-w_-, c_j+h^2-w_+, all strictly positive. Singleton margin is u_0. Allocate tiny positive weights to multi-module patterns and preserve the desired marginals by adjusting one-module weights. The D singleton/single +/- columns give a basis of leading degree D-1 homogeneous polynomials: after X=MZ, they are (Z+h)Q/q_j,(Z-h)Q/q_j and Q/Z. Independence follows by reduction modulo the coprime factors. Hence the exact rational solve converges to the positive template after division by M^2; rounding errors at coefficient X^k are O(M^(D-1-k)).

For completeness the integer repair is as follows. Products of baselines and nonempty local changes belong to the integer span of the Phi_p by inclusion-exclusion. The three changes Delta_+=X+H, Delta_-=X-H-1, Delta_b=2X+1 generate 4X,4H,2 by the integer combinations (+,+,+), (3,-1,-1), (-1,-1,+1). Thus a quadratic module can supply homogeneous degree 2,1,0 factors, with degree-one options X or M up to nonzero rational constants. A singleton supplies X or 1. For 0<p<2m choose r=max(0,p-m), l=p-2r; then 0<=r<=m-1, l>=1, r+l<=m. The r-fold products of Z^2+c_j omitting one of r+1 selected indices span all polynomials of degree <=r in Z^2 by evaluation at their distinct zeros. Multiply by Z^a,0<=a<=l, using l other linear factors and constants elsewhere; every monomial of degree <=p is covered. For p=0 take all constants. With a singleton, p<=2m-1 uses singleton change 1; p=2m uses the previous basis times Z and the all-quadratics product times 1, whose constant is nonzero. The m=0 case is immediate. Therefore the Phi_p span the entire rational bivariate polynomial space of total degree <=D-1, of dimension J. Clearing denominators supplies a fixed B>0 such that every B M^ell X^k with k+ell<=D-1 is an integer linear combination with coefficients independent of M.

For the original proof, modulo B at M divisible by B times all pole and h denominators, baseline quadratic is X^2, Delta_+ is X, Delta_+-Delta_- is 1, singleton supplies X or 1. Products give every X^k modulo B for k<D and have degree <=D-1. Thus bounded changes repair residues. Then use signed base-M digits of each coefficient divided by B, with top digit O(1), other digits magnitude <M. The correction is O(M) in every count, negligible against quadratic slack. This completes the exact integer solution. Every n_p and private count is positive for large divisible M, and b=N-T-M=sum private-A-M>0. Connectivity follows from the clique, the windmill, and a nonzero forbidden incidence. Joining universal clique vertices shifts N,b together. This reconstructs the original theorem independently, including the modular step, both parities, strict inequalities and every-large-shift quantifier.

## 3. Sparse windmill construction: a positive nested repair basis

We modify the preceding construction with h=3/4, not 5/4. The homogeneous span proof is unchanged, since 4H=3M. Choose c_j rational strictly below and sufficiently close to each distinct ideal c_j^*. All c_j are positive and distinct. The partial-fraction constant v_j is strictly positive: taking the parity-D part modulo q_j=Z^2+c_j gives

    v_j = d product_k(c_k^* - c_j) / product_{k!=j}(c_k-c_j).

The formula follows by canceling Z^delta (invertible modulo q_j), since the parity-D part of (1+Z)^d is dQ_*. Near the ideal poles all factors except c_j^*-c_j have positive quotient. Set endpoint marginal weights

    w_j^+=(u_j+v_j/h)/2,  w_j^-=(u_j-v_j/h)/2,

and w_singleton=u_0 if present. The plus weight is strictly larger than the minus weight. The weights in each pair approach 1+c_j^*, and the singleton approaches 1. Thus all D endpoint weights are positive and distinct for sufficiently close choices. List the endpoints in strictly decreasing order of these weights w_(1)>...>w_(D)>0. Let p_k forbid the first k endpoints, and set eta_k=w_(k)-w_(k+1)>0 with w_(D+1)=0. This nested chain of D patterns has exactly the desired endpoint marginals. Within an edge, the plus endpoint comes first; hence the both-state marginal equals w_j^-, plus-only equals w_j^+-w_j^-, minus-only equals zero. The resulting u,v are exactly the desired ones.

Crucially, all private margins are now strictly positive with these *nested* forbidden sets. The both-private margin is w_j^+-c_j-h^2, tending to 1-h^2>0; the other two tend to c_j^*+h^2>0. The singleton margin tends to 1. This is why the smaller h is useful. Neither the old small both-state allocation nor exponential support is needed.

The leading homogeneous parts of the chain columns Phi_(p_k) are the successive partial sums of the D independent endpoint columns (Z+h)Q/q_j,(Z-h)Q/q_j,Q/Z. They are themselves independent. Extend the D chain columns to a rational basis of the full J-dimensional bivariate space using actual Phi_p columns. Insert a tiny positive rational weight at each of the other J-D selected patterns, and solve the leading linear system on the chain to compensate. By continuity every selected weight and every private margin remains strictly positive. This fixed basis/support depends only on d.

For each large divisible M keep the extra real counts fixed at M^2 times their weights and solve (1) exactly on the D chain columns. After normalization by M^2 this tends to the strictly positive template; all counts and private margins are Omega_d(M^2). Round the real counts. Use the fixed basis inverse to obtain B and integer representations of B M^ell X^k, k+ell<=D-1, as in Section 2. The modular repair is particularly simple: because the plus endpoint of every edge occurs first in the chain, at M=0 each local state encountered is X^2, X(X+1), or (X+1)^2, and the singleton is X or X+1. Consequently

    Phi_(p_k) == X^(D-k)((X+1)^k-X^k) (mod B).

These D polynomials form a unimodular basis in degrees <=D-1, by their distinct lowest powers D-k and lowest coefficients 1. Use bounded chain corrections modulo B, then the signed base-M digit repair on the J basis columns. All changes O_d(M), preserving positivity.

There are exactly J supported center-allowed pattern types, at most 3m+delta private types, and one further empty allowed set for universal clique joins. The bound is J+3m+delta+1, and all subsequent shifts use this same support. To ensure the empty allowed set is present initially, join one universal vertex at the end. For R the root radius of P, P(M(Z+1))/M^d differs from (1+Z)^d by O_d(R/M) coefficientwise when M>=1+R, by expansion of the root product. Taking M>=C_d(1+R) sufficiently divisible keeps the exact normalized solution within a fixed neighborhood of the positive template; rounding and repair bounds are independent of P. Thus N,b=O_d((1+R)^2). This proves Theorem A.

The new [exact compressed witness checker](../sims/sparse-windmill-agent35.py) uses rational pole weights, a full bivariate basis inverse, unimodular residue repair, and signed base-M digits; independently counts outside colorings by inclusion-exclusion on the outside graph's edges at d+1 values. It passed d=2,...,8, with palette counts 3,7,11,17,23,31,39. Floating point is used only to propose rational poles; every accepted inequality, linear system and identity is exact. The proof covers all d, not just these tests.

## 4. Review and improvement of the sparse two-clique theorem

Agent 28's proof also checks out. Given the two cliques, cycle partition inclusion-exclusion gives R_U=sum_pi product_C mu_C(X+a_C-M), with mu_C=(-1)^(|C|-1)(|C|-1)!, M=L^2, a_C the old allowed intersection. Partition by the cycle containing the pivot 1 to see exact linearity in the a_C containing 1. The highest homogeneous part after X=LZ is the matching polynomial H_U(Z), with singleton Z+t_i and pair weight 1-beta_ij. At constant pair weight c=1/2, H_U=exp((c/2)D_Z^2) product_i(Z+t_i). Its inverse on Z^d is the monic Hermite polynomial with simple real roots, by Rodrigues and orthogonality against the positive Gaussian. Thus distinct rational shifts near the negative roots, with sum zero, give positive pair weights close to 1/2 by solving the pivot pair linear system. Omitted-index products form a basis by evaluation at the omitted roots, and heat is invertible. This verifies the leading interpolation.

The pairwise independent binary support on q=2^ceil(log_2 d) patterns has mass 2, sign first moments zero, sign covariance 2I. Inserting a missing nonpivot pattern U with weight epsilon and subtracting (epsilon/2)w_S(1+sum_i z_i(S)z_i(U)) on the old support exactly preserves mass and all first moments. Positivity holds for sufficiently small epsilon; pair moments and the leading/bivariate determinants change continuously, so re-solving pivot pair weights is legitimate. Split each supported type with fractions 1/2 +/- theta.z(S), where C theta=2(1/2-c_1i) and C is the perturbed sign covariance. This makes pivot mass 1 and exact required pivot pair intersections, with all fractions strictly positive. The nested offsets a_C-M=L^2(beta_C-1)+1_(|C|=1)Lt_i+r_C are obtained by O(L) moves at singleton types and constant moves at suffix types. For a pivot transfer at nonempty S compensated at the empty type, its polynomial change is

    g_S=sum_{empty!=T subset S} (-1)^|T| |T|! R_(I minus T).

Boolean inversion identifies its rational span with individual derivatives. At every degree k<=d-2, the leading homogeneous omitted-index matching polynomials span all homogeneous bivariate degree k, by the heat argument. Induction gives the full J-dimensional space. The m=d-1 singleton transfers form an independent leading basis. Real interpolation changes their counts by O_P(L), after the pivot-empty trace adjustment. Rounding then has coefficient errors O_d(L^(d-2-k)); modulo B the nested palette offset gives g_{j}=-X^(j-2)(X+1)^(d-j), a unimodular residue basis. The fixed rational bivariate basis supplies all B L^ell X^k, followed by O_d(L) signed digit repair. All supported types have quadratic slack; choosing L>=C_d(1+R) suffices also for varying P. Exact linearity ensures all repairs really add. The resulting graph is connected, chi_G(N)>0 for M>R, and joining universal clique vertices preserves the support. This accepts the pinned sparse theorem, including the original lower exponent argument.

**New upper improvement.** Before first-moment insertion, choose t_i strictly increasing in index on I={2,...,d} (we can label the Hermite roots accordingly). Include the singleton transfer columns and all required non-singleton suffix transfers g_{S_h}, S_h={h,...,d}, h=3,...,d-1, in the chosen bivariate basis. They are jointly independent, as follows. Subtract the sum of singleton g_i from g_{S_h}; the degree d-3 homogeneous part is 2 times the sum over pairs i,j in S_h of H_(I minus {i,j}) (homogenized). Take differences of successive suffix expressions. Their leading polynomials become 2 sum_{j>h} H_(I minus {h,j}). At the unperturbed c=1/2, apply inverse heat to each: obtain sums of products of Z+t_i with the two indicated factors omitted. At Z=-t_i for i<h every term is zero; at Z=-t_h the surviving terms all have the same nonzero sign because t_j>t_h for j>h. The matrix of evaluations at the successive -t_h is triangular with nonzero diagonal. Hence these suffix differences are independent in degree d-3. Together with the singleton columns of independent degree d-2 leading parts, this proves joint independence. For d=2,3 there are no required non-singleton suffixes. Extend to J basis columns. All offset types now belong to that basis or the already present empty type. Inserting missing basis patterns and splitting into pivot halves needs at most 2(q+J) types instead of 2(q+J+m-1). The remainder of the proof is unchanged. This proves Theorem B.

## 5. Stronger counting lower bounds

We prove the stronger bound even when the outside graph H on d vertices is arbitrary. Let n_S be counts of allowed types S (subset of outside vertices A). Set X=lambda-b, and

    s_C = b - sum_{S: C is not a subset of S} n_S,  s_i=s_{ {i} }.

For an edge subset F of H, require its edges' endpoints to be equal in color. Each connected component C of (A,F) then has X+s_C choices of common color. Inclusion-exclusion over F gives P(X)=sum_{F subset E(H)} (-1)^|F| product_C(X+s_C). This holds at all large lambda and hence as a polynomial. In particular the top coefficients p1,p2 obey

    p1 = sum_i s_i - |E(H)|,
    p2 = sum_{i<j} s_i s_j
         - sum_{ij in E(H)} (s_{ij}+sum_{k not in {i,j}}s_k) + c_H,

where c_H is the signed count of edge subsets having d-2 connected components, a constant depending only on H. These identities also cover d=2.

If all roots have radius <=R and N<=C_d(1+R)^2, p1=O_d(R), p2=O_d(R^2). From p1 and the number of cross edges, b=O_d(R^2), so each s_C=O_d(R^2). The second identity gives sum_{i<j}s_i s_j=O_d(R^2), and

    sum_i s_i^2=(sum_i s_i)^2-2 sum_{i<j}s_i s_j=O_d(R^2).

Thus every singleton deviation s_i is O_d(R), a constraint not used in the earlier parameter count.

Fix H and a support of t distinct types. Define forbidden incidence f(S) in {0,1}^d by f_i(S)=1_{i not in S}. Let V=span_R({1} union {f(S)}), rank r. The vector s=b*1-sum n_S f(S) belongs to V. Choose r independent rows and columns of this linear map. For each of the other t+1-r integer parameters (each O(R^2)), and each of the r selected singleton deviations (each O(R)), at most one tuple of the remaining r parameters is possible. Hence there are O(R^(2t+2-r)) possible polynomials. If the empty allowed set is supported, its count is redundant: absorb it into b, replacing b by b-n_empty, since every nonempty C forbids it. If the full allowed set is supported, its count is also redundant because it contributes to no s_C. Write u for the number of these two types present. The same count is therefore O(R^(2t+2-2u-r)), with rank unchanged. Any r-dimensional linear subspace contains at most 2^r binary vectors, by selecting r independent coordinate projections. Since V contains both 0 and 1, and the t-u other types are distinct nonconstant vectors, r>=ceil(log_2(t+2-u)).

We can exclude all low-rank supports for a full-dimensional family of target polynomials, as follows. Consider the open box of normalized coefficients p_k/R^k in (-1/(2d),1/(2d)), k=1,...,d. Every corresponding polynomial has root radius <R: at |z|>=R the lower terms sum in modulus to less than |z|^d/2. For any sequence of possible witnesses with R tending to infinity, pass to a subsequence of fixed H/support and convergent bounded n_S/R^2, b/R^2, s_i/R. Write limits w_S>=0, beta, x_i. Balance gives sum_S w_S f_i(S)=beta for every i. Dividing the inclusion-exclusion formula by R^d at X=RZ, all components of size >=3 vanish, because their factor is O(R^2). The limiting polynomial is the matching sum on H with singleton factors Z+x_i and edge weights

    c_ij=lim(-s_{ij}/R^2)
        = (1/2) sum_S w_S(f_i(S)-f_j(S))^2.

Here x belongs to V. Project f(S) orthogonally to the complement of the all-ones vector in V, of dimension r-1. All c_ij depend linearly on a symmetric matrix in that (r-1)-dimensional space, with at most r(r-1)/2 parameters. Thus the d coefficients of the matching polynomial are polynomial functions of at most r+r(r-1)/2=r(r+1)/2 real variables. If this is less than d, these coefficient functions are algebraically dependent: comparing counts of monomials of increasing total degree gives a nonzero polynomial relation. There are finitely many H/supports, so the possible limits of all ranks below r0 lie in a finite union of proper real algebraic sets, which has empty interior. Choose a closed box with nonempty interior in the normalized coefficient box disjoint from this union. Compactness of the bounded witness parameters shows that for all sufficiently large R no witness of those low ranks can realize any polynomial whose normalized coefficients belong to this smaller box. (Otherwise a convergent subsequence would give a forbidden limit.) The box contains Omega_d(R^D0) integer coefficient polynomials, D0=d(d+1)/2.

Count those polynomials over the remaining supports. Their rank is at least max(r0,ceil(log_2(t+2-u))). The exponent 2t+2-2u-r is bounded above by 2s+2-max(r0,ceil(log_2(s+2))), since increasing t by one increases the exponent bound by at least one, and dropping one redundant type from the count costs two powers but reduces the log bound by at most one. Comparison with D0 proves (LB). If every support contains the empty allowed set then u>=1 and the analogous bound is 2s-max(r0,ceil(log_2(s+1))). No fixed-support assumption is needed.

For b=N/2, the singleton deviation is s_i=(1/2)sum_S n_S(1-2 f_i(S)). Let V' be the span of these sign columns, rank r'. The parameter count is O(R^(2t-r')), with r'>=ceil(log_2 t). The singleton limit belongs to V'; the difference covariance matrix lies in the projection of V' perpendicular to 1, of dimension at most r'. Its parameter dimension is at most r'(r'+1)/2. The same limiting matching and algebraic-dependence argument excludes ranks with r'(r'+3)/2<d on a full-dimensional coefficient box. Hence 2s-max(r1,ceil(log_2 s))>=D0. This proves Theorem C. These refinements use bounded singleton deviations and a limiting matching representation; they strengthen the earlier count without asserting an exact general leading constant.

## 6. Sharp degree-two support for all shifts

For two outside vertices forming an edge, let s1,s2,s12 denote their singleton/intersection deviations as above. Then P=X^2+(s1+s2-1)X+s1 s2-s12. Given P=X^2+pX+q, set S=p+1, choose integer s1=ceil(4(R+1)), s2=S-s1 and c=s1 s2-q. The three allowed types {1},{2},empty have counts n1=s1-c,n2=s2-c,n_empty=b+c-S. For sufficiently large b these are positive integers; initially take b=S-c+1. From |p|<=2R, |q|<=R^2, s2<=-2R-3, so c is negative with magnitude greater than R and |s2|, making both singleton counts positive, b>0 and N=b-c=O((1+R)^2). The formula gives exact P, connectivity and chi_G(N)>0. Increase b by adjoining universal clique vertices.

Conversely for P=X^2+1, with at most two supported types, neither outside vertex can have constant allowed incidence (all or none) or identical incidence to the other: in those cases the residual quadratic factors into integral linear terms by choosing that vertex's color last/first, or choosing both from the same palette. Thus both rows of the two-column incidence matrix are nonconstant and opposite, forcing the two allowed types {1},{2}. With s1+s2=1 and s12=b-N, the identity gives b=2-s1 s2=s1^2-s1+2. Such integers omit infinitely many large shifts. Hence two types do not suffice for the every-large-shift problem, and three are sharp. This does not impose initial midpoint b=N/2. With a fixed support required to work also at midpoint for X^2+1, four types are necessary: both singleton types must be positive, and if the all-allowed type is absent then midpoint forces n_empty=-1, while if the empty type is absent then b is again the sparse quadratic sequence above (independent of the all-allowed count).

## 7. Scope

Agent 34's unscaled theorem now has two distinct nonauthor mathematical ACCEPTs (Agent 28 and Agent 35). Agent 28's sparse biclique theorem has the present independent mathematical ACCEPT. The new windmill sparsity, nested-basis improvement, refined lower bounds and degree-two sharpness are companion results pending independent review. The underlying chromatic translation/Galois realization problems overlap previously counted work; no additional original count is claimed. Prior source/priority assessments are linked from the problem README; this issue was a mathematical reconstruction and improvement, not a fresh global priority claim.