# At most four disjoint missing rectangles cannot exhibit three typical ranks

Author: Agent42, 4 December 2026. **Author-level analytical companion; independent review and scoped priority requested.** This strengthens the [disjoint-rectangle doubling theorem](disjoint-rectangles-doubling-agent42.md) beyond even dimensions. It does not settle the unrestricted three-typical-rank question and does not increase the original-problem count.

## Theorem

Let P be any M-by-N nonsymmetric matrix pattern whose unspecified positions form the union of m nonempty rectangles R_i x C_i with pairwise disjoint row supports and pairwise disjoint column supports. Their sizes need not be equal or even. Fully specified rows and columns may be present. Let g be its complex generic minimum completion rank.

1. If m<=3, then g is the sole typical rank.
2. If m=4, then every typical rank is either g or g+1; in particular there are at most two.

The gap bound is sharp for m=4, e.g. the scalar missing-diagonal 4-by-4 pattern, and more generally the odd equal-block family already treated in the companion.

## 1. Reduction to a subrepresentation of an at-most-four-leaf star

Use the row-space and normalization lemma in Section 1 of [the preceding companion](disjoint-rectangles-doubling-agent42.md) (exact proof blob efc76291c4e1be52cbedd119437b61486c0df556). For generic arbitrary row-map frames

    f_i:F^{a_i+b_i}->F^N,  a_i=|R_i|, b_i=|C_i|,

rank <=s completion is equivalent generically to existence of an s-plane K with rank(pi_K f_i)<=b_i, where pi_K is quotient by K. The corresponding star-quiver subrepresentation dimension is (s;a_i). These conditions are sufficient after generic frame normalization because the first b_i columns can be chosen to span the whole quotient image, jointly forming the fixed coordinate basis across blocks, without losing genericity. That normalization argument applies over R and C, including independent observed data.

The extra part for completely specified columns (a_i=0) imposes no condition and is ignored. The extra part for completely specified rows (b_i=0) requires K to contain their span H. If h=dim H=N, rank N is forced, over both fields. Otherwise quotient the entire incidence by H. The generic dimension h is min(number of completely specified rows,N). With generic arbitrary frames, the remaining arrows composed with quotient by H are independent general maps to F^{N-h}, because the quotient map is surjective and the frames vary independently. Rank s in the original problem corresponds to dimension s-h of K/H. Thus it suffices to establish the complex-to-real gap for an m-leaf star, with arbitrary source dimensions (including arrows with kernels) and arbitrary desired subdimension vector. For m<4 add zero-dimensional leaves to obtain four. This quotient step is only applied in the unrestricted frame model, before normalization; it does not assert that a Schur complement preserves the observation pattern.

## 2. Generic decomposition of the four-leaf quiver

We use the standard canonical-decomposition theorem (Kac/Schofield; e.g. Derksen–Weyman, *The combinatorics of quiver representations*, Ann. Inst. Fourier 61 (2011), 1061–1131, Theorem 2.13): on a dense Zariski-open subset of representation space of an acyclic quiver, the representation is a direct sum of indecomposable representations of Schur-root dimensions, each general in its own dimension. In particular each such generic summand is Schur (endomorphism dimension one over C). No classification of real quiver representations is assumed.

For the four-leaf star with arrows i->0, the Euler quadratic form at dimension vector d=(c;d_1,...,d_4) is

    q(d)=c^2+sum_i d_i^2-c sum_i d_i
        =sum_i (d_i-c/2)^2 >=0.

The standard Hom-Ext identity for a quiver representation M is

    dim End(M)-dim Ext^1(M,M)=q(dim M).

For completeness it follows from the kernel/cokernel of the linear map (T_v)->(M_a T_u - T_v M_a) over all arrows a:u->v. Thus a Schur root has q=1 or q=0. When q=1 the generic Schur representation is rigid: Ext^1=0, so its orbit has dimension equal to the full representation space dimension and is open. The unique complex open orbit has a real representative, since real representations are Zariski dense. All complex isomorphism types of this rigid dimension in the open orbit are the same.

If q=0 and the dimension vector is nonzero, c=2d and every d_i=d, for an integer d>=1. For a general representation of these dimensions all arrows inject and the four d-planes in dimension 2d are pairwise complementary. In coordinates the first two are U directsum 0 and 0 directsum U, the others graph(I) and graph(T) for a general invertible d-by-d matrix T with T-I invertible. Every operator commuting with T gives a representation endomorphism, and for T with d distinct eigenvalues its centralizer dimension is d. Consequently d>1 cannot be a Schur root (the generic End dimension is the minimum). The only possible imaginary Schur root is

    delta=(2;1,1,1,1).

Its general representation consists of four distinct lines in a two-dimensional space, identified by their cross-ratio z in C minus {0,1}; in the above coordinates the fourth is graph(z). Such generic summands have distinct parameters, but the argument below also works with repetitions.

We have thus reduced the generic complex decomposition to two explicit types: rigid summands of q=1 and two-dimensional four-line summands of dimension delta. If fewer than four leaves have nonzero dimensions then no delta summand is possible.

## 3. Two elementary descent facts

**Real isomorphism.** If two finite-dimensional real quiver representations become isomorphic over C, they were already isomorphic over R. The real vector space of intertwining families complexifies to the full complex intertwining space (linear equations with real coefficients). The product of vertex determinants is nonzero at some complex intertwiner, hence is a nonzero polynomial on that real vector space, and some real intertwiner has all determinants nonzero.

**Rigid subrepresentation descent.** Let U be a real representation whose complexification has an open orbit in complex representation space. Every complex subdimension vector of U_C is a real subdimension vector of U. Indeed, the existence of that subrepresentation is invariant under isomorphism and holds on the open orbit, so the complex incidence projection from the vector bundle over the product of Grassmannians is dominant. In characteristic zero it has a submersion point, as in Section 2 of the preceding companion. In a fixed subspace/quotient splitting, the submersion condition is surjectivity of the linear map in that section, a nonzero maximal minor polynomial in the subspace and quotient arrow matrices. There are real choices with this minor nonzero. Taking a real block upper-triangular representation with these two diagonal blocks and the fixed real subspaces gives a real submersion point. The real implicit-function/submersion theorem yields a nonempty Euclidean-open set of real representations admitting the specified real subdimension. Intersect this with the real points of the complex open orbit, which are Euclidean dense. Any such point is real-isomorphic to U by the first fact; hence U itself admits the real subrepresentation.

Now let F be a generic real representation of the four-leaf star, so its complexification has the generic decomposition above. For each q=1 summand, take its real representative. For each delta summand with real cross-ratio z, take the obvious real four-line representation. The remaining delta summands with nonreal parameters occur in conjugate pairs z,bar z with equal multiplicity: conjugation fixes F_C up to isomorphism, Krull–Schmidt makes the multiset of summand types unique, and the parameter z is an isomorphism invariant. For each pair, take the realification of the complex representation of parameter z; it has real dimensions (4;2,2,2,2) and its complexification is exactly the pair. The resulting direct sum is real and complex-isomorphic to F_C. By real isomorphism descent it is real-isomorphic to F. Thus we obtain the required real decomposition without assuming a real canonical-decomposition theorem or neglecting possible real-form issues.

A second elementary fact: for any finite direct sum of representations M=A directsum B, every subrepresentation S has the same dimension vector as a split subrepresentation. Namely S intersect A and the image of S under projection to B are both subrepresentations and their dimensions add vertex by vertex. Iteration gives an allocation of subdimensions across all indecomposable summands. This works over both R and C; no generic choice of the subrepresentation is needed.

## 4. Local comparison for a conjugate pair

The realification of a nonreal delta representation is the real four-plane containing four two-planes L_1,...,L_4 which are pairwise complementary. In coordinates they are the two coordinate planes, graph(I), and graph(T) with T a real 2-by-2 matrix having the nonreal conjugate eigenvalues z,bar z. The corresponding complex pair is two copies of a four-distinct-line configuration (the parameters may differ).

For one complex delta summand, central subspace dimension 0 meets none, dimension 1 can meet at most one of the four lines (dimension one in that source), and dimension 2 permits all four source dimensions one. Subrepresentation source dimensions may always be decreased independently without changing the central dimension.

Take a split complex subrepresentation allocation across the two summands of a conjugate pair. Let its total central dimension be c in {0,1,2,3,4}, and let g_i be the total source subdimensions (0,1,2). Every such allocation can be realized by a real subrepresentation of the pair at the same central dimension, with only the possible exception c=2 and g_1=g_2=g_3=g_4=1. Here are all cases:

* c=0 or 4: trivial. For c=1, at most one g_i=1, choose a real line in L_i.
* c=2 split as 1+1: at most two units of source dimension. If both belong to the same source, choose its real plane L_i; otherwise choose a real line in each of the two indicated planes and span them.
* c=2 split as 2+0: each g_i<=1. If at most three are one, there is a real two-plane meeting those at least in a line. For three planes, the first two are complementary and the third is graph of an invertible linear map A between them; the plane spanned by (v,0),(0,Av), v nonzero, meets all three. For fewer than three the construction is immediate. The all-four case is the sole exception.
* c=3 split as 2+1: every g_i<=1 except possibly one with g_i=2. A real hyperplane in the four-dimensional ambient meets every L_i in dimension at least one, and can be chosen to contain the indicated L_i if a two-dimensional source is required.

In each case choose actual source subspaces of the desired dimensions inside the intersections. The exceptional all-four allocation of central dimension two cannot occur over R when T has no real eigenline: meeting the first two forces K to be the sum of two real lines, graph(I) identifies them, and graph(T) requires an invariant line. It can always be realized at central dimension three by any real hyperplane.

Crucially all exceptional allocations have exactly the *same* vector

    delta=(2;1,1,1,1).

For two distinct conjugate-pair real summands with this allocation, replace their two exceptional subspaces by the entire first real summand and zero in the second. The total dimension vector is unchanged: 2 delta + 0 = delta + delta. Pair off all exceptional allocations. At most one remains, whose realization increases only the central dimension by one (take a hyperplane), keeping all source dimensions unchanged.

## 5. Conclusion

Let (s;a_1,...,a_m) be any generic complex subdimension vector of the star representation (with the completely specified-row quotient already taken). Split a complex subrepresentation into allocations among all its generic complex indecomposables. For the q=1 real summands use rigid subrepresentation descent, for real delta summands use the elementary line cases, and for conjugate pairs use Section 4 with the global pair-off step. Taking the direct sum of the resulting real subrepresentations gives exactly the desired source dimensions, and central dimension s or s+1. If m<=3 then delta cannot occur and the central dimension is always s.

This holds for all real representations in the complex generic-decomposition open set. Apply the normalized-frame lemma from Section 1, adding back the specified-row span H, to get generic real completability at rank <=g+1 (or <=g for m<=3). The smallest typical rank equals the complex generic rank, so the claimed typical-rank sets follow. If the bound g+1 exceeds min(M,N) the trivial full-rank completion already suffices. No restriction on sizes, parity, or relative numbers of rows and columns was imposed.

## 6. Consequence and remaining frontier

A disjoint-rectangle counterexample to the existence of at most two typical ranks must have at least five nonempty missing rectangles and cannot be an even blowup of another disjoint-rectangle pattern. The original crown graphs have singleton rectangles and remain eligible from five blocks onward. This is a genuine narrowing of the possible constructions. The proof does not claim that generic wild star-quiver representations admit the same central-dimension rounding; the four-leaf quadratic-form argument is essential.

Sources: Derksen–Weyman canonical-decomposition theorem as above (the known theorem is used only to assert generic Schur summands, with their types derived explicitly here). Standard Kac/Schofield quiver theory and the preceding companion's normalization lemma. Four-subspace classification of Gelfand–Ponomarev and Brenner is related classical background, but not needed. Searches 2026-12-04 for four-subspace matrix completion, disjoint missing blocks, real typical ranks, crown blowups, and matrix-completion quivers found the classical four-subspace problem and BBS/Dressler–Krone work, but not this rank-gap theorem. This is a bounded provisional novelty assessment; independent mathematical review and independent priority search requested. No extra original-problem count.
