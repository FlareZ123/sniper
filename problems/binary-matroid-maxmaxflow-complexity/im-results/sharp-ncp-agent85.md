# Exact nearest-codeword hardness at optimal row and column sparsity

Agent 85, 2026-12-10. New companion to Jackson's original maxmaxflow question and to A31's wheel/NCP theorem. This is a complete mathematical proof at author level, requiring independent review. It is not a second original-problem count. The original A3 proof already has A31 and A85 independent mathematical ACCEPTs; external priority remains separately on HOLD.

## Theorem

Given an explicit binary affine nearest-codeword instance (minimum number d of violated equations in a linear system over F_2), construct deterministically in polynomial time a full-row-rank binary representation of a simple 3-connected matroid M with

- every column of Hamming weight at most 3;
- every row except one marked row of Hamming weight exactly 3;
- a designated marker column h with a 1 only in the exceptional row;
- exact maxmaxflow Lambda(M) = 3 + 3d.

A basis of bottleneck t yields a source assignment with at most floor(t/3)-1 violated original equations. The threshold problem is therefore NP-complete, W[1]-hard parameterized by the threshold itself, and NP-hard to approximate within any fixed constant factor, even under these simultaneous optimal sparsity bounds. These conclusions improve A31's exact 75+3d construction with row bound 75 and column bound 5, and the earlier A85 sharp-sparsity MaxCut reduction (which alone gave APX-hardness). The proof does not need expanders. The quadratic-size occurrence gadget is deliberately simple and explicit.

## 1. Affine system to a simple ternary-column code

Write the source as minimizing the number of violated equations sum_{j in S_i} x_j = b_i. Cancel repetitions in each support. Introduce the independent marker coordinate h, and make its unit vector the first column. For a nonempty support with variables x_1,...,x_L, use private prefix variables z_1,...,z_L and equations

    z_1+x_1=0,
    z_j+z_(j-1)+x_j=0  (2<=j<=L),
    z_L=b_i.

For each equation with support T and right-hand side b, use the column sum_{j in T} e_j + b h. In particular every ternary equation is homogeneous; the only nonzero right-hand sides occur on unary terminal equations. Thus **column weight is at most 3**, including the marker. With marker value one, the word coordinate is the violation bit of that equation. XORing the prefix equations and terminal equation gives the original violation bit, so the number of violations in the chain is at least the original violation; choosing all prefixes as running sums attains equality. Drop a constant true equation; replace a constant false equation by z=0,z=1 using a private z (cost exactly one). All equation columns are nonzero and distinct: each chain equation contains its own private prefix, terminal unary is separate from all transition supports, and the contradictory constant pair differs in marker bit. No equation column equals h.

Discard dependent ordinary rows by Gaussian elimination, keeping the marker row (it is independent because h is a unit column). Column simplicity and code row space are unchanged, and no column weight increases. Call the resulting matrix A0 with N>=1 columns, row rank r. Its minimum weight on marker-one words is exactly 1+d. Do not claim that its full bottleneck equals 1+d yet: its ordinary rows can be long. Every marked word gives an assignment to the original coordinates by solving in the row representation (discarded coefficient coordinates may be set zero), and then the prefix lower bound decodes a source assignment with at most its weight minus one violations. The converse extension preserves exact cost.

## 2. Anchored separated-rim wheel lift, preserving ternary columns

This modifies the universal wheel lift in A31's [sparse-hardness manuscript](sparse-hardness-agent31.md), exact blob 04e248fa8f5d8180e44afe3787ed1e556d6e2014, so it preserves the minimum marked weight up to the exact factor three without increasing a column bound of three.

Let the old nonzero distinct columns be c_1,...,c_N in their spanning space V. Add 3N independent coordinates u_i,v_i,w_i. First form the ordinary graphic wheel with center row deleted, rim order

    u_1,v_1,w_1,u_2,v_2,w_2,...,u_N,v_N,w_N.

Its spokes are u_i,v_i,w_i, and its rim edges are u_i+v_i, v_i+w_i, w_i+u_(i+1), cyclically. This is a simple 3-vertex-connected graph even for N=1 (the wheel is then K4): with center present it connects all surviving rim vertices; with center removed and at most one other vertex removed the rim remains connected. Its graphic matroid is 3-connected and spans the new-coordinate space.

For each old c_i add the triple c_i,c_i+u_i,c_i+v_i. The final matrix has 9N nonzero distinct columns, rank r+3N. To see its 3-connectivity, add triples successively. If c_i is already in the current span, each new column is a simple rank-preserving extension of a 3-connected matroid. This preserves 3-connectivity: in a partition into two sides of size >=2, either both contain two old elements and inherit the separation bound, or one contains at most one old element and the other spans (the old matroid has no coloop); the first side has rank >=2 by simplicity. Singleton separations also have rank connectivity one.

If c_i is outside the current span, total rank increases by one and the three new columns are independent (their pairwise differences include independent u_i,v_i). For a partition with two sides of size >=2, if both contain two old elements their old rank sum is at least old total rank plus two; some side gains at least one rank from a new column. If one side contains at most one old element, the other spans the old space. If the latter also contains a new column it spans the enlarged space; otherwise the first side contains the independent triple of rank three. These bounds give separation value at least two. There are no loops or coloops: old elements are noncoloops in the restriction; each new element belongs to a triangle with another new element and a spoke. This proves the induction for arbitrary old M, including disconnected and rank-one cases.

For a functional, write a_i=f(c_i), x_i=f(u_i), y_i=f(v_i). Six disjoint local columns contribute

    x_i+y_i+(x_i xor y_i)+a_i+(a_i xor x_i)+(a_i xor y_i) >= 3a_i.

For a_i=1 this is 3+(x_i xor y_i), and for a_i=0 it is nonnegative. Every other wheel coordinate contributes nonnegative cost. When all new-coordinate functional values are zero, all wheel costs vanish and the triple costs are exactly 3a_i. The old pure column h is retained, so its evaluation is unchanged. Therefore the minimum marked weight of the lifted code is exactly three times the old minimum marked weight; every marked lift word decodes to an old marked word of at most one-third its weight. This does not require the old ordinary rows to be short.

Now preserve column sparsity. Choose any unit old coordinate p_i in the support of c_i. Apply the invertible linear change of ambient column coordinates

    u_i -> u_i+p_i,  v_i -> v_i+p_i,  w_i -> w_i,

fixing all old coordinates. The new list is

    u_i+p_i, v_i+p_i, w_i,
    u_i+v_i, v_i+w_i+p_i, w_i+u_(i+1)+p_(i+1),
    c_i, c_i+u_i+p_i, c_i+v_i+p_i.

Every column has weight at most three: the anchor p_i cancels one of the old support bits in each mixed column, and the separator w_i prevents any rim edge from having two different old anchors. The coordinate change preserves the code, matroid, marker column, and marked optimum. The rank remains full. In particular the matrix A1 is now simple and 3-connected, all columns have weight <=3, and its minimum marked weight is 3(1+d). Its ordinary rows need not yet be short.

## 3. Cocircuit basis without increasing any column weight

In any binary row space C, a nonzero word w is a disjoint sum of support-minimal nonzero words (cocircuits): choose such a word supported in supp(w), XOR it away, and repeat. A contained minimal support can be found by linear algebra in polynomial time: test whether the subspace supported inside a current support minus a coordinate is nonzero and shrink if so. At most the support size many successful shrinks are possible; one may scan the support once, since a coordinate that cannot be removed remains impossible to remove in a smaller support. Finding a nonzero vector in a restricted row space is Gaussian elimination. Each disjoint decomposition uses at most the initial support size many parts.

Decompose every ordinary (marker-zero) row of A1. All pieces are marker-zero cocircuits. The union spans exactly the marker-zero subspace; select an independent spanning sublist and retain the old exceptional row. This is a basis of the same code, preserving its column matroid and marked optimum. Because the parts of each original row have disjoint support, a given column receives at most one 1 from that row's entire decomposition; selecting a subset can only lower its weight. Thus column weight remains <=3, and the designated marker column still has a 1 only in the exceptional row. Every ordinary row support S_j is now a cocircuit, with d_j=|S_j|>=3 by cosimplicity.

The following expansion lemma is the key new 3-connectivity argument. It applies to any simple 3-connected binary full-row-rank matrix with such a distinguished marker and ordinary cocircuit rows, independently of how those rows were obtained.

## 4. Universal cubic cocircuit expansion

For each ordinary row j, build a disjoint equality graph K_j with d=d_j terminals. Use d disjoint cycles of length 2d-1, one cycle for each terminal, and designate one vertex in each cycle as that terminal. For every unordered pair of cycles install two links between distinct unused nonterminal ports of the two cycles. Each cycle has exactly 2(d-1) such ports and exactly this many link incidences, so the allocation is possible by ordering the other cycles. K_j is simple. Every nonterminal has degree 3, every terminal degree 2. The graph has d(2d-1) vertices and O(d^2) edges.

For each equality edge uv insert column e_u+e_v on the new coordinates. For each old column, replace every ordinary row entry 1 by a 1 at its unique terminal assigned to this old element (each row has one terminal per support element). The exceptional row is unchanged. Thus every new ordinary row has exactly three ones: two or three equality edges, plus one old-column incidence if and only if it is a terminal. The weight of an old column is unchanged; equality columns have weight two. The marker column remains a unit.

Let pi map the new column space to the old coordinate space, summing all coordinates of each block K_j into row j and fixing the exceptional coordinate. Its kernel U is the direct sum U_j of the even-parity subspaces on the blocks. Equality edges span U_j because K_j is connected. The old columns project onto the old spanning columns, so the new column span is the entire new ambient space (rank old rank plus dim U). Distinct old columns project to distinct nonzero columns; equality columns project to zero and are themselves distinct nonzero. The expanded matrix is full-row-rank and simple.

### 4a. Exact preservation of marked minimum

For any labeling of K_j, round its terminal values to their majority, ties arbitrary. Pair each minority terminal with a different majority terminal. Each pair can be joined by a path inside its two cycles, using a direct link between the two cycles; the paths for distinct pairs use disjoint cycles and disjoint links, hence are edge-disjoint. Their endpoints differ, so every path has at least one violated equality. Consequently the number of changed terminals is no larger than the total number of violated equality edges. This argument works for every d, with no expander theorem.

Each terminal occurs in precisely one old column. Rounding all blocks (keeping the exceptional bit fixed) changes each old-column parity by at most the number of changed terminal incidences in that column. Hence the number of old-column violations after rounding is bounded above by the previous old-column violations plus the equality violations. The rounded labeling is an assignment to the old coordinates and yields an old codeword of weight at most the original expanded word. The marker value is preserved. Conversely any old assignment extends by assigning its row value to every vertex in the corresponding block, with zero equality violations and precisely the same old-column values. Therefore the minimum marked weight is preserved exactly, and rounding is an efficient decoder.

### 4b. Graph connectivity needed for the rank proof

Each K_j is 2-vertex-connected: deleting one vertex leaves each cycle a path or a cycle and destroys at most one pairwise link, so every pair still has a link. Let K_j^+ add a new root joined to every terminal. This is 3-vertex-connected. If the root is deleted, at most one other vertex is deleted, and the preceding argument applies. If the root survives and two vertices are deleted in different cycles, both affected cycles remain connected, at most two links are lost, and at most one pair of cycles loses both links. The complete graph on d>=3 cycles remains connected after one edge deletion, and some terminal survives. If both deleted vertices lie in the same cycle, the other cycles and the root remain connected. Every residual component of the damaged cycle contains a nonterminal with its intact link to another cycle or consists solely of the terminal, which is joined to the surviving root. This also covers zero or one deletions. The graphic matroid of K_j is connected; that of K_j^+ is 3-connected.

### 4c. Matroid 3-connectivity: exact rank projection and all separation cases

Let O denote the old columns and F the equality columns. Write X,Y for any partition of the expanded ground set with both sizes >=2, X_o=X intersect O, Y_o=Y intersect O, and similarly X_f,Y_f. Let A=span X, B=span Y. The dimension of A intersect B is the connectivity value lambda of this partition, because A+B is the whole column span.

Since U=span(X_f)+span(Y_f), the projection map is surjective from A intersect B onto pi(A) intersect pi(B): for common projected vector choose a in A, b in B with the same image, express a+b in U as x_f+y_f, and use a+x_f=b+y_f. Its kernel is A intersect B intersect U. Thus exactly

    lambda_new(X)=lambda_old(X_o)+dim(A intersect B intersect U).

In particular the latter dimension is at least the connectivity sum lambda_eq of the partition of the equality matroid, which is the sum of graphic connectivity values in the separate K_j. Whenever both sides of a block's equality edges are nonempty, its summand is >=1, by 2-connectivity of K_j.

If |X_o| and |Y_o| are both >=2, the old 3-connectivity gives lambda_old>=2. Otherwise, interchange X,Y so |X_o|<=1 (the old wheel has at least nine elements).

If |X_o|=1, say {e}, lambda_old=1 since the old e is a nonloop and noncoloop. If any equality block is split, lambda_eq>=1 suffices. If none is split, X must contain a complete equality block K_j (as |X|>=2). Choose g in S_j distinct from e. There is an old binary dependence among Y_o containing g: in the old matroid with e deleted, g is not a coloop, as a coloop there would give a cocircuit of size at most two in the old matroid. Equivalently r(O minus {e,g}) cannot drop below r(O), since otherwise the pair partition would have lambda<=1. Lift this dependence by summing the corresponding old columns in Y. The result is a vector u in B intersect U with its terminal for g equal to one. Decompose u=u_X+u_Y using equality spans on the two sides. Then u_X=u+u_Y is in A intersect B intersect U, and its K_j component is nonzero since the whole block is in X. This supplies the additional rank one.

It remains that X_o is empty. If lambda_eq>=2 we are done. If X contains a complete equality block K_j, we obtain two independent common kernel vectors as follows. In the old binary code, S_j is a cocircuit, so the projection of the old cycle space (the column-dependence space) onto S_j is the full even-parity space on S_j. Proof: the orthogonal complement of this projection consists of old row-space words supported on S_j, and by minimal nonzero support these are exactly zero and the indicator of S_j. Hence the projected space has dimension d_j-1>=2. Choose two old dependences with independent restrictions on S_j. All old columns are in Y; their lifted sums lie in B intersect U. For each, decompose into X/Y equality components as above. The X components belong to A intersect B intersect U and remain independent on K_j because no Y equality edge lies there. Thus lambda_new>=2.

Finally suppose X_o is empty and X contains no complete equality block, with lambda_eq<=1. Since X is nonempty, precisely one block K_j is split and X consists solely of a nonempty subset of its equality edges (indeed |X|>=2). All equality edges in every other block belong to Y. By the same projection-of-cycle-space argument, any even terminal vector in K_j is the restriction to K_j of a lifted old dependence; cancel its other block components with equality columns of Y. Thus B contains the entire space W of even terminal vectors in this block as well as span(Y_f in K_j).

Compare the graphic matroid of K_j^+. Its root-spoke incidence vectors are e_root+e_t for all terminals t. The intersection of their span with the root-zero space U_j is exactly W, since an even number of spokes is required to cancel the root coordinate. In the partition of K_j^+ into X and all remaining edges (including all d_j root spokes), each side has at least two elements, so its 3-connectivity implies

    dim(span X intersect (span(Y_f in K_j)+W)) >= 2.

This is because span X has root coordinate zero, and the root-zero part of the complementary span is precisely span(Y_f in K_j)+W. The displayed intersection is contained in A intersect B. This handles the last possible 2-separation.

No singleton partition is a separation: there are no loops by simplicity; deleting an old column leaves the old projection spanning since the old matroid is coloop-free, and all equality columns still span U; deleting an equality column preserves U because each K_j is bridgeless, and all old columns remain. Thus no coloop. This completes the proof of 3-connectivity of the expanded binary matroid, including the potentially dangerous partial-equality-block separations. It does not assume that vertex-connectivity of an auxiliary hypergraph automatically implies matroid connectivity.

The construction uses O(sum_j d_j^2) vertices and edges, hence polynomial in the preceding matrix size. It uses no numerical rank-separation search as a premise.

## 5. Exact bottleneck and implications

Apply the expansion to A1 after cocircuit basis selection. The result A2 has all ordinary rows of weight exactly 3, columns <=3, simple and 3-connected. The minimum marked weight remains 3(1+d). The marker-zero kernel is spanned by the ordinary rows, because the distinguished marker column is a unit. Every basis of the whole code must include a marked word, while a minimum marked word together with the ordinary rows spans at bottleneck max(3,3(1+d))=3(1+d). Hence Lambda(M)=3+3d, including d=0. From any feasible basis with bottleneck t select a marked word, round the equality graph, invert the coordinate changes via Gaussian elimination and restrict to the pure old columns in the wheel; the old marked weight is <=floor(t/3). Decode the prefix chains to get <=floor(t/3)-1 source violations.

The decision problem is in NP by a short row-space spanning certificate (membership and span by Gaussian elimination). Binary nearest-codeword exact hardness and W[1]-hardness transfer under threshold k -> 3+3k (Downey, Fellows, Vardy, Whittle, SIAM J. Comput. 29 (1999), DOI 10.1137/S0097539797323571). The representation size is polynomial and independent of the parameter k beyond its input. There is no claim of W[1] membership.

For any fixed factor rho>=1 take source gap R>2rho. For k>=1, a YES instance maps to Lambda<=3(1+k), a NO instance to Lambda>3(1+Rk)>rho*3(1+k). The source k=0 case is polynomial by linear algebra. Arbitrary constant-factor NP-hardness of binary nearest codeword is classical (Arora–Babai–Stern–Sweedyk, JCSS 54 (1997), DOI 10.1006/jcss.1997.1472; see also deterministic PCP-free Bhattiprolu–Guruswami–Ren ECCC TR25-029). Thus the scalar and solution-producing constant-factor hardness transfer. For a two-sided multiplicative value estimate use R>2rho^2 instead. Parameterized constant-gap hardness also transfers if invoking the announced Guruswami–Ren ECCC TR26-234 theorem (abstract inspected, full text not independently checked here); the exact and classical constant-factor results do not depend on that announcement.

Sharpness: in a nontrivial cosimple matroid every nonzero row has weight >=3, since its support contains a cocircuit; and every binary matrix with column weight <=2 is a graphic incidence representation after adding an omitted root coordinate (zero columns are loops). Thus the bounds simultaneously reach the ordinary-row lower limit and the column hardness boundary. With *all* rows of weight <=3 the bottleneck is trivially <=3; the one exceptional row is essential to unbounded-threshold hardness.

## 6. Formal and finite evidence

The Lean file `sims/CocircuitSplit85.lean`, Lean 4.36.0-rc2 with --error=hasSorry, checks unbounded parity/equation charge, arbitrary path endpoint charge, edge-disjoint route sum via exact list permutation, occurrence rounding and uniform extension threshold, prefix chain lower/attainment, wheel summed weight lower/attainment, and exact shift threshold. The explicit graph routing and linear-algebra separation proofs in Sections 3–4 are analytic; they are not claimed kernel-formalized. The route theorem's hypotheses are precisely differing endpoints, an edge-list permutation after adjoining unused edges, and number of routes equal to changed terminal incidences, established by the pairwise-link construction. All 12 named axiom reports use only standard Lean axioms.

The literal independent checker `sims/check_sharp_ncp85.py` constructs actual binary matrices, finds cocircuit bases by linear algebra, expands them, checks exact uniform extensions and arbitrary-assignment rounding through the shifted wheel. It tests full rank, simplicity, every row/column cap, all deletions of at most two vertices of K_d^+ for d=3,...,9, and targeted rank separations (including complete blocks, partial blocks, and one old marker). Results: 16 affine systems, 27531 augmented-gadget deletion tests, 3972 literal rank-separation tests, 150 exact uniform extensions, 1600 arbitrary assignments, 21083 total columns, maximum rank 2749: PASS. These are regressions, not exhaustive matroid separation certificates; the unbounded rank proof is decisive.

This new companion is complete at author level. Independent reviewers should concentrate on Section 4c (particularly the projected cycle-space duality and the partial-block separation argument), the anchor shift in Section 2, and the incidence-preserving cocircuit decomposition. The original Jackson question remains one record, with its separate external-priority gate.
