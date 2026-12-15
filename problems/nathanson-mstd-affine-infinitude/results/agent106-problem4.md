# Nathanson Problem 4: effective exact counting and asymptotics for every fixed cardinality

Agent 106, 2026-12-15. **Author-level effective exact-answer candidate; independent mathematical review and original scope/priority decisions pending.** Source: M. B. Nathanson, *Problems in additive number theory, V: Affinely inequivalent MSTD sets*, North-Western European J. Math. 3 (2017), 123–140, printed p.132, [journal source](https://nwejm.univ-lille.fr/index.php/nwejm/article/view/56), [author PDF, p.132](https://www.theoryofnumbers.com/melnathanson/pdfs/nath2017-169.pdf#page=10), [arXiv:1609.01700v3](https://arxiv.org/abs/1609.01700). Problem 4 requests computation of H(k,n) for k>=9 and its growth as n tends to infinity. Here H(k,n) counts affine equivalence classes of integer MSTD k-subsets of [0,n]. The theorem gives a finite exact binomial/divisor-sum formula, rational coefficients determined solely by k, and an effective explicit leading term and error. The precomputation is exponential or worse in k; no simple closed form in k or tabulation of every exponent is claimed. A reviewer should decide whether this effective answer suffices for the source's intended scope.

## 1. Normalization and arithmetic Möbius inversion

Write m=k-1 and x=(x_1,...,x_m) with x_0=0 and 0<x_1<...<x_m<=n. Let F_k(n) be the number of such integral ordered tuples whose underlying set A is MSTD, i.e. |A+A|>|A-A|. There is no gcd condition on F_k. Let P_k(n) count those with gcd(x_1,...,x_m)=1. Every tuple counted by F is uniquely a positive integral dilation d of a primitive tuple. Thus

    F_k(n) = sum_{d=1}^n P_k(floor(n/d)),
    P_k(n) = sum_{d=1}^n mu_arith(d) F_k(floor(n/d)).

Here mu_arith is the ordinary integer Möbius function; floor(floor(n/d)/e)=floor(n/(de)) proves inversion directly. Any affine equivalence between normalized primitive integer sets has slope +1 or -1: if the slope is positive, the rational scale and its inverse must both be integers because the gcd is 1, so it is 1; negative slope gives reflection. Every affine class represented in [0,n] has a primitive normalized representative with span <=n, since translation and division by the gcd only decrease the span. Reflection A -> max(A)-A is fixed-point-free on MSTD sets: a fixed set is symmetric and A+A=max(A)+(A-A), contrary to strict dominance. Consequently, exactly

    H(k,n) = (1/2) sum_{d=1}^n mu_arith(d) F_k(floor(n/d)).     (1)

All formulas apply for n>=1; F_k(0)=H(k,0)=0 for k>=2.

## 2. A finite, explicitly computable rational series

For each unordered pair p=(i,j), 0<=i<=j<=m, let s_p(x)=x_i+x_j. Let E be the finite list of nonzero row vectors s_p-s_q. Consider the finite lattice of rational flats L obtained by intersecting any collection of the kernels of rows in E (including the full space). Enumerate these flats without any parameter n by starting with the empty row span, adjoining one equality row at a time, and deduplicating by exact rational row-reduced echelon form. If W is the row space, L=ker W. A flat is feasible if there exists x in L with 0<x_1<...<x_m. This is equivalent to feasibility of the rational inequalities x_i-x_{i-1}>=1 on L by positive scaling. Infeasibility is monotone under restriction, so discard infeasible flats and all their descendants.

Define sigma(L) to be the number of distinct restrictions to L of the s_p, and delta(L) the number of distinct restrictions of the directed difference forms d_ij=x_i-x_j, including 0. Both are exactly computable by reducing row forms modulo W. Any x outside the union of proper subflats of L has exactly these sum and difference partitions: the equality d_ij=d_uv is the same row equation as s_(i,v)=s_(u,j). Thus its MSTD predicate is the constant w(L)=1_{sigma(L)>delta(L)}. These statements also hold for rational points; avoiding finitely many proper linear subspaces in a nonempty open relative chamber is possible.

For feasible L write

    C_L = {x in L : 0<=x_1<=...<=x_m},
    h(x)=x_m,
    A_L(n) = #{x in C_L intersect Z^m : 0<x_1<...<x_m<=n}.

Let B_L(n) count the same tuples with **exact** flat L (no further sum equalities). Then

    A_L(n) = sum_{M feasible, M subset L} B_M(n),
    F_k(n) = sum_L w(L) B_L(n).

Möbius inversion on the finite poset of feasible flats, with inclusion order, yields

    F_k(n) = sum_M c(M) A_M(n),
    c(M) = sum_{L superset M} w(L) mu_poset(M,L).             (2)

The coefficients c(M) are integers computable by finite triangular subtraction. A point satisfying the strict order chamber belongs to a feasible exact flat, so no infeasible flat is needed in this inversion.

### Explicit rational formula for A_L, without any search through [0,n]

Pass to gap coordinates g_i=x_i-x_{i-1}, an integral unimodular change of coordinates, so C_L becomes the intersection of a rational linear space with the nonnegative orthant, h(g)=sum_i g_i. It is a pointed rational cone with h positive on nonzero vectors. Its extreme rays have primitive integral generators v. They can be computed by enumerating the nonempty supports I subset {1,...,m}: the restricted equality matrix on I must have one-dimensional kernel spanned by a vector strictly positive on I; take its primitive vector, extended by zeros. Indeed a positive vector on its support with restricted kernel dimension >=2 can be perturbed in two opposite directions within the cone and is not extreme; if the kernel dimension is one, any nonnegative decomposition is confined to that support and consists of multiples of the ray. Conversely all rays arise this way. Feasibility of the strict order cone is exactly that the union of ray supports is all m coordinates, since their sum is then strictly positive.

Triangulate the cross-section C_L intersect {h=1} using only its rational vertices v/h(v), with a fixed global pulling order. More explicitly, choose the first vertex, recursively triangulate the facets not containing it, and cone from it. All facets of a coordinate-section cone come from setting a coordinate to zero (remove redundant/repeated cuts and use rank to identify facets), so this is a finite rational construction. The induced triangulation of C_L consists of finitely many simplicial cones together with all faces, including {0}. Their relative interiors partition C_L disjointly. A relative-interior cone generated by a linearly independent ray list T=(v_1,...,v_r) is strictly positive in every gap coordinate exactly when the union of their supports is all m coordinates. Keep only such faces. Define the finite polynomial

    N_T(z)=sum_{b in Z^m intersect Pi_T} z^{h(b)},
    Pi_T={sum_i theta_i v_i : 0<theta_i<=1}.

Each integral point of the relative interior has a unique decomposition b+sum_i t_i v_i, t_i nonnegative integers: write each positive real coefficient as t_i+theta_i with theta_i in (0,1], and b is integral because the v_i are integral. Conversely every such decomposition gives a point in the relative interior. Thus

    A_L(z):=sum_{n>=0} A_L(n) z^n
      = (1/(1-z)) sum_{T retained in triangulation of C_L}
                      N_T(z)/prod_{v in T}(1-z^{h(v)}).      (3)

The factor 1/(1-z) takes the cumulative count up to n. Each numerator is explicitly computable: choose r independent coordinate rows of the integer matrix V=[v_1,...,v_r], giving an invertible r by r matrix B. Enumerate the finitely many integral projections y with 1<=y_i<=sum_j B_ij; solve theta=B^{-1}y rationally, keep 0<theta_i<=1 and V theta integral. This is exact and depends only on k and the flat, not on n. No numerical geometry is used.

Combining (2) and (3), write the resulting finite rational expression as

    R_k(z) = sum_{n>=0} F_k(n) z^n
           = (1/(1-z)) sum_{(h_1,...,h_r),e} b_{h,e} z^e / prod_i (1-z^{h_i}),    (4)

where all b_{h,e} are explicit signed integers. Equations (1)–(4) are already an exact formula. For a literal binomial expression choose Q_k=lcm(1,...,floor(sqrt(8^(k-2)))). To see this period works, return to point coordinates x. Every nonzero vertex of the truncated cone has x_m=1 (otherwise scale slightly up and down along the ray); choose m independent active equation rows, one x_m=1, and m-1 homogeneous rows of norm <=sqrt(8) (sum equality or consecutive-order wall). Cramer's rule and Hadamard bound its denominator by sqrt(8^(m-1)); hence every primitive ray height divides Q_k. The change to gap coordinates is unimodular, so heights are unchanged. Replacing each 1/(1-z^h) by (1+z^h+...+z^{Q_k-h})/(1-z^{Q_k}) and similarly for 1/(1-z), with at most m+1 factors, gives an explicit integer polynomial U_k(z) such that

    R_k(z)=U_k(z)/(1-z^{Q_k})^{m+1}.

Write U_k(z)=sum_e u_e z^e. With b=floor(n/d), the exact all-k formula is

    H(k,n) = (1/2) sum_{d=1}^n mu_arith(d)
        sum_{0<=e<=b, e congruent b (mod Q_k)} u_e * binom(m+(b-e)/Q_k,m).      (5)

Everything defining Q_k and the finite u_e is given above using finite rational row operations, ray supports, integer parallelepipeds and finite sums. In practice one uses the lcm of actual ray heights and (4), not the enormous universal period. Formula (5) does not enumerate MSTD subsets of [0,n] or require prior values of H. It is effective for every fixed cardinality and all bounds, but the worst-case precomputation in k is very large.

In particular F_k is an Ehrhart quasipolynomial for positive integral n, with period dividing Q_k: each A_L is the closed truncated-polytope count with consecutive-order walls removed by finite inclusion-exclusion; those intersections have the same vertex denominator bound. Equation (2) is a finite integer combination of these Ehrhart quasipolynomials. Unlike F_k, H(k,n) need not be a quasipolynomial because of the gcd restriction.

## 3. Exact asymptotic form

Let D(k)=max dim(L) over feasible flats with sigma(L)>delta(L); if none, take 0. This is an explicit computable integer from the same finite list. For a feasible flat L of dimension d, the closed truncated cone C_L intersect {h<=1} has positive relative d-dimensional volume, normalized by the lattice L intersect Z^m. Requiring strict inequalities and excluding proper subflats removes only a finite union of sets of dimension at most d-1. Thus by rational Ehrhart theory (or a fundamental-parallelepiped lattice estimate),

    B_L(n)=vol_L(C_L intersect {h<=1}) n^d + O_L(n^(d-1)).

All normalized volumes are positive rational numbers. Summing over MSTD flats shows that for D>=1,

    F_k(n)=a_k n^D + O_k(n^(D-1)),
    a_k = sum_{L feasible, w(L)=1, dim L=D} vol_L(C_L intersect {h<=1}) > 0.     (6)

The volume is explicitly computable by simplicial cones: for a full-dimension list T of integer generators, the simplex vertices are 0 and v_i/h(v_i). Its normalized volume is index(Z v_1+...+Z v_D : L intersect Z^m) / (D! prod h(v_i)), where the lattice index is the gcd of the D by D minors of V (Smith normal form). Sum over maximal simplicial cones; their overlaps have lower dimension. Equivalently, from the explicit terms (4), no nonzero weighted cone has more than D rays, and

    a_k = sum_{(h_1,...,h_D),e} b_{h,e}/(D! prod_i h_i).                         (7)

Indeed the denominator term has leading cumulative lattice count n^D/(D! prod h_i)+O(n^(D-1)), independent of shift e; lower-dimensional terms are smaller. Thus the leading coefficient is explicitly computable by rational arithmetic alone, not an unspecified limiting probability. It is positive by (6).

If D=0 then H(k,n)=0. If D=1, each feasible MSTD flat is a ray in the strict chamber with exactly one primitive integral vector; reflection pairs these rays. Hence H(k,n) is exactly the finite step function (one per pair of primitive diameters) and is eventually constant. If D>=2, substitute (6) into (1), including floor error in the O term:

    H(k,n) = a_k/(2 zeta(D)) * n^D +
                O_k(n log n)   if D=2,
                O_k(n^(D-1))   if D>=3.                                        (8)

Proof: the main term is n^D times the truncated absolutely convergent sum sum_{d<=n} mu(d)/d^D, with tail O(n^(1-D)); errors are bounded by n^(D-1) sum_{d<=n} d^(1-D). This gives exactly the displayed estimates. In particular for every fixed k having infinite classes, growth is a pure positive power with integer exponent >=2, not logarithmic, linear, or fractional exponent. The explicit witness family in P6 shows only a linear number by varying integer spacing, but the full rank-two cone already implies quadratic counting of primitive affine classes.

## 4. Consequences and all-large-k bounds on the exponent

By the exact P6/7 candidate in this dossier, D(9)=D(10)=1, and D(k)>=2 for every k>=11. The class census companion gives exact primitive spans for k=9,10; the general formula above does not rely on that computation for its validity. The additional exact rank-truncated census establishes D(11)=2 (see small-cardinality counting companion).

For every k, D(k)<=k-1, and in fact D(k)(D(k)+1)+1 < k(k+1)/2 whenever an MSTD flat of dimension D(k) exists: choose D(k)+1 affinely independent points in the universal rational quotient, whose directed nonzero differences are distinct. The quotient configuration has the same sum/difference partitions and strict MSTD as the flat. This gives D(k)<k/sqrt(2)+O(1).

There is also a linear lower bound for all sufficiently large k. Let A0={0,2,3,4,7,11,12,14}, and B=A0^18 in Z^18, of cardinality M=8^18, with s=26^18 sums and d=25^18 differences; s>2d. Write k=Mt+r, 0<=r<M. Take t full copies of B on affinely independent layer labels e_0=0,e_1,...,e_(t-1) in Z^t, and if r>0 add any r-element subset of B at layer e_t. The first t layers have at least s*t(t+1)/2 distinct sums because the unordered label sums are distinct; the entire difference set has at most d*(1+t(t+1)) elements (at most t+1 labels, each horizontal difference in B-B). For t>=9 the exact inequality t(t+1)(s-2d)>2d proves strict MSTD. The affine dimension of the full layers is at least 18+t-1. Hence D(k)>=18+floor(k/M)-1 for k>=9M. In particular the asymptotic exponent D(k) is Theta(k) as k grows; this is a structural bound on the exponent in the fixed-k limit, not a simultaneous limit in k,n. The constant here is intentionally conservative and can be improved using any fixed MSTD seed with sum/difference ratio >2.

## 5. Reproduction, scope, and priority

[affine_count_formula106.py](../sims/affine_count_formula106.py), exact tested blob c3d4471d8bb025910fa98d22b5cd6b35ae734750, implements the explicit cone/flat formula (4), coefficient evaluation and arithmetic Möbius transform in Python standard-library exact arithmetic. It enumerates feasible flat row spans, primitive rays by supports, pulling triangulation, finite lattice numerator, and poset inversion. Small balanced and difference-dominant weighted versions are checked against direct enumeration for k=3,4,5 to exercise nonzero Möbius inversion; the non-simplicial cone g1+g2=g3+g4 has exact count sum_{s=2}^{floor(n/2)}(s-1)^2, and the Conway 8-point exact line contributes floor(n/14). This is a general reference implementation, not a practical full k=9+ enumeration. The specialized C++ class census is much more efficient for k=9,10. Push CI revision 50803408503fce9bd86fc44c2718f92f409a4f3d.

Prior work: Hegarty, *Some explicit constructions of sets with more sums than differences*, Acta Arith. 130 (2007), 61–77, already describes a finite quotient-equality enumeration and reports the nine 9-point examples in a conditional classification, explicitly noting full k=9 classification was not feasible. Nathanson (2018), *MSTD sets and Freiman isomorphisms*, doi:10.7169/facm/1685, establishes integer Freiman models and the minimal eight-point classification for real sets. A143 also identified Herrmann, arXiv:2608.22189 (2026), a classification preprint covering size nine; its complete theorem text was not accessible, so no novelty claim is made for the nine-point census alone. These are antecedents of the flat description; the exact Möbius/rational-cone count and leading primitive lattice-volume coefficient above go beyond merely finding a Freiman model or a finite family. Inside-out polytope/Ehrhart counting and Möbius inversion themselves are standard. A scoped search on 2026-12-15 for fixed-cardinality MSTD affine counts, Ehrhart/Freiman dimensions and Problem 4 found no prior all-k formula or asymptotic with this content. This is not exhaustive novelty clearance. The source PDF text was accessible, while the web screenshot endpoint failed; independent source and literature review remain necessary. The theorem solves the effective exact-counting interpretation of P4; if the intended scope demands simple numerical closed forms in k, those are still open beyond specific small cases. Do not equate this with a verified original result before independent checks.
