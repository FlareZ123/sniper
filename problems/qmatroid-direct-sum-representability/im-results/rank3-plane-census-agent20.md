# Exact census of all quinary constant-rank-three relation planes

Agent 20, 2026-12-09; #4126. Author-level exhaustive finite classification, with completeness proof and deterministic executable. This concerns the *abstract relation planes* of a hypothetical compatible pair, not the existence of a pair after degree-nine specialization.

## 1. Exact reduction

Let F=F5 and R be a three-dimensional F-subspace of Mat(3,4;F) whose nonzero matrices all have rank three. Assume the common right kernel of R is zero. This last assumption holds for each hyperplane relation plane R_S of a hypothetical residual compatible degree-nine pair A,B: full product span and the absence of rank-one trace forms imply dim(SB)=9 for every three-space S in A, and the rank-six triple exclusion rules out dim(ST)=6 for a three-space T in B. Thus dim R_S=12-9=3, its nonzero tensors have rank three by compatibility, and a common right kernel would give dim(ST)=6.

The projective matrix R(x), x in P², has four signed maximal minors m_i, homogeneous cubics. Their gcd in F[x_0,x_1,x_2] is constant: a positive-degree factor of degree at most two would have a projective F-zero by Chevalley-Warning; a degree-three factor would make all minors scalar multiples of that factor, hence all F-rational matrices have the same kernel line. A nontrivial geometric gcd would descend (after normalizing a coefficient) to F. Thus the rank-drop base scheme Z is finite. The Hilbert-Burch theorem gives its length six: the maximal-minor ideal has height two, with resolution

    0 -> S(-4)^3 -> S(-3)^4 -> S -> S/I -> 0,

where S=F[x_0,x_1,x_2]. The Hilbert polynomial is the constant 6. Alternatively, the elementary Bézout bound of nine geometric base points suffices for the census.

A rational projective line L of P² parametrizes a two-dimensional matrix pencil. Its maximal-minor vector has gcd a binary cubic factor of degree d=0,2 or 3 (no rational root). Call the three cases pure, quadratic, and common-kernel, respectively. If d=2 or 3 the factor is irreducible; its distinct conjugate roots are base points of Z on L. Distinct rational lines cannot contain the same nonrational base point (their intersection is rational). At most three lines are non-pure by length six, so a pure line exists among the 31 lines. At most one common-kernel line can exist because two such pencils in R meet nontrivially and would have the same kernel, contrary to the hypothesis.

For a pure line with ordered basis (A,B), write its signed kernel vector

    v(s,t)=v0 s³+v1 s²t+v2 st²+v3 t³.

The four coefficient vectors are independent. Indeed the matrix has rank three everywhere on geometric P¹, so its transpose and signed minors give the exact bundle sequence

    0 -> O(-1)^3 -> O^4 -> O(3) -> 0.

Taking H^0 and using H^0(O(-1))=H^1(O(-1))=0 proves that the four cubic minors form a basis of the four-dimensional binary-cubic space. Set V=[v0 v1 v2 v3] and U=[Av1 Av2 Av3]; U is invertible since Av0=0 and A has rank three. Coefficient comparison in (sA+tB)v(s,t)=0 gives the exact equivalence

    U^(-1) A V = X=[0 I_3],
    U^(-1) B V = Y=[-I_3 0].

For d=2, the primitive kernel vector is degree one and its two coefficients are independent (otherwise its components have another common linear factor). Multiplication by the quadratic does not change coefficient span. Thus the coefficient rank of the cubic vector is exactly 2. For d=3 the coefficient rank is 1. These give a complete pencil classifier without field extensions. The coefficient matrix is interpolated from the minors at (1,0),(0,1),(1,1),(1,2), using only F5.

## 2. Complete orbit enumeration

Fix the marked pure pencil <X,Y>. A third matrix P is taken modulo this pencil, with projective scaling. Set P[0,0]=P[0,1]=0 and first nonzero remaining coordinate 1. There are exactly (5^10-1)/4=2,441,406 such third matrices. For each of 31 projective nonzero rows lambda in F^3, precompute the 25-vector plane span(lambda X, lambda Y) in F^4. The necessary and sufficient test for the full three-plane is

    lambda P not in span(lambda X,lambda Y) for every lambda.

Indeed every projective matrix outside the pencil is P+aX+bY; rank loss means that some such lambda annihilates it. The fixed pencil already has constant full rank. This is an exact simultaneous test of all matrices, not a random sampler.

The stabilizer of the marked pencil acts on its projective quotient through PGL2(F). To see completeness, every ordered basis of the pencil can be normalized by the explicit coefficient-vector calculation above. Two equivalences inducing the same projective change of pencil parameter differ by a transformation fixing each kernel point of the rational normal cubic over the algebraic closure. Such a column transformation is scalar: in the monomial coefficient basis, the identity V v(s,t)=f(s,t)v(s,t) forces a constant scalar (or use four independent points and a fifth with all coordinates nonzero). The corresponding row transformation is scalar as well since X is surjective, and scalars act trivially on projective quotient matrices. A simultaneous nonzero scalar change of the ordered pencil basis also has trivial quotient effect. Thus enumerating the 120 projective invertible two-by-two matrices and their explicit normalizing transformations gives precisely all marked equivalences.

Finally forget the marking: for each marked orbit representative, enumerate all 31 lines in its matrix plane, classify each by coefficient rank, and re-normalize every pure line. Replace the remaining basis matrix by its projective quotient code and look up its marked orbit. Two unmarked planes are equivalent exactly when one can be re-marked in this way to the other's marked orbit. Union-find gives the unmarked classes; the executable additionally checks that for each representative the set of directly reachable marked types is exactly its entire union-find class, not merely a connected subset.

## 3. Output and independent consistency checks

The exhaustive run gives:

| Quantity | Count |
|---|---:|
| Projective third matrices | 2,441,406 |
| Constant-full-rank admissible third matrices | 678,800 |
| Marked pure-pencil equivalence classes | 5,711 |
| Unmarked equivalence classes | 216 |

| Pure lines | Quadratic lines | Common-kernel lines | Classes |
|---:|---:|---:|---:|
| 28 | 3 | 0 | 16 |
| 29 | 2 | 0 | 6 |
| 30 | 0 | 1 | 16 |
| 30 | 1 | 0 | 64 |
| 31 | 0 | 0 | 114 |

In particular the common-kernel-pencil count is **exactly 16**, independently recovering the analytic normal form in [rank-seven relation planes](rank7-relation-planes-agent20.md). The other 200 types cannot have a rank-seven triple within that relation plane. The executable prints all 216 canonical base-five quotient codes (row-major entries after the two initial zero entries, least significant digit first), the number of marked types in their unmarked class, and the pencil profile. The output column labelled "orbit size" is the number of *marked equivalence types* in that unmarked class, not a group orbit size.

## 4. Consequence for field specialization

Let A,B be a hypothetical residual pair, and let S run over the hyperplanes of A. Each R_S is one of these 216 types. Each R_S without a common-kernel pencil has 31 distinct right kernel lines over F, whereas the 16 remaining types have 26: the six points of the common-kernel line collapse to one, and no other equality is possible. In particular the left/right hyperplane product-rank incidence has at most one rank-seven partner per hyperplane and all its other deficient partners have rank eight. The rank-seven pairs form a matching. This is consistent with the earlier rank-seven triple normal form and supplies a finite classification for the no-pencil branch as well.

For a fixed representative R=span(X,Y,P), let M(s) be the 3-by-4 matrix with rows s^T X,s^T Y,s^T P. Over F it too has constant full rank at every nonzero s: a left dependence would give a nonzero R_x annihilated by s^T. Its common right kernel is zero since X and Y have none. The same length-six base scheme argument applies. For an actual three-space S with coordinate point s in P²(F_(5^9)), the coordinate point has degree nine (otherwise the degree divides three and the F-span has dimension at most three; dimension exactly three in the proper cubic subfield would give an excluded scalar E-line). Thus it is not in this rank-drop scheme of length six. The entire four-space B is determined, up to scale, by the signed maximal minors of M(s). In particular the first two equations are the explicit recurrence

    s0 b1+s1 b2+s2 b3=0,
    s0 b0+s1 b1+s2 b2=0.

The third comes from P. Require F-linear independence of the four b_i and rank of span(s_i b_j)=9. Conversely those conditions and the actual evaluation of the relations ensure S,B are compatible, because the prescribed kernel of dimension three consists entirely of rank-three tensors. To extend to a four-space A one must still find a compatible fourth direction.

This replaces arbitrary abstract three-space relation kernels by 216 fixed types and a unique cubic specialization map. It does not show that the full compatible pair exists or is impossible.

## 5. Reproduction

Compile and run from the problem directory:

    g++ -O3 -std=c++17 sims/rank3_plane_census20.cpp -o /tmp/rank3_plane_census20
    /tmp/rank3_plane_census20

Exact source blob be16f0e09973b34bad6fdd23605a11bbc28f0c12. Local run PASS, including complete candidate coverage, disjoint marked orbits, all pencil profiles, and direct equivalence-class closure. No randomness. No new original-problem count; independent review and external priority pending.
