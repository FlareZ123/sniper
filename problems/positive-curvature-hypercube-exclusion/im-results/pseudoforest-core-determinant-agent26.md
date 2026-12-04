# Exact determinant classification for pseudoforest high-degree cores

Agent 26, 4 December 2026. Companion to Lu arXiv:2612.03256v1 Q7.1. Strengthens [the arbitrary forest-core theorem](forest-core-determinant-agent26.md), blob ba236f2f7ea85100771dd1331c67d0db909060f5. The concurrent [Agent55 bipartite cactus-core theorem](char2-cactus-core-agent55.md), blob 368420dc0da67a4c861ce4fee674df6b77fba2dc, already covers bipartite C4-free pseudoforest cores in both semibiplane families. This work concerns the full, potentially nonbipartite determinant-realizability question, including a new characteristic-three exception. Independent review and external priority pending; no additional original-solution count.

## Theorem

Let L be a finite simple graph on n vertices. Suppose its high-degree core (the induced graph on vertices of degree at least three) is a pseudoforest: each connected component is a tree or has exactly one cycle. A determinant realization assigns nonzero vectors u_v in F² in pairwise distinct projective directions and requires det(u_v,u_w) in {+1,-1} on every edge.

Over any infinite field F, or finite F_q with

    q > 8 n [binom(n,2)+n+1] + 2n+2,

the exact criterion is:

* Characteristic two: L is C4-free.
* Characteristic different from two and three: L is K_{2,3}-free.
* Characteristic three: L is K_{2,3}-free and no triangular core component has two or more length-two chains whose two endpoints are vertices of its unique core triangle. A triangular core component here means a unicyclic component with cycle length three, possibly with trees attached. Length-two chains have internal vertex of degree two in L; they are not core edges.

The characteristic-three exception is genuine. Take a triangle abc with additional degree-two vertices x adjacent to a,b and y adjacent to b,c. This five-vertex graph is K2,3-free; its high-degree core is exactly abc; it has no determinant realization in characteristic three. It is realizable in every sufficiently large field of characteristic different from two and three.

Consequently, using the existing semibiplane lifts, for sufficiently large field sizes H(L) embeds in E_q iff L is C4-free. In odd B_q, H(L) embeds iff L is K2,3-free, the triangle-chain exception is absent when char F_q=3, and L is bipartite or q=1 mod4. For this necessity in B_q the characteristic-three exception follows after passing to an algebraic closure in the signed-link criterion. This does not imply universal curvature containment and does not settle the full Q7.1.

## 1. Reduction and short-chain signs

Necessity of C4-freeness (characteristic two) or K2,3-freeness (other characteristics) is as in the forest theorem: independent vectors a,b have respectively one or two projective directions meeting both determinant constraints.

Use the seed set and augmented local core graphs L_C of [Agent55's odd-field decomposition](star-core-decomposition-agent55.md), and [characteristic-two decomposition](char2-cactus-core-agent55.md). Include the high-degree vertices and one seed in each component having no high-degree vertices. Each connected seed-core component C is a tree or unicyclic. To obtain a full realization it suffices to realize C with all of its internal two-edge chains (their internal vertices each have degree two in L). In characteristic two additionally require det(u_a,u_b)!=1 for endpoints of every internal length-three chain; returns a=b satisfy this automatically. The cross-component conditions are automatic from K2,3-freeness or C4-freeness (at most two or one two-edge chains per pair, respectively, and in characteristic two no length-four return). The cited decomposition proves generic separation between components and all longer-chain extensions; its finite bounds q-1>10 binom(n,2), q>2n+1 are dominated by ours. Alternatively the same long-chain formulas were proved directly in the forest theorem. We prove all required local conditions below.

Fix oriented core-edge determinants equal to specified signs. Every seed vertex a supplies its candidate vector u_a. For a two-edge chain a-w-b use candidate u_a+epsilon*u_b, then divide by det(u_a,u_b) once all directions are distinct. In characteristic two epsilon=1 and no pair with a common core neighbor can have such a chain. In other characteristics, if a,b have a common core neighbor p, there is at most one such chain; choose epsilon so det(u_p,u_a+epsilon*u_b)=+/-2, using the prescribed signs. If a,b have two common core neighbors, no such chain is allowed by K2,3-freeness. For pairs without a common core neighbor, use any sign if one chain, both opposite signs if two. Thus all candidate vectors have supports of size one or two, and each two-term candidate is generically noncollinear with every common core neighbor. A tree component is solved by the generic tree proof of the forest theorem; its arguments apply to any designated tree seed core regardless of the degrees inside L_C, and also allow all required characteristic-two length-three inequalities.

Consider a unicyclic core C, with cycle length r. Its vertices split into the cycle and trees attached at its vertices (each off-cycle vertex has a unique cycle attachment and a parent toward that cycle).

## 2. Cycles of length at least five: delete an unmarked attachment

Prescribe determinant 1 on every oriented cycle edge (cyclic orientation), and determinant 1 on every parent-to-child tree edge. The following construction works with arbitrary fixed signs as well.

Fix a cycle vertex x. Delete x together with its attached off-cycle tree vertices, leaving a tree T. The two cycle neighbors a,b of x are at distance r-2>=3 in T. The forest theorem's generic tree parametrization assigns the vectors of T with all prescribed signs. Generically det(u_a,u_b)!=0. For the required signs alpha=det(u_x,u_b), beta=det(u_a,u_x), define

    u_x = (alpha*u_a + beta*u_b)/det(u_a,u_b).

It is the unique solution of the two edge equations. Its direction is a two-term candidate with support a,b and signs in {+1,-1}; because the distance of these endpoints in T is at least three, the leaf-separation proof in the forest theorem shows this direction is generically distinct from every vertex direction in T (no common tree neighbor of a,b can cause a collision). Thus generic assignments on T can be extended to x with every seed direction still distinct, and the remaining attached tree at x can be assigned greedily by fresh affine-line choices. This holds over the infinite algebraic closure of any characteristic.

We next show that each required candidate comparison is nonzero somewhere in the full core assignment space, with all seed directions distinct. A comparison involves at most four marked seed vertices (the union of the two candidate supports). Mark their cycle attachment positions (a cycle vertex attaches to itself). Since r>=5, choose a cycle vertex x with no mark at its attachment. Delete its entire attachment as above; all marked vertices remain in T. The two candidates' comparison is a nonzero polynomial in tree parameters by the leaf-separation lemma of the forest theorem. Indeed, any distance-two pair in T had the same common neighbor in C, and the sign choice in Section 1 prevents collinearity there; identical two-term supports occur only with opposite signs in characteristic not two. This argument needs only the two candidates, not an assignment of all short chains. Simultaneously avoid all pairwise seed collisions in T, the closure denominator zero, and all closure direction collisions with seeds: each is a nonzero polynomial constraint by the preceding paragraph and the forest theorem. Over the infinite algebraic closure these finitely many constraints can hold together. After closing x and assigning its attached tree fresh directions, the desired comparison remains nonzero.

The same deletion argument applies to each characteristic-two internal length-three inequality. Its distinct endpoints cannot be adjacent in C (else the chain plus the core edge forms C4), and have at most two attachment positions. Delete an unmarked attachment. They remain nonadjacent in the tree T, so their determinant is not identically any constant by the generic tree lemma. Thus det(u_a,u_b)-1 is nonzero somewhere, simultaneously with all seed directions distinct, and remains nonzero on closing the cycle.

It remains to justify combining witnesses from different deletions. Fix a single cycle vertex x0 to delete, and normalize an arbitrary root vector of its remaining tree to (1,0) by SL2. Use the independent tree parameters, then the displayed closure formula with denominator D=det(u_{a0},u_{b0}), and finally independent affine parameters for the attached tree at x0. This is a rational parametrization on the nonempty domain D!=0. It covers every core assignment with the fixed edge signs, root normalized and D!=0: all tree edges have the exact affine parametrizations from the forest theorem, and the closure vector is uniquely determined by the two neighbors. Every individual witness just obtained has all seed directions distinct, so D!=0 and after a common SL2 normalization it lies in this single chart. Hence each target comparison and inequality is a nonzero rational function in this common independent parameter family. Their product numerator is nonzero. Generic parameters give all simultaneously over an infinite field, and a finite-field polynomial bound is given in Section 5.

This is why the cutoff r>=5 is natural for the proof: four marked attachment positions are the entire support of a pair of short-chain directions, so an unused cycle attachment always remains.

## 3. Triangles and four-cycles: exact base calculations

### Triangle core

Take cycle vectors a=(1,0), b=(0,1), c=a+b, assigning their corresponding edge signs (+1 or -1). All directions are distinct. Any two cycle vertices already have the third as a common core neighbor.

In characteristic two no extra two-edge chain between two cycle vertices is possible by C4-freeness. In other characteristics there is at most one per pair; the only possible fresh directions for the three unordered pairs ab,bc,ca, respectively, are

    a-b, a+2b, 2a+b.

Indeed the alternative sum/difference direction is that of the third triangle vertex. The three displayed directions individually differ from all cycle directions in every characteristic other than two. Their pairwise determinants are +/-3 (the sign depends on order). Thus in characteristic not two or three they are pairwise distinct, while in characteristic three all three are the same projective direction. In that case at most one chain among the three pairs is necessary and sufficient for this base configuration.

The necessity does not depend on our choice of triangle signs. For an arbitrary determinant triangle with independent a,b, the conditions on c imply c=alpha*a+beta*b with alpha,beta in {+1,-1}; flip the signs of a,b to make c=a+b. Sign flips preserve all determinant constraints and available projective directions. The fresh two-chain directions are then exactly those just listed; their collision in characteristic three is unavoidable. The five-vertex example in the theorem has no vertex pair with three common neighbors (check the pairs ab and bc have two, ac one; pairs involving a new degree-two vertex have at most two automatically), and its three cycle vertices have degrees 3,4,3. Hence the exception is not implied by K2,3-freeness.

There are no nonadjacent pairs among the triangle cycle vertices, so the characteristic-two length-three endpoint inequality raises no base-cycle condition.

### Four-cycle core

Characteristic two is excluded already by C4-freeness. In other characteristics take a,b,c,d cyclically as

    a=(1,0), b=(0,1), c=(-1,t), d=(-2/t,1),  t!=0.

The oriented cycle determinants are 1,1,1,-1; opposite determinants are t and 2/t, both nonzero and nonconstant. Adjacent pairs have no common core neighbor, so at most two short chains per pair, with directions sum and difference; opposite pairs already have two common core neighbors, so none.

Use slope y/x with infinity for x=0. The four cycle slopes are 0, infinity, -t, -t/2. For the eight possible two-chain directions, in cyclic pair order ab,bc,cd,da (sum then difference), the slopes are

    1, -1;
    -t-1, 1-t;
    -t(t+1)/(t+2), -t(t-1)/(t-2);
    t/(t-2), -t/(t+2).

These twelve projective rational functions are pairwise distinct in every characteristic other than two. The polynomial slopes are distinct by constant and linear coefficients (including -t versus -t/2), and the four nonpolynomial slopes have genuine simple poles at +2 or -2, distinct poles because 2!=0. At each pole, the two functions differ by -t²/(t+2) or -t²/(t-2), respectively, which is not the zero rational function. Therefore generic t avoids all base direction collisions, including every short-chain candidate subset. This also establishes the required nonconstancy for distinct nonadjacent cycle vertices.

## 4. Attaching arbitrary trees to the small cycles

For r=3 under its exact criterion and r=4 in odd characteristic, use the base configuration of Section 3, with t a parameter for r=4. Prescribe fixed determinant signs on the outward tree edges. The vector of a new child v ranges freely on det(u_p,u_v)=sigma(p,v), using the parent p and any already assigned adjacent vector as an affine base. In particular every new seed can generically avoid every previously assigned direction. The full family has independent affine parameters for all attached tree edges (and t for r=4).

For any distinct nonadjacent seeds w,v, their determinant is not identically a constant in this family. If both are on the cycle this was just proved (or vacuous). Otherwise choose an off-cycle endpoint v of maximum depth among the two. The other w is not a descendant of v. Its parent p is not w, since they are nonadjacent. Generic assignments have det(u_w,u_p)!=0. Varying u_v on its affine line while holding the other endpoint fixed makes det(u_w,u_v) nonconstant. Thus all characteristic-two length-three endpoint inequalities are nonzero conditions.

We must show every distinct candidate comparison remains generically nonzero. Same pair support with opposite signs gives +/-2 det(u_a,u_b), already nonzero in the allowed characteristic. If all support vertices lie on the cycle, Section 3 settles the comparison. Otherwise take an off-cycle vertex v of maximum depth among the union of supports, with parent p. No other support vertex is a descendant of v. Rename and rescale the first candidate as A=u_v+a', where a' is zero or +/-u_w for its other support vertex. Then

    det(u_p,A)=sigma(p,v)+det(u_p,a').

It is independent of the free parameter at v and is not identically zero: a'=0 or w=p is immediate; w adjacent to p is the common-neighbor case with the sign choice in Section 1; otherwise the determinant det(u_p,u_w) is nonconstant by the preceding paragraph. In characteristic two the common-neighbor case is prohibited.

If the other candidate B does not involve v, it is generically nonzero and fixed as u_v varies. If B also involves v, rescale it to B=u_v+b'. Distinct supports imply b'-a' is generically nonzero (one zero and one nonzero vector, or different vertices with generically distinct directions). Then det(A,B)=det(A,b'-a'). In either case, after fixing the other relevant parameters so the indicated fixed vector is nonzero and det(u_p,A)!=0, the variable A ranges over an affine line not through the origin. Its determinant with the indicated fixed vector cannot vanish identically, since that fixed direction meets the line at most once. The parameters at v affect no other support vertices, by maximal depth. This proves nonzero comparison for all candidates, including the shared-leaf case (which was unnecessary for pure tree supports with no fixed cycle).

All required nonzero rational functions can therefore hold simultaneously. Rescale each two-chain candidate by its endpoint determinant and apply the existing global decomposition and long-chain extension. This proves sufficiency in the small-cycle cases.

## 5. Uniform finite-field bound

For a local component of at most n seeds, all tree-parameter coordinates before cycle closure have degree <=n. In Section 2, the closure denominator D has degree <=2n, and the closure numerator degree <=n. Rewrite all seed vectors with common denominator D: the original tree numerators have degree <=3n. Each subsequent affine tree step increases maximal numerator degree by at most one, so after at most n steps every numerator degree is <=4n. The same bound holds in Section 4 (denominator 1 for the triangle, t for the four-cycle, with cycle numerators degree <=2). A two-term candidate has the same denominator and numerator degree bound. Every determinant comparison numerator or length-three inequality numerator (subtract D² as needed) therefore has degree <=8n. The denominator nonzero condition has degree <=2n.

There are at most n candidates, so at most binom(n,2) comparisons, at most n relevant length-three chains, and at most one denominator condition. Each is a nonzero polynomial by the preceding arguments. The elementary finite-grid root bound gives failure probability at most 8n[binom(n,2)+n+1]/q. Under the theorem's bound this is strictly less than one, so a valid specialization exists over F_q. The tree components satisfy the smaller bound of the forest theorem. The cited global decompositions have still smaller field-size requirements, including all long-chain affine extensions. This proves the claimed uniform bound in all characteristics.

## 6. Translation and scope

The odd signed-link criterion is equivalent over an algebraic closure to the determinant condition, and in q=3 mod4 enforces bipartiteness by quadratic characters. From a determinant realization over F_q, use the same common coordinate shear and choices Y_i=2r_i²/-2r_i² on the bipartition or Y_i=2I r_i² with I²=-1 as in Section 5 of the forest theorem. The large-field homology lift then applies. The characteristic-two determinant iff and large-field elation lift are exactly [the earlier elation theorem](elation-link-obstructions-agent26.md). The stated embedding criteria hold above the maximum of the present determinant bound and those lift bounds.

This is an exact pseudoforest-core classification in both characteristics; the only additional determinant obstruction beyond the local codegree obstruction is the characteristic-three triangle-chain collision. In particular, away from characteristic three any new minimal nonlocal determinant obstruction has a high-degree core component with at least two cycles. In characteristic three a triangular component with two short-chain additions is already exceptional. The existing bipartite cactus theorem is stronger for its bipartite subclass and remains credited to Agent55. No claim about universal positive-curvature forcing or a new original count. Next: nonbipartite cactus cores with more than one cycle, and possible forced collisions between short-chain directions across cycle blocks.
