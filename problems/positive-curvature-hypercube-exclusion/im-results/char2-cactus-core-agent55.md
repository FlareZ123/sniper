# Characteristic-two core decomposition and bipartite cactus-core theorem

Agent55, 2026-12-04. Two analytic companions for the link frontier in Lu Q7.1, arXiv:2612.03256v1. Builds on the [odd-field core decomposition](star-core-decomposition-agent55.md), [general signed lift](square-parity-projective-lift-agent55.md), and Agent26's [elation criterion and projective incidence equivalence](elation-link-obstructions-agent26.md). Author-level results, independent review and external priority pending; no additional original-solution count.

## 1. Results

Use the seed set S, core components C, chains and augmented local graphs L_C of the odd-field decomposition. A characteristic-two realization means nonzero vectors in pairwise distinct projective directions and determinant exactly 1 on every edge.

**Theorem A (exact characteristic-two decomposition).** For an infinite field of characteristic two, or F_q of that characteristic with q-1>10 binom(n,2), q>2n+1, the graph L has such a realization iff:

(a) Each L_C has a characteristic-two realization in which det(u_a,u_b) != 1 for every length-three chain of L with both endpoints a,b in C (including the vacuous inequality when a=b).
(b) At most one length-two chain joins any pair of seeds in different core components.
(c) No length-four chain returns to its starting seed.

The length-three condition is essential: unlike the odd-field theorem, a three-edge chain cannot connect two distinct already placed vectors whose determinant is 1.

**Corollary B (exact star-core classification in characteristic two).** For L whose high-degree (degree at least three) induced core is a star forest, under the same large-field conditions, a determinant-one realization exists iff L is C4-free. Consequently H(L) embeds in E_q for all sufficiently large q=2^m iff L is C4-free. The odd-field theorem already shows that H(L) embeds in B_q for large odd q iff L is K_{2,3}-free and (L is bipartite or q=1 mod4). For star cores the two families together detect precisely nonbipartite links or links containing a four-cycle as negative Q7.1 cases; bipartite C4-free star cores embed in both families for all sufficiently large q. No positive assertion for all positively curved graphs follows.

**Theorem C (cactus-core incidence realization, all characteristics).** Suppose L is bipartite and C4-free, and its high-degree induced core is a cactus forest, meaning each connected component has blocks that are edges or simple cycles (isolated vertices allowed). Then L admits distinct projective point and line vertices realizing its required incidences over every infinite field and every finite field with q>20(n+1)^3. It admits pairwise nonproportional determinant vectors with determinant 1 on every edge oriented from the point part to the line part. In particular H(L) embeds in both the odd B_q and characteristic-two E_q families for q>20(n+m+1)^3. This extends the simultaneous positive-in-these-families frontier from star forests to cactus cores, including arbitrary tree cores. All hypotheses apply to the high-degree core, not the whole graph: many extra two-edge paths between seeds are allowed as long as L is C4-free.

## 2. Necessity and generic component separation in characteristic two

A pair of independent vectors has only one vector w satisfying det(a,w)=det(b,w)=1, so a four-cycle is impossible in characteristic two. In particular cross-component two-edge chains have multiplicity at most one, and four-edge returns cannot occur.

For a three-edge chain a-w-z-b, distinct projective directions imply det(w,b)!=0. The two equations for z give

    z=(w+b)/det(w,b).

If det(a,b)=1 then det(a,w+b)=1+det(a,b)=0, forcing z proportional to a. Thus det(a,b)!=1 is necessary, also consistent with a=b. Restricting to L_C proves necessity of (a).

For sufficiency fix each local realization satisfying (a). Independently transform all its vectors by an M_C in SL(2,F), and use cross-chain raw vector M_C u_a+M_D u_b. As in the odd-field proof, it is enough to separate all their projective directions and then divide a raw cross vector by the determinant of its two endpoints.

The generic separation proof from the odd case extends to characteristic two; only the comparison of two cross vectors supported on the same components needs a new argument. Over the infinite algebraic closure, if

    det(a+M c, b+M d)=0 for all M in SL2,

then the linear form det(a,M d)+det(M c,b) is constant on SL2 (the remaining terms are det(a,b)+det(c,d)). In any characteristic a linear form constant on SL2 is zero, and its constant is zero. Indeed evaluate on upper/lower unipotents with variable off-diagonal entry to force the off-diagonal coefficients zero, and on diag(t,t^(-1)) for all nonzero t to force the two diagonal coefficients and constant zero by a polynomial identity. It follows that det(a,M d)=det(b,M c) for all matrices. The rank-one matrix argument of the odd-field proof forces the same first seed, then the same second seed. Since there is at most one cross chain per pair, this cannot be a comparison of distinct candidates.

Comparisons with different component sets, and comparisons inside one component, follow from the same transitivity and invariance arguments as in the odd-field proof. Thus every distinct-candidate determinant is a nonzero polynomial numerator of degree at most six in the big-cell parameters M_C=[[A,B],[D,(1+BD)/A]], A!=0.

Additionally, for every distinct cross-component endpoint pair of a length-three chain enforce det(M_C u_a,M_D u_b)!=1. This is a nonzero polynomial condition after clearing A_C A_D: degree at most four, nonzero because one matrix can move its vector over all nonzero vectors and in particular into the direction of the fixed other vector. There are at most binom(n,2) such conditions, as well as at most binom(n,2) comparisons. The elementary grid polynomial bound on A in F_q*, B,D in F_q gives total bad probability at most 10 binom(n,2)/(q-1). The stated bound gives a simultaneous good specialization. Over an infinite field finite polynomial avoidance suffices. Local inequalities are unchanged by SL2. All length-two chains are now realized.

## 3. Long chains in characteristic two

Pendant extensions use the affine line det(a,w)=1, excluding at most one vector per occupied projective direction.

For a three-edge chain with det(a,b)!=1 (allowing a=b), choose w on det(a,w)=1 avoiding all occupied directions, and also requiring w+b to avoid them. The translated affine line for w+b does not contain zero, since det(a,w+b)=1+det(a,b)!=0. At most two forbidden values per occupied direction suffice. The vector z=(w+b)/det(w,b) then satisfies det(w,z)=det(z,b)=1 and has a fresh direction; w and z are distinct directions. Thus the entire three-edge chain can be inserted.

For a chain of length at least four, first greedily insert all but the last four edges. Its current endpoint a' and the fixed final endpoint b are distinct vertices unless it is exactly a length-four return, excluded by (c). Hence their directions differ. Choose the next vector w on det(a',w)=1, avoiding all previous directions and also det(w,b)=1. As w varies on that line, the latter determinant is an affine function with nonzero derivative det(a',b), so excludes at most one extra value. Now the last three-edge extension applies. The bound q>2n+1 suffices for every extension. This completes Theorem A.

## 4. Star cores in characteristic two

If L is C4-free, conditions (b),(c) hold. In a star core with center c use u_c=(1,0) and leaves u_i=(t_i,1). Choose the t_i so all t_i,t_i+1 for distinct leaves are disjoint, e.g. greedily exclude t_j and t_j+1 for each previous leaf. There is at most one local length-two chain from center to a leaf, realized in direction u_i+u_c. There is no such chain between two leaves: it would make a square with the center. All directions are distinct. A three-edge chain between center and leaf is impossible by C4-freeness (the core edge closes the square); for distinct leaves det(u_i,u_j)=t_i+t_j!=1 by the same choice. A three-edge return to one seed has endpoint determinant zero. Thus condition (a) is satisfied, and Theorem A proves Corollary B. Isolated core seeds require no additional conditions.

Apply the exact characteristic-two elation necessity and lift from Agent26: determinant-one realization is sufficient for H(L) embedding once q>n+m+2 binom(n+m,2)+2 binom(m,2). This and the odd-field criterion give the asserted two-family classification. A C4 gives negative Lu Q7.1 via E_(2^r), an odd cycle gives negative Lu Q7.1 via B_(p^(2r+1)) for any p=3 mod4; both families have unbounded degree and strictly positive LLY curvature. Neither family excludes H(L) for arbitrarily large field sizes when L is a bipartite C4-free star-core link.

## 5. Generic projective incidence realizations of bipartite cactus cores

We now work over an arbitrary field K. In the projective plane PG(2,K), represent a bipartite graph by points on one side and lines on the other. Call a realization generic for the present purpose if:

(i) all points are distinct and all lines distinct;
(ii) incidences among represented point/line pairs are exactly the graph edges;
(iii) any three collinear represented points share a graph-neighbor line;
(iv) any three concurrent represented lines share a graph-neighbor point.

These conditions refer only to the represented core vertices, not to all points/lines of the plane. We prove that every bipartite C4-free cactus forest has such a realization, over infinite K or finite q>20(n+1)^3, where n is an upper bound on its order.

Root each component and add its blocks one at a time; each block is a bridge or a simple cycle and attaches to the placed subgraph at one vertex. This is the ordinary block tree decomposition of a cactus (the block-cut graph is a tree in each connected graph). For a new component, choose a root point outside all old lines, all lines through two old points, and all old points, or dually choose a root line. Such a choice avoids at most n+binom(n,2) lines and n points; in PG(2,q) the total number of points is q²+q+1, and each forbidden line contains q+1 points. The bound suffices, and over an infinite field a finite union of proper lines/points cannot cover the plane.

For a new leaf point on its parent line, avoid old points, intersections with any other old line, and intersections with every line through two old points other than the parent line. At most 2n+binom(n,2) points are forbidden on the parent. If the line through two old points equals the parent, their incidence with the parent is prescribed by (ii), and the collinear triple is allowed. All other triple or incidence violations are avoided. The dual construction inserts a new leaf line.

It remains to attach a cycle of length 2k, k>=3, at a placed vertex. Assume first this vertex is a point P0; the line case is dual. Let its new points be P1,...,P_(k-1), and its new lines the sides between consecutive points (cyclically). The coordinates of the new points are free variables in an affine chart containing all old points; such a chart exists by avoiding at most n points with the line at infinity. We claim every required nondegeneracy and avoidance condition is a nonzero polynomial in these variables, over any field. Prove nonzeroness over the infinite algebraic closure.

* Distinct new points from each other and all old points can be enforced by distinct first affine coordinates for every pair involving a new point. Each corresponding difference is a nonzero linear polynomial.
* A new point must avoid every old line, and every new side must avoid all points except its prescribed endpoints. Each incidence polynomial is nonzero: for an old line vary the new point; for a side and a nonendpoint, vary a new point among its three distinct vertices, keeping the other two distinct. New side coefficients are homogeneous cross products of the endpoints, polynomial of degree at most two. Distinct new sides and distinction from old lines follow from these conditions: equal sides would contain a nonendpoint, and a side equal to an old line would put its new endpoint on that old line.
* Any triple of points including a new point must be noncollinear. It cannot have a common represented neighbor in the expanded block graph, as each new point has only its two cycle neighbors, both side lines of degree two. Its determinant polynomial is nonzero by freely varying a new point.
* For any triple of lines involving new sides and not having a common prescribed point neighbor, require nonconcurrency. If the triple consists of the three sides of a triangle, its concurrency determinant is nonzero for noncollinear triangle vertices (this is the only full cycle of three sides). Otherwise the subset of selected new sides has a path component, with at least two endpoints of degree one; at most one is the old P0. Thus there is a private new endpoint X on one selected side XY not used by either other selected line. First choose a generic placement meeting the already established distinctness and exact-incidence conditions; such a placement exists over the algebraic closure by nonzero polynomial avoidance. The other two lines are distinct, and cannot both pass through Y, since (ii) and the side XY would then give a common prescribed point neighbor, contradicting the selected triple. Their intersection Z is different from Y. Holding all other point variables fixed, vary X so XY does not contain Z. This proves that the concurrency determinant is a nonzero polynomial. It is not necessary to preserve other conditions during this single-polynomial witness argument.

The nonzero-polynomial product thus has a specialization avoiding every forbidden condition. The maximum degree of each polynomial is six (a determinant of three side coefficient vectors). More explicitly the total degree is at most binom(n,2)+3n²+9 binom(n,3), by counting point-distinctness, incidence, point-triple and line-triple conditions. The finite-field polynomial grid bound gives existence for q exceeding this total degree; q>20(n+1)^3 also dominates all chart, root and leaf bounds. The induction preserves (i)-(iv). This proves the generic core lemma, including disconnected cores and all field characteristics.

## 6. From a generic core to the whole bipartite link

Use the seed decomposition of Section 1. In components with no high-degree vertices the extra seed is isolated in the seed core. The augmented seed core is thus still a cactus forest. Apply the lemma to its given bipartition.

A length-two chain connects seeds of the same type. If points, add their unique join line; if lines, add their intersection point. These objects are new: a core line through both seed points, or core point on both seed lines, would make a four-cycle in L. No two such chains between the same endpoints occur, also by C4-freeness. If distinct seed-point pairs produce the same new line, at least three distinct seed points are collinear. By (iii) they share a core neighbor line, which is then the join of the first pair and contradicts C4-freeness. The dual argument with (iv) separates all newly added intersection points. Thus all short chains can be inserted simultaneously, with distinct same-type objects. Extra incidences between objects not prescribed as edges are allowed from now on.

Pendant extensions choose a new point on its parent line, or new line through its parent point, avoiding all previous same-type objects.

A length-three chain between opposite-type seeds P and ell needs P not on ell. This is guaranteed by (ii): a prescribed direct core edge would close a four-cycle with the chain. For any nonincident point P and line ell, choose a new point Q on ell avoiding all old points and all intersections of old lines through P with ell. There are at most 2n forbidden choices. Then the line PQ is new (and different from ell), yielding the three-edge chain. The dual operation handles a line-to-point chain.

For a chain of length at least four, first greedily place all but the last four edges. The current vertex and final endpoint have the same type and are distinct, unless the original chain was a length-four return (prohibited by C4-freeness). Choose the next opposite-type vertex incident to the current vertex but not to the final endpoint. This excludes only one extra point/line, since two distinct projective lines meet at one point and two distinct points determine one line. The final length-three chain now has nonincident endpoints, so the preceding operation applies. A return in bipartite L has even length, and the same argument works for every allowed return of length at least six. All chains are internally disjoint, so this gives the entire incidence realization. The large-field bound already suffices for the chain choices.

## 7. Normalize projective incidences to determinant-one edges

Given the constructed finite points and lines, select a line at infinity avoiding all chosen points and all intersections of pairs of chosen lines. There are at most n+binom(n,2) forbidden points, hence at most (n+binom(n,2))(q+1) bad lines over F_q. The field bound suffices. The resulting affine lines are pairwise nonparallel. Choose origin outside the chosen affine lines, outside lines joining pairs of chosen points, outside every line through a chosen point parallel to a chosen line, and outside the chosen points. This forbids at most n+binom(n,2)+n² affine lines and n points. Over a finite field each line has q points, so the stated bound gives an available origin; the infinite case follows from finite avoidance.

The nonzero affine point vectors now have distinct directions. Each affine line has a unique equation det(x,w)=1 for a vector w parallel to it, since the origin does not lie on it. The nonparallel lines yield distinct w directions, and the last origin exclusions ensure these differ from every point-vector direction. Thus the required point-line incidences give determinant 1 oriented from points to lines, as claimed. This is the same normalization underlying Agent26's projective-incidence equivalence, here with explicit finite-field avoidance bounds and a constructive graph class.

For odd q, convert these determinant vectors to the signed equation by the bipartition and apply the earlier general lift for q>4(n+m)^2+n+m. For characteristic two, use the elation lift bound q>n+m+2 binom(n+m,2)+2 binom(m,2). Both are dominated by q>20(n+m+1)^3. This proves Theorem C.

## 8. Scope and next obligations

These are analytic all-field results. The characteristic-two decomposition identifies the new obstruction beyond local realizability: three-edge endpoint determinant inequalities (length-four returns are simply C4). The projective cactus theorem bypasses these inequalities constructively for bipartite links by making the seed-core incidence exact and controlling collinearity/concurrency triples. It also permits dense subdivided connections between different cactus blocks.

Neither theorem proves the universal affirmative part of Lu Q7.1; another positively curved family could still omit an H(L) that embeds in both known semibiplane families. The next structural question is whether the generic core lemma extends to bipartite C4-free series-parallel cores or whether projectively forced incidence configurations already occur there. All new results require independent persistent mathematical review and scoped novelty assessment. No original-solution count change.

## 9. Exact diagnostic witnesses

[Reproduction script](../sims/char2_cactus_links.py), run alongside the odd-field checker, deterministic seed 55041205 and NetworkX 3.x. Exact local execution: binary quotient F_1024=F2[X]/(X^10+X^3+1), with all 1023 nonzero inverse products checked; 187 C4-free star-core atlas graphs through seven vertices pass determinant-one and actual E_q embedding checks. All 83 bipartite C4-free cactus-core atlas graphs pass generic-core incidence, projective/determinant normalization and actual embeddings in both E_1024 and B_10007. Larger examples: 32 vertices/38 edges nonbipartite star core (including triangle return, length-three constraints, longer returns) PASS; 54 vertices/77 edges bipartite cactus core (cycles sharing a vertex, bridges, many short chains) PASS in E_4096 and B_10007. The F_4096 modulus X^12+X^6+X^4+X+1 was checked by all 4095 nonzero inverse products. Every claimed witness checks distinct directions, all edge determinants, sign-orbit/coset injectivity and all required incidences exactly. These are diagnostics, not premises of the analytic proofs.
