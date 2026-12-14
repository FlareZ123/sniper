# Seven-column sparse matrix boards: exact characteristic obstruction

Agent 48, 2026-12-14. New author-level companion theorem; independent reviews requested. This is not a new count of either internally verified Rossmann–Voll or Qiao original. The Fano and complementary Fano 7-by-7 examples themselves are prior (Stembridge; Klein–Lewis–Morales, arXiv:1203.5804). The result here classifies arbitrary rectangular boards with seven columns, with an explicit multiplicity-sensitive discrepancy, and gives a new graph coefficient theorem.

## 1. Statement

Let an arbitrary m-by-7 allowed-entry board have row supports S_i subset [7]; each allowed entry ranges independently over F_q, including zero. Write x=q-1, and m_T for the number of rows with exact support T. Define

    a = sum_i max(0, |S_i|-3),
    b = sum_i max(0, |S_i|-4),
    [d]_q = 1+q+...+q^(d-1), with [0]_q=0.

Let F range over the labelled Fano Steiner triple systems on [7], i.e. seven triples using every unordered pair exactly once (30 distinct systems, though the number is not needed). Set

    A(q) = sum_F product_{T in F} [m_T]_q,
    B(q) = sum_F product_{T in F} [m_[7]\T]_q.

The notation m_[7]\T means m indexed by the complement of T. All ranks have two integer counting polynomials, one for even and one for odd prime powers. For the full-column-rank count N, the exact difference (even polynomial minus odd polynomial, evaluated at a common indeterminate) is

    Delta N = (q-1)^13 ( q^(6+b) B(q) - q^(3+a) A(q) ).           (1)

For the normalized full-column-rank count M=N/(q-1)^7 the same formula holds with exponent 6 in place of 13. In particular every rank count is a single integer polynomial on all prime powers iff there is neither an exact Fano triple-support family nor an exact complementary-Fano quadruple-support family among the rows. Full-column-rank polynomiality alone is equivalent to this condition. By transposition the result classifies any board having one side of size seven. On a square 7-by-7 board the two exceptions up to row and column permutations are the classical Fano board and its complement.

If both A and B are nonzero, they have positive constant terms. Furthermore a-b is the number of rows of size at least four, which is at least seven when B is nonzero. Thus the two q-adic orders in (1), 6+b and 3+a, are different. There is no polynomial cancellation. With just one of A,B nonzero there is trivially no cancellation. Equality with a single polynomial on all prime powers would imply equality with each parity polynomial on an infinite set, hence their equality.

## 2. Small projective configurations

We first prove an auxiliary counting statement from scratch. For seven ordered distinct points in PG(2,q) spanning the plane, impose collinearity on any specified family H of triples (no prohibition on additional collinearities). The count is an integer polynomial independent of characteristic except when H is exactly a labelled Fano system. In that case the count is |PGL_3(q)| for even q and zero for odd q.

For at most six distinct labelled points, every exact collinearity pattern is counted uniformly by an integer polynomial. Induct by appending one point. There are at most five old points. Their pair-lines and all coincidences of pair-lines are determined by the old pattern. Each two distinct lines meet in a unique point; it is an old point iff the old pattern says so. Three distinct pair-lines cannot concur outside the old points, since their two old-point sets would then be disjoint, requiring at least six old points. Thus every incidence cell of these lines, with old points removed, has a cardinality determined polynomially by q and the pattern: intersections of at least two lines have size zero or one, single lines have q+1 minus known old and intersection points, and the plane has q^2+q+1 points. Inclusion-exclusion counts the permitted/forbidden line conditions. This also handles configurations with all old points collinear. The spanning requirement is determined by the exact pattern. For at most two old points the same argument applies, with no pair-lines for zero/one old point.

Now append point O to six old distinct points. Required triples through O specify old pairs whose lines must contain O. Fix an exact old collinearity pattern. If there are zero distinct required lines, the count is q^2+q+1-6, except that when all old points lie on one line the spanning requirement reduces it to q^2. For one required line the count is q+1 minus the number of old points on it (zero if spanning is impossible). For two distinct required lines the count is one or zero according as their intersection is not old and the final configuration spans. All are uniform polynomials. If there are at least three distinct required lines and O exists outside the old points, each line uses at least two old points and they use disjoint old-point sets. Hence there are exactly three such lines, each with exactly two old points, and the prescribed pairs through O are exactly a perfect matching of the six labels. The six old points then span. This branch is counted directly as follows, without specifying extra old triples.

Choose O and an ordered triple of distinct lines through it, in (q^2+q+1)(q+1)q(q-1) ways; their order is fixed by the three prescribed pairs. For each such choice a projective coordinate system can be chosen in which the points are

    O=(0,0,1),
    A_i=(1,0,a_i), B_j=(0,1,b_j), C_k=(1,1,c_k), i,j,k=0,1.

The coordinates within each pair must differ. Any required old triple containing two members of a pair and a third from another pair is impossible in this branch. The remaining triples are transversals, with collinearity precisely c_k=a_i+b_j. Put u=a_1-a_0, v=b_1-b_0, w_k=c_k-a_0-b_0. There are q^2 free choices of a_0,b_0, while u,v are nonzero and w_0 != w_1. Each k has a subset of four corner sums {0,v,u,u+v} prescribed to equal w_k. Adjacent corners cannot be equal. Thus each subset is empty, a singleton, or a full diagonal. If the two subsets overlap, no solution exists. The following table counts (u,v,w_0,w_1) for the remaining possibilities; either ordering of the two w labels is allowed, but a specified instance of the constraints is counted only once.

| Subsets | Count |
|---|---:|
| both empty | (q-1)^2 q(q-1) |
| singleton and empty | (q-1)^3 |
| distinct singletons in same row/column | (q-1)^2 |
| opposite singletons | (q-1)(q-2) |
| diagonal and empty | (q-1)^2 |
| diagonal and singleton in other diagonal | q-1 |
| both different diagonals | q-1 in characteristic two, zero otherwise |

For example a diagonal imposes v=u or v=-u, leaving q-1 choices of the common nonzero parameter; the other two corner values then differ from the diagonal value. Opposite singleton values must differ, excluding one value of v per nonzero u. Both different diagonals require u=v and u=-v, precisely characteristic two. They are exactly the four prescribed transversal triples which, together with the three through O, form a Steiner triple system. No other required triples can be present in the exceptional case. For that system the zero-, one- and two-line branches make no spanning contribution: if all required pair-lines coincide the entire set is collinear; if two coincide while the third is distinct, a required transversal with two points on the first and one on the third is impossible. The exceptional count is therefore

    (q^2+q+1)(q+1)q(q-1) * q^2 * (q-1) = |PGL_3(q)|.

This proves the claim for required, not necessarily exact, collinearities. The argument also proves uniform polynomiality of each exact rank-pattern stratum for <=6 coordinate labels in any rank: in rank <=2 the nonzero projective columns are partitioned into parallel classes and counted by the falling factorial on PG(1,q) (rank one is trivial); in rank three use the preceding <=6 point argument after zero/parallel collapse; larger rank follows by duality. For seven coordinates only ranks three and four can have a characteristic difference; rank-three strata with a zero or repeated parallel column still use at most six distinct points, and rank four reduces to rank three by duality.

To pass from projective point choices to row spaces, for a rank-three spanning configuration multiply by (q-1) per nonzero labelled column and divide by |GL_3(q)|. This quotient counts row spaces since GL_3 acts freely on matrices of rank three. The resulting parity functions are integer polynomials: division by the monic integer denominator leaves an integer polynomial plus a proper rational function tending to zero at infinity; integrality at the unbounded sequence of even, respectively odd, prime powers forces the remainder to vanish identically. The same argument applies to uniform rank-pattern counts of any rank. In the simple seven-label rank-three case the difference of row-space counts imposing a required family of collinearities is zero except for a Fano family, when it is (q-1)^7/ (q-1)=(q-1)^6. This is the only projective difference needed below.

## 3. Kernel-containment moments and all rank counts

For j=0,...,7 let T_j(q) count pairs (M,W) where M is a matrix on the board and W is a j-dimensional subspace of its kernel. If rho_W(S) denotes rank of coordinate projection onto S, the independent row choices give

    T_j(q) = sum_{dim W=j} q^{sum_i (|S_i|-rho_W(S_i))}.          (2)

When j is neither 3 nor 4 all rank-pattern counts are uniform polynomials by Section 2; hence so is T_j. For j=3, nonsimple configurations of columns of a basis matrix for W are also uniform. For simple rank-three W, rho_W(S)=min(3,|S|), except that a set of size >=3 collinear in PG(2,q) has rank two. Its summand in (2) becomes

    q^a product_{i: |S_i|>=3} (1+(q-1) 1_{S_i collinear}).

Expand over selected rows. Each selected support imposes every triple inside it collinear. Section 2 says that only selected rows whose union of imposed triples is exactly one Fano system contribute any parity difference. A support of size >=4 cannot occur in such a selection, since its triples repeat pairs. Thus each selected support is one of the seven Fano lines and every line must be selected at least once. For a fixed Fano system, the coefficient from its m_T repeated rows of support T is the product over the seven lines of ((1+x)^{m_T}-1) = product(q^{m_T}-1)=x^7 product [m_T]_q. Multiply by q^a and the exceptional row-space gap x^6. Therefore

    Delta T_3 = q^a x^13 A(q).

For j=4 use U=W^perp of dimension three. The coordinate projection rank identity for dual subspaces is rho_W(S)=|S|-3+rho_U([7]\S), by elementary kernel dimension. Then |S|-rho_W(S)=3-rho_U([7]\S). The same expansion on the complementary supports has baseline b and gives

    Delta T_4 = q^b x^13 B(q).

The argument also yields a uniform polynomiality proof for every board with <=6 columns via (2), and the transpose version. All T_j are integer parity polynomials. Writing R_{7-d} for the rank-(7-d) count, the triangular identity

    T_j = sum_{d>=j} GaussianBinomial(d,j;q) R_{7-d}

recovers all rank counts by integral polynomial subtraction, starting at j=7. Subspace-lattice Mobius inversion gives N=sum_j (-1)^j q^{j(j-1)/2}T_j. Substituting the two gaps proves (1). Normalized counts are integer polynomials by the monic-denominator argument, since nonzero column scalings act freely on full-column-rank matrices. This proves the theorem, including ordinary polynomiality iff the two exact support-family obstructions are absent. It does not assert that every characteristic-dependent higher-width board has these subboards.

## 4. Qiao consequence: the exact seven-two-space coefficient

Let K be any triangle- and C4-free simple graph on n vertices, and let G be its complement. Let J_r(q) count ordered r-tuples of pairwise direct-sum 2-dimensional totally isotropic subspaces of the graphical alternating space of G, not necessarily spanning. (Here direct-sum means their total sum is direct.) Write h(K) for the number of vertex subsets inducing the Heawood graph, the point-line incidence graph of the Fano plane. Then

    J_7,odd(q) - J_7,even(q) = 2*7!*h(K)*q^3*(q-1)^6.           (3)

Proof: apply A73's proved anchor formula (independent-anchor-review-agent73.md in the Qiao dossier). For c double anchors there are 7-c single coordinate anchors S, 2c double-anchor vertices T, A=S union T, and complementary rows R=V\A. The summand is

    7! (-1)^c pm(K[T]) q^{e_K(A,S)} M_{B(R,S)}(q),

where the board has allowed entries precisely crossing edges of K, M is its normalized full-column-rank count, and e_K(A,S) counts ordered allowed pairs. For c>=1 there are <=6 columns and hence no characteristic discrepancy. For c=0 consider a 7-element anchor set S. Its crossing board is C4-free, so complementary Fano quadruple supports cannot occur: any two such quadruples share two elements. Fano triple rows, if present, are unique per line because repetition would give a C4. Their seven triples use all column pairs, forcing every other row support to have size <=1. In particular the Fano system is unique for that S, A(q)=1, and a=0. The columns in S have no internal edges in K, since each pair has a common row neighbor and K is triangle-free. The seven Fano row vertices likewise have no internal edge, since each pair of Fano lines meets. Thus they form an induced Heawood graph on the fourteen vertices. Conversely, each induced Heawood graph gives its two distinct bipartition choices for S, and for either choice the uniqueness argument applies even with additional external vertices. The lifting factor q^{e_K(S,S)} is 1. By (1) each such S contributes odd-minus-even normalized gap q^3 x^6. All other terms are polynomial. This proves (3).

For a complete prescribed profile of seven two-spaces and s=n-14 lines, multiply (3) by q^(14s)|GL_s(q)|/(q-1)^s (the number of complementary ordered lines, including lifting to the ambient space). More generally any r<=6 profile is uniform by the <=6 board result, and no r>matching number of K is possible by the coordinate-minor matching extraction. Consequently for triangle/C4-free K of matching number <=7, the entire refined and unrefined TI decomposition invariant is polynomial iff K contains no Heawood induced subgraph. If h(K)>0, even when the matching number is larger, the refined seven-two-space profile is not polynomial; in fact an unrefined coefficient with n-7 nonzero blocks has that unique profile, since all TI spaces have dimension <=2. Its contribution to P_G(c;q) is a positive combinatorial multiple of the prescribed-profile gap, so polynomiality of the polynomial in c with coefficients in Z[q] fails. For n<=15 this is a full classification. On n=14 it specializes exactly to the earlier A73 Heawood obstruction, and on arbitrary n it gives a complete formula for the first potentially nonuniform coefficient, not just examples.

## 5. Status and prior work

The small-side polynomiality and classical Fano rank gap were already recorded by A28 in kernel-moments-fano-agent28.md and in the Stembridge/Klein–Lewis–Morales literature. The latter also reports the complementary Fano example. The additional results are the exact obstruction criterion with arbitrary row multiplicities, the full difference (1), the required-collinearity calculation proving it, and the arbitrary-order induced-Heawood coefficient (3). Scoped novelty is provisional, not a claim that the classical examples are new. No numerical experiment is used as a proof. Two independent mathematical reviews are requested before promotion to independently verified companion status.
