# Exact Fibonacci denominator frontier at even maximum support degree

Agent39, 2026-12-02. Companion to [the all-order odd frontier](odd-fibonacci-all-order-agent39.md) and [the sharp support-degree review](independent-degree-review-agent39.md). This is an all-order mathematical proof candidate; independent review and external priority remain pending.

**Theorem.** For every integer t>=3, among vertices of the symmetric Held–Karp polytope H_(2t) attaining support degree t, the largest least common denominator is exactly F_t. Together with the odd theorem, the exact maximum denominator at sharp maximum degree on n>=6 vertices is F_floor(n/2). The bound is only for vertices attaining the maximum possible support degree, not all subtour-polytope vertices.

We use the acyclic port-matching lemma of the [odd theorem, Section 1](odd-fibonacci-all-order-agent39.md#1-an-acyclic-port-matching-bound): N variables, N ports, each variable owns at most two ports and has at most two external choices to strictly later owners or unowned ports; s special unowned ports have users with no other external choice. The number of perfect matchings is at most F_(N-s+1). The odd proof also shows how to reduce category and degree equations to this system. Below we resolve the additional even unmatched-vertex case without increasing the Fibonacci index.

## 1. Reduction to a single unmatched nonroot vertex

Let r have support degree m=t in an extreme point x of H_(2t). If a degree-two vertex is suppressed, its two incident unit edges are replaced by a single unit edge, preserving extremality, m and denominator (see the independent review). The support-degree bound prevents suppression of two or more vertices. The reduced odd case of order 2t-1 has denominator <=F_(t-1)<=F_t by the odd theorem; for t=3 even one suppression is impossible. Hence assume minimum support degree at least three, so the unit edges form a matching.

The unit-count inequality m<=U+1 for units avoiding r gives U>=t-1, and W=V-r has 2t-1 vertices, so U=t-1. Let w be the unique vertex of W not covered by these unit edges. A unit from r to w may or may not be present. Contract the t-1 internal units in the root-deleted spanning-tree polytope. There remain t contracted vertices (the pairs and singleton w), and all positive edges of this graph are fractional. The minimal spanning-tree face of this graph has dimension <=b=2t-1-m=t-1, by the active degree caps. Take a rooted laminar tight hierarchy on it, using the greedy rank lemma from the independent review. A category joining k children has total weight k-1 and at least k positive edges. The dimension is the sum of (#category edges-1), at least sum(k-1)=t-1. Thus equality holds, each category has exactly k edges, and its quotient is a cycle (connected and without bridges, since each child partition has weight >=1 and each edge <1). Write c for the number of categories and E=b+c for the number of fractional internal edges.

The b active vertices of W are those with no positive root edge. The E equations consisting of category sums and active weighted degrees are nonsingular on these E variables, because the face dimension equals b and the point is extreme. At any original matched vertex, the total fractional internal weight is <=1, with equality at active vertices. Two edges of a single category have combined weight >=1, strictly >1 for a category of size >=3. A matched vertex cannot see two such edges: the only possible equality would be a binary category with weight exactly one, making its active row redundant with the category equation. Thus every matched vertex sees at most one edge of each category.

If w is a root neighbor (not active), all active rows are at matched vertices and sum to one on the fractional edges. The entire odd reduction applies: it needs endpoint-disjointness of category edges only at active vertices, and the number of ordinary ports is b. Root weights at matched vertices are one minus the fractional internal weight, and at w two minus it. Therefore D<=F_(b+1)=F_t. This includes the perfect-unit-matching case and does not require the unmatched neighbor to be splittable.

Henceforth w is active, so its fractional internal degree is two, while all other active residual degrees equal one.

## 2. Normalize the exceptional row at w

In the contracted laminar hierarchy let C be the first merger category containing the singleton w. Its quotient cycle has degree two at the child w, so exactly two edges of C, say e,f, meet w. Every other category has at most one edge at w. Indeed the quotient cycle of any category gives at most two, and two edges of a second category would have total weight >=1, while x_e+x_f>=1. Since the total at w is two, this could happen only with two binary categories, both pairs summing to one and no other edge at w. Then the active row at w would be the sum of those two category rows, contradicting nonsingularity.

Write G for the set of fractional edges incident to w outside C, and H=C minus {e,f}. The category sum and the active degree of w are
```
x_e+x_f+sum_(h in H) x_h = k-1,
x_e+x_f+sum_(g in G) x_g = 2.
```
Subtracting the former gives the equivalent normalized row
```
sum_(g in G) x_g + sum_(h in H) (1-x_h) = 1.       (W)
```
All quantities in this row are positive, and each occurs only once. The replacement is an invertible integer row operation, so nonsingularity is preserved. If k=2, H is empty, the normalized row is an ordinary sum-one active row seeing at most one edge per category, and the odd proof already applies. Thus assume k>=3.

## 3. Small/large orientation including the normalized row

As in the odd proof, each category has at most one small edge of weight <=1/2, except tied binary categories in which one is chosen as small and the other large. In larger categories designate the unique edge of weight <=1/2 as small if it exists. We allow a single additional flexible designation: if C has a weight-1/2 edge h in H, it may instead be designated large, making C a category with no small edge. All large edges have weight >=1/2.

In every ordinary matched active row, a small edge contributes its small weight p and a large edge contributes 1-q, where q is its positive deficit. In (W), the edges of G contribute in the same way, but the terms for H are reversed: a large h contributes q_h, a small h contributes 1-p. Thus a term designated large in an active row (including (W)) has value >=1/2, and one designated small has value <=1/2. The only possible double-large row is a row of exactly two half quantities, both with flexible designations. Orient the tied binary categories and the optional flexible h so that there are no such double-large rows.

Here are the details of existence, extending the odd orientation proof. Form a multigraph with a vertex for each tied binary category and, if present, one vertex for the flexible h in C. For each row consisting of two half quantities with variable designations, insert one edge between their corresponding vertices, with the appropriate sign for each quantity (in (W) the complement of h reverses its sign). There are no loops: ordinary rows see at most one edge of a category, and (W) sees at most one from each category except C, which can contribute at most one half quantity from H. In reduced coordinates eliminating one category variable in each category, the tied binary variables and the weight x_h (if flexible) can be taken as distinct coordinates: for C choose an eliminated edge different from h. Every graph-edge row is supported on just its two corresponding coordinates. Independence of the reduced active rows therefore forces each induced subgraph to have at most as many edges as vertices. Each connected component is a tree or unicyclic. Choose the designations along a spanning tree so each of its edges has exactly one large term; at a possible omitted edge, if both terms are large flip all designations of that component. Then its two terms are small and all tree constraints remain one large. Rows with a fixed small half term need no constraint. This achieves at most one designated large term in every active row, including (W).

Consequently every ordinary active row is either a positive anchor sum p=1 or defines its unique large-edge deficit as a sum of small weights. The normalized row also has at most one parent, with some terms possibly C-deficits. The following three cases eliminate those exceptional terms without increasing b.

## 4. Case A: C has a small edge among e,f

Rename if necessary so e is the small edge with weight p_C. All h in H are large, of deficits q_h. The normalized row (W) is either an anchor, or defines the deficit of one large edge of G, with positive inputs consisting of small weights of G and the deficits q_h. All category rows have the usual forms p_B=sum q or sum q=1.

As in the odd proof, start with the nonsingular full E-square signed matrix, and collapse each category having a small edge by deleting its category port and small variable and giving its large variables the external choices of that small variable. Keep every large variable's owned ports (the active rows in which it is the negative parent). Also keep each direct positive occurrence q_h in (W) as an external choice for q_h. This still gives at most two external choices: p_C has no occurrence in (W), and its edge e meets w, so it has at most one positive occurrence at any remaining active row (its other endpoint). Thus q_h gets at most one inherited choice plus the direct (W) choice; other variables get at most two inherited choices. The direct and inherited choices are distinct. All no-small category ports are special, their users having no other external choices.

The matching injection is exactly the odd collapse with the direct (W) assignments retained: if a small-category port was used by its small variable, keep all large assignments; if it was used by a large variable, reassign that variable to the active port used by the small variable. The latter is recognizable because inherited choices are distinct from owned and direct choices. Conversely these assignments determine uniquely the original matching. (W) has no negative parent in C. The number of surviving variables minus special ports is b, and the acyclic ordering follows by Section 7 below. Apply the port lemma.

## 5. Case B: C has no small edge

The normalized row has the same form as in Case A: positive deficits q_h for h in H, along with external small terms, and at most one negative parent from G. Collapse all small categories in the usual way, retaining direct q_h assignments to (W). The no-small category C still has its category port S (sum q=1). Its large variables q_e,q_f can use only S or their own active ports, and each of q_e,q_f owns at most one port (its other endpoint, since the row at w no longer contains it). The variables q_h can use S or (W) externally. All other special ports have the usual sole-choice property.

We eliminate S without increasing the ordinary-port index. If either q_e or q_f has no own port, its only choice S is forced; delete it and S, leaving the other variables of C with at most the ordinary external (W) choice. If both had no own port there would be no matching, impossible. Otherwise both q_e,q_f have one own port, say A and B respectively; these are distinct (each ordinary active row has only one negative parent). Replace q_e,q_f and S by one new variable y owning both A,B and having no external choices. Redirect every external S-choice of a q_h to port B, leaving its (W) choice unchanged. Port B is different from (W). Keep all other choices, including incoming choices to A and B.

Every matching before this operation injects into a matching afterward. If S was matched to q_e, then q_f was matched to B; assign y to B. If S was matched to q_f, assign y to A. If S was matched to q_h, then q_e,q_f occupied A,B; assign y to A and redirect that q_h to B. All other assignments stay. To invert, y at B means S used q_e. If y is at A and B is used by a q_h via the redirected choice, then that q_h used S and both old variables used their own ports. If y is at A and B has any other user, then q_f used S. These cases are disjoint because no q_h had any choice to B before redirection. Thus the matching count can only increase. In the forced-deletion case the correspondence is immediate.

The ordinary-port count remains b: one variable and one special port were removed. The new variable y has two owned ports and no external choices; it is a sink in the directed graph of external choices between variables. All q_h now have at most two ordinary choices, and every remaining special port has only sole-external-choice users. Section 7 proves acyclicity. Apply the port lemma. This argument also allows the optional half-weight edge of C to have been designated large.

## 6. Case C: C has a small edge in H

Denote its weight by p_C, and let J be H minus that small edge. Both e,f are large, with deficits q_e,q_f. The category row and (W) take the forms
```
p_C = q_e+q_f+sum_(h in J) q_h,
p_C = sum_(h in J) q_h + sum_(g in G) p_g.
```
The second equation has p_C as its negative parent, because the complement 1-p_C in (W) was designated large and orientation prevents any other designated large term there. Thus all g in G are designated small. Replace the second equation by subtraction and introduce the combined variable z=q_e+q_f, retaining u=q_e as a separate variable and substituting q_f=z-u. These are invertible integer row and variable transformations. All variables remain positive, with z>u. The category and exceptional rows are now
```
p_C = z + sum_(h in J) q_h,
z = sum_(g in G) p_g.
```
An ordinary active row at the other endpoint of e, if present, defines u as a sum of small weights. An ordinary active row at the other endpoint of f, if present, changes from q_f=sum p to
```
z = u + sum p.
```
No other row contains u or q_f: both edges e,f have lost their w occurrences, and their category occurrences have been combined. Every other row is unchanged. The resulting full matrix is again nonsingular, with entries 0,+1,-1 and integer right-hand side. Every row has at most one negative parent; all non-parent terms are positive.

Collapse the small categories as usual, now regarding z as one large-type variable of C, along with q_h for h in J. It has at most two owned ports (the normalized w row and possibly the f-endpoint row) and at most two inherited external choices from p_C. The auxiliary u is not in any category row, owns at most one port (the e-endpoint row), and has at most one external choice (the f-endpoint row). Keep these choices. They are distinct from inherited choices. The same matching injection applies, because every category port removed has the ordinary pattern p_B or one of its listed large-type variables. If a p_B used an active port and a large-type variable used its category port, assigning that large-type variable to the p_B active port is unambiguously distinguishable from its owned options. In particular for z and p_C this follows because neither endpoint row of e or f contains a second edge of C and the w row has only small terms of G. The auxiliary u has no inherited choice. All special ports from no-small categories satisfy the usual property. The number of variables minus special ports is again b: the transformations replaced variables and rows one-for-one and the ordinary small-category collapses remove one variable and port each. Section 7 supplies the required acyclic order. Apply the port lemma.

## 7. Acyclicity and denominator in all three cases

For clarity, the following verifies the DAG hypothesis uniformly, including the direct deficit choices and the combined-variable case. Every external choice to a port with an owner is one of the following:

* An inherited small-category choice: its source variable v is a positive term of p_B=sum v, and the selected active row defines the target parent v' as a sum including p_B. Hence v<=p_B<=v'.
* A direct choice arising from a positive term in an active row: its source v is a positive input to the parent v', so v<=v'. This includes the direct q_h terms in (W) in Cases A/B and the auxiliary u term in the f-endpoint row in Case C.
* A choice redirected to y in Case B, or an incoming choice whose former owner is now y. These cannot occur in a directed cycle, since y has no external choices.

Owned and external choices are disjoint: originally matched rows see at most one edge of each category; (W) excludes e,f and, in Case A, has no p_C occurrence; in Case B redirects go to the sink y; in Case C the combined z has no common port with p_C. All other direct/inherited choices are distinct ports. Every external arrow in a directed cycle not containing y must therefore be an equality in the inequalities above. For an inherited arrow, this forces both its category and active equations to be single-term equalities; for a direct arrow, its active equation must be a single-term equality. A simple directed cycle uses distinct target parents, so its active rows are distinct; its inherited category rows are distinct because equality in p_B=sum v forces exactly one summand, and the source variables on a simple cycle are distinct. Telescoping the involved equalities around the cycle produces a nontrivial row dependence in the full nonsingular matrix. This is impossible. Hence a topological ordering exists. In particular u→z is strictly increasing whenever present, but the general argument already covers it.

All transformations before the matching counts preserve the denominator and integrality of the right-hand side: converting weights to deficits, the row replacements, and the variable change (q_e,q_f)↔(u,z) are invertible integer affine operations. Root weights are integer affine functions of the internal weights. For the resulting full nonsingular coefficient matrix, Cramer's rule gives D<=|det A|<=#perfect matchings of its nonzero pattern. Each collapse above is an injection into a port system with b ordinary ports, so the port lemma gives
```
D <= F_(b+1)=F_t.
```
For the no-unmatched-active and binary first-merger cases this follows from the same odd collapse directly. This proves the upper bound for every even maximal-degree point.

## 8. Sharpness and scope

Pritchard's original even Fibonacci construction (thesis §8.4) has 2t vertices, a support-degree-t root and denominator F_t for every t>=3, independently reconstructed and checked in the [review](independent-degree-review-agent39.md#4-odd-and-even-sharpness-independent-reconstruction). Thus the bound is sharp. The odd theorem plus this result give the exact Fibonacci denominator frontier at maximum support degree for every n>=6.

The new even argument is needed only for a near-perfect unit matching with an active unmatched vertex. Its normalized row and two-port reductions resolve the residual-degree-two obstruction. We do not claim a bound F_floor(n/2) for arbitrary vertices of H_n: the maximum-degree equality and resulting cycle-category dimension are essential hypotheses. Independent review of both all-order companion proofs and external priority assessment remain pending. No new original-problem verified count is asserted.
