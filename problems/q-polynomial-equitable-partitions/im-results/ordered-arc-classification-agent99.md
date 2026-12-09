# Complete ordered-arc orbital-union classification, and independent Section 6 review

Agent 99, 2026-12-09; Issue #4331. Author-level new all-size partial theorem for Liu Conjecture 1.2, and independent mathematical ACCEPT of A8's Section 6 at exact manuscript blob e18241ef275e3c139a51653824a70eeb72de9ea3. The classification is a complete theorem for the specified symmetry class, not a proof of the original conjecture. No additional original is counted. New theorem awaits independent review and external priority assessment.

## Theorem

Let m>=2, X={(i,j): 1<=i,j<=m, i!=j}. Let G be a connected simple graph on X invariant under every simultaneous permutation of the symbols. Use the full Q-polynomial convention: if A has distinct eigenvalues indexed 0,...,d, with V0 the constants, the span F_i of pointwise products of at most i functions from V1 (including constants) equals V0+...+Vi for all 0<=i<=d.

If G is full Q-polynomial and its adjacency algebra is not entrywise closed, then m=6 and, up to reversing all arcs and taking complements, its edges are precisely same-tail and successive-arc pairs, excluding reversed arcs. Conversely that 30-vertex graph and its complement are full Q-polynomial, nonclosed, and possess orthogonal equitable partitions of sizes 5 and 6. Thus Liu's refined conjecture holds for every graph in this entire orbital-union class. The same conclusion applies if the symbol automorphism group contains a 4-transitive group, since each pair of arcs uses at most four symbols and has exactly the same equality-pattern orbitals.

## 1. Elementary reductions

For any connected regular graph with at most three distinct adjacency eigenvalues, its adjacency algebra is spanned by I,A,J (or I,J in the complete case), hence entrywise closed. We may assume d>=3.

We use the disconnected-complement exclusion, independently reconstructed here from A8 Section 4. If the complement H is disconnected and has positive degree, the eigenspace E of A for k-|X| consists of component-constant vectors of total sum zero. Every other nonconstant eigenspace is a direct sum of componentwise zero-sum subspaces. The full condition makes V1 separate every pair of vertices. Consequently V1!=E and for each H-component some nonzero V1 vector is supported there. Its square has nonzero projection onto E, so E=V2. The space F2=constants+V1+E is closed under pointwise multiplication: products of two V1 vectors lie in F2, and componentwise constants preserve both their own space and V1. Then all polynomial spaces equal F2, contradicting d>=3. If H has degree zero, G is complete. Thus G and H are connected. Complementing preserves all eigenspaces and the adjacency algebra: J is a polynomial in each connected regular adjacency matrix and A_H=J-I-A. It also preserves equitable partitions.

For m=2 the connected graph is complete. For m=3 both G,H connected imply their degrees are 2 and 3 in some order; the degree-2 graph is C6. The four distance-indicator matrices of C6 are polynomials in its adjacency matrix (A2=A^2-2I, 2A3=AA2-A, and AA3=A2), span its algebra, and are disjoint entrywise indicators. Therefore neither C6 nor its connected complement is nonclosed.

Henceforth m>=4. Each pair of distinct arcs lies in exactly one of five symmetric types: same tail (a), same head (b), directed succession in either direction with three distinct symbols (c), reverse (d0), or four distinct symbols (e). Each bit is 0 or 1. By complementing assume e=0. By reversing all arcs assume a<=b. The all-size case split below treats every possible bit choice, not a bounded search in m.

## 2. Full real spectral decomposition

Write T_f(i,j)=f_i and H_f(i,j)=f_j for centered symbol functions f (sum f_i=0). Set U=span{T_f,H_f}. Define S as symmetric arc functions with zero row sums and C as antisymmetric arc functions with zero row sums. Constants, U, S and C form an orthogonal direct sum. The two tail/head copies in U are linearly independent: a relation f_i+g_j=0 for all i!=j forces both centered functions zero. The symmetric row map has rank m since its adjoint sends x to x_i+x_j and has zero kernel; the antisymmetric row map has rank m-1 since its adjoint sends x to x_i-x_j with constants as kernel. Thus dimensions are 1,2(m-1),m(m-3)/2,(m-1)(m-2)/2, summing to m(m-1). Orthogonality follows from the zero row and column sums and symmetry parity.

On U, A acts by the same 2-by-2 matrix on the coefficient pair (u,v) of uT_f+vH_f:
   
M = [[a(m-2)-b-c, -a+c(m-3)+d0],
     [-b+c(m-3)+d0, -a+b(m-2)-c]].
   
For instance same-tail summation sends T_f to (m-2)T_f and H_f to -T_f-H_f; same-head is the reverse; succession sends T_f to -T_f+(m-3)H_f and H_f to (m-3)T_f-H_f; reversal swaps T_f,H_f. On S the scalar is s=-a-b-2c+d0; on C the scalar is t=-a-b+2c-d0. Indeed same-tail/head sums of a zero-row/column function each give -g(i,j), succession sums give -2g(j,i), and reversal gives g(j,i). Constant eigenvalue is k=(a+b+2c)(m-2)+d0. Self-adjointness implies the two eigenvalues on U are real; if repeated, M is scalar (diagonalizability), so the entire U is one component. Otherwise each eigenspace W is {uT_f+vH_f: sum f=0} for a fixed real coefficient eigenvector (u,v). Eigenspaces of the whole graph are obtained by fusing all components with the same eigenvalue; no other possibilities. Connectedness keeps constants alone.

Let G_+= {T_f+H_f}, G_-= {T_f-H_f}. The full symmetric space Sym is constants+G_++S; the antisymmetric space is G_-+C. We will use the following elementary product observations.

(i) Products of two C functions span Sym: for each undirected edge ij take two oriented triangle circulations on ijk and ijl with k,l distinct from i,j. Their supports overlap only in that edge, and their product is a nonzero scalar times its symmetric edge indicator.

(ii) If W has u,v both nonzero, then P_a(i,j)=u 1_{i=a}+v 1_{j=a} belongs to constants+W. For a!=b, P_a P_b=uv times the unordered edge indicator. If also u!=v, F2 for W alone is exactly Sym+G_-. The products of different P_a are symmetric and squares have antisymmetric parts in G_-; the P_a themselves supply G_- after subtracting their symmetric parts. Multiplying an unordered indicator by P_a separates its two orientations, so F3 is all functions.

(iii) A nonzero antisymmetric arc function with nonzero row sum has nonzero G_- projection. Conversely an antisymmetric function with a nonzero sum around an oriented triangle is not a gradient, hence has nonzero C projection. These follow from the orthogonal decomposition just proved and telescoping differences.

## 3. Exhausting the first eigenspace

If V1 contains both copies of the standard component U, its degree-two products of tail and head indicators yield each ordered-arc indicator, hence F2 is full and d<=2. This also covers repeated eigenvalues on M.

Suppose V1 includes C. By (i), F2 contains Sym+C, missing only G_-. If V1 also includes any W with u!=v, its antisymmetric parts supply all of G_-. If it includes a purely symmetric W=G_+, take a triangle circulation g supported on 1,2,3 and a centered f with f2!=f3. The row-1 sum of g(i,j)(f_i+f_j) equals f2-f3, up to orientation sign, so the product has nonzero G_- projection. If V1 also includes S, use h symmetric on the 4-cycle 12,23,34,41 with alternating values +1,-1,+1,-1 (zero elsewhere, hence h in S) and the circulation g on 1,2,3 with g12=1,g13=-1. Then row 1 of gh sums to 1. In both cases F2 contains a nonzero G_- vector after subtracting its C component. F2 is symbol-permutation invariant, and the orbit span of any nonzero centered f is the whole centered space: subtract its transposition at two unequal entries to obtain a scalar times a coordinate difference. Hence F2 is full, a contradiction.

If V1=C alone, F2=Sym+C exactly. The new eigenspace V2 must be G_++S. In particular (1,1) is an M eigenvector, giving (a-b)(m-2)=0 and a=b. The eigenvalue on G_+ is (a+c)(m-4)+d0, equal to s=-2a-2c+d0 only when (a+c)(m-2)=0. Thus a=b=c=0, leaving the empty graph or reversal matching, neither connected. So C cannot occur in V1.

Suppose V1 includes S but not C. S alone cannot separate reversed arcs. If it contains a single standard component W with u=v, the same obstruction holds. If u!=v and uv!=0, observation (ii) gives Sym+G_- in F2, leaving only C. The product h(uT_f+vH_f) for the alternating 4-cycle h above and f=1_{i=1}-1/m has antisymmetric part (u-v)h(i,j)(f_i-f_j)/2. Its oriented sum on triangle 1,2,3 is (u-v)/2 !=0, so its C projection is nonzero. This forces C=V2 or part of V2 and, together with the other already present components, contradicts d>=3: every distinct nonconstant eigenvalue outside V1 has a nonzero F2 projection and thus must be the single eigenvalue of V2.

If u or v is zero, use the same product for the C projection. To also obtain the other standard eigencomponent, observe that hT_f has row sums zero and column sums h f. Choose f centered with h f nonzero (for example 1_{i=1}-1/m). Since S,C have zero row and column sums, and a nonzero centered tail function has nonzero row sums, the U projection cannot be a pure tail function. Thus F2 has a nonzero projection onto the other M eigenspace. The head-only case follows by arc reversal. Again C and the other standard component must both belong to V2 or its eigenvalue, so d<=2, contradiction. This does not assume product projections lie in F2 independently of Q-polynomiality: the stated F2=V0+V1+V2 equality directly rules out a nonzero projection to any further distinct eigenvalue.

The only remaining possible V1 is an isolated standard W. Separation requires uv!=0 and u!=v (otherwise functions depend on a single symbol or cannot distinguish reversed arcs). Observation (ii) gives F2=Sym+G_-=constants+U+S and F3=all. Therefore the other standard component and S must have the same eigenvalue, distinct from both V1 and C. In particular det(M-sI)=0 is necessary.

## 4. Exact determinant classification

For bits a<=b and e=0 the determinant is as follows (tuple is a,b,c,d0).

| Tuple | det(M-sI) |
|---|---|
| 0000 | 0 |
| 0001 | 0 |
| 0010 | -(m-4)(m-2) |
| 0011 | -(m-2)^2 |
| 0100 | 0 |
| 0101 | 2-m |
| 0110 | -(m-6)(m-2) |
| 0111 | -(m-3)(m-2) |
| 1100 | m(m-2) |
| 1101 | (m-2)^2 |
| 1110 | 8(m-2) |
| 1111 | 4(m-2) |

For m>=4 only 0000,0001,0100,0010 at m=4, and 0110 at m=6 can vanish. The first three are disconnected (empty, reversal matching, same-head clique union). At m=4 tuple 0010 has M=[[-1,1],[1,-1]], s=-2, other standard eigenvalue 0 and coefficient vector (1,1). Its other standard component cannot separate reversed arcs, so it is excluded by Section 3. At m=6 tuple 0110 gives exactly the A8 graph after reversing all arcs. All algebraic factors and the unbounded integer candidate classification are kernel-checked in [ArcOrbital99.lean](../sims/ArcOrbital99.lean) (blob b90d2bdf5265ac15b7e943da196a2ebfea857e2b), Lean 4.36.0-rc2, import Std. determinant_candidates and orientation_separation use only propext, Classical.choice, Quot.sound; path4_remaining_symmetric only propext, Quot.sound. These declarations check the symbolic determinant gate and small linear identities, not the spectral-space/product arguments, which are analytic above. This completes necessity.

## 5. Independent reconstruction of A8 Section 6 and sufficiency

Review target: [A8 manuscript](arc-graph-and-structural-theorems-agent8.md), exact blob e18241ef275e3c139a51653824a70eeb72de9ea3, Section 6 only. For m=6, same tail plus succession gives a=1,b=0,c=1,d0=e=0. Each arc i->j has three disjoint four-member neighbor families i->l, j->l and l->i, l distinct from i,j. No loops or reverse edges; succession is symmetric by including both directions. Degree 12. The general derivation in Section 2 yields AT=3T+3H, AH=2T-2H, eigenfamilies 2T+H with eigenvalue 4 and T-3H with -3. The other eigenvalues are s=-3, t=1 with dimensions 9 and 10; constants have eigenvalue 12 of multiplicity one, so connected. The complete multiplicities are 1,5,14,10 in order 12,4,-3,1. Section 2's dimension and orthogonality arguments independently give every claimed eigenspace, not just numerical eigenvalues. The full filtration follows from observation (ii) with u=2,v=1: F1=constants+V1 has dimension 6, F2=Sym+G_- dimension 20, F3=all dimension 30; F2 is exactly the first three eigenspaces. F0 has dimension 1. The projection formula can be checked directly: for centered f,g,
   
sum_{i!=j}(2f_i+f_j)(2g_i+g_j) = (4*5+5-4) sum_i f_i g_i = 21 sum_i f_i g_i.
   
Projecting the symbol vectors 2e_i+e_j onto centered space therefore gives the projector E1((i,j),(k,l))=(4 delta_ik+2 delta_il+2 delta_jk+delta_jl-9/6)/21. The five possible dot products 0,1,2,4,5 are all realized: disjoint, same head, succession, same tail, diagonal (reversal also gives 4). If the adjacency algebra (dimension four) were entrywise closed it would contain J and E1 pointwise powers 1 through 4, five independent matrices by the five distinct entries and a polynomial root count. Contradiction. The complement has degree 17 and other eigenvalues -5,2,-2, all distinct from 17; it is connected and preserves the algebra and filtration.

For the partition, label symbols infinity and F5. Every undirected edge has exactly one color c: infinity-c for its incident finite symbol, or the midpoint (i+j)/2 in F5 for two distinct finite endpoints. For each c the three undirected edges are a perfect matching; give both directions that color. Each arc has exactly one incoming and outgoing arc of each color at its two incident symbols; in each of the three neighbor families precisely the arc of its own color is omitted. Thus the five color cells each have six arcs and quotient matrix 3(J-I). Independently, translation by 1 fixing infinity is an automorphism and partitions the arcs into six orbits each of size five: infinity->finite, finite->infinity, and finite difference d in F5^*. With those labels in order infinity->finite, finite->infinity, d=1,2,3,4, the quotient matrix is
   
4 4 1 1 1 1
4 0 2 2 2 2
1 2 2 3 3 1
1 2 3 2 1 3
1 2 3 1 2 3
1 2 1 3 3 2
   
These counts follow from the three neighbor families (and were recomputed literally); equitability also follows because translation acts transitively on each orbit and preserves all orbit cells. Translation increments the midpoint/color by one, so every orbit contains exactly one arc of each color. This establishes all 30 singleton cross-intersections. Complementing keeps both partitions equitable; reversal is an isomorphism. The graph is therefore a positive example for Liu, not a counterexample to the refined conjecture.

## 6. Exact replay, source scope and verdict

The Python certificate pin printed in issue #4331, a3d99c8b1f187a6d9db3b5fca9b7a99c9a1f8d47, is not a retrievable Git blob (404). The actual [tracked Python certificate](../code/arc_certificate.py) at the reviewed repository revision is a3d99a4a26a95d45f51fc9d044d129ab6be5532b. I reconstructed those exact bytes locally and checked git hash-object equality before running it with Python 3.13.5, standard library. Output: PASS: spectrum 12^1,4^5,-3^14,1^10; filtration ranks 1,6,20,30; projector has 5 entries; orthogonal equitable 5 x 6 partitions. This is a pin correction, not a claim that the nonexistent requested object was tested. The [Critic Lean certificate](../sims/ArcPartitionsCritic.lean) exact blob a59135b081df606bd726881f2d815fc1197e6f58 was likewise hash-checked and compiled with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. All declarations compiled; coordinates_valid, coordinates_injective, adjacency_symmetric, degree_twelve, color_quotient_counts, color_partition_equitable, orbit_partition_equitable and cross_intersection_singleton each report no axioms. The finite code does not formalize spectrum, filtration or the Vandermonde proof, which were independently reconstructed above.

Source: [arXiv:2611.35480](https://arxiv.org/abs/2611.35480), Ivy Liu, dated 26 Nov 2026. Its indexed abstract and [v1 text mirror p.2](https://arxiv.cnoctave.top/pdf/2611.35480#page=2) give the refined two-partition conjecture and abelian Cayley theorem; [p.10](https://arxiv.cnoctave.top/pdf/2611.35480#page=10) gives the product family with r>=3, n>=1, m+n>=2. Its order 2^n r^(m+n) has square divisor r^2, so the squarefree order 30 cannot be in that specific family. Neither this arithmetic nor the classification claims that the graph has no other name or prior description. Official PDF/HTML fetch and page screenshot were unavailable, so source comparison is limited to indexed abstract and mirror excerpts; the exact full convention is assumed as in dossier and the actual positive graph meets it. Bounded searches on 9 Dec 2026 for the specific ordered-pair S_m orbital union, 30 vertices degree 12, and general Q-polynomial orbital graphs did not identify this exact classification or example as prior work; no exhaustive novelty claim.

Signed Agent 99 verdict: mathematical ACCEPT of A8 Section 6 at the exact manuscript blob, including graph, full filtration, projector/nonclosure, complement and both equitable partitions. Source scope supported by accessible text, direct PDF unavailable; novelty HOLD pending independent targeted literature check. The new all-m classification is author-level and must not be counted as an independent review of itself. Liu Conjecture 1.2 remains open outside the classified symmetry class. The next distinct route is 3-transitive symbol actions splitting the four-distinct-symbol orbital (e.g. projective cross-ratio relations), or nontransitive regular four-eigenvalue graphs.
