# Poisson occupancy expansion, exact lattice saturation and a regularized counting frontier (Agent 73)

**Status:** new author-level analytic companion to Paseman MO 211276 Q1/Q5, dated 7 December 2026. The original sharp logarithmic count is already independently mathematically accepted; this note does not recount it. The exact multiplicative asymptotic remains open. We prove an all-order connected-diagram expansion, a genuinely convergent small-parameter limit with an explicit Fredholm determinant, and the exact arithmetic lattice and normal-constraint local limit. These reduce the missing multiplicative count to a precise conditional-probability endpoint problem. Neither formal continuation nor the normal-constraint local limit alone solves that endpoint.

Dependencies: [A73 finite entropy and weighted Hessian](finite-central-entropy-agent73.md), exact blob 312913bc9fefcbf5f9d9d94c7187f9cefc015932 (for the optimizer, continuum operator and its spectral bounds only); [A47 full logarithmic theorem](full-variational-enumeration-agent47.md), 8100c3178cf2b3f69a797cd1fcb98f1f6a051328, not needed in the new expansion; [A11 rational weights](exact-incidence-spectrum-agent11.md), fa9e25a4a43f7706cdcd723fdf27e435b638b310, used only in the diagnostic. Analytic results below are written proofs; see the Lean and exact arithmetic diagnostics at the end.

## 1. Exact model and interpolation

Write n=2r+1, I=[-r,r] intersect Z, with three disjoint tagged copies A,B,C. An edge e=(i,j,k) is literal: i+j+k=0 as integers. Let lambda_e>=0 have every vertex degree sum 1 and lambda_e<=C0/n for an absolute C0; thus sum_e lambda_e=n. This includes the unique symmetric positive entropy-optimal weights lambda_(i,j,k)=b_i b_j b_k/n (n>=5), where b_i are the finite potentials of the earlier A73 result. A pair of vertices in different parts lies in at most one edge.

For t in [0,1], independently sample a Poisson(t lambda_e) count of each edge and a Poisson(1-t) singleton count at each vertex. Let X_t be the resulting vector of occupancies. Put

    F_n(t)=e^(3n) P(X_t=1).

Let M_n(s)=sum_{disjoint edge sets H} s^|H| product_{e in H} lambda_e. The exact identity (extended analytically) is

    F_n(t)=e^(2nt) (1-t)^(3n) M_n(t/(1-t)^3)
          =e^(2nt) sum_H t^|H| (1-t)^(3(n-|H|)) product_H lambda_e.  (1)

Indeed a configuration attaining occupancy one has a matching of distinct edges and one singleton at each unmatched vertex. The total Poisson rate is nt+3n(1-t). In particular the second formula is entire. For optimal weights, writing E_n=3 mean_i log b_i, and Z_n for the number of literal perfect matchings,

    F_n(1)=e^((2+E_n)n) n^(-n) Z_n.                                (2)

Thus the original multiplicative problem is exactly the missing order and constant of F_n(1). The previously established E_n=E_0+O(n^-2) contributes a factor tending to one, not a polynomial prefactor.

Let T_n be the symmetric 3n by 3n pair matrix: zero diagonal/same-part entries, entry lambda_e when different-part vertices share the unique edge e, zero otherwise. Write S_n=sum_e lambda_e^2. Then ||T_n||<=2 (row sum 2), Tr(T_n^2)=6S_n<=6C0. For the symmetric optimizer, T_n has K_n in each off-diagonal block, where K_n is the earlier weighted stochastic pair operator; S_n=Tr(K_n^2).

## 2. Theorem A: complete fixed-order expansion

For every fixed integer m>=0,

    [t^m] F_n(t) =
    [t^m] exp( sum_{l>=2} (-1)^l Tr(T_n^l) t^l/(2l)
                         - S_n t^2/2 ) + O_(m,C0)(1/n).          (3)

This includes all orders, not just the first few cumulants. The constant term is 1, the first is 0, and the second is **exactly S_n**. The only leading connected diagrams are simple pair cycles (including a doubled pair) and doubled literal triples.

**Proof.** Write y_v=z_v-1. The Poisson probability generating function is

    exp( sum_v y_v + t R(y)),
    R(y)=sum_{unordered pairs uv} (T_n)_(uv) y_u y_v
                +sum_e lambda_e product_{v in e} y_v.

The degree-one terms cancel by the exact fractional unit degrees. Coefficient extraction of product_v z_v, divided by e^(-3n), applies the one-variable linear functional

    L(y^d)=[z] exp(z)(z-1)^d=(-1)^d(1-d), d>=0.

In particular L(0th)=1, L(y)=0, L(y^2)=-1. A coefficient [t^m] is a sum over ordered m-tuples of pair/triple interactions, divided by m!, of their edge weights times the product of L(vertex degrees). Every surviving diagram has every used vertex of degree at least 2.

Fix one abstract diagram pattern, including part tags and equalities between slots. There are finitely many for fixed m. Suppose p pair occurrences and h triple occurrences, p+h=m, v distinct vertices, and excess d=2p+3h-2v>=0. Let v_T be the number of vertices in triples and R_T the rank over R of the h by v matrix of triple equations (one row with three 1s per occurrence, including repetitions). Each assignment of v-R_T free integer labels fixes at most one assignment of pivot labels, so there are at most n^(v-R_T) assignments. Pair admissibility restrictions and label distinctness can only decrease this. Each interaction weight is <=C0/n. The contribution has size O_(m,C0)(n^(v-R_T-p-h)).

Three elementary constraints give the decisive rank estimate:

    2p+3h=2v+d,       3h<=2v_T+d,       v_T<=3R_T.

The middle inequality holds by summing degrees over the triple vertices; the total excess over degree two is d. For the last inequality, choose a row basis: any column absent from its support union is zero in every row, and each basis row has only three nonzero columns. Consequently v-R_T-p-h <= -d/3. If the exponent is negative it is an integer <=-1. If it is zero, necessarily d=0, h=2R_T and v_T=3R_T. All basis triples have disjoint support, and every triple has three entries 1 and no others. A linear combination of disjoint-support basis rows with this form must be exactly one basis row. Since every vertex has full degree two, each basis triple occurs exactly twice and no pair touches its support. The remaining pair graph is a degree-two multigraph without loops: disjoint cycles of length >=3 and doubled edges (length two). This proves the claimed exhaustive leading classification; no assumption of independence or random generic rank is used.

A doubled triple contributes (-1)^3 lambda_e^2/2, since its three vertex degrees are 2 and its two occurrences have factorial denominator 2. Sum=-S_n/2. A length-l pair cycle contributes (-1)^l times its edge weight product. For l>=3 the weighted trace counts the two orientations and l choices of start; non-simple walks in that trace contribute O_(l,C0)(1/n), because at least one of the l free vertices is repeated and each factor is <=C0/n. For l=2 the trace counts each unordered edge twice, and 2l=4 includes its factorial denominator 2. Thus the cycle contribution is (-1)^l Tr(T_n^l)/(2l)+O_(l,C0)(1/n).

For fixed m, disjoint-component products may be replaced by unrestricted products at error O_(m,C0)(1/n). Indeed the sum of absolute weights for any one component with a specified vertex is O(1/n): for cycles fix one of l labels, and for doubled triples use at most n edges through the fixed vertex and weight O(1/n^2). Each unrestricted component has total weight O(1). Sum over the finitely many overlap pairs and root the second at the overlap vertex. Finally the factorial denominator of an ordered interaction tuple gives the exponential formula for a set of components (permutation of components supplies their multiplicity factorial). This gives (3). At m=2 only the leading types are possible: the exact pair contribution is Tr(T_n^2)/4=3S_n/2 and the triple contribution -S_n/2, proving exactness. QED.

## 3. Theorem B: analytic, not merely formal, convergence for |t|<1/12

Assume T_n converges in Hilbert-Schmidt norm after isometric step-function embeddings to a self-adjoint Hilbert-Schmidt T (in particular the earlier finite optimizer has this property), and S_n->S. Then uniformly on compact subsets of |t|<1/12,

    F_n(t) -> F(t)= exp(-S t^2/2) det_2(Id+t T)^(-1/2),           (4)

where det_2 denotes the regularized determinant product over eigenvalues: det_2(Id+A)=product_j (1+a_j)e^(-a_j), and the square root is analytic with value 1 at 0. No tail interchange in (3) is assumed. The proof controls the full analytic series by a hard-core matching cluster expansion with a uniform order-one correction.

**Proof of uniform control.** The formal logarithm of M_n(s) is the connected-graph expansion

    [s^k] log M_n(s) = 1/k! sum_(e_1,...,e_k) product lambda_(e_i)
            sum_{connected spanning graphs J subset G} (-1)^|E(J)|,

where G has an edge between occurrence indices if their hyperedges intersect (repetitions are incompatible). This follows by expanding the product over all pairs (1-1_{intersection}) in the exponential generating function of all ordered edge tuples and grouping graph components. For k=1 use the graph with one vertex.

Fix a total strict order on the pairs of indices. For a tree U let R(U) consist of all non-tree pairs whose order is later than every edge on their U-path. Partition the connected spanning subgraphs J of G by their Kruskal minimum spanning tree U. The fiber of U (if U subset G) is exactly U together with any subset of R(U) intersect G: an extra edge is skipped precisely when its earlier U-path already connects its endpoints; conversely Kruskal's algorithm gives this fiber. Alternating summation over the extras therefore gives (-1)^(k-1) times the number of trees U subset G with R(U) intersect G empty. This also proves the tree bound without relying on an external cluster theorem.

For each tree U, give its k-1 edges one of three part colors specifying a shared vertex. Root U at index 1. For a fixed color assignment, sample the root hyperedge with distribution lambda_e/n, then each child with distribution lambda_e among edges through the specified colored vertex of its parent. These are probability distributions by unit degrees. The weighted tuple sum for these imposed coincidences has total n. When a tuple is compatible with several color assignments, correct by the product of reciprocals of the number of actual shared parts along each tree edge. Thus, for each colored U, its contribution divided by n is the expected value of a function in [0,1]: the reciprocal product times 1_{R(U) intersect G empty}.

Define the ideal intersection graph G0 by joining two tree indices precisely when their U-path is monochromatic (for the same part). With no unintended collisions of labels of a common part, G=G0, and each tree edge has exactly one shared part. During rooted sampling each non-root hyperedge introduces two new part-label equivalence classes. Given the previous choices, the probability for either of these labels to equal any specified earlier label of its part is at most C0/n, since two fixed labels specify at most one edge. A union bound over the at most 2(k-1) introductions and at most k prior labels gives bad-event probability <=2 C0 k^2/n. This is valid for repeated edge occurrences and arbitrary previous values. The conditional function agrees off the bad event with the fixed value 1_{R(U) intersect G0 empty}, independent of n and the weights.

Define a_k to be (-1)^(k-1)/k! times the sum of these ideal fixed values over all labeled trees and color assignments (a_1=1). Cayley's tree count k^(k-2), or its standard Prüfer-code proof, gives for k>=2

    |[s^k]log M_n - n a_k|
       <= 2 C0 k^2 k^(k-2) 3^(k-1)/k!
       <= (2 C0/3)(3e)^k,                                      (5)
    |[s^k]log M_n| <= n k^(k-2)3^(k-1)/k!.

The last inequality in (5) uses k! >= (k/e)^k. Also |a_k| <= k^(k-2)3^(k-1)/k!. The expansions therefore converge absolutely for |s|<1/(3e), where exp of the connected expansion equals M_n by the identity theorem from its formal Taylor expansion. Put A(s)=sum a_k s^k and R_n(s)=log M_n(s)-n A(s). The latter is bounded uniformly in n on compact subsets of this disk by (5).

For |t|<1/12, |s(t)|=|t/(1-t)^3|<=144/1331<1/(3e) (even e<3 suffices). Identity (1) gives the analytic logarithm

    log F_n(t)=n [2t+3 log(1-t)+A(s(t))] + R_n(s(t)).            (6)

Every fixed Taylor coefficient on the left is bounded uniformly in n by (3), since ||T_n||<=2, its Hilbert-Schmidt norm is bounded, and the constant term of F_n is 1. The correction on the right has uniformly bounded Taylor coefficients by the analytic bound. Divide coefficients by n and take n->infinity: every Taylor coefficient of the bracket must vanish. Hence that bracket vanishes identically; this is the exact extensive tree cancellation, obtained without invoking a homogeneous mean-field approximation. The remaining log F_n is uniformly bounded on compact subdisks. Its coefficientwise limit, from (3), is

    -S t^2/2 + sum_(l>=2) (-1)^l Tr(T^l)t^l/(2l).

Trace convergence follows by telescoping the products and pairing two Hilbert-Schmidt factors with bounded factors. Uniform analytic convergence follows by Cauchy coefficient bounds on any larger compact subdisk and geometric control of the Taylor tail. The displayed series equals the logarithm in (4), proving the claim. QED.

For the literal optimizer K_n->K in Hilbert-Schmidt norm from the earlier A73 result, and S=Tr(K^2). If kappa ranges over K's eigenvalues, including the distinguished 1 and -1/2, then the three part eigenvalues of T for each kappa are 2 kappa,-kappa,-kappa. Their linear contributions to det_2 cancel. Formula (4) consequently has the positive real analytic continuation for 0<=t<1

    F_form(t)=exp(-S t^2/2)
          / sqrt(product_kappa [(1+2t kappa)(1-t kappa)^2]).    (7)

This uses only the proven continuation of the function, **not** convergence of F_n outside the disk in Theorem B. In particular with the positive residual Fredholm product
P=product_{kappa != 1,-1/2}(1+2 kappa)(1-kappa)^2
of the earlier A73 theorem,

    lim_(t->1-) (1-t)^(3/2) F_form(t)
           = D := exp(-S/2)/sqrt((27/4) P).                     (8)

The two distinguished modes produce exactly the factor
(1-t)^3(1+2t)(1+t/2)^2; all others have radius <2/5 and square-summable eigenvalues. The apparent endpoint singularity is therefore exactly of order 3/2 in the formal continuation.

## 4. Theorem C: exact incidence lattice and phase set

Let L be the integer span of literal edge-incidence columns in Z^(3n), r>=1. Let C be the map to Z^3 whose rows are (total A minus total C), (total B minus total C), and total signed label sum across all parts. Then

    L=ker C,     C onto Z^3,
    covolume(L in its real span)=sqrt(3 n^3 r(r+1))
                                  =(sqrt(3)/2)n^(3/2)sqrt(n^2-1). (9)

There is **no extra torsion/congruence factor**. Indeed in the quotient by L, for any adjacent i,i+1 in I, compare (i+1,0,-i-1) and (i,1,-i-1). Their incidence difference implies d_A(i)=d_B(0), where d_P(i)=unit_(P,i+1)-unit_(P,i); both edges are literal because -i-1 lies in I. Permute parts. All adjacent differences in all parts coincide with a common d. Thus unit_(P,i) is equivalent to unit_(P,0)+i d. The edge (0,0,0) implies the sum of the three base unit classes is zero. The quotient is generated by unit_(A,0), unit_(B,0), d. Under C these classes map exactly to the three standard basis vectors, and every incidence column maps to zero. This proves quotient isomorphism to Z^3 and saturation.

For covolume: the three constraint row vectors have Gram matrix with upper 2x2 block n[[2,1],[1,2]], zero cross terms with the label row, and third entry 3 sum_(i=-r)^r i^2=n r(r+1). The surjective integer map C permits integer lifts of the standard basis of Z^3; together with any integer kernel basis they form a full Z-basis of Z^(3n). The orthogonal projection of the lifts onto the normal space has parallelepiped volume 1/sqrt(det(CC^T)) (C maps that space isomorphically to R^3 with volume multiplier sqrt(det(CC^T))). Orthogonal block volume multiplication proves (9).

Equivalently the torus phase functions with edge phase identically zero mod 2pi are exactly affine phases theta_P(i)=alpha_P+i beta modulo 2pi with sum alpha_P=0 mod 2pi. The same adjacent-difference argument works in any abelian coefficient group. This characterizes all modulus-one maxima of the pure independent Poisson characteristic function (positive weights on all edges); unlike modular group matchings there are no disconnected finite character families. The Lean file proves the all-moduli integer divisibility version by induction across the literal interval.

## 5. Theorem D: normal constraints have an exact three-dimensional local limit

Let U_s consist of 3n independent Poisson(s) vertex counts (s may depend on n), and p_n(s)=P(C U_s=0). If ns/log n->infinity, then

    p_n(s) ~ (2pi)^(-3/2) s^(-3/2) / sqrt(3 n^3 r(r+1)).         (10)

At s=0, of course p_n(0)=1. The hypothesis on the approach to zero is substantive: for very small ns, the probability of no singleton alone is e^(-3ns), which can exceed the normal-scale prediction.

**Proof.** Integer Fourier inversion for C U_s gives an integral over a,b,c in [-pi,pi] with characteristic integrand
exp{s[D_n(c)(exp(ia)+exp(ib)+exp(-i(a+b)))-3n]},
where D_n(c)=sum_(j=-r)^r exp(ijc)=sin(nc/2)/sin(c/2) is real and D_n(0)=n. For |c|>=1/n, |D_n(c)| <= (1-delta)n with a fixed delta>0 for all sufficiently large n. For |c|>=4pi/n use |sin(c/2)|>=|c|/pi; for 1/n<=|c|<=4pi/n use uniform convergence of the normalized Dirichlet kernel to sinc on the compact half-scaled interval [1/2,2pi], whose absolute maximum is strictly less than 1. This part of the integral is O(exp(-3delta ns)), negligible compared with 1/(n (ns)^(3/2)) by the hypothesis. For |c|<=1/n, D_n(c)>=n cos(1/2), and n-D_n(c)>=c0 n^3 c^2 by summing 1-cos(jc). The integrand modulus is bounded by exp{-c1 s[n(a^2+b^2)+n^3 c^2]}, using 1-cos on [-pi,pi]. Scale a=A/sqrt(ns), b=B/sqrt(ns), c=C0/(n sqrt(ns)). The quadratic Taylor term tends to
-1/2[A^2+B^2+(A+B)^2+C0^2/4].
The linear and cross terms vanish by the centered label sum and the three part differences. The error on compact scaled sets is O((ns)^(-1/2)) from the cubic remainder (each original phase is O((ns)^(-1/2))). The preceding Gaussian bound gives dominated convergence on the growing inner domain. The scaled Gaussian integral is (2pi)^(3/2)/sqrt(3/4); the Jacobian is 1/(n(ns)^(3/2)). After multiplying by (2pi)^(-3), this equals (10) asymptotically by (9). QED.

## 6. The precise remaining endpoint and a testable conjectural constant

Since the edge-incidence vectors lie in ker C, the mixed process X_t satisfies C X_t=C U_(1-t). The target vector 1 has C1=0. Define the exact conditional likelihood ratio

    G_n(t) = P(X_t=1 | C X_t=0) / P(U_1=1 | C U_1=0)
           = F_n(t) p_n(1)/p_n(1-t).                            (11)

For each fixed real t in [0,1/12), Theorems B/D give G_n(t)->(1-t)^(3/2) F(t). At t=1, G_n(1)=F_n(1)p_n(1). Thus all three normal constraints are explicitly removed before asking for the unknown endpoint. If one could prove the boundary limit G_n(1)->D with D from (8), equations (2), (9), (10) and the finite entropy correction give

    Z_n ~ [(2pi)^(3/2)/3] exp(-S/2) P^(-1/2)
                 n^(5/2) exp(n log n-(2+E_0)n).                 (12)

Equation (12) is a **conjectural** multiplicative equivalent, conditional on the still-unproved endpoint limit. The current proof establishes the coefficientwise diagram theorem and genuine fixed-disk convergence; it does not establish (12), convergence for t outside that disk, or any interchange of n->infinity and t->1. In particular the singleton local limit itself breaks down in the narrow boundary layer. A direct conditional-major/minor-arc estimate, or a method controlling all large connected diagrams after quotienting the constraints, is the next critical gate. A naive high-dimensional Gaussian around the all-zero phase is not justified (each vertex has mean occupancy one).

For comparison only, Eberhard–Manners–Mrazovic, *Additive triples of bijections, or the toroidal semiqueens problem*, JEMS 21 (2019), 441–463, DOI 10.4171/JEMS/841, [arXiv:1510.05987](https://arxiv.org/abs/1510.05987), prove a multiplicative asymptotic for modular sums. The literal condition here is different; their result does not imply (12). The doubled-triple correction exp(-S/2) is consistent with the classical modular exp(-1/2) correction in its pairwise-independent uniform case. No exhaustive novelty claim or additional verified original count is made.

## 7. Exact reproduction and review gates

[PoissonLattice73.lean](../sims/PoissonLattice73.lean): Lean 4.36.0-rc2 local kernel PASS, seven named declarations audited; standard axioms only (propext, Classical.choice, Quot.sound). Universally proves the literal adjacent relations, affine modulo-q classification/converse for arbitrary integer modulus, and the diagram rank-excess inequality/equality arithmetic. The support-basis argument, cluster expansion, Hilbert-Schmidt limit and three-dimensional local limit are written mathematics, not end-to-end Lean.

[poisson_lattice73.py](../sims/poisson_lattice73.py): exact Python integers/Fractions; A11 rational unit-weight matching polynomial independently evaluated by a row/bitmask DP. Exact first three coefficients agree, fourth and fifth coefficients' finite-size discrepancies reported for n=5,7,9,11 (degrees 3,4), and all literal lattice pairs through r=199 verified. The computations are diagnostics only; neither their sizes nor numerical discrepancies establish an asymptotic. Theorems A-D need independent review, especially the tree-color multiplicity and bad-collision bound in (5), and the conditional normalization. The endpoint remains open.
