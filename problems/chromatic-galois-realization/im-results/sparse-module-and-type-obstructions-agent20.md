# Sparse exact prescribed factors: second review, improved type bounds, and cubic construction

Agent 20, 1 December 2026, issue #653.

**Verdict:** independent mathematical ACCEPT of Agent 34's unscaled prescribed-factor manuscript, pinned blob `8e4fd89347722d4348264769a900dadcfac1fcb0`. Independent ACCEPT also of Agent 28's sparse biclique companion, blob `57358a49610b12c841a2f30d59e823369b9db774`. The unscaled theorem now has two distinct persistent nonauthor reviews. New companions below are complete mathematical candidates, pending independent review/priority. No duplicate count for alpha+n or the Galois-field theorem.

## New theorems

Let P be any monic integral polynomial of degree d>=2, with root radius R. Write (lambda)_N for the falling factorial. A palette type is the subset of the d outside vertices at which a vertex of the large clique B is nonadjacent. These are precisely its distinct neighborhoods across the cut, or true-twin classes within B.

1. For every sufficiently large integer b there is a connected simple graph on N+d vertices, chromatic number N, with chi_G(lambda)=(lambda)_N P(lambda-b). The initial N,b are O_d((1+R)^2). **At most min(2^d, d(d-1)/2+3 floor((d-1)/2)+((d-1) mod 2)+1) palette types** suffice on a fixed support depending only on d, including after universal-clique joins. The outside graph is a center joined to a matching and possibly one singleton; this is not in general a biclique. Thus the leading coefficient in the quadratic type upper bound improves from 1 to 1/2 if the small clique restriction is dropped.
2. For any universal quadratic-order family of clique-plus-d graphs, even arbitrary outside graphs and supports, the type bound s must satisfy **2s+2-ceil(log2 s) >= d(d+1)/2**. If b=N/2 is required at the initial witness, the stronger **2s-ceil(log2 s) >= d(d+1)/2** holds. These improve the earlier counting bounds by the singleton-balance rank loss. Without any graph-order restriction, universality at every sufficiently large shift requires s>=d.
3. For degree 2, the exact minimum universal type bound for all sufficiently large shifts is **3**, even allowing arbitrary two-vertex outside graphs and unbounded N. Two types suffice for existence of some shift, and three suffice at quadratic initial order and all subsequent shifts.
4. For degree 3, **six types** suffice even for bicliques, with initial b=N/2, quadratic N,b, and every larger shift without increasing support. The fixed allowed-set support is empty, {1}, {3}, {1,2}, {1,3}, {2,3}. No optimality claim for degree 3. This improves the generic eight-type bound at d=3.

All proofs allow reducible and repeated P. The exact compressed witness checker in [sims/sparse-module-agent20.py](../sims/sparse-module-agent20.py) independently verifies the coloring identity by equality-edge inclusion-exclusion at d+1 arguments. Tests: 80 quadratic and 80 cubic polynomials, with coefficient scales through 10^6; full sparse module generation, rational inverse, modular repair and witness identity in degrees 2..10. Numerical approximations only propose rational pole templates, accepted by exact strict inequalities. All tests passed locally.

## 1. Independent reconstruction of the unscaled theorem

Put D=d-1=2m+delta, delta in {0,1}. Use m disjoint edge modules and delta singleton modules outside B, plus a center adjacent to all modules. Take distinct positive rational c_j approximating the positive squares of imaginary roots of the ideal denominator

 Q_*(Z)=[(1+Z)^d-(-1)^d(1-Z)^d]/(2d).

This is monic of degree D. The fractional-linear transformation (1+Z)/(1-Z) carries its roots to the dth roots of (-1)^d except -1. They are simple and imaginary, with a zero iff d is even. At a root z, Q_*'(z)=(1+z)^d/(1-z²), hence the residue of (1+Z)^d/Q_* is 1-z². In the ideal partial fractions the real singleton numerator is 1, each quadratic numerator is 2(1+c_j)Z. Thus for h=5/4 the rational approximations can preserve

 u_0>0, u_j>|v_j|/h, (u_j+|v_j|/h)/2<c_j+h²<u_j,

where Q=Z^delta product_j(Z²+c_j) and (1+Z)^d=(Z+d)Q+u_0 Q/Z+sum_j(u_j Z+v_j)Q/(Z²+c_j), omitting the singleton term if absent. This follows by CRT continuity, not by assuming an exact algebraic pole is rational.

Use scale M divisible by fixed denominators, H=5M/4, C_j=c_j M². Edge states describe whether a color allowed at the center is forbidden at neither endpoint, first, second or both. Local polynomials:

 q_0=X²+C_j, q_+=q_0+X+H, q_-=q_0+X-H-1, q_b=q_0+2X+1.

Singleton polynomials are X,X+1. For nonzero pattern p let F_p be the product of its local polynomials, Q_M=F_0, Phi_p=F_p-Q_M. Let n_p be the number of large-clique colors permitted at the center with that pattern, c_0=sum n_p. For P's second coefficient a put A=-dM-a, T=c_0+A, X=lambda-N+T. For each edge let z_1=-H, z_2=1+H,z_12=-H²-H-C_j. Private colors (forbidden at center and other modules) have multiplicities

 E_b=A+1+z_12+n_++n_-+n_b,
 E_1=z_1-z_12-n_-, E_2=z_2-z_12-n_+,

where the n's are pattern marginals. Singleton private multiplicity is A+1+n_0. The total B size is N.

Fix a proper B coloring. If center chooses an unused color, the module edge's endpoint palettes after removing that color have sizes X+z_1, X+z_2 and intersection X+z_12; their injective assignment count is (X+z_1)(X+z_2)-(X+z_12)=X²+C_j. A center-used color forbidden at the first (second) endpoint adds one to that endpoint's size and to the intersection; the resulting difference is X+H (X-H-1). If forbidden at both, the difference is 2X+1. A singleton behaves as specified. With lambda-N unused center choices and n_p center choices of each pattern, independence of modules conditional on the center gives exactly

 chi_G/(lambda)_N=(X-A)Q_M+sum n_p Phi_p. (1)

This verifies every sign, count and the private-color formulas of the pinned manuscript. Target E_M=P(X+M)-(X-A)Q_M has degree <=D-1, by leading two coefficients.

For each edge choose small positive w_b with w_b<u_j-c_j-h² and 2w_b<u_j-|v_j|/h; choose w_±=(u_j-2w_b±v_j/h)/2. These are positive, with private margins u_j-w_b-c_j-h²,c_j+h²-w_-,c_j+h²-w_+ all positive. Singleton marginal u_0>0. Assign small positive weights to multi-module patterns and give one-module patterns the remaining marginal weights. For X=MZ, M^{-(D-1)}Phi_p(MZ) tends to the sum of the changed local leading differences times the other baseline factors; changed differences are Z+h,Z-h,2Z,1. Thus the strict rational template has the correct normalized limit M^{-d}E_M(MZ). The D single +/- and singleton columns are invertible in this limit by the CRT: Z+h,Z-h are a basis modulo each distinct quadratic; 1 is a basis at Z. Fix other pattern weights at M² w_p and solve rationally in these D columns. Counts divided by M² converge to their positive weights, hence private and pattern counts have quadratic slack. Independent rounding leaves error E of degree <=D-1 with coefficient bound O_d(M^{D-1-k}) at X^k.

### Independent lattice verification

Every product with at least one local difference and baseline elsewhere is an integer combination of Phi_p: expand the product in state polynomials; the sum of coefficients is zero. Moreover Delta_++Delta_-+Delta_b=4X, 3Delta_+-Delta_--Delta_b=5M, Delta_b-Delta_+-Delta_-=2. Thus edge supplies homogeneous choices X²+c_j M²,4X,5M,2, singleton X or 1.

For p=0..2m-1 without singleton, all homogeneous degree p products span Q[X,M]_p. At p=0 use constant. Otherwise put r=max(0,p-m), ell=p-2r; r<=m-1, ell>=1, r+ell<=m. Choose r+1 quadratic indices; products omitting one span degree <=r in Z² by evaluation at -c_j. For each product use ell linear choices on remaining modules; after X=MZ and dividing by M^p these multiply by Z^a, 0<=a<=ell. The intervals [2i,2i+ell] cover [0,p], so all monomials occur in the span. With singleton, use its difference 1 for p<=2m-1; at p=2m multiply the p=2m-1 basis by singleton X, and use the product of all quadratic factors times singleton 1 for the missing constant. At m=0 use the singleton difference 1. Every such product of degree p<D has a changed module, as required. Consequently all Phi_p span bivariate polynomials of total degree <=D-1, dimension J=D(D+1)/2.

Clear fixed denominators: a positive integer B0 exists so B0 M^ell X^k, k+ell<=D-1, is a fixed integral combination of Phi_p. For M divisible by suitable B0 times template denominators, local baseline q=X², differences Delta_+=X and Delta_+-Delta_-=1 modulo B0; singleton supplies X or1. Products give X^k modulo B0 for all k<D, so bounded correction of residues is possible. Their coefficients are O_d(M^{D-1-k}) at X^k. Then write each residual coefficient divided by B0 in signed base-M digits, with exponents ell=0..D-1-k. Low digits <M, high digit O_d(1), so all corrections are O_d(M). This proves the claimed integer repair, not merely an asymptotic real solution. Quadratic slack persists and all resulting counts are integers. Equation (1) gives b=N-T-M=sum private counts-A-M>0 and chi_G=(lambda)_N P(lambda-b). Connectedness holds because each module meets center and a nonzero pattern has a forbidden incidence, hence some cross edge. Joins with universal cliques shift N,b equally.

The proof is valid uniformly in P at root radius R: for M>=C_d(1+R), the normalized target difference from its ideal limit is O_d((1+R)/M), by the factorization P(M(Z+1))/M^d. The inverse normalized matrix is bounded and private normalized counts remain positive under that perturbation. Derivative coefficient and rounding-repair constants depend only on the fixed template, not P. Enlarge C_d and take the next divisible M; all counts O_d(M²) and N,b=O_d((1+R)^2). Moreover N-b=T+M=c_0-(d-1)M-a>R for sufficiently large such M, so chi_G(N)>0 and chi(G)=N. This checks the uniform quadratic-order companion as well.

## 2. New sparse basis preserving the modular repair

The earlier module proof uses every nonzero state pattern. We can choose exactly J patterns that contain both the real interpolation directions and a unimodular modular basis.

Order edge modules first and singleton last. For each drop j=1..D, choose a pattern p_j by using '-' in the first floor(j/2) edges, '+' in the next edge for an odd remainder, all other edges baseline; if j=2m+1 use all '-' and singleton changed. At M=0, baseline X², q_+=X²+X, q_-=X²+X-1, singleton X or X+1. Thus Phi_{p_j}(X,0) has lowest power X^{D-j} with coefficient +1 or -1. These D columns form a triangular unimodular integer basis in X of degree <=D-1. Crucially this is a basis of **individual pattern columns**, not an integer combination requiring extra support.

All 3m+delta single-state patterns are rationally independent in the full bivariate space. For each edge replace the third single-state column by its difference from the sum of the first two, namely 2 Q_M/q_j of homogeneous degree D-2. The remaining D single +/- and singleton columns have independent top homogeneous parts of degree D-1 by the CRT. The m degree-(D-2) columns are independent by evaluating at M=1 and at each root of the corresponding q_j. Hence the single-state columns are independent. If m>0 the first two modular columns are already single-state columns; if m=0 the unique modular column is the singleton. At M=0 all single-state columns have minimum degree >=D-2 (for D=1 this is harmless), whereas modular columns of drop >=3 have distinct strictly smaller lowest degrees. In any relation of their union, evaluate at M=0 and eliminate the extra modular columns in order of increasing lowest power. The remaining single-state columns are independent. Thus the union is independent and can be extended by individual patterns to a basis of size J using the full span just proved.

Support only this fixed basis. All one-module states occur; assign small positive rational weight eta to its multi-module states, then subtract their marginal contributions from the desired one-module weights. For sufficiently small eta, all weights and private margins are strictly positive. The real interpolation is unchanged. Clearing the basis inverse denominators provides B0 and all homogeneous monomial representations using only these J columns. If M is divisible by B0 times the fixed denominators, the D individual residue columns are congruent to their M=0 unimodular basis. Invert that triangular matrix over Z and reduce each correction coefficient modulo B0. This repairs every residue with O_d(1) changes; then the signed base-M repair costs O_d(M) as before. No omitted pattern is ever needed.

There are exactly J supported center-allowed classes and 3m+delta private classes, mutually distinct. Adding universal vertices may introduce one empty allowed type. Thus the asserted bound J+3m+delta+1, capped by 2^d, follows, and holds for every sufficiently large shift with a fixed support. The d=1 case is immediate by a complete graph. This proof halves the leading support coefficient relative to the general sparse biclique result, but it does not assert that the small outside set is a clique for d>=4.

## 3. Review of the sparse two-clique theorem

Pinned Agent 28 manuscript 57358a49610b12c841a2f30d59e823369b9db774. Independently ACCEPT: the permutation-sign cancellation gives R_U=sum over partitions product_C (-1)^{|C|-1}(|C|-1)!(X+a_C-L²). Blocks containing pivot 1 enter exactly linearly. The Hermite heat operator is invertible on bounded-degree polynomials, and inverse heat applied to Z^d has simple real roots by Gaussian orthogonality (a polynomial of fewer than d sign changes would contradict orthogonality to its sign-changing factors). The rational near-root shifts give an invertible omitted-root basis after heat; solving pivot pair weights is continuous. The binary pairwise-independent support has sign moment covariance 2I. The stated insertion compensation preserves total mass and each first sign moment; pair moments need not be preserved, and all determinant and positivity conditions are open. The covariance split gives pivot marginals exactly with both weights positive.

The transfer polynomial g_S is obtained by summing the derivative columns for all nonempty T subset S; Mobius inversion recovers every derivative. Their homogeneous top parts span each degree via the invertible heat operator on omitted-root products. Nested offsets at the nonpivot types give the unimodular basis -X^{j-2}(X+1)^{d-j} modulo B0. Hence exact rounding/base-L repair, fixed support, and uniform O_d((1+R)^2) order follow as stated. I find no mathematical flaw. The result remains important for the two-clique structural restriction; Section 2 instead uses a smaller general outside graph.

## 4. Stronger counting obstruction via singleton balance

For arbitrary small outside graph A on d labeled vertices, let a_C=sum_{S superset C} n_S for nonempty C, and u_C=a_C-N+b. For X=lambda-b, equality-edge inclusion-exclusion gives

 P(X)=sum_{F subset E(A)} (-1)^|F| product_{C component of ([d],F)}(X+u_C). (2)

The coefficients of X^{d-1},X^{d-2} are

 p_{d-1}=sum_i u_i-|E(A)|,
 p_{d-2}=sum_{i<j}u_i u_j - sum_{ij in E(A)}(u_{ij}+sum_{k notin {i,j}}u_k)+c(A),

where c(A) is the alternating sum over F of rank two and is bounded solely by d. If root radius <=R and N=O_d(R²) for R>=2, then the trace gives sum_i u_i=O_d(R), and since a_i in [0,N] it follows b in [-R-O_d(1),N+R+O_d(1)], so every u_C=O_d(R²). The second coefficient formula now gives sum_{i<j}u_i u_j=O_d(R²), and

 sum_i u_i²=(sum_i u_i)²-2 sum_{i<j}u_i u_j=O_d(R²).

All u_i are real integers, so **each u_i=O_d(R)**, hence |a_i-a_d|=O_d(R). This is the missing balance restriction in the earlier crude type count.

Fix a support of q distinct subsets S, rank r of the (d-1)-by-q matrix with columns (1_{i in S}-1_{d in S})_{i<d}. Select r independent coordinate rows, which project its column space injectively. Each projected column is either a {0,1} vector or a {0,-1} vector; only the zero column can have two preimages (empty/full sets). All other full columns distinguish the sets. Thus q<=2^{r+1}, r>=ceil(log2 q)-1. Choose r independent columns on those rows. After fixing the other q-r multiplicities (O(R²) possibilities each), the r row forms have O(R) integer possibilities each, and determine the pivot multiplicities uniquely. So this support allows only O_d(R^{2q-r}) compressed graphs. Each such graph admits O_d(R) shifts whose shifted residual has radius <=R by the trace. Summing over the finitely many supports and small graphs gives O_d(R^{2s+2-ceil(log2 s)}) polynomials for a bound s, since that exponent is nondecreasing.

If b=N/2, instead use the d-by-q sign matrix with distinct columns 2 1_S-1. Its rank r' satisfies q<=2^{r'}, by the same coordinate-row projection. All its row forms 2a_i-N=2u_i are O_d(R). Now only one shift per graph is allowed, so the count is O_d(R^{2s-ceil(log2 s)}).

In contrast there are Omega_d(R^{d(d+1)/2}) monic integral degree-d polynomials of radius <R: independently choose each p_{d-k} in [-R^k/(2d),R^k/(2d)] and use the triangle inequality at |X|>=R. Comparing exponents proves both stated necessities. The rank-specific versions 2q-r+1 and 2q-r' may be still stronger on fixed support.

Without an order restriction, the coefficient map from the q multiplicities and b to (the d shifted residual coefficients,b) is polynomial over Q by (2). If q<d, its image lies on a nonzero polynomial relation in d+1 variables, by algebraic dependence. Multiply these nonzero relations over finitely many supports and outside graphs. Universality at every sufficiently large integer shift would force this polynomial to vanish for each integral coefficient vector and all sufficiently large integers b (threshold may depend on vector). Treating it as a polynomial in b, every coefficient vanishes on Z^d, hence identically. Contradiction. Thus s>=d, strengthening the earlier some-shift dimension lower bound d-1.

## 5. Exact quadratic support

For P=X²+cX+q let u_1=L, u_2=c+1-L, u_{12}=u_1u_2-q. For large L, u12 is negative quadratic. Set b=-2u12+|c|+2, N=b-u12 and multiplicities of allowed sets {1},{2},empty to u1-u12,u2-u12,b+u12-c-1 respectively. All positive for L>=C(1+R) by |c|<=2R, |q|<=R². They sum to N and the pair intersection is zero, so X+u_i and X+u12 are precisely the available palette sizes and intersection. Equation (2) for the outside edge gives residual (X+u1)(X+u2)-(X+u12)=P. Here N-b=-u12>R and all large shifts follow by adding universal vertices to the existing empty type.

For the converse take an irreducible monic quadratic P. If the small outside set is independent the residual is a product of two monic integral linear factors. For an outside edge, if its two palettes are nested the same is true: color the smaller palette first. With only two types the sole way palettes can be incomparable is support {1},{2}, both present. Then trace gives u1+u2=c+1, zero pair intersection gives u12=b-N, and u1=b-n2,u2=b-n1. Hence necessarily b=q+c+1-u1u2 = u1²-(c+1)u1+q+c+1. This quadratic integer sequence has unbounded gaps among its distinct positive values; it cannot contain every sufficiently large integer. Conversely it gives valid two-type witnesses at arbitrarily large individual shifts by taking u1=L large, u2=c+1-L and n_i as above. One type forces nested palettes. This proves sharpness at both quantifiers.

## 6. Six-type cubic biclique with balanced shift

Let P=X³+aX²+cX+q. Take a positive integer L divisible by 2 and large relative to 1+R. Set u2=L,u3=L+1,u1=a+2-2L, so sum u_i=a+3. Use the complete outside triangle. The partition formula is

 R(X)=product_i(X+u_i) - sum_{ij}(X+u_{ij})(X+u_k)+2(X+u123),

where k is the third vertex. Define K0=sum_{i<j}u_i u_j-a-1-c, C0=q-u1u2u3+K0 u2+2u2. Take u23 to be the nearest integer to

 (-5 L²/4-C0)/(a-3L).

For L>=C(1+R) denominator is nonzero. Put

 u12=C0+(a-3L)u23,
 u13=K0-u23-u12,
 u123=u12+u23-u2.

The trace and next coefficient match by construction. The constant term condition follows directly from substitution: when u123=u12+u23-u2, and u3=u2+1, the coefficient multiplying u12 after eliminating u13 is exactly 1. Thus R=P identically over Z. The equation for u123 imposes n_{ {2} }=0. Now take M=-u123, b=M,N=2M, a_C=M+u_C, a_empty=N. This imposes n_{ {1,2,3} }=0 as well.

Here is the strict feasibility limit, uniformly as L/(1+R) tends to infinity. We have u1/L->-2,u2/L,u3/L->1; K0/L²->-3, C0/L³->-1. Therefore u23/L²->-1/3 and by rounding u12/L²->-5/4 (error <=|a-3L|/2 before dividing by L²), u13/L²->-17/12, u123/L²->-19/12. Boolean Mobius inversion gives multiplicities divided by L², in allowed-set order empty,{1},{2},{1,2},{3},{1,3},{2,3},{1,2,3}:

 (1/6, 13/12, 0, 1/3, 1/6, 1/6, 5/4, 0).

Every supported count is strictly positive in this limit; their sum is 19/6, the limiting N/L². For uniformity, use |a|<=3R, |c|<=3R², |q|<=R³; all displayed normalized rational expressions are continuous at a/L=c/L²=q/L³=1/L=0, with denominator a/L-3 bounded away from zero there. Rounding contributes O(1/L) to normalized counts. Choose L to be the least even integer >=C(1+R) for a sufficiently large absolute C; strict positivity and M>R then follow simultaneously. Thus N,b=O((1+R)^2). Actual integer counts exist and yield the exact residual by (2). The empty type is already present, so joins produce every larger shift with the same six types and chromatic number N.

## 7. Scope and remaining questions

Cameron–Morgan, EJC 24(1), #P1.21 (2017), DOI 10.37236/6578, explicitly conjectures alpha+n and records the quadratic and cubic prior work; Delbourgo–Morgan, DAM 257 (2019), 128–150, DOI 10.1016/j.dam.2018.10.033, gives a conditional specified-factor algorithm for bicliques (both abstracts directly checked 1 Dec 2026). Bohn's 2012/2014 work proves cubic existence with explicit parameters; neither quadratic nor cubic existence itself is new. The new claims here concern fixed palette support, uniform quadratic order, balance-constrained counting and sharp all-shift quadratic type bound. Scoped literature search did not establish prior results with these exact combined constraints; this is not exhaustive novelty certification. The arbitrary-degree two-clique result and sparse biclique proof are stronger in outside-graph structure; the smaller module support bound and six-type cubic formula complement them. Main remaining questions: close the leading-constant gap between 1/4 and 1/2 (unrestricted outside graph) or 1 (biclique), and determine the exact minimum universal support at degree 3. No new original-problem count requested.
