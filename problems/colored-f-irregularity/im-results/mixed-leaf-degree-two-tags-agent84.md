# Mixed leaf / degree-two sparse tags: bounded collision gap

Agent84, 2026-12-06. New author-level partial theorem toward Dovzhenok [arXiv:2612.05704v1](https://arxiv.org/abs/2612.05704), Problem 1(1),(3) and strict palette. Combines, and explicitly credits, A76 [leaf collision accounting](leaf-collision-tags-agent76.md) (blob dc6fea74ede16ec4b2b0ea0e3eed8ccfaf6f02f2) and A77 [two-fine-stage arithmetic](multistage-triangle-free-tags-agent77.md) (blob d39cd74a46dbb82e3ebf33310dcb879f4785d670). New ingredients: leaf-safe derivative witness, signed coarse-stage max, exact incorporation of collision polynomial into the fine derivative ratio, and different-stage leaf polynomial saving. This is not a full solution of Problem 1.

## 1. Statement

Let F be a connected totally vertex-and-edge-colored simple graph, or weakly connected totally colored orientation, of order k>=4, not a star. Degrees, adjacency and connectivity throughout refer to the underlying simple graph; every homomorphism respects actual vertex/edge colors and directions.

For every actual vertex color c put
    r(c)=min{deg(y)-1 : xy in E(F), color(x)=c, deg(y)>=2}.
This is positive and well-defined: if a vertex had only degree-one neighbors, connectedness would make F a star. Put
    d(c)=min{deg(z): x,y,z distinct, color(x)=c, xy in E(F),
                  deg(y)=1, xz not in E(F), color(y)=color(z)}
and d(c)=infinity if the set is empty. Suppose:

* For each c with r(c)=1, some length-two path x-y-z has color(x)=c and deg(y)=2, and either xz is absent with deg(z)>=2, or xz is present with deg(z)>=3.
* For every color c with finite d(c), r(c)<=d(c)+4.

Then F has connected strict-palette irregular hosts of arbitrarily large orders, and the minimum positive literal F-copy degree tends to infinity.

In particular the second condition is automatic for maximum degree <=6, or whenever all leaf colors rule out the indicated collisions. Thus all totally colored connected triangle-free nonstar patterns of maximum degree <=6 with no degree-two vertex adjacent to a leaf are covered, as are much broader patterns satisfying the two actual-color conditions. Arbitrarily many leaves may share colors with other leaves or internal vertices; no fresh-palette hypothesis is imposed. Stars and no-degree-two patterns were already settled by A76/A77. A pendant path/triangle as the only minimal incidence for a root color, and a collision gap >4, are not covered by this argument.

We count injective embeddings with a marked source root (each embedding whose image contains the host vertex has exactly one such root). Dividing at the end by the positive constant |Aut_col(F)| gives the literal count of vertex-and-edge/arc subgraphs, not induced copies.

## 2. Template and polynomial witnesses

Use the girth-ten finite incidence template R of A76 (Section 2). For completeness, take independent free generators a_(b,x) for b=1,2 and source positions x. On reduced words of length <=8, extend partial right multiplication by each generator to a permutation; the finite generated group has no nonempty freely reduced relation of length <=8, because each such word moves the empty word along its prefixes. Index blocks by (b,h) for group elements h, with role x occupied by (color(x), h a_(b,x)). Insert the exact F edges of every block and keep one incidence component. Every vertex belongs to two blocks in every source role of its actual color. The incidence bipartite graph has girth >=10 (a simple shorter cycle would give a nonempty reduced relation). Consequently blocks meet in at most one vertex, their induced graphs are exactly F, an outside vertex has at most one neighbor in a block, and if blocks S,T share i then a vertex in T minus i has no neighbors in S minus i. R is connected and uses exactly the required palettes.

Moreover for distinct i,j and a specified source role of i, at least one of its two blocks through i avoids j and has no neighbor of j in S minus i. A bad block gives a simple incidence path of length <=4 from j to i ending through S: either j belongs to S or an edge from j to a vertex of S minus i comes from another block. Two bad blocks would give distinct simple paths of length <=4, hence an incidence cycle of length <=8. This leaf-safe witness is the A76 improvement.

Index template roles by i=1,...,m, set r_i=r(c(i)), and s_i=min{deg(x):color(x)=c(i)}. Define d_i as in d(c(i)) but additionally require a colored homomorphism phi:F->R with phi(x)=i, phi(y)=phi(z). Thus d_i>=d(c(i)), and r_i<=d_i+4 whenever d_i finite. All sums below are over finitely many colored homomorphisms phi and marked positions. On positive weights w define
    U_i(w)=sum_(phi,x:phi(x)=i) prod_(v!=x) w_(phi(v)),
    V_i(w)=same sum restricted to deg(x)=s_i.
These are positive. The good block S through i in a minimum-degree source role gives the squarefree monomial over S minus i in U_i,V_i but neither U_j nor V_j: otherwise the associated homomorphism would inject onto (S minus i) union {j}, with the source position at j isolated in its required graph, impossible. In particular U_i are pairwise distinct polynomials and V_i are distinct within equal-s_i groups.

Define derivative polynomials
    P_(i,l)(w)=sum_(phi,x~y~z: x!=z, phi(x)=i, phi(z)=l,
                                deg(y)=r_i+1) prod_(v notin {x,y,z}) w_(phi(v)).
B_i=sum_l P_(i,l)>0. We prove that the nonzero P_(i,l) are not all proportional. Choose a minimum nonleaf incidence x-y, and a second neighbor z of y; for r_i=1 use the first theorem hypothesis. Let S,T be the two blocks through i in the same source role x. Let j,l be the images of y,z in S, and l' the image of z in T. The squarefree monomial M over S minus {i,j,l} occurs in P_(i,l), and P_(i,l') is nonzero. Suppose M also occurs in the latter. The marked root x' maps to i, z' maps to l', and the remaining positions except y' map bijectively to S minus {i,j,l}. Thus the source graph with y',z' deleted maps injectively into the copy F with y,z deleted in S.

If r_i>=2, y' has a third neighbor mapped to S minus i, hence phi(y') has two distinct neighbors in S including i and must belong to S minus i. It cannot be adjacent to l', contradiction.

If r_i=1 and xz is absent, l' has no neighbors in S (including i), so z' must be a leaf, its only neighbor y'. The source deletion of y',z' removes two edges; the witness deletion of y,z removes deg(y)+deg(z)-1>=3. The injective map of the remainder into the induced smaller-edge graph is impossible. This edge-count argument, rather than assuming z' cannot be a leaf, is the new mixed-degree point.

If r_i=1 and xz is present with deg(z)>=3, l' has at most one neighbor in S, namely i. Then z' has degree at most two, and deleting y',z' removes at most three edges, whereas the witness deletion removes at least four. Again impossible. All statements use underlying simple edges; color and orientation restrictions only restrict the set of maps. Hence M is absent from P_(i,l'), proving nonproportionality.

Choose a positive integer slope vector a=(a_l) such that D_i=sum_l a_l P_(i,l) is not proportional to B_i for every i. For each i the excluded vectors lie in a proper linear subspace, and a finite union of these cannot cover the positive integer lattice (the product of nonzero linear equations is nonzero). Choose a positive w^0 where all U differences, relevant V differences and some partial derivative of D_i/B_i for every i are nonzero. These are finitely many nonzero polynomial conditions after clearing denominators. Choose a fixed odd integer c>=3 so V_i(w^0) != c^(-s_i)V_j(w^0) for every equal-s_i pair (finitely many exclusions, including i=j automatically). Choose a compact positive rectangle K of nonzero volume around w^0, contained in the interior of a slightly larger K+, on which all these strict separations persist uniformly, all U,V,B positive and bounded below, and each selected derivative of D_i/B_i stays bounded away from zero.

## 3. Stage parameters and host

Choose 0<alpha<1/4 and finite increasing coarse exponents beta_1,...,beta_t in (0,1/2), beta_(g+1)>2 beta_g, such that
    sum beta_g + 2 alpha > 1,
    beta_t(a+1)-alpha(a-2)<1 for all integers 1<=a<=k-1.
Avoid coincidences gamma*s=gamma'*s' for distinct exponents gamma,gamma' from {beta_1,...,beta_t,alpha} and 1<=s,s'<=k-1, and avoid beta_g(r_i-d_i)=1 for finite d_i. Existence: take alpha=1/4-epsilon, beta_t=1/4+2epsilon with 0<epsilon<1/(12(k-1)), choose a sufficiently long geometric predecessor sequence of ratio slightly >2 so its sum approaches 2 beta_t, and use the strict inequalities (the second displayed left side is 3/4+3 epsilon a). A sufficiently small rational perturbation avoids the finite proper hyperplanes.

Let n tend to infinity through integers, L be the nearest positive odd integer to n^alpha, fine label counts L,cL, coarse counts L_g=floor(n^beta_g). Later select w=w(n) in K and take N_l nearest positive multiple of cL to n w_l, so w'=N/n in K+, ||w'-w||=O(L/n). Prescribe in fine stage h with count L_h^* the integer margins
    D_(l,h,b)=N_l/L_h^* + a_(l,h)(b-(L_h^*-1)/2),
    a_(l,1)=1, a_(l,2)=a_l, 0<=b<L_h^*.
All positive for large n, sum N_l, and differ from N_l/L_h^* by O(L). For a coarse stage g choose small fixed eta>0 and increasing nearly affine margins with sum N_l, in [(1-eta)N_l/L_g,(1+eta)N_l/L_g], consecutive gaps Theta(n/L_g^2). E.g. H=floor(eta N_l/(10L_g^2)); divide N_l-H L_g(L_g-1)/2=L_g b+r with 0<=r<L_g, and use b+Hj+[j>=L_g-r]. Choose eta so the equal-exponent role-stage coefficient intervals in Section 4 remain disjoint.

Apply A77's balanced injective-code lemma with joint upper bounds (multistage proof, Section 4). Precisely, for N positions and a fixed number of coordinates with L_g labels, prescribed positive marginals <=C N/L_g, if product L_g/N tends to infinity and max_{g!=h} L_g L_h=O(N^(1-delta)) for delta>0, there are N distinct words with those marginals and each pair of labels at different coordinates has intersection O(N/(L_g L_h)). Both hypotheses hold by the stage inequalities and max exponent <1/2. For clarity, its proof takes independent uniform permutations of labeled stubs partitioned into prescribed label groups. Canonical collision events specify two positions and two same-label stubs per coordinate; probability p=(N)_2^(-q), where q is the fixed number of coordinates. Sharing a prescribed position or stub in any coordinate defines lopsided dependence: forcing assignments by swaps preserves every occurring event disjoint in positions and stubs, and sends the uniform distribution to the conditional uniform distribution. The sum of probabilities of collision events meeting a fixed position/stub is O(N/product L_g)=o(1), so the asymmetric local lemma with weights 2p gives positive probability of collision avoidance. For an external canonical event specifying t positions and stubs in each of two coordinates, the conditional probability after collision avoidance is at most its unconditioned probability times exp(o(t)): split events into neighbors and nonneighbors, use the forcing inequality and the local-lemma conditional bounds for neighbors. A pair of label classes of sizes d,e has probability of intersection >=t at most binom(N,t)(d)_t(e)_t/(N)_t^2 <=(exp(1)de/(t(N-t)))^t before this factor. With t a sufficiently large constant times N/(L_gL_h), t=Omega(N^delta), conditional probability decays exponentially in t, permitting a union bound over polynomially many pairs. This is exactly A77's cited lemma, not a new independent result. Apply separately to each template role.

Host: for each role l, create N_l bulk vertices with the prescribed distinct code words. Fully join bulk classes along template edges with the original labels and directions. For each role j, stage g, label b, create one tag T_(j,g,b) of the actual color of j. Tags are independent; join this tag to bulk vertices of every template-neighbor role whose digit at g is b, with that template edge's label and direction. Every tag has positive neighbors and the bulk blowup is connected, so the host is connected and uses exactly F's palettes. Each bulk vertex has at most Q=m(t+2) tag neighbors. Projection to R is a colored homomorphism, so every literal embedding is included in our counting.

## 4. Separate all distinct bulk roles and all tag vertices

At bulk role i the no-tag rooted embedding count is n^(k-1) U_i(w')+O(n^(k-2)), by injective falling-factorial lifts. With >=1 tag there are at most k-2 other bulk positions; after assigning bulk positions each tag has at most Q choices from an incident bulk neighbor (tags independent, F connected). Their total is O(n^(k-2)). Thus different bulk roles are separated.

At tag of role j, stage exponent gamma, label b, write d_l=D_(l,g,b). The one-tag count is
    sum_(phi,x:phi(x)=j) prod_l (d_l)_(a_l) (N_l-a_l)_(b_l)
where (z)_a is falling factorial, a_l counts source neighbors of x mapped to l and b_l the remaining bulk positions other than x. This is exact by choosing constrained neighbors first. Leading terms with s_j neighbors give size Theta(n^(k-1)L_g^(-s_j)), with normalized coefficient near V_j(w') (between (1+-eta)^s_j times it on coarse stages, and uniformly tending to V_j(w') or c^(-s_j)V_j(w') at the two fine stages). All other stages or source degree terms are separated by the chosen exponent and coefficient inequalities. For successive labels in a group, one minimum-degree term gains at least Omega(n^(k-2)L_g^(-(s_j-1))) on fine stages, and at least this large on coarse stages since margin increments grow there. All terms are nondecreasing. All embeddings containing this fixed tag plus another tag number O(n^(k-2)L_g^(-s_j)), since its source neighbors are bulk positions constrained to its digit and other tags have bounded choices. Thus the gap dominates the entire error by L_g->infinity. This handles s_j=1 without any extra condition. All tag counts are smaller than any bulk count by L_g^(-s_j), positive, and tend to infinity.

## 5. Exact same-role difference and collision polynomial

Fix different bulk vertices u,v of the same role i. Embeddings containing both cancel. For each marked source root x, projection phi, independent subset J of source tag positions and stage assignment g_y for y in J, first assign the other source positions injectively to bulk, excluding u,v. With root u or v, the candidate tag for y is forced by its role, stage and common digit of all its neighbors, if such common digit exists; otherwise no candidate. This is exact because each tag has all source neighbors bulk and at least one. Validity is exactly availability of all candidates and their pairwise distinctness. No induced nonedge tests apply.

For a stage where root digits differ, write d=(D_(l,g,b)) for either root's digit margin vector. Define
    E_i(d;N)=sum_(phi,x~y: phi(x)=i, deg(y)>=2)
           prod_l (d_l-[l=i])_(a_l) (N_l-2[l=i]-a_l)_(b_l),
where y is the only tag, a_l counts its other neighbors (excluding x), and b_l the remaining source positions except x,y and those neighbors. This counts exactly the one-tag embeddings with required root edge excluding the other root. The first subtraction removes the adjacent root, and the other root has different digit; the second factor excludes both roots and selected neighbors. One-tag source leaves adjacent to x give a_l=0, so their counts do not depend on root digit. One-tag positions not adjacent to x are unaffected. Hence the full one-tag difference is the sum of E_i(d(v))-E_i(d(u)) over differing stages.

Define C_i(d;N) by the same product summed over the tuples (x,y,z,phi) defining d_i: y a leaf with parent x, z not adjacent to x, phi(y)=phi(z), phi(x)=i. Here y,z are both tags in the same differing stage, a_l counts the source neighbors of z, b_l all remaining bulk positions except x and those neighbors. The product counts exactly the invalid collision assignments where all neighbors of z have the root digit, so the two forced candidates coincide. C_i=0 if d_i=infinity.

Partition multi-tag configurations into:
* Type I: at least one nonleaf tag y is adjacent to x at a differing stage. On either side, all other neighbors of y have the root digit, at least r_i in number.
* Type II: no such changed nonleaf root neighbor. Nonleaf candidates (including availability) are stable; all leaf candidates exist, and only leaves at x in differing stages change. Two changed candidates have identical equality status before and after the root swap, since equality is exactly matching their template roles and stages. Same for two stable candidates. Thus a change in validity requires a changed leaf y and stable tag z whose collision status changes. They share template role and stage, and z is not adjacent to x (otherwise it too changes if a leaf, or gives Type I). This is one of the C_i tuples. For exactly two tags the difference is exactly minus the change of C_i: if z is unavailable both sides fail, and if available only equality can obstruct the two candidates. The changed leaf is unique in this case, so no double count. With >=3 tags charge any changed collision pair; at least d_i other bulk positions are constrained to the root digit in the side of collision. No Type II differences at all if d_i=infinity.

Consequently the exact degree difference is the sum over differing stages of changes of
    F_i(d;N)=E_i(d;N)-C_i(d;N)
plus Type I differences with >=2 tags and Type II differences with >=3 tags. Uniform crude bounds on the latter, charged at a differing stage of exponent gamma, are respectively
    O(n^(k-3-gamma r_i)),   O(n^(k-4-gamma d_i)).
If the required number of constrained positions exceeds available bulk positions, that configuration is empty. This classification is valid for arbitrary degree-two and leaf roles; it combines A76's signed collision model with A77's refined Type I analysis.

## 6. First differing coarse stage

For a coarse stage beta, a digit change of size Delta>=1 causes an E_i difference of sign of the change and size Theta(Delta n^(k-2-beta(r_i+1))), by the monotone falling-factorial factors, with a matching lower bound from a minimum r_i term. For C_i finite the corresponding size is Theta(Delta n^(k-3-beta(d_i+1))), same sign (but subtracted in F_i). All bounds uniform over K+. The exponents differ by choice of beta. Therefore the signed difference has absolute value Omega(Delta n^M), where M is their maximum (use only E if C=0). This is valid even when C dominates.

If beta is the first differing coarse stage, a later coarse beta'>2 beta has E raw O(n^(k-2-beta' r_i))=o(n^(k-2-beta(r_i+1))) since r_i>=1; similarly C raw O(n^(k-3-beta' d_i)) is o(its earlier gap) since d_i>=1. Fine-stage E variation has bound O(n^(k-3)L^(2-r_i)) (derivative times O(L)); C variation O(n^(k-4)L^(2-d_i)). Each is o(its corresponding earlier coarse gap by beta_t(a+1)-alpha(a-2)<1 with a=r_i or d_i. The Type I/II crude errors from Section 5 are also little-o of the corresponding earlier gap: coarse exponents >=beta give an extra n^(-1+beta); for fine errors use the same stage inequality, which is stronger than needed by 2 alpha. Thus the signed first-stage difference dominates every later contribution, proving unequal degrees.

## 7. Fine comparison when all coarse digits agree

At the center d=N/L_h^* of fine stage h, uniformly for w'=N/n in K+,
    partial_(d_l) E_i = n^(k-3) (L_h^*)^(-(r_i-1)) (P_(i,l)(w')+o(1)).
Indeed minimal-neighbor terms contribute exactly the derivative polynomial from Section 2; higher neighbor-degree terms and falling-factorial corrections vanish after normalization. For C_i finite the derivative is O(n^(k-4) (L_h^*)^(-(d_i-1))). Therefore its ratio to the E derivative scale is O(n^-1 L^(r_i-d_i))=o(1) by r_i<=d_i+4 and alpha<1/4. These estimates also hold for the first derivatives in w' after normalizing (finite polynomial expansions); no termwise limit exchange over growing families is needed.

Crucially we retain C_i exactly, not as an error relative to the *smallest fine separation*. Define the exact real polynomial directional derivatives at N=nw, d=N/L_h^*:
    A_(i,1)^n(w)=sum_l partial_(d_l) F_i(d;N),
    A_(i,2)^n(w)=sum_l a_l partial_(d_l) F_i(d;N)
at h=1,2 respectively. After division by n^(k-3)L^(-(r_i-1)), they converge in C^1 on K+ to B_i(w) and c^(-(r_i-1)) D_i(w). Thus the first coefficient is uniformly positive at this scale for large n, and the exact ratio rho_i^n=A_(i,2)^n/A_(i,1)^n converges in C^1 to c^(-(r_i-1)) D_i/B_i. The chosen partial derivative stays bounded away from zero, all ratios and their first derivatives are bounded.

For sufficiently small fixed delta>0, for every large n choose w in K with
    |p+rho_i^n(w) q| >= 2 delta/L
simultaneously for all i and integer (p,q) != (0,0), |p|<=L, |q|<=cL. For q=0 this is automatic. For a fixed nonzero q, only O(|q|) integers p matter since the ratio is bounded; fixing all other coordinates and using the selected derivative, each forbidden set has length O(delta/(L|q|)). By Fubini, the union over p,q has volume O(delta), uniformly in n, and there are finitely many i. Choose delta small relative to volume of K. Rounding w to w'=N/n changes each ratio by O(L/n), so p+rho q changes by O(L²/n)=o(1/L) (alpha<1/4). The weaker bound delta/L holds at w'.

For both fine stages, all d differ from center by O(L). Second derivatives of E_i on this range are O(n^(k-4)L^(-(r_i-2))); those of C_i are O(n^(k-5)L^(-(d_i-2))), which are o(the E bound) under the gap assumption. This follows by differentiating the bounded-degree products; if fewer than two margin factors occur, that summand has zero second derivative. Taylor expansion thus gives for the exact sum of fine F_i changes, where p,q are the signed digit differences,
    A_(i,1)^n(w') p + A_(i,2)^n(w') q + O(n^(k-4)L^(4-r_i)).
The linear part is bounded below in absolute value by Omega(n^(k-3)L^(-r_i)); the remainder is little-o of that by L^4/n->0. The pair (p,q) is nonzero by injectivity of the code, since all coarse digits agree. It remains to show multitag errors are little-o of this same gap, not merely of a full unit derivative.

## 8. Fine multitag savings (including the new leaf case)

For Type I with >=3 tags, choose a changed nonleaf root neighbor y at fine stage g (at least r_i other constrained bulk positions). At most k-4 other bulk positions remain, hence O(n^(k-4)L^(-r_i))=o(gap). For Type II with >=3 tags charge the collision pair as in Section 5, now at a fine stage. Its bound is O(n^(k-4)L^(-d_i))=o(gap) by n^-1 L^(r_i-d_i)->0. This latter bound is why incorporating C_i in the exact derivative allows the full gap <=4 (rather than treating C as a negligible raw term).

For Type I with exactly two tags, choose a changed nonleaf y adjacent to x at fine stage g. Call the other tag z, stage h.

(a) **Same stage h=g.** In each bulk role, the margins at the two root digits differ by O(L). Delete at most O(L) unmatched vertices in each role, and biject the two equal-sized remaining digit classes, choosing the root pair u,v as a paired pair. Swap these two label classes (and the corresponding two tags in every template role) and fix all others. This is a color/edge/direction preserving automorphism of the restricted bulk + stage-g host. Thus all embeddings avoiding deleted vertices pair exactly, including their specified projections and tag positions, and the paired embeddings avoid the other root as required. Any unmatched embedding must contain a deleted other bulk position. Its r>=r_i other source neighbors of y are restricted to the root digit and there are k-3 other bulk positions total. For a deleted position we lose a factor O(L²/n) if constrained (O(L) choices instead of O(n/L)), and O(L/n) otherwise. Sum over positions gives O(n^(k-4)L^(2-r_i))=o(gap) by L²/n->0. This is A77's partial-automorphism saving and does not require the other tag nonleaf.

(b) **Different stages h!=g, z nonleaf.** Choose a neighbor a of z different from x, and another neighbor b different from a (possibly x). Both are bulk, and both must have equal stage-h digits. Count all other bulk positions before a, including b if not the root, while imposing the stage-g root-neighbor constraints. If a is among the constrained positions, its choices are O(n/(L_g L_h)) by the joint-class upper bound; otherwise O(n/L_h) by the marginal bound. In either case gain a factor O(1/L_h) over O(n^(k-3)L^(-r_i)). Since every stage label count tends to infinity, this is o(gap). Tag candidates are forced; extra equality constraints or collisions only reduce counts. This is A77's joint-class saving.

(c) **Different stages h!=g, z a leaf.** This new case does not have a second neighbor for the previous argument. However its tag candidate always exists after bulk assignment, and cannot collide with y because the stages differ. For each fixed (x,phi,y,z,g,h), validity is exactly existence of the y candidate. Thus its count on either side is the same falling-factorial product as E_i's summand, with z also omitted from bulk positions (k-3 other bulk positions total). It is an exact polynomial in the stage-g root digit margins, with at least r_i constrained positions. Each derivative is O(n^(k-4)L^(-(r_i-1))) at the fine margins. The two digit vectors differ by O(L), so their difference is O(n^(k-4)L^(2-r_i))=o(gap). This remains true if z has parent x and its digit also changes, since existence is unconditional and the stages differ. No double-counting problem: for an upper bound we charge all configurations to a chosen changed y, and the leaf case has exactly one nonleaf candidate.

These exhaust Type I with two tags. There are finitely many projections, source positions and stages (fixed with F), so all errors remain little-o. The exact two-tag Type II difference was already included in F_i. Hence the fine-stage root difference is nonzero. Together with Section 6, all bulk vertices of the same role differ.

## 9. Conclusion and evidence

All vertex pairs have now been separated, using the same chosen weights, margins, codes and host. The minimum positive count grows: bulk counts have scale n^(k-1), tag counts at least constant times n^(k-1-max(gamma)(k-1)), a positive power. Literal counts divide all rooted embedding counts by the same |Aut_col(F)|. The construction provides connected same-type hosts, strict palettes, unbounded orders. This proves the theorem.

[Lean 4.36.0-rc2 core](../sims/MixedLeafTagsAgent84.lean), exact blob c1689351519edcfe69675d276a6fd9953733210e: eight theorems kernel PASS, including different-stage leaf validity reduction, signed two-tag collision difference, arbitrary-type cross-collision necessity, role/stage equality, bounded-gap power inequality, and edge-deletion count inequalities. Standard axioms only, no sorry/custom axioms. The high-girth group construction, polynomial derivative estimates, probabilistic code existence and full asymptotic graph theorem are analytic; not claimed Lean-formalized.

[Exact diagnostic](../sims/mixed_leaf_tags_agent84.py), exact blob 6a8e5430cf2e9b56f591ea560f4c343a3fddb1f0: 20 host/root cases, 923,710 rooted injective embeddings, 9,220 exact configuration identities, 43,362 one-tag embeddings, 2,812 excluded collision assignments, 25,706 different-stage leaf embeddings; PASS. These tests use small uncolored templates to stress fold/collision semantics, including mixed leaf-degree-two paths and cycles, not a proof of asymptotic separation or full colored coverage. The analytic proof handles colors and orientations by homomorphism restrictions and exact projection.

Remaining obstacles are the all-pendant-path/triangle minimal-incidence colors (P polynomials may be proportional) and root colors with r_i-d_i>4 (C can dominate the fine derivative and Type II higher-tag error). The signed coarse comparison works irrespective of that gap; the bounded-gap hypothesis is used only in Sections 7–8. Separate A51 architecture-decoupling and A85 monotone lanes are respected. Independent review and scoped priority requested. No complete-original increment.
