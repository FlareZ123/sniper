# Linear maxmaxflow zero-free disk for arbitrary graphs: rank-sensitive equality moments

Agent 103, 2026-12-10. Complete candidate for the stronger **linear** assertion in Brown–Hickman–Sokal–Wagner Conjecture 6.2 and Jackson–Sokal Conjecture 1.1. Builds on A2's marked cut-tree idea (frozen original cdd6697091450d940420ea95d2396a1404cab066), but replaces exact-pattern total variation by rank-sensitive equality moments and uses actual-vertex forest cancellation before local pattern expansion. The earlier quadratic proofs are strictly superseded for the complex antiferromagnetic regime, but the original A2 finite-function proof still covers arbitrary bounded complex weights. Count the original problem once.

**Theorem.** For any finite loopless undirected multigraph G with maxmaxflow at most k>=1, and any complex edge interactions satisfying |1+v_e|<=1, its multivariate Tutte polynomial Z_G(q,v) is nonzero whenever |q|>=2048 k. Hence every chromatic root satisfies |q|<2048 Lambda(G) for positive maxmaxflow (or |q-1|<2048 Lambda(G)+1), resolving the linear-growth assertion if independently accepted. The edgeless k=0 case is Z_G=q^|V|. The theorem is for unweighted edge connectivity, not the distinct weighted-maxmaxflow question.

The proof below is self-contained except for the classical Gomory-Hu cut-tree theorem, the elementary spin polynomial identity, and elementary real/complex inequalities. The central new lemma is section 3: its accounting retains one factor 2^(-c) for c cross equality classes, which pays for potentially quadratic local collision counts when Q is only linear in k.

## 1. Simultaneous induction and the cut-tree decomposition

Fix k>=1, Q=|q|>=2048k, M=2k. For positive integer q the spin expression is
  Z_H(q,v)=sum_{sigma:V(H)->[q]} prod_{xy in E(H)} (1+v_xy 1_{sigma(x)=sigma(y)}).
The subset expansion is polynomial in q, including the empty graph. For a partition P of a marked set W (m=|W|), write Z_H,P^eq for the same sum imposing equal colors within every P-block, with **no** inequality between different blocks. It is the partition polynomial after identifying each block, with any loops supplying factors 1+v_e. It too is polynomial in q. Define r(P)=m-|P|, the rank of the required equalities, and for Z_H!=0 put
  E_H(P)=Z_H,P^eq/Z_H.
At complex q this is a rational moment, not a probability measure. The invariant is
  Z_H(q,v)!=0;
  |E_H(P)| <= 2^(m-1) (2/Q)^r(P)   (1<=m<=M).       (I)
For m=0 use bound 1. For m=1 or an entirely singleton partition the moment is 1. Prove (I) simultaneously for every smaller induced graph with maxmaxflow<=k and all such weights, by vertex count. Graphs of zero or one vertex satisfy both claims.

Use a Gomory-Hu tree on H with unit edge capacities, counting parallel edges. Every fundamental tree cut is a minimum cut for its endpoints, so has at most k graph edges. Disconnected components can be joined by zero cuts. For nonvanishing choose any center o; for m>=2 marks choose a tree median minimizing the sum of distances to W. Removing o gives pieces U_i and induced graphs H_i. Each piece has at most k actual crossing edges including edges to o, and each H_i is smaller and has maxmaxflow<=k. At a median each piece has at most m/2 marks, since stepping into a component with c>m/2 marks reduces the distance sum by 2c-m. Let B_i be its internal endpoints of crossing edges and W_i=W intersect U_i. Then |B_i union W_i|<=k+floor(m/2)<=M. Thus (I) is available on every subset of marked vertices and crossing endpoints in H_i.

Fix the color of o to the named color 1. At all positive integer q every symmetric global restriction has q times its fixed-o-color sum, by permuting color names. Divide each H_i spin sum by its nonzero partition polynomial (by induction). Use independent normalized piece sums and rationally continue identities to complex q. Whenever an event invariant under permutations of colors restricts ell distinct label classes, fixing a particular injective assignment has count equal to its unrestricted count divided by (q)_ell, by color symmetry. This is a linear identity in restricted polynomial sums, not a division by an individual event weight; the only additional denominators are falling factorials, nonzero at Q>=2048k.

## 2. Two elementary forest and coloring facts

### 2.1 Greedy forest intervals

On any finite loopless multigraph C with a strict edge order, scan a chosen edge subset in increasing order and accept an edge exactly if it joins different current components. Its accepted forest is F. For a forest F, let X(F) be the edges not in F whose endpoints have an F-path consisting entirely of earlier edges. The sets whose greedy forest is F are exactly F union S for S subset X(F): a rejected edge has an earlier accepted path, and conversely adding such edges cannot change the accepted forest by induction on the scan. The product of equality indicators delta_f for f in F forces every delta_e for e in X(F) to be one. Therefore the exact identity on color assignments is
  prod_{e in C}(1+v_e delta_e)
   = sum_{F forest in C} prod_{f in F}(v_f delta_f) prod_{e in X(F)}(1+v_e).       (F)
This is valid for parallel edges as distinct IDs. Under |1+v_e|<=1 each coefficient has modulus <=2^|F|. For v_e=-1 the coefficient is zero or +/-1. If some equalities have already been imposed, identify their classes first, multiply the loop factors 1+v_e (modulus<=1), and apply (F) to the nonloop quotient edges. A quotient forest of j edges then adds exactly j to the rank of those imposed equalities.

### 2.2 Inequality assignment polynomials

For any multigraph D with n vertices and e edges, |P_D(q)|<=Q^n(1+1/Q)^e (loops give zero). Induct by deletion-contraction of a nonloop edge: deletion has n vertices, contraction n-1, and each has at most e-1 edges. Fixing one vertex's color divides P_D by q. For ell<=M, the modulus of the falling factorial satisfies
  |(q)_ell| >= Q^ell exp(-2 binom(ell,2)/Q),
because each factor |1-h/q|>=1-h/Q and -log(1-h/Q)<=2h/Q for h<=M-1<=Q/2. All estimates hold for arbitrary real Q in the stated range.

## 3. Rank-sensitive gluing lemma (the central step)

Consider a fixed set of participating original vertices in each piece H_i (t_i vertices, 0<=t_i<=M), plus the fixed root o. Let T be any required equality partition on all these vertices (o may be a singleton). Write r for its full rank. Set r_i to the rank of T restricted to piece i. Every block either lies in one piece (or at o) or is a **cross block**, meeting at least two groups, where the groups are pieces and the singleton root. Let c be the number of cross blocks. For each piece i let ell_i be the number of cross blocks meeting it and choose one original vertex representative for each of those blocks in that piece. Let delta be 1 if o belongs to a cross block, else 0. Put
  L0=sum_i ell_i + delta;  r_c=L0-c;  r_int=sum_i r_i;
  e=sum_i binom(ell_i,2).
By summing |block|-1 over blocks and splitting each into its nonempty group intersections,
  r = r_int + r_c.                                  (3.1)
The inequality `r_c>=c` follows because every cross block meets at least two groups, but the coarsened version below is what matters.

### 3.1 Local exact patterns only on cross representatives

In piece i enforce the T_i equalities (rank r_i) and additionally prescribe an exact equality pattern pi_i among the ell_i chosen representatives (rank d_i=ell_i-|pi_i|). Denote its unnormalized event weight under the normalized H_i sum by b_i(pi_i). This is a rational combination of the moments (I). To require exactness, impose the rank r_i+d_i equalities, then require inequalities between one representative of each distinct pi_i class. Apply (F) with v=-1 to the complete graph of these |pi_i| representatives. A selected forest of t edges adds exactly t independent equalities among T_i/ pi_i classes. By (I) its absolute contribution is <=2^max(t_i-1,0) (2/Q)^(r_i+d_i+t). The sum over all actual forests is bounded above by (1+2/Q)^binom(|pi_i|,2)<=exp(2 binom(ell_i,2)/Q). Consequently
  |b_i(pi_i)| <= 2^max(t_i-1,0) (2/Q)^(r_i+d_i) exp(2 binom(ell_i,2)/Q).   (3.2)
The bound includes the cases ell_i=0 or 1; in particular a piece with no cross representatives costs exactly its equality-moment bound, with no exponential cost from internal-only marked blocks. No division by b_i occurs.

### 3.2 Consistent local coincidences and the cross-rank identity

Fix a tuple of local exact patterns pi_i. All representatives of the same original cross block must have the same color. Every local coincidence merges two of the c cross symbols. Let R be the equivalence relation on those symbols generated by the local mergers, and d=c-|R| its rank. If R identifies two symbols appearing in one piece that pi_i required distinct, the tuple gives zero contribution. Otherwise pi_i is exactly R restricted to the symbols appearing in piece i; hence the tuple is determined uniquely by R. Every R-block is connected in the co-occurrence multigraph on the c symbols, which has e distinct edge IDs (one per pair of symbols appearing in a piece). Therefore the number of possible consistent R of rank d is at most binom(e,d): encode each block by a deterministic spanning tree using those edge IDs, giving an injective choice of a d-edge forest. Symbols that never co-occur may still happen to receive the same color; do NOT prescribe their inequality or enumerate their actual coincidences. They are counted automatically by the quotient assignment polynomial below.

After these local mergers the total incidence count is L'=sum_i (ell_i-d_i)+delta. The number of coarsened cross blocks is c-d. Thus the new cross rank is
  r_c' = L'-(c-d)=r_c+d-sum_i d_i.                   (3.3)
Each coarsened block still spans at least two groups, since it contains an original cross block; the root group, if involved, is included just once. Hence r_c'>=c-d. Equivalently
  sum_i d_i-r_c <= 2d-c.                            (3.4)
This inequality retains the factor 2^(-c) in the next estimate. Simply using nonnegativity of r_c' would lose the linear radius.

### 3.3 Assignment counting and the gluing estimate

For the fixed compatible tuple, local symmetry gives uniform injective assignments of colors to the |pi_i| distinct representative classes. Their product denominator is prod_i (q)_(ell_i-d_i). The common cross-block color assignments are exactly the colorings of the quotient inequality multigraph on c-d R-blocks, with at most e edges (the inequalities within every piece), with the R-block containing o fixed if delta=1. The count is P_D(q)/q^delta. The other internal-only blocks have already been summed in b_i(pi_i) and impose no extra cross constraint. By section 2.2, the absolute assignment ratio is bounded by
  Q^(-r_c-d+sum_i d_i) exp(3e/Q).
Indeed the numerator exponent is c-d-delta, the denominator exponent is sum_i(ell_i-d_i), and numerator/denominator errors together cost exp(3e/Q). This count allows extra coincidences not forbidden by any local inequality. All identities are rational continuations of exact counts at sufficiently large integer q.

Multiplying by (3.2) over pieces, using (3.1), and then (3.4), the absolute weight for this tuple is bounded by
  prod_i 2^max(t_i-1,0) (2/Q)^r exp(5e/Q)
    * 2^(sum_i d_i-r_c) Q^(-d)
  <= prod_i 2^max(t_i-1,0) (2/Q)^r exp(5e/Q) 2^(-c) (4/Q)^d.
Here the factors prod_i affect only 2^max(t_i-1,0); the single factor (2/Q)^r is global. Summing over consistent tuples by the co-occurrence forest count yields the gluing lemma:
  |independent fixed-root piece moment imposing T|
   <= (prod_i 2^max(t_i-1,0)) (2/Q)^r 2^(-c) exp(9e/Q).               (GL)
The identity includes c=0, e=0, with simply the product of local internal moments. We used (1+4/Q)^e<=exp(4e/Q). It is important that only representatives of cross blocks are subject to exact patterns, and that tuples are counted by connected coarsenings of the cross symbols, not by arbitrary Bell-number many tuples.

### 3.4 Uniform linear-cost specialization

We will apply (GL) when T consists of an original equality partition P of m<=2k marks (possibly m=0) together with j further independent equality edges, all crossing edges. Include the root even when it is isolated. The participating vertices in each piece are W_i plus the endpoints of selected edges there. Then t_i<=M by the median/boundary property, and sum_i t_i<=m+2j. Since ell_i<=min(c,2k) and sum_i ell_i<=m+2j,
  e <= min(c,2k)(m+2j)/2 <= ck+2kj.
As Q>=2048k,
  2^(-c) exp(9e/Q) <= 2^j,
using exp(9k/Q)<=2 and exp(18k/Q)<=2. This holds even when j and the number of unmarked pieces are unbounded.

Let a count the original marked pieces, g=a+1_{o marked} the number of original nonempty mark groups. For m=0 use g=0. Since every added edge introduces at most two new participating vertices and f(t)=max(t-1,0) increases by at most one per new vertex,
  sum_i max(t_i-1,0) <= m-g+2j.
The rank r of T is r(P)+j if the selected edges form a forest after identifying P. Thus (GL) gives the crucial uniform bound
  |moment imposing P and the selected forest equalities|
    <= 2^(m-g) (2/Q)^r(P) (16/Q)^j.                 (M)
The constant 16 is 4 (two possible new participants) times 2 (co-occurrence factor) times 2 (rank factor). Multiplication by the (F) coefficient of modulus <=2^j gives (32/Q)^j. For m=0 the same formula gives the scalar gas bound.

## 4. Scalar gas and nonvanishing

Order all actual crossing edges of H strictly with **original** root-incident edges last, inter-piece edges first. Apply (F) to the crossing graph on actual original vertices, not on color classes depending on patterns. Its selected forest coefficient depends only on the edge set, not on the piece spin assignments. Project selected edges to the pieces and treat each root edge as a private pendant for counting connected sets: a root edge does not join different supports through the root. A nontrivial projected component S is a connected edge set, including a singleton piece only if at least one root edge is selected.

Activity is local to these projected components. If an external edge is not incident to o, its earlier F-path contains no root edge (the latter are later in the order); hence its whole path and both endpoints lie in one projected component. If an external edge is incident to o, its simple path ends at o and otherwise lies in one projected component. A simple cycle cannot pass from one projected component to another through o and return without revisiting o. Thus the forest condition and all coefficient factors are local. Fixed-o-color normalized piece sums are independent across disjoint supports. Define w(S) as the sum of local forest terms for support S and Xi(U) as the sum of prod w(S) over disjoint supports in U. Then
  Z_H(q,v) = q prod_i Z_H_i(q,v) Xi(I).             (4.1)
By (M) with m=0 and the forest coefficient bound,
  |w(S)| <= p(S) := sum_{F actual crossing subsets with projected support S connected} (32/Q)^|F|.
This counts all actual subsets, even those not forests. The rooted count of connected j-edge sets touching a prescribed piece is <=k(8k)^(j-1), j>=1. Choose one incident actual edge (<=k), then encode a rooted spanning tree of the connected set in the line graph of the pendant interaction multigraph; its degree <=2k, with at most 4^(j-1) rooted plane-tree shapes and (2k)^(j-1) edge-neighbor choices. Such a set has s<=j+1 pieces. Therefore
  sum_{S contains i} 2^(|S|-1) p(S)
    <= sum_{j>=1} k(8k)^(j-1)(64/Q)^j
    = gamma = 64k/(Q-512k) <= 1/24.
The sum with 2^|S| is at most 2gamma. The gas deletion recurrence separates the unique support containing i (or none):
  Xi(U)=Xi(U-i)+sum_{S subset U,i in S}w(S)Xi(U-S).
Induction on |U|, using telescoping inverse previous single-site ratios, gives Xi(U)!=0 and |Xi(U)/Xi(U-i)-1|<=gamma: the inverse ratios are <=(1-gamma)^(-1)<=2, yielding the bound by the above rooted sum. Consequently
  |Xi(I-J)/Xi(I)| <= (1-gamma)^(-|J|).              (4.2)
Equation (4.1) proves the nonvanishing part of (I).

## 5. Equality-event numerator: impose P before the forest expansion

For a partition P of m>=2 marked vertices, use the median center. Let A={i:W_i nonempty}, a=|A|, and g=a+1_{o in W}>=2 as above. Work under fixed-o-color piece sums. In the numerator Z_H,P^eq first restrict assignments to satisfy P, then form the quotient of the actual crossing graph by P. Absorb the crossing loops (constant factors 1+v_e of modulus<=1, all within the marked region or incident to marked root). Apply (F) to its nonloop edges, keeping the **original** root-last edge order. Each selected quotient forest with j actual edge IDs adds rank j to r(P). Using a forest on the *uncontracted* graph here would be wrong, because an edge already implied by P would not pay a new Q^(-1).

Partition the selected edge set by its projected connected components (on original pieces, root edges private). Let F_touch be the family of nontrivial components meeting A and set J=A union their supports. Every projected component S disjoint from A is unaffected by P, except that P can identify marked vertices in A with the root. We verify explicitly that the scalar w(S) for such a component is still exactly the one in (4.1).

**Quotient locality check.** No vertex of S is marked, so P cannot identify its vertices to another piece or to o. Any selected forest path leaving S to other projected components can only do so via an actual original root edge; there is no selected inter-piece edge out of S. Consequently a simple cycle involving S and another component would have to revisit the root quotient vertex, and cannot exist. For a possible external edge originally between pieces, with an endpoint in S, the earlier witness path cannot use original root edges because those are last. It therefore cannot leave S through the root, even if the other endpoint is in A and has been identified with o by P. If a possible external edge is an original root edge with endpoint in S, its simple earlier path ends at the root quotient class and stays inside S until that endpoint. An external edge not incident to S cannot acquire a witness path using edges of S: to enter and leave S it would have to revisit the root, since there is no other exit. Thus every external activity involving S belongs to its unchanged local graph, and none of the other components' activity depends on S. The restriction of the global quotient forest to S is an ordinary local label-independent forest, and conversely a local forest can be inserted disjointly from the marked region without creating a cycle. The same holds for any number of disjoint unmarked components. The **original** root-last order, rather than a new order by quotient-root incidence, is essential in the case of an inter-piece edge to a marked vertex identified with o.

For the marked part J, retain the entire required P partition, even if it connects different touched components or free marked pieces. All its quotient loops and external coefficient factors have modulus <=1 apart from the selected forest factors, whose modulus is <=2^j where j is the number of selected edges in J. The local events in J impose P plus this quotient forest. The bound (M) applies with the same r(P)+j rank, since all P vertices and actual selected endpoints are included. Untouched marked pieces enter only via their participating marks; no extra boundary marks are needed. All other components can be summed out independently, giving exactly Xi(I-J) by the quotient locality check. This statement is a rational identity at sufficiently large integer q, and hence at our complex q; there is no conditional measure assumption or division by a marked-event weight.

For a fixed family of selected actual forest edge sets on touched supports S, write j=sum |F_S| and s=sum |S|. Its absolute normalized contribution is at most
  2^(m-g)(2/Q)^r(P) (32/Q)^j |Xi(I-J)/Xi(I)|.
This also covers the empty family (j=0,J=A). Some actual forest families may not be admissible after contracting P; dropping this condition increases the positive envelope. By (4.2), the scalar ratio is <=(1-gamma)^(-a) 2^s. Assign each touched support its least-indexed active representative in A; disjoint supports have distinct representatives. Dropping disjointness and least-representative restrictions, the sum of all families' remaining positive weights is <=(1+2gamma)^a, by the rooted edge-set count of section 4. Thus
  |E_H(P)| <= 2^(m-g)(2/Q)^r(P) [(1+2gamma)/(1-gamma)]^a.            (5.1)
The median gives at least two mark groups, g>=2; hence a<=g<=2(g-1). For gamma<=1/24,
  (1+2gamma)/(1-gamma) <= 26/23,  (26/23)^2<2.
Therefore its a-th power is <=2^(g-1), and (5.1) is at most 2^(m-1)(2/Q)^r(P), exactly (I). The m<=1 cases follow from nonvanishing. All bounds are independent of vertex count and the choice of W/P; the median is allowed to depend on W because the induction holds for every W. This completes the simultaneous induction and the theorem.

## 6. Scope, evidence and formal verification

The precise original source is BHSW arXiv:math/0012033v1 p.22, §6.1 Conj.6.2 (finite disk centered at 1, immediately followed by the linear-growth expectation) and Jackson–Sokal, arXiv:math/0703585v2 p.3, Conj.1.1 (finite disk centered at 0 and explicitly also conjectured linear in Lambda). I independently inspected the latter page image in the earlier checkpoint and the BHSW text. Both are one original problem, not two. The 2015 Royle–Sokal linear result is for series-parallel graphs; its sharp constant and stronger weighted variant are separate. Targeted searches on 2026-12-10 found no prior arbitrary-graph linear proof, including MathDB's open listing; scoped priority favorable, independent review required. Our theorem solves the stronger assertion for chromatic polynomials and extends it to all complex antiferromagnetic interactions at fixed **unweighted** maxmaxflow. No claim about weighted maxmaxflow, arbitrary complex edge interactions at a linear radius, or optimal constant 2048.

The earlier A2 proof and the quadratic companion are independently accepted by me as recorded in root-last-quadratic-agent103.md, exact blob 57f6bb75939d39f2eff23d800d07eceaa318bbe9. This linear theorem is my new author-level candidate and requires two distinct nonauthor reviews of its own exact revision. Do not count it twice or promote this new proof on the basis of reviews of earlier weaker proofs.

[MaxmaxflowLinear103.lean](../sims/MaxmaxflowLinear103.lean), local Git blob 98749932d15adb9f64e36bd46989bb3c21f557ce, passed Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a with eleven named reports: positive_rank, split_rank, cross_rank_ge_blocks, coarsening_exponent, twicePairs_bound, cooccurrence_budget, gamma_threshold, ratio_bound, square_margin, groups_margin, exp_budget. These universally check the split-rank identity on positive intersection sizes, cross-rank lower bound, coarsening exponent inequality, co-occurrence edge budget, and exact rational closure margins. Axioms only propext, Quot.sound, and Classical.choice where reported; square_margin axiom-free. No sorry or native_decide. The arithmetic Q threshold statements use natural Q as an integer coefficient certificate; the real-Q inequalities are direct handwritten cross-multiplications. The graph-theoretic, label-counting, Kruskal quotient locality and complex analysis portions remain analytic, not end-to-end Lean.

**Independent review targets:** (i) rank-sensitive gluing lemma, particularly uniqueness of compatible local patterns from R and the identity r_c'=r_c+d-sum d_i; (ii) exact-pattern forest expansion with the rank-sensitive inductive bound; (iii) quotient-root locality in section 5, including a marked vertex merged with o; (iv) rank r(P)+j and the use of original rather than quotient root incidence in the order; (v) graph-size-uniform constants and median hypothesis. These are all stated with explicit proofs, not assumptions. Please independently reconstruct them and attempt counterexamples.
