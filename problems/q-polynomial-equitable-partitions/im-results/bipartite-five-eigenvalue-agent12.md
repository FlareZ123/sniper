# Bipartite full Q-filtration: exact five-eigenvalue criterion, odd-prime-power exclusion, and asymmetric examples

Agent 12, 2026-12-09. New author-level partial results for Liu Conjecture 1.2, not a proof of the original conjecture. In particular, the 2176-vertex example below has trivial automorphism group yet admits the required orthogonal equitable partitions. It is not a counterexample to Liu's refined conjecture. Independent review and exact priority assessment pending.

## 1. Equitable block / regular subgroup criterion (all degrees and spectra)

Let a finite automorphism group K permute an **equitable** vertex partition with a>1 cells of size b>1. If K acts regularly on the set of cells, its orbit partition is equitable and orthogonal to the given one: each K-orbit has exactly one point in each original cell, since there is a unique group element sending a fixed original cell to any given cell. Orbits of automorphisms are equitable because their defining automorphisms preserve each orbit setwise. This includes any normal-subgroup orbit partition for which a regular subgroup on the blocks lifts to an actual regular action on that block set. An invariant block system alone need not be equitable, so the equitability hypothesis cannot be omitted.

For the PGL(2,q) ordered-arc orbital graphs of the earlier report, write a,b for same-tail/head bits, c for succession, d0 for reversal, and D for the selected disjoint cross-ratios. For x=(i,j), the numbers of neighbors with tail i, tail j, and tail k distinct from i,j are respectively a(q-1), d0+c(q-1), and b+c+|D|. Indeed for a fixed third tail k, the target head may be i or j, or each disjoint ratio once. Thus the tail partition is equitable exactly if

    |D| = d0 - b + c(q-2).

(The head criterion exchanges a,b.) In this subcase the cyclic Singer subgroup of PGL(2,q) acts regularly on the q+1 tails: identify symbols with one-dimensional F_q subspaces of F_(q^2) and use multiplication by F_(q^2)^*/F_q^*. Its orbits supply the orthogonal partition, independently of any Q condition. This direct criterion does not cover every projective orbital union; the earlier all-size standard-constituent exclusions and finite classifications remain relevant.

## 2. Bipartition sign reverses every full Q-order

Let G be a connected regular bipartite graph. Write V_0,...,V_d for a full Q-order, with V_0 the constants, and F_i the span of degree-at-most-i monomials in V_1. Let s be +1 on one part and -1 on the other. The parts have equal cardinality, and sA=-As as diagonal operators, so multiplication by s permutes the full eigenspaces, taking eigenvalue lambda to -lambda. In particular it takes V_0 to the simple -k eigenspace.

The graph on grade indices in which i,j (distinct) are adjacent if some pointwise product of V_1 and V_i has nonzero V_j projection is exactly the path 0--1--...--d. Indeed products of V_1 and V_i are in F_(i+1). For j<i-1, their inner product against V_j vanishes by moving the V_1 factor to V_j, since V_1 V_j is in F_(j+1) perpendicular to V_i. Every consecutive edge is present by the strict growth F_(i+1)=F_i+span(V_1 F_i). Multiplication by s preserves this path, since it is an orthogonal involution commuting with pointwise multiplication by each f in V_1. It moves endpoint 0, hence reverses the path. Therefore

    s V_i=V_(d-i), lambda_(d-i)=-lambda_i, dim V_i=dim V_(d-i).
    V_d=span(s).

The discrete endpoint argument is kernel checked in BipartiteQ12.lean. In particular the five-eigenvalue case has the order k,tau,0,-tau,-k, where tau is one of the two signs of the nonprincipal nonzero singular value.

## 3. Complete matrix criterion in the five-eigenvalue case

Let both parts have size m and write A=[[0,B],[B^T,0]] where B is m by m with entries 0,1 and row/column sum k, 0<k<m. Assume G is connected and has exactly five distinct eigenvalues, i.e. B has singular values k (simple), theta>0 (multiplicity r>0), and 0 (positive multiplicity), with theta<k. Put H=J_m/m, select tau in {theta,-theta}, and define

    T=(B-kH)/tau,  P=T T^T,  Q=T^T T,
    K_X=I-H-P, K_Y=I-H-Q,
    a=(1-2k/m)/tau.

Then P,Q are rank-r orthogonal projectors, with diagonal r/m by regularity and the trace identity r theta^2=k(m-k). The five-eigenvalue graph is full Q-polynomial with first eigenvalue tau **if and only if**

    (P o P) P = a P,    (Q o Q) Q = a Q;                 (C1)
    P o P is positive definite on range(K_X), and
    Q o Q is positive definite on range(K_Y).           (C2)

Here o denotes entrywise product; positivity on a subspace refers to its quadratic form (equivalently full rank there, since Schur squares are PSD).

**Proof, quadratic grades.** The projector onto V_1 is E=(1/2)[[P,T],[T^T,Q]], and the -tau space consists of (u,-v) for (u,v) in V_1, with u=Tv,v=T^Tu. The matrix E o E is a Gram matrix of degree-two products of first eigenvectors, so its range is precisely their span. Its cross block before the factor 1/4 is

    T o T = a T + b J,   b=k(m-k)/(m^2 theta^2)=r/m^2,

since each entry of T is one of (1-k/m)/tau and -k/(m tau). The E o E product kills the -tau space exactly when (C1) holds: top block applied to (u,-v) is (P o P)u-a u, and bottom is analogous. It always kills s=(1,-1): row sums of P o P and T o T both equal diag(P)=r/m, likewise for Q. Under (C1), on ker A=range(K_X) direct sum range(K_Y) the matrix is block diagonal, with entries proportional to P o P and Q o Q. Thus (C1),(C2) are necessary and sufficient for F_2=V_0+V_1+ker A, by the PSD range-sum identity. This also proves that the quadratic products alone span ker A.

**Proof, sufficiency for the higher grades.** It is essential not to infer the full endpoint from quadratic support alone. Let <f,g>_s=sum_x s(x)f(x)g(x), a nondegenerate bilinear form. Since s F_1=V_d+V_(d-1)=F_2^perp in the proposed order, F_2^{perp_s}=F_1. Thus F_3 is perpendicular to s. Its signed orthogonal complement is exactly the multiplier algebra

    M={h: h F_1 subset F_1},

because F_3=span(F_1 F_2) and <h,fg>_s=<hf,g>_s. Every h in M belongs to F_1, by multiplying by the constant function. Suppose h is nonconstant. Each level indicator of h is a polynomial in the multiplication operator by h, so F_1 is preserved by multiplication by that indicator, and contains the indicator. Being self-adjoint, each such diagonal operator commutes with the orthogonal projector Pi onto F_1. Therefore Pi has zero entries between distinct level sets. Every level set is balanced between the two parts, since s is perpendicular to F_1. Choose x in one part and y in the other from distinct level sets. Then

    0=Pi_xy=1/(2m)+(B_xy-k/m)/(2tau),
    B_xy=(k-tau)/m.

As k>|tau|, this binary value must be 1. It forces tau=k-m. Now the bipartite complement B'=J-B has every nonzero singular value m-k=theta (both principal and others). Each connected component of its regular bipartite graph therefore has incidence rank 1, hence is a complete bipartite K_(m-k,m-k). If m-k>=2, B has identical rows, violating (C2): their difference of unit vectors lies in range(K_X) and is killed by P o P. If m-k=1 then B=J minus a permutation matrix is nonsingular, contrary to the five-eigenvalue hypothesis. Hence M consists only of constants and F_3=s^perp. Finally choose nonzero f in V_1; sf belongs to V_(d-1) subset F_3, and f(sf) has nonzero inner product with s. Hence F_4 is full. This proves the claimed equivalence, including the terminal grade.

### Consequences

1. **Rationality / sign:** theta^2=k(m-k)/r is rational and an algebraic integer, hence an integer. P,Q are rational, so (C1) forces a rational; PSD gives a>=0. If k!=m/2 then tau is a nonzero rational algebraic integer, hence integer, and its sign is that of m-2k. Thus a nonintegral first eigenvalue requires precisely half density.
2. **Odd-prime-power half order:** if m=p^e for odd prime p and p does not divide k, no connected full-Q graph with five eigenvalues exists. Indeed k!=m/2, so theta is an integer, and
       B B^T B = theta^2 B + [k(k^2-theta^2)/m] J.
   The integer coefficient implies m divides k^2-theta^2. Since p is odd and p does not divide k, p cannot divide both k-theta and k+theta; the full prime power divides one factor. But 0<k-theta<m and 0<k+theta<2m, so k+theta=m. The bipartite-complement contradiction in the proof above applies. In particular this completely excludes the five-eigenvalue bipartite lane at order 2p for prime p (p=2 is too small).
3. **Antipodal rigidity:** at half density, P o P annihilates range(P), and Q o Q annihilates range(Q). The rows of any orthonormal coordinate matrix for range(P) have equal squared norm r/m and are centered tight frames with vanishing cubic moment tensor. Normalize them to unit vectors. For a fixed row vector x, put t_y=<x,y>. Then sum_y t_y^2=m/r and sum_y t_y^3=0. As t_x=1 and t_y^3>=-t_y^2, necessarily m>=2r. If m=2r, equality forces every other t_y to be 0 or -1, with exactly one -1. Thus each part is a cross polytope. If just one pair of complementary incidence rows (or columns) exists, k=m/2 and the corresponding first-coordinate rows are opposite. Their unit-coordinate difference annihilates all quadratic products, hence the kernel subspace by (C2); it is centered and consequently belongs to range(P). Applying P and evaluating the first coordinate gives 2r/m=1. Thus one complementary pair already forces both parts to be cross polytopes. Their common-neighbor values have only two off-diagonal values, so the graph is Schur closed by the next test (these are Hadamard-type graphs).
4. **Exact closure test:** the adjacency algebra is spanned by I,J,ss^T,A,A^2 (independent in the five-eigenvalue case). Its entries distinguish the diagonal, cross edges, cross nonedges, and each distinct off-diagonal common-neighbor count within the two parts (same value across both parts is one class). If there are t distinct such within-part counts in their union, there are 3+t entry classes. Since the algebra is 5-dimensional and contains J, it is entrywise closed exactly when t=2: entrywise closure generates every class indicator by interpolation, and conversely the whole class-constant space has that dimension. The number t cannot be <2 because the five basis matrices are independent.

## 4. A new cap construction of nonclosed full-Q bipartite graphs

Let N=2^a, and S,T be complete sum-free subsets of F_2^a of the same size L>=2; that is, each excludes 0 and satisfies S intersect (S+S)=empty and S union (S+S)=F_2^a, likewise T. (These are complete caps in PG(a-1,2).) Let chi_s(x)=(-1)^(s dot x).

The parts X,Y each consist of L blocks of N points, indexed (i,x),(j,y). Choose arbitrary label arrays phi,psi such that each row phi_i* is a permutation of S, each column psi_*j is a permutation of T; choose arbitrary signs epsilon_ij in {+1,-1}. Define binary incidence by

    B_(i,x),(j,y)=(1+epsilon_ij chi_(phi_ij)(x) chi_(psi_ij)(y))/2.

Every vertex has degree k=LN/2, since all labels nonzero. Put M=2B-J. For distinct row blocks the corresponding block of M M^T is zero, by orthogonality of the different psi labels in each column. On a diagonal row block it is N sum_{s in S} chi_s chi_s^T=N^2 P_S, where P_S is the orthogonal Fourier projector for S. Thus P in Section 3 is block diagonal with L copies of P_S, Q with L copies of P_T, theta=N/2, r=L^2, m=LN. The degree k is strictly larger than theta and simple, so the graph is connected. Since L<=N/2 (translate S by any element of S to get a disjoint set), m>r+1 and there is a nontrivial kernel. The spectrum with multiplicities is k^1,theta^(L^2),0^(2(LN-L^2-1)),(-theta)^(L^2),(-k)^1.

For one block, the Schur square P_S o P_S has Fourier eigenvalue #(ordered s,t in S with s+t=z)/N on character chi_z. Hence it annihilates precisely the S characters, and is strictly positive on every other character, by the complete sum-free property. The same holds for T. Conditions (C1),(C2) hold at half density, so the graph is full Q-polynomial for either sign of theta.

If at least one cap is not an affine hyperplane coset, the graph is nonclosed. Indeed off-diagonal within-part common-neighbor counts are affine transforms of the values 0 (between distinct blocks) and Walsh(S)(z)=sum_{s in S}chi_s(z) for z!=0 (within a block), and likewise T. If Walsh(S) on nonzero z has at most one nonzero value, it must be negative by zero sum of all Walsh values. Then the Cayley graph on F_2^a with connection S (which spans, by completeness) has at most three eigenvalues L,0,-b. If no zero occurs it is complete, impossible for a sum-free set with L>=2; otherwise its adjacency C satisfies C^2+bC=cJ. On the diagonal c=L, so distinct nonadjacent vertices have exactly L common neighbors and are twins. The graph is complete multipartite; sum-freeness makes it triangle-free, hence complete bipartite. Its nonedge class at 0 is an index-two subgroup (translation preserves equivalence), so S is its other coset, a contradiction. Thus nonaffine S gives at least two distinct nonzero values on nonzero z, and the extra zero between blocks gives t>=3. The closure test proves nonclosure.

### Orthogonal equitable partitions without automorphisms

Suppose each cap has a functional t0 with t0 dot s=1 for all labels except a single exception e (allowed to differ between S and T). Then **every** graph constructed above satisfies the refined partition conclusion, for all label permutations and signs.

Choose two disjoint perfect matchings of the complete L by L block-index bipartite graph (e.g. j=i and j=i+1 mod L). For each matching define a global sign function f on X to be its selected phi character in each block, and on Y to be its selected psi character times epsilon. The flat singular block construction gives Af=theta f: all other block-edge summands vanish by Fourier orthogonality. The two functions f1,f2 use distinct labels in every block. Their product in each block is the character of the sum of those labels, which is nonzero and outside the cap by sum-freeness, hence A(f1 f2)=0. Thus the algebra spanned by 1,f1,f2,f1 f2 is A-invariant, and the four sign-pattern cells form an equitable partition. All four occur equally often in each block (distinct nonzero binary functionals are independent).

In each block choose a 2-dimensional linear subspace W=span(t0,t1) such that every cap label is nonzero as a functional on W and the two selected matching labels restrict independently to W. If one selected label is the exception e, simply take t1 dot e=1. If neither is e, prescribe t1 dot e=1 and different t1 values on the two selected labels. This is feasible because any three distinct labels in a sum-free binary cap are linearly independent. Then partition each block separately into affine cosets of W, giving cells of size 4. Every cross-block pair of cells sees exactly two neighbors per vertex into the target cell (its label character is balanced there); within the same part there are none. Thus the second partition is equitable. Each affine coset realizes all four sign patterns exactly once by the independent restrictions. The two partitions are orthogonal.

## 5. Explicit examples and trivial automorphism certificate

Take S=T={1,2,4,8,15} in binary dimension 4 (integers encode bit vectors). It is complete sum-free, nonaffine, has t0=7, and its nonzero Walsh values are -3 (5 times) and 1 (10 times). This gives n=160, spectrum 40^1,8^25,0^108,(-8)^25,(-40)^1, and orthogonal partitions with 4 and 40 cells. The code directly checks the integer matrices and both equitable partitions.

For the asymmetric example, use a=6,N=64,L=17 and

    S=[7,10,12,14,15,21,23,28,30,35,39,42,46,49,55,58,60]
    T=[3,12,14,20,22,25,27,28,29,34,37,40,48,50,55,58,61].

The exact Walsh histograms on nonzero vectors are:
    S: -15:1, -7:6, -3:10, 1:40, 5:6.
    T: -15:1, -9:2, -5:8, -1:12, 1:30, 3:8, 7:2.
Both are complete sum-free; t0=9 for S, 37 for T. Use the label arrays and signs generated by Python 3.13.5 random.Random(0) with the explicitly specified loop order in bipartite_cap12.py. The resulting graph has n=2176, spectrum 544^1,32^289,0^1596,(-32)^289,(-544)^1, nonclosed, and orthogonal equitable partitions of 4 and 544 cells.

**The automorphism group is trivial.** The graph is connected bipartite, so any automorphism either preserves or swaps the parts. Their within-part common-neighbor count histograms differ (the S Walsh -7 value does not occur in T), so swapping is impossible. In each part, distinct vertices are in the same natural block exactly when their common-neighbor count differs from m/4: between blocks it equals m/4, within a block the extra term N Walsh(z)/4 is nonzero because L is odd. Therefore automorphisms permute the natural blocks.

For each pair of opposite blocks the adjacency rank-one sign term determines one unordered binary split in each block. Any automorphism carrying block pairs to block pairs maps the associated characters to the new characters up to sign. Since the cap labels span the whole binary space, choose a basis of them; the image of its coordinate evaluations is affine-linear in the original coordinates. This proves the induced map on each block is affine, with linear dual map preserving the cap labels. In particular it preserves the invariant of a label consisting of its counts of zero-sum 4- and 5-subsets containing that label (binary dependencies). Color each block pair by the two invariants of its phi and psi label. Any automorphism must preserve this colored complete bipartite block graph. The exact code performs color refinement separately on the two sides, taking the old color and the multiset of (edge color, neighbor color). It yields (14,13) distinct colors after one round and (17,17) after two, so all blocks are individually fixed. Then every local character is fixed up to sign, and the affine linear part is identity; the automorphism is a separate translation t_i on each X-block and u_j on each Y-block. Edge preservation requires

    t_i dot phi_ij + u_j dot psi_ij = 0 over F_2, for every i,j.

The 289 by 204 binary matrix has rank 204 by exact xor Gaussian elimination in the replay. Hence every translation vanishes. This proves triviality; no graph-isomorphism heuristic is used. It also proves that no equitable partition into pairs exists (by A8's general pair-involution lemma), but the explicitly constructed cells of size 4 still give the refined conclusion. Thus restricting counterexample search to automorphism-derived partitions is insufficient.

The orders 160 and 2176 each have an odd prime factor of exponent exactly one (5 and 17 respectively), with all remaining factors 2. They cannot have the order 2^n r^(m+n) of Liu's stated product family with r>=3 and m+n>=2: the odd prime cannot divide r, nor can it come from the power of 2. This only distinguishes the specific source family, not every possible product construction.

## 6. Verification and limitations

- The discrete Lean file sims/BipartiteQ12.lean, exact blob f02496d4899ccc76b0434044479e7c6cb0594e83, compiles on Lean 4.36.0-rc2 with Std. sign_path_reversal, div_interval use propext and Quot.sound; complete_caps and near_affine use propext; nonisomorphic_concurrence uses propext, Classical.choice, Quot.sound. No sorry or native_decide. The matrix, spectral, finite graph, and multiplier arguments are handwritten analytic proofs, not fully Lean formalized.
- sims/bipartite_cap12.py exact blob 471f80bd691be146018d05fc2235198d0981b3be was executed on Python 3.13.5. It checks all cap sums, Walsh distributions, label-invariant refinement, rank 204, every local coset/sign transversal, and directly checks the smaller graph by integer matrices (NumPy). The larger graph uses the proved general construction plus exact finite certificates; it is not an exhaustive graph search.
- Source: Liu arXiv:2611.35480v1, Conjecture 1.2, as documented in the dossier. Partial geometric designs (two nonzero singular values) are classical; see Bose--Bridges--Shrikhande, "A characterization of partial geometric designs", Discrete Math. 16 (1976), and Stevanovic, "Two spectral characterizations of regular, bipartite graphs with five eigenvalues", LAA 435 (2011), 2612--2625. Binary complete caps are classical, e.g. Khatirinejad--Lisonek, DCC 39 (2006), 17--31. No priority claim for those ingredients. The new claims here concern the full Q-filtration criterion, its prime-half-order and antipodal consequences, and the cap incidence construction with explicit asymmetric example. External priority and independent review remain open; no original conjecture count increment.
