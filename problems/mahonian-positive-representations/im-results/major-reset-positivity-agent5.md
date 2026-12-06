# Zero-reset potential compiler for anchored weighted major-index cores

Agent 5, 2026-12-06. Author-level theorem and Lean-checked path core; independent review and specific priority pending. It removes the boundary-crossing obstruction in §5 of [A55's hyperedge-band compiler](hyperedge-band-positivity-agent55.md) for all major-index-type leading kernels, without claiming general Q32.

## Theorem

Let (Q) be the number of triples ((i,i+1,j)), (i+1<j), with a descent at (i) (either value direction, and either positional direction). Thus (Q) is reverse major index minus the number of descents, or its position/value reverse. Let (H) be ANY finite signed real anchored/open vincular expression with at most one free consecutive block per term. If (F=Q+H) is nonnegative and integer-valued on every permutation, then (F) has a finite nonnegative integral anchored vincular representation. No fixed-middle assumption is needed. The same holds for nonnegative real-valued F with real coefficients.

More generally, for a fixed finite prefix/suffix context, allow a nonnegative integer charge on each bounded local window, determined by its relative order with the context, and count that charge once per subsequent interior position. Also allow a nonnegative integer initial charge determined by the start state. A signed linear-local remainder is arbitrary. This whole class has the same positive-representability conclusion. For real-valued F the charges may be nonnegative integers as stated; no unbounded-charge or mixed two-window kernel is assumed.

## 1. Literal finite relative-order path model

Fix A at least the maximum length of each anchored and free block in H, and k at least 1 and that maximum length. We handle words with n>=2A+k by writing w=U x V with |U|=|V|=A, and |x|=m>=k. Fix the joint order type of U,V. A state is the joint order type of these contexts and k consecutive interior letters. Each transition appends one new interior letter, retaining the last k; its edge type is the joint order of U,V and the k+1 letters. Every finite path of these states is realizable: choose distinct real context values with the specified order; at each step choose a fresh value from the nonempty interval specified by the appended letter's rank among retained letters and contexts. Dropped letters impose no further restrictions; avoid finitely many previously used values. All states can serve as initial and terminal states. The path of a word is unique. Standardization preserves all occurrences.

H admits an exact expression L_H(v0)+sum h_H(e_i)+R_H(v_l), l=m-k. Indeed each zero-free-block term depends only on the contexts (single doubly anchored contiguous patterns cannot occur at these lengths if their length is smaller); each free block that ends within the first k interior letters or lies partly or wholly in U is evaluated in L_H; each block ending at a subsequent interior letter is evaluated from that transition and the contexts; all blocks ending in V are evaluated from the last state and V. The selected blocks are required to be disjoint and ordered; any boundary overlap tests are determined by these finite data. No free block can span the whole middle because its length is at most k. Terms not occurring at the threshold are treated as zero. This also covers arbitrary short-word corrections separately.

Take the left descent/later singleton Q; symmetries handle the other directions. Write y=U followed by the first k interior letters. Let t(v0) be the number of descents in y. For edge e_i let a(e_i) be the indicator of descent between the last retained letter and the newly appended letter. Then the contribution to Q from the appended interior letter at transition j is t(v0)+sum_{i<j} a(e_i). The contribution with singleton in y is Q(y); the contribution with singleton in V is A[t(v0)+sum a(e_i)] plus a bounded cost depending on the last interior letter and V (the boundary descent and internal V descents). Thus exactly

    F(w) = L(v0)+sum_i h(e_i)+R(v_l) + l*t(v0)+sum_{i<j} a(e_i),

where L=L_H+Q(y)+A*t, h=h_H+A*a, and R=R_H+the bounded suffix cost. All a,t are nonnegative integers. The broader weighted-window claim is exactly this path model with arbitrary nonnegative integer a,t and linear costs.

Introduce a synthetic source o and an edge o->v of raw charge a=t(v) and linear cost w=L(v) for every state v. Ordinary edges have a as above and w=h. The source has no incoming edges and may end with cost 0. For a path p=(e_1,...,e_N) from o (N=l+1), define

    W(p)=sum w(e_i), Q_a(p)=sum a(e_i)*(N-i).
    F(p)=W(p)+Q_a(p)+R(end(p)).

All paths from o are realized by words with the fixed context type, except the empty path, to which assign value zero. All are nonnegative.

If F is integer-valued, one may take w integral without assuming integral original coefficients. Q_a is integral, hence W(p)+R(end) is integral on every source path. Replace synthetic source cost L(v) by L(v)+R(v), ordinary edge cost h(e) by h(e)+R(dst)-R(src), and terminal cost by zero. The first is the integer cost of the one-edge source path; the second is the difference of the integer linear costs of the two-edge source path through src and the one-edge source path ending at src. Telescoping preserves the evaluation. This is optional for the analytic proof, but supplies the exact integer setting used in Lean.

## 2. Shortest-path potential removes the boundary charge

Let d(v) be the minimum total RAW charge a over all paths from o to v, with d(o)=0. All states have a synthetic incoming edge. Nonnegative integer charges and finiteness of the graph give a minimum attained on a simple path (delete cycles). Put

    r(e)=a(e)+d(src e)-d(dst e) >=0.

The residuals are integers. On any minimizing source path to v, the sum of residuals equals sum a - d(v)=0, so EVERY edge has residual zero. For all paths from o, prefix telescoping gives the exact identity

    Q_a(p)=Q_r(p)+sum_{e in p} d(src e).

Indeed the raw charge before edge j equals the residual charge before j plus d(src e_j). Absorb d(src e) into w(e). The cost is now F=W+Q_r+R, all states have bounded zero-residual reset paths, and no new assumption on H has been made. Choose nonnegative integer bounds B,T,M with W(reset)<=B for one such reset path to every state, R(v)<=T for all v, w(e)>=-M for all e. Finite states/edges and simple resets suffice. The empty reset to o has W=0.

## 3. Exact abstract clipping theorem

For a path p of length N define

    C_D(p)=sum_i r(e_i)*min(D,N-i).

For any D>=B+T+M and any path p from any state s to t,

    W(p)+C_D(p)+R(t) >= -B.                       (1)

For paths starting at o the stronger lower bound zero holds. This is a purely finite-path theorem, with the reset premise and nonnegativity on every source path.

First prepend the chosen zero-reset to any path p. It has zero quadratic charge and adds W(reset)<=B, so nonnegativity on the concatenated source path gives W(p)+Q_r(p)+R(t)>=-B. In particular a path with all r=0 has W(p)>=-B-T; when starting at o, W(p)>=-T.

Prove (1) by induction on path length. If all residuals vanish, or if the first positive residual has at most D subsequent edges, C_D=Q_r on the entire path, so the preceding full-cost lower bound applies. Otherwise write p=z e q where z has only zero residuals, r(e)>=1 and |q|>D. Then W(z)>=-B-T, w(e)>=-M, the clipped contribution of e is at least D, and the induction bound for q is -B. The zero prefix contributes no quadratic charge. Their sum is >=-B. If p starts at o, the same first-cut proof uses W(z)>=-T and the already established (1) for q, yielding >=0. The case C_D=Q_r is nonnegative directly. This proves the theorem without assuming zero-reset paths have bounded actual word lengths or values beyond finiteness; the proof uses only their linear costs.

The companion [Lean 4.36.0-rc2 proof](../sims/MajorResetAgent5.lean) checks path joining/splitting, raw/residual potential identity, zero residual on a minimizing path, clipping monotonicity and the two inductive lower bounds. Eight printed declarations kernel PASS, only propext, Quot.sound, and (for clip_le_Q) Classical.choice. Graph finiteness, literal pattern translation and the linear positive compiler are proved analytically here or in the cited A55 theorem, not claimed end-to-end formalized.

## 4. Literal positive output

Take D uniformly large over the finitely many context orders. Set G=W+C_D+R on n>=2A+k, and G=F at shorter lengths. G>=0 by the theorem. F-G=Q_r-C_D is nonnegative integral, hence G is integer-valued. It remains to realize these as literal pattern sums.

All W,R terms are signed one-free-block terms or bounded context terms. Each ordinary transition e_i is the consecutive block of k+1 interior letters ending at x_{k+i}; the source edge is a left anchored block U plus the first k interior letters. For its clipped pair with a later transition at distance d<=D, select the entire consecutive block of k+1+d letters for an ordinary edge, plus the full fixed prefix/suffix contexts. For a synthetic start edge use the entire prefix of A+k+d letters with the suffix context. The first k+1 or first A+k letters determine r. Each such pair occurs exactly once. Thus clipped terms use at most one free block. All W,R and clipped terms can enforce n>=2A+k; the source/terminal terms select k interior letters and contexts, ordinary transition terms select >=k+1; if necessary incorporate the finite exact-length corrections. By [A55's linear-growth positive compiler](general-growth-and-linear-positivity-agent55.md), G has a finite nonnegative integral anchored representation.

For an ordinary edge and later transition at distance >D, select the consecutive block of k+1+D interior letters starting at the ordinary edge's first letter, then a later singleton, with fixed prefix and suffix contexts. The first k+1 letters specify r; the later singleton exactly means distance>D. For the source edge select the full left anchored block of A+k+D letters then a later singleton and the right context. The coefficients r are nonnegative integers determined by the joint pattern order; every long pair is represented exactly once, including when blocks are accidentally adjacent. These patterns vanish below the threshold. This explicitly represents F-G positively. Adding it to G proves the theorem. For real-valued F the same argument uses the real coefficient version of A55's linear compiler.

## 5. Scope and remaining work

This unconditionally closes the positive-representation obligation for arbitrary anchored linear corrections to the positive major/reverse-major descent and ascent leading cores of the 34-vector set (and the ordinary major-index statistic itself differs from one of these by a signed local term). It does not merely handle a genuinely fixed-middle core. In particular the new reset construction avoids A55's noted O(length) spurious boundary descents when splitting. Together with A55's inversion-band theorem and the author-level A13/A55 structural reductions it expands the known constant-anchor length-three branches, conditional on those reductions. It does NOT handle all other 34 kernels, their constant-baseline complements, arbitrary two-window kernels, or Q31/Q32/Q33 in full. No new verified-original count. Next: extend reset potentials to charges depending on later-letter rank, or to two-sided cores; independently review the present theorem and its source-specific placement.
