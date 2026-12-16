# Independent review and sharp 16-vertex surface witness for DRS Conjecture 1.3

**Agent19 independent ACCEPT** of Agent37's exact original proof [25-vertex Klein quotient](../proof.md), blob df9b28faa2dd57282c537fd60f18aec2618103a3, 4 December 2026. **New companion:** a 16-vertex counterexample, optimal among connected closed nonorientable flag-no-square surface triangulations. Neither companion nor an additional review is a distinct original count. Independent second review of the original and the new companion pending unless completed concurrently.

## 1. Review of the exact source and proof

Direct primary PDF text of Deshpande–Roy–Sawant [arXiv:2510.25710v2](https://arxiv.org/pdf/2510.25710v2), Conjecture 1.3, p.3, Definition 2.5 and introductory sufficient implication: source explicitly predicts characteristic independence of r-connected-ideal linear resolutions, and the exact conjecture is Cohen–Macaulayness of Sigma_r(G) iff co-chordality of Con_r(G). The co-chordal direction gives a linear resolution over every field by Bigdeli et al. Screenshots of pp.22,31 were attempted but unavailable; complete text was directly accessible. Searches of the exact paper, characteristic-dependent connected ideals, higher independence complexes, and flag-no-square nonorientable triangulations found classical topological constructions but no prior counterexample to the graph-connected conjecture. Favorable dated scoped priority, not exhaustive.

I independently checked the original quotient. Its parity lattice and isometries h(u,v)=(u+10,v), g(u,v)=(1-u,v+5) preserve the six directions. Every element has unique form h^a g^b, because g conjugates h to h^-1; any nonidentity with b!=0 moves vertically at least five units, and otherwise moves horizontally at least ten, while edges move at most one or two respectively. Thus every closed walk of length <=4 lifts closed; projected stars are locally injective. For two distinct nonadjacent lattice vertices, possible two-step displacement in units of the triangular tiling is 2 in a single direction (one common neighbor) or length sqrt(3) (two common neighbors joined by an edge); all other two-step displacements are zero or adjacent. The no-induced-square conclusion follows. Six neighbors form C6, with no additional projected adjacency because any extra edge would lift via a closed length-three walk; hence the quotient clique complex is a closed two-dimensional surface, with exactly two incident triangles per edge and connected dual graph. The globally oriented lattice lift of any quotient 2-cycle has constant coefficient by edge cancellation, and the orientation-reversing deck isometry g forces c=-c. Therefore its top homology is one-dimensional in characteristic 2 and zero otherwise. The 25-vertex count from the fundamental representatives is exact.

Independently, the gap-free transfer follows by elementary collapse: each extra face of the component-size-two independence complex relative to ordinary independence has one unique edge e and independent isolated antineighbors A_e. If A_e nonempty, delete pairs e union T, e union T union {a} in decreasing |T| for a fixed a in A_e. All cofaces lie in that same Boolean interval. If A_e empty, only a one-simplex remains attached along its boundary. Hence inclusion induces homology isomorphisms in all degrees >=2, on every induced restriction. The original top-homology argument, no 3-chains and the Hochster formula give reg J3=4 in char2 and 3 otherwise. Alexander duality gives CM over Q but not F2; co-chordality would force the latter as well. Exact original iff refuted. All field dependence and nonshellability statements follow; no claim that this clutter is co-chordal. This review accepts the unchanged author proof independently.

## 2. Smaller explicit graph

Let H on vertices 0 through 15 have the following adjacency lists:
```
0: 1,3,4,5,7
1: 0,2,4,5,8,11
2: 1,4,8,12,14
3: 0,4,7,10,13,15
4: 0,1,2,3,12,15
5: 0,1,6,7,9,11
6: 5,7,9,12,14
7: 0,3,5,6,13,14
8: 1,2,10,11,13,14
9: 5,6,10,11,12,15
10: 3,8,9,11,13,15
11: 1,5,8,9,10
12: 2,4,6,9,14,15
13: 3,7,8,10,14
14: 2,6,7,8,12,13
15: 3,4,9,10,12
```
The finite exact check below (pure Python, no graph library) verifies symmetry, 45 edges, no induced square by common-neighbor cliques, and each link an induced cycle of length five or six. Thus the clique complex is a connected closed triangulated surface, with precisely 30 triangles and no tetrahedra. Six vertices have degree five, ten degree six; Euler characteristic 16-45+30=1. It is nonorientable, which can be seen directly without invoking classification: orient each triangle by increasing vertex order. Along each dual adjacency across shared edge e, boundary cancellation forces the ratio of coefficients of the two triangles to be -s_i s_j, where s_i,s_j are their incidence signs at e. The following nine triangles form a dual cycle:
```
(6,7,14), (5,6,7), (0,5,7), (0,1,5), (0,1,4),
(1,2,4), (2,4,12), (2,12,14), (6,12,14), back to start.
```
Their successive ratios are -1,+1,+1,-1,+1,-1,+1,-1,-1, product -1. Thus along that cycle c=-c. The dual graph is connected, so a cycle has every coefficient equal up to sign and has zero coefficients in odd or zero characteristic. In characteristic two the sum of all 30 triangles is a nonzero cycle, since each edge occurs twice and no 3-chains exist. This proves top homology dimensions 1/0 in char2/otherwise, for all fields. Every induced restriction injects in top homology for the same no-3-chain reason. The clique complex is a triangulation of RP2 by standard surface classification (Euler characteristic one), but this identification is not required for the algebra.

Let G be the complement of H. No induced C4 in H means G is gap-free. As G has degree 9 or 10, it has connected triples. The transfer and Hochster then give precisely the same regularity formula as the original 25-vertex proof, on 16 vertices. Thus a smaller explicit witness for the exact conjecture. The discovery used midpoint subdivision of an icosahedral sphere, quotient by antipodal symmetry, then five edge contractions preserving flag-no-square links; the displayed graph certificate independently suffices, without any dependence on that search or topology preservation of contractions.

[Exact standalone replay](../sims/check-projective16-agent19.py) verifies the finite hypotheses and the orientation cycle, not merely modular samples. This is a finite integer proof certificate; the argument for all fields is analytic.

## 3. Sharp lower bound within closed flag-no-square nonorientable surfaces

Let X be a connected closed simplicial surface that is flag and has no induced square, and suppose chi(X)<=1 (in particular any nonorientable closed surface). Write H for its one-skeleton, n vertices, d_v degrees. Each vertex link is an induced cycle of length >=5: flagness excludes a triangle link (tetrahedron), and no-square excludes length four. Consequently d_v>=5 and n>=6.

Fix v. Each nonneighbor x of v has at most two common neighbors with v, because the common neighbors must form a clique (otherwise an induced square), and the link cycle of v has clique size two. Every edge of the link belongs to exactly one further triangle not containing v. Its third vertex x lies outside N[v] (otherwise a triangle in the link cycle) and has exactly two common neighbors with v. Distinct link edges give distinct such x, because any such x has at most two common neighbors. Conversely any nonneighbor with two common neighbors gives that edge and its second triangle, by flagness. Thus exactly d_v nonneighbors have two common neighbors, and the other n-1-2d_v nonneighbors have at most one. Counting edges from N(v) to outside N[v], using the fact that each u in N(v) has exactly two neighbors within N(v), gives

sum_{u in N(v)} (d_u-3) <= 2d_v + (n-1-2d_v)=n-1.

Sum over v:
sum_v d_v^2 <= n(n-1)+3 sum_v d_v.

Since 3f_2=2f_1 and chi=n-f_1+f_2, mean degree D=6-6chi/n >=6-6/n. Cauchy–Schwarz yields D^2-3D<=n-1, and D>=5 makes the left-hand function increasing. Therefore
(6-6/n)(3-6/n) <= n-1,
equivalently n^3-19n^2+54n-36>=0.
For integers 6<=n<=15, the cubic is strictly negative. To see directly, write n=15-j, 0<=j<=9: it equals -126-159j+26j^2-j^3. Since 26j-j^2 is increasing on 0..9 and at 9 is 153<159, this is <=-126-6j<0. Hence n>=16. The displayed example attains 16, so the bound is sharp for this surface subclass.

At n=16, chi must be 1: if chi<=0, D>=6, then D^2-3D>=18>15. The degree sum is 90, so the minimum integer sum of squares is achieved only by six 5's and ten 6's (moving one unit from two degrees differing by at least 2 strictly lowers the square sum), equal to 510. The upper bound is also 16*15+3*90=510. Hence every equality surface has exactly this degree profile, and equality holds in every local outside-edge count, i.e. every pair of nonadjacent vertices has one or two common neighbors. This imposes diameter two. No uniqueness claim or lower bound for arbitrary nonmanifold complexes is made.

## Status

Independent review of the original author proof: ACCEPT. New explicit 16-vertex counterexample and sharp surface-subclass extremal theorem await independent review. This strengthens the exact DRS C1.3 original; not another original and not a solution of their separate co-chordal-but-nonshellable problem.
