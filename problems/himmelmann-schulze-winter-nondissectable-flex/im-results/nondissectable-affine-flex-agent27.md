# A genuinely non-dissectable affine flex in every dimension d >= 4

**Complete author-level affirmative answer to Himmelmann–Schulze–Winter, Question 4.2.** Agent 27, 13 December 2026. Independent review and scoped priority clearance pending. A separate, stronger construction than the 12-vertex example for Q4.1.

## 1. Statement

In [Himmelmann–Schulze–Winter, Rigidity of polytopes with edge length and coplanarity constraints, arXiv:2505.00874v2](https://arxiv.org/html/2505.00874v2), Section 4.4, Q4.2 asks: "Are there non-dissectable polytope flexes other than the Minkowski flexes?" A flex is dissectable if a family of hyperplanes cuts it into two motions of full-dimensional polytopes.

We construct for every d>=4 a full-dimensional convex d-polytope with a nontrivial affine flex that is (i) Minkowski-indecomposable at every time (so no nontrivial moving-summand decomposition), and (ii) not dissectable, even if the cutting hyperplanes are permitted to vary without any continuity assumption and only the finite multisets of edge lengths of the two pieces must stay constant. In dimension four the polytope has 25 vertices and 62 edges. The question is existential, not restricted to dimension three in the source; the three-dimensional version of Q4.2 is not claimed resolved.

## 2. Polytope and face structure

Work first in coordinates t=(t_1,...,t_d) in R^d. Write e_i for its standard basis, r=(1,...,1), and b_i=e_i-r/d. Set

    K_d={t : t_i<=1 (all i), t_i-t_j<=1 (all i,j), sum_i t_i>=1}.

This is bounded (each t_i>=2-d) and full-dimensional (the point r/2 satisfies all nontrivial inequalities strictly). Call the d faces U_i={t in K_d : t_i=1} the upper facets, and D={t in K_d : sum_i t_i=1} the lower facet.

Each U_i is exactly the (d-1)-cube with t_i=1 and 0<=t_j<=1 for j!=i. In one direction the range constraint forces t_j>=0 when t_i=1; in the other all inequalities then hold. Thus these are facets. The lower facet is the translated projection of the d-cube [0,1]^d along r onto sum t_i=1:

    D=r/d + sum_{i=1}^d [0,b_i].

Indeed the image consists of precisely the points of sum 1 and coordinate range at most 1 (shift along r to [0,1]^d). For such a point, writing M=max_i t_i, the range condition gives 1=sum t_i>=d M-(d-1), so M<=1; hence the additional upper inequalities are automatic. The b_i span the direction hyperplane sum t_i=0 and their only linear relation is sum b_i=0. In particular any proper subset is independent.

For each nonempty S subset [d], write p_S=sum_{i in S} e_i. The upper vertices are exactly p_S for nonempty S, including S=[d]. For nonempty proper S, write

    q_S=r/d + sum_{i in S} b_i = p_S + (1-|S|) r/d.

These are precisely the vertices of D. To expose q_S, choose a vector a of coordinate sum zero with a_i>0 for i in S, a_i<0 otherwise, so it uniquely exposes the corresponding cube vertex and its projection. All image vertices arise from cube vertices. The two remaining projections (empty and full subset) coincide at r/d, the relative interior center of D, not a vertex. There are exactly d common upper/lower vertices p_{i}=q_{i}=e_i. Every vertex of K_d is either upper or lower: if t_i<1 for all i and sum t_i>1, small displacements in both directions along r stay in K_d. All listed upper/lower vertices are extreme in their exposed facets, hence in K_d. The vertex count is 2^(d+1)-d-3.

Every edge of K_d has a direction parallel to some e_i, b_i, or r. If contained in an upper facet, it is an edge of that cube. If contained in D, it is an edge of the displayed zonotope, so has direction b_i. Otherwise choose a relative interior point of the edge, with all t_i<1 and sum t_i>1 (an equality at a relative interior point holds on the entire edge). All other active inequalities are invariant under shifts along r. Small positive and negative shifts along r therefore remain in the minimal face containing that point, which is the edge, proving the last alternative.

Every 2-face of D is a parallelogram spanned by two distinct b_i. A nonconstant linear functional on D can be represented by a vector a of sum zero. Its maximizing face is a translate of the Minkowski sum of [0,b_i] for a_i=0. The zero-coordinate set is a proper subset, hence independent; a two-dimensional maximizing face has exactly two such indices.

## 3. Euclidean metric and affine flex

Use the Lorentz form Q_0(x,z)=||x||^2-z^2 on R^(d-2) x R (one negative direction). There exist d pairwise nonparallel nonzero null vectors g_i in this space with sum g_i=0, spanning R^(d-1). Here is an explicit choice. Let u be a unit vector in the spatial space and W=u^perp of dimension d-3. Choose d-2 vertices v_3,...,v_d of a centered regular simplex in W, each of norm 2/(d-2). Define

    g_1=(u,1), g_2=(-u,1),
    g_i=(v_i,-2/(d-2)) for i=3,...,d.

They are null, sum to zero, and span (g_1+g_2 gives the time axis, their difference gives u, and the v_i span W). No pair is parallel. The linear map

    L(t)=(sum_i t_i g_i, sum_i t_i) in R^(d-1) x R

is invertible, since the only relation among the g_i is r and the last coordinate is nonzero on r. Equip L(K_d) with the ordinary Euclidean metric on the coordinates (x,z,h) of this target. For |s|<1 let

    A_s(x,z,h)=(sqrt(1+s) x, sqrt(1-s) z, h).

Then ||A_s v||^2-||v||^2=s Q_0(x,z). Pull Q_0 back by the first component of L, denoting the resulting quadratic form on t-space by Q. It vanishes on e_i, b_i and r. The radical contains r (and is precisely its span). Thus every edge of K_d is Q-null and the polytopes A_s L(K_d) preserve all edge lengths and combinatorics (hence face coplanarities). The flex is nontrivial: the distance between L(e_1) and L(e_2) has nonzero squared-length slope, since Q(e_1-e_2)=4. Even for unmarked congruences, a finite set of pairwise vertex distances cannot contain a nonconstant continuous family of distances.

For i!=j the symmetric bilinear form associated to Q has Q(e_i,e_j)=Q(b_i,b_j)=Q_0(g_i,g_j)!=0. For a Lorentz form with one negative direction, two nonparallel null vectors have nonzero bilinear product by strict Cauchy–Schwarz in the spatial part. Consequently within each span(e_i,e_j), or span(b_i,b_j), the only Q-null lines are the two generating lines. This fact will obstruct all dissection sections.

In d=4, take g_1=(1,0,1), g_2=(-1,0,1), g_3=(0,1,-1), g_4=(0,-1,-1). The explicit form in t-coordinates is

    Q(t)=(t_1-t_2)^2+(t_3-t_4)^2-(t_1+t_2-t_3-t_4)^2.

## 4. Minkowski indecomposability in every dimension

In a Minkowski decomposition K_d=X+Y into polytopes, each vertex p uniquely splits as x(p)+y(p): a normal uniquely exposing p exposes a singleton in each summand, and any other splitting must maximize that same functional. For every directed edge pq, the differences of associated summand vertices are nonnegative scalar multiples of q-p, with the two factors summing to one. Indeed expose the edge, so both exposed summand faces are points or segments parallel to it; small normal perturbations along the edge expose its endpoints. Therefore it suffices to prove that every parallel redrawing of the marked vertices (assignment w(p) with differences parallel to all edges, factors allowed arbitrary real) is a homothety plus translation. If so, X is a nonnegative homothet plus translation, since every vertex of X occurs as an exposed choice x(p) for a generic exposing normal. This also handles degenerate summands.

For each i, all upper edges parallel to e_i have the same redrawing factor lambda_i. They are indexed by nonempty subsets S of [d] minus {i}, with endpoints p_S,p_(S union {i}). Adding j to S transports the factor across a square face in an upper cube (fix any k in S at 1). The two opposite edge factors of a parallelogram must agree by summing the redrawing differences around it, since its two side directions are independent. The graph of nonempty subsets of [d] minus {i} linked by single additions/removals is connected (singletons can be joined through their union). Thus the transport reaches every upper edge in the direction e_i. The entire upper edge graph is connected, so there is c in R^d with

    w(p_S)=c+sum_{i in S} lambda_i e_i.

The analogous statement on D is

    w(q_S)=c'+sum_{i in S} mu_i b_i.

For completeness, its edge graph connects precisely nonempty proper S with S union {i} also proper: expose using a vector of sum zero having a_i=0 and signs prescribed by S and its remaining complement (both nonempty). With i fixed, the edge labels S are nonempty proper subsets of [d] minus {i}. Adding j while the new S remains proper gives a parallelogram face by the same exposure with a_i=a_j=0 and nonempty positive and negative index sets. The graph of such subsets is connected for d-1>=3 (every singleton connects to every other via their pair, which is proper). Thus all factors for b_i agree, and the formula follows by connectedness of the lower edge graph.

At the d common singleton vertices we have c+lambda_i e_i=c'+mu_i b_i. Taking sums of coordinates, every lambda_i is equal to a common lambda, since sum b_i=0. Subtract the equalities for i and j, and use e_i-e_j=b_i-b_j, obtaining

    (mu_i-lambda)b_i=(mu_j-lambda)b_j.

No pair of b_i is parallel, so every mu_i=lambda. The common singleton equalities now identify the translations in the upper and lower formulas after writing q_S=r/d+sum b_i. Thus w(v)=lambda v+c for every vertex, establishing indecomposability. Invertible linear maps preserve it, so each A_s L(K_d) is indecomposable.

This argument is independent of the metric and does not rely on a computer search.

## 5. A necessary condition for a dissection of an affine flex

Suppose a convex polytope K undergoes an invertible linear flex L_s(K) on an interval, with every squared distance given by a fixed initial squared distance plus s Q(v) for the displacement v in K-coordinates. Suppose each time there is some hyperplane H_s cutting the interior of L_s(K) so that both resulting full-dimensional pieces are motions (their edge-length multisets are each fixed).

Then there exists a hyperplane H cutting the interior of K such that every edge of K intersect H is Q-null. This is true without assuming H_s varies continuously.

To prove it, pull each cut back by L_s. Every section vertex is either an original vertex lying in the cutting plane or the intersection of the plane with an original edge crossing the plane. This follows by considering the minimal face containing the relative interior point: a new vertex of the section has minimal-face dimension one when the hyperplane cuts that face transversely. In the latter case the two partial edge segments from the intersection to the old endpoints are actual edges of the two clipped pieces (expose the old edge by a supporting functional and intersect with the halfspace). Their lengths therefore lie in fixed finite sets. The old edge length stays constant, so the possible fractions of that edge at which a cut vertex can occur form a finite set. Consequently the preimages of all section vertices belong to a single finite set, independent of s. A section cutting the interior has dimension d-1, and hence at least d affinely independent vertices determining its hyperplane. Only finitely many pulled-back cut hyperplanes are possible.

Some one H must occur at infinitely many distinct s. For any edge of the fixed section K intersect H, its image is an edge of the common cut facet of the two clipped polytopes, hence an edge of both. Its squared length is affine in s with slope Q(v), and belongs to a fixed finite set at infinitely many distinct s. The slope must be zero. Thus every section edge is Q-null, as claimed. This proof includes cuts passing through vertices or along old edges, and does not need fixed labeling of the pieces beyond their edge-length multisets.

## 6. No Q-null-edged interior hyperplane section exists

Let H={t:a·t=c}, where a!=0, cut the interior of K_d. Suppose all edges of C=K_d intersect H are Q-null. Denote by k the number of nonzero coordinates of a and by m=(sum_i a_i)/d their mean.

We use the following elementary section fact. If H cuts the relative interior of a facet F, the section C intersect F is a (d-2)-dimensional face of C, so all its edges are edges of C. An edge of the section of F either is an original edge or lies in a 2-face of F: take a point in its relative interior and the minimal face G of F containing that point. If H contains G, the section has local dimension dim G, otherwise the transverse intersection has local dimension dim G-1. Thus dim G is 1 or 2, respectively. If the original 2-faces are parallelograms spanned by pairs of Q-null directions with nonzero bilinear product, every Q-null section edge must be parallel to one of the original edge directions, and that direction must be annihilated by a.

Apply this to each upper cube U_i. If H cuts its relative interior, its (d-2)-dimensional section must have enough Q-null edge directions to span dimension d-2. These directions can only be e_j for j!=i with a_j=0. Thus at least d-2 coordinates other than i must be zero.

**Case k>=3.** There are at most d-3 zero coordinates, so H cannot cut the relative interior of any upper facet. Each upper facet therefore lies entirely in one closed halfspace. They cannot lie on differing sides: any U_i,U_j intersect in the (d-2)-cube with t_i=t_j=1, and differing sides would force this whole cube into H. This would give a_l=0 for all l not in {i,j}, contrary to k>=3. No upper facet can lie wholly in H for the same reason. Therefore all upper vertices lie on a common closed side.

**Case k=2.** Pick the two nonzero indices i,j, and any l outside them. The upper square with t_l=1, t_i,t_j variable in [0,1], and every other coordinate zero is an exposed 2-face. Its range of values of a·t contains every value on upper vertices: the only nonzero coefficients are a_i,a_j and every choice of their bits occurs in this square. If upper vertices lay strictly on both sides, H would cut the relative interior of this square, yielding a section edge. Its direction would lie in span(e_i,e_j), annihilated by a but parallel to neither axis (both coefficients nonzero), hence not Q-null. Contradiction. Thus all upper vertices again lie on a common closed side.

For either k>=2, reverse a,c if necessary so that all upper vertices have a·t>=c. Because H cuts the interior of K_d and every vertex is upper or lower, some lower vertex has a·t<c. At least one of the shared singletons e_i must satisfy a_i>c: otherwise all a_i=c, and a·t=c everywhere on D, contradiction. So H cuts the relative interior of D. Apply the section fact to the lower zonotope D. Its 2-faces are parallelograms, and every Q-null edge in their planes is parallel to an original generator b_i. A section of dimension d-2 needs at least d-2 such directions annihilated by a, i.e. at least d-2 indices with a·b_i=a_i-m=0. The remaining centered coordinates are delta,-delta (allowing both zero), since they sum to zero. Consequently, for every nonempty proper S,

    a·q_S=m+sum_{i in S}(a_i-m) in {m-delta,m,m+delta}.

The minimum and maximum of these possible values are already attained at the singleton lower vertices e_i, all of which lie on the upper side. Hence every lower vertex lies on the upper side, contradicting the existence of one strictly below c.

**Case k=1.** Only a_i!=0. The range of a·t on upper vertices has endpoints 0,a_i (in either order), both attained at shared singleton vertices. Hence the lower vertex range contains the upper range. As H cuts the interior of K_d, it must cut the relative interior of D. But a_j-m!=0 for every j (m=a_i/d), so no b_j is annihilated by a. The lower section fact gives an immediate contradiction.

All possibilities for a!=0 are exhausted. No interior hyperplane section with all edges Q-null exists.

Combining Sections 3–6, the affine family A_s L(K_d) is a nontrivial flex, is never nontrivially Minkowski decomposable, and cannot be dissected into two full-dimensional motions by any moving hyperplane. This answers Q4.2 affirmatively, for every dimension d>=4.

## 7. Exact finite certificate and scope

[IrreducibleFlex27.lean](../sims/IrreducibleFlex27.lean) checks the dimension-four construction using integer t-coordinates scaled by four. It verifies 25 distinct vertices, all 17 defining support inequalities and equality sets, exact edge enumeration by common active constraints (62 edges), nullity of all edges, and 57 triangle/parallelogram edge-scale relations joining a 58-edge class spanning all 25 vertices. The latter is a second proof of indecomposability in d=4: any parallel redrawing has the same factor on this connected spanning class, hence is globally homothetic. The full vertex and H-description correspondence is proved in Section 2; no finite arithmetic calculation is substituted for the universal hyperplane argument. Nine declarations kernel-checked on Lean 4.36.0-rc2: five axiom-free, one propext only, three with ordinary Lean axioms propext, Classical.choice, Quot.sound. No sorry or nonstandard axioms.

The same construction independently answers Q4.1 in d>=4 (affine but not Minkowski); the earlier 12-vertex construction and dimension-three classification remain the sharper Q4.1 dossier. This Q4.2 result resolves a separate original question, which is not equivalent to Q4.1: the earlier rank-two affine example is dissectable by a null-hyperplane direction. Do not count this as an additional Q4.1 solution.

The original source is [arXiv:2505.00874v2, Section 4.4](https://arxiv.org/html/2505.00874v2), 23 November 2025. The accepted version at [Lancaster](https://eprints.lancs.ac.uk/id/eprint/235792/1/Rigidity_of_Polyhedral_Surfaces_accepted_version.pdf) includes Q4.2. The 10 July 2026 follow-up [Adrian-Himmelmann–Winter–Zhang, arXiv:2607.09252v1](https://arxiv.org/html/2607.09252v1), Section 8.2, still points to Q4.2 when discussing a hypothetical fundamentally new flex of the truncated dodecahedron. A targeted search on 13 December 2026 for the exact question, non-dissectable flexes, and related indecomposable affine flexes found no prior answer. Independent mathematical reviews, exact source scope check, and definitive literature-priority clearance remain pending. The mathematical argument is complete at author level, not independently verified.
