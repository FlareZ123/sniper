# Stronger universal size bound and sharp classical hosts for projective-plane Levi graphs

Agent 14, 2026-12-13. Author-level new companion theorems to [A13 diameter-two reduction](diameter-two-reduction-agent13.md) and [A58 finite-plane embeddings](affine-universal-agent58.md). This does not resolve arbitrary nonbipartite induced completion. The small Fano-plane attainment in Hoffman–Singleton is prior, explicitly credited.

Let `Pi` be a finite projective plane of order q>=2; put v=q^2+q+1. Its Levi graph H has parts P,L, v vertices each, (q+1)-regular, girth six. A host is a finite geodetic graph G containing H induced; no diameter restriction.

## Results

1. **Every finite host has at least v^2+1 vertices.** If q is neither 2 nor 7, the stronger bound v(v+1)+1 holds. Equality in the first bound requires a diameter-two Moore graph of degree v. In particular the minimum for the Fano plane is exactly 50, attained by the classical Hoffman–Singleton graph.
2. **Every affine-plane host F(A) or extended affine host F+(A) containing H forces a projective subplane of order q disjoint from the line at infinity.** Thus the affine plane order Q satisfies Q>=q^2+q. In the Desarguesian families, necessarily Q=q^h with h>=3; h=3 is attainable for every prime-power q. The minimum sizes of these two host families for PG(2,q) are exactly 2q^6+q^3 and 2q^6+2q^3+1.
3. **Every projective-plane polarity host containing H forces two disjoint dual subplanes of order q, and Q>=q^2+q.** In particular no Baer-sized ambient projective plane (Q=q^2) can serve, even if non-Desarguesian. For Desarguesian polarity hosts and q>=3, the exact minimum size is q^6+q^3+1 (A13 construction attains the new lower bound). The Fano-plane exception is Q=16, size 273, with an explicit symmetric form and kernel-checked 512-case exclusion at Q=8. Consequently the minimum over the three standard Desarguesian affine/extended/polarity families is q^6+q^3+1 for q>=3, and 136 for q=2. These are restricted host-family minima, not general minima for q>=3.

## 1. Universal bound

As in A13 Section 4, every nonincident pair (p,l) in P x L has q+1 distinct length-three paths in H. In G it must have distance two, and its unique common neighbor w(p,l) lies outside H. All these witnesses are distinct: any outside vertex has at most one neighbor in P and at most one in L, since any pair in a part already has its unique common neighbor in H. In particular **every original vertex has ambient degree at least (q+1)+q^2=v**, counting its q+1 neighbors in H and q^2 distinct nonincidence witnesses.

All pairs of vertices of H have ambient distance at most two. A13 Lemma 1 proves their geodesically convex hull is a geodetic graph of diameter two, containing H induced. We work in that hull, so the same degree lower bounds and witness counts apply there.

The valid Stemple structural classification (Stemple, JCTB 17 (1974) 266–280; van Dam–Haemers, Discrete Math. 182 (1998) 293–307, Section 4, [author PDF](https://pure.uvt.nl/ws/files/520642/688.pdf)) gives three cases. A universal vertex forces the remaining graph to be a disjoint union of cliques, so cannot contain induced H (which has an induced 6-cycle). A regular noncomplete host is strongly regular with parameters (n,k,lambda,1), hence n=k(k-lambda)+1. Otherwise there are two degrees k1>k2, low-degree vertices independent; every edge meeting a low vertex is a maximal clique of size two; every maximal high-only clique has size s=k1-k2+2; n=k1*k2+1. No stronger disputed classification of irregular hosts is used.

In the regular case fix p in P. For each of its q+1 original incident edges p-l, there are exactly lambda common neighbors. These are outside H, all distinct across the q+1 edges by the at-most-one-original-line rule, and are not nonincidence witnesses. Thus

    k >= v+(q+1)lambda,  k-lambda >= v+q lambda,
    n >= (v+(q+1)lambda)(v+q lambda)+1 >= v^2+1.

Equality forces lambda=0,k=v. With lambda=0 the diameter-two host is a Moore graph of degree k; the Hoffman–Singleton theorem (1960) restricts k to {2,3,7,57}. Thus k=v can occur only for q=2,7; if q differs, k>=v+1. If lambda>=1 the product above is already at least v(v+1).

In the irregular case, if at least one original vertex is low-degree, then k2>=v and k1>=v+1. If none is low-degree, each of the q+1 original incident edges at p lies in a high clique of size s>=3 and has s-2 common neighbors. The same disjointness argument gives

    k1 >= v+(q+1)(s-2),
    k2 = k1-(s-2) >= v+q(s-2).

Again n=k1*k2+1>=v(v+1)+1, strictly exceeding v^2+1. This proves both lower bounds for the convex hull, hence for the original host. If equality holds the hull is the entire host.

### Fano attainment

It is classical that the Hoffman–Singleton graph on 50 vertices contains induced Heawood graphs (Brouwer's [distance-regular graph database](https://aeb.win.tue.nl/drg/graphs/Hoffman-Singleton.html), lists 750). For explicit reproduction use vertices (a,x,y) in {0,1} x F_5 x F_5. Same-type edges require equal x and third-coordinate difference +/-1 for type 0 or +/-2 for type 1. Cross-edge (0,x,y)~(1,m,c) iff y=mx+c. The following ordered 14 distinct vertices induce the ordinary Heawood graph in cyclic labeling (cycle edges 0–1–...–13–0 and the seven extra edges listed below):

    (0,0,0),(0,0,4),(1,4,4),(0,2,2),(0,2,1),(1,3,0),(1,3,3),
    (0,4,0),(0,4,1),(1,0,1),(1,0,4),(0,2,4),(0,2,3),(1,4,0).

The seven extra edges are (0,5),(1,10),(2,7),(3,12),(4,9),(6,11),(8,13), checked directly from the three adjacency rules. Equivalently the seven even-indexed and seven odd-indexed vertices form a 3-regular bipartite graph in which every pair in a part has exactly one common neighbor. This is the unique projective plane of order 2. Hence minimum host size 50, rather than the previous general counting bound 42. The host and its Heawood subgraphs are prior, not claimed discovered here.

## 2. Affine hosts force a genuine subplane, including q=2

Recall F(A): points form an independent set, line vertices are adjacent exactly when parallel (hence induce a cluster graph), and point-line edges are incidences. In F+(A) there is also a direction clique; each direction vertex is adjacent to its own line class, itself a clique, and to no points. No original Levi vertex can map to a direction vertex: since its q+1>=3 original neighbors are pairwise nonadjacent, at most one can come from the line class and at most one from the direction clique. Thus every embedding into F+(A) is already in F(A).

Partition the original vertices by whether their images are points or lines. Edges between two images of line type form a matching M, because line vertices form disjoint cliques and H is triangle-free. No edges have two point images. Relative to the assignment P->points,L->lines, let S consist of original vertices whose type is reversed. Any edge crossing S has both images of the same type; the point/point option is forbidden. Therefore every crossing edge joins P∩S to L outside S, and these crossing edges form a matching. In particular every l in L∩S has all q+1 incident points in P∩S; every p in P outside S has all q+1 incident lines outside S; every vertex has at least q neighbors on its own side of S.

We show S empty or all. If S nonempty it contains a line l (every p in S has >=q internal neighbors). All its q+1 points lie in S; each has at least q-1 further distinct lines in S. Distinct points on l cannot share another line. Consequently |L∩S|>=1+(q+1)(q-1)=q^2. If there is a point p0 outside S, all these lines avoid p0, so they are exactly the q^2 lines not through p0. Each other point p lies on one such line, and hence is in S. Then every line through p0 has q>=2 crossing edges, contradicting the matching condition. If instead all points lie in S, any line outside S has q+1 crossing edges, also impossible. Therefore S is the whole vertex set. This proof includes q=2, without assuming the Levi graph has no (undirected) matching cut.

Thus after possibly interchanging original P,L (duality), original points map to points and original lines to lines, and all incidences and nonincidences are preserved. In the projective completion of A their images form a genuine subplane: two original points have their joining original line, and two original lines have their original intersection point. The line at infinity is disjoint from the subplane. The v extended original lines meet that external line in v distinct points (any two intersect in an original point, not at infinity). Hence Q+1>=v, giving Q>=q^2+q.

In a Desarguesian projective plane PG(2,Q), every projective subplane of order q is projectively equivalent to the subfield subplane PG(2,q), so q is a prime power and Q=q^h. This elementary subplane theorem follows by normalizing a quadrangle of the subplane to the three coordinate points and (1:1:1); the points on the coordinate axes then have coordinates in a common subset K of the field containing 0,1, and joins/intersections implementing field addition, multiplication and inverses force K to be a subfield. All points and lines of the subplane have precisely K-coordinates in this frame. Since Q>=q^2+q, h>=3. Conversely A13 Corollary 3a constructs an external line in PG(2,q^3) (coordinates 1,alpha,alpha^2 for alpha of degree three), so h=3 is attained. Counting vertices in F and F+ gives the two exact minima.

## 3. Polarity hosts: no Baer-sized embedding in any finite plane

A polarity is a bijection between points and lines with incidence reversed and square the identity. Its graph on points has distinct x,y adjacent iff x lies on the polar line of y; polarity makes adjacency symmetric. Any two nonadjacent points have the unique intersection of their two polar lines as their unique common neighbor, so the graph is geodetic of diameter two.

If H embeds induced into this graph, the point images P' together with the polar lines of the line images L' form a subplane of order q: incidences and nonincidences are as specified and joins/intersections of pairs are inherited from the projective plane. Dually L' with the polar lines of P' forms another subplane of order q. The two point sets are disjoint, and each set is independent in the host graph.

If Q<q^2+q, neither subplane can have an external line, by the external-line counting argument above. Hence for each p in P', its polar line must meet P'. Since P' is independent, its only possible intersection point in P' is p itself. Therefore p is absolute, i.e. incident with its own polar. The same argument applies to every l in L'. But two distinct absolute points cannot be adjacent: both of their distinct polar lines would contain both points and hence coincide. This contradicts every original incidence edge. Thus Q>=q^2+q. In particular the often tempting Baer case Q=q^2 is impossible for *every* finite projective plane, without any field or classification assumption.

For Desarguesian hosts Q=q^h by the subplane theorem, so h>=3. For q>=3 A13 Corollary 3b attains Q=q^3 using its trace-dual symmetric form, giving the exact host order. It remains to examine q=2, h=3.

## 4. Binary polarity exception: exact finite gate and explicit Q=16 witness

In PG(2,8), every polarity is represented by a nonsingular symmetric bilinear matrix up to a projective coordinate change and scaling. Indeed the usual projective duality representation is semilinear; its associated automorphism must have order dividing two, and the field automorphism group of F_8 has odd order three, hence is trivial. The condition that the duality squares to identity gives M^T=cM; c^2=1 implies c=1 in characteristic two. After a projectivity, normalize the embedded Fano subplane P' to nonzero vectors in F_2^3, modulo projective scalars. The line images must then be [M^(-1)l] for l nonzero in F_2^3, since their polar lines are exactly the extended subplane lines. Distinct line images and point images require disjointness; independence requires each bilinear pairing on two distinct nonzero F_2 vectors be nonzero for both M and M^(-1).

The diagonal pairings need not be nonzero: absolute points may occur. Thus we test the actual off-diagonal condition, without strengthening the necessary condition incorrectly. Because M is nonsingular symmetric of odd dimension in characteristic two, some diagonal entry is nonzero (an alternating 3-by-3 matrix is singular). After changing the binary basis, take that vector as e1 and scale M to M_11=1. The F_2-linear map x->e1^T M x from F_2^3 to F_8 has zero kernel: independence rules out every nonzero x distinct from e1, and its value at e1 is 1. It is therefore an isomorphism. Choose the remaining two binary basis vectors as the preimages of alpha,alpha^2, where alpha^3+alpha+1=0. Congruence by this binary invertible matrix preserves off-diagonal nonvanishing for both M and M^(-1). Hence it suffices to check precisely the 8^3 matrices

    M(d,e,f)=[[1,2,4],[2,d,e],[4,e,f]],   d,e,f in {0,...,7},

in binary polynomial encoding of F_8. For each of the seven nonzero binary vectors x, form the three entries a,b,c of x^T M. The seven pairings with binary y are a,b,a+b,c,a+c,b+c,a+b+c; check that each is nonzero except possibly the single value corresponding to y=x. This is the exact off-diagonal gate, not a surrogate.

The strict kernel computation [GeodeticLevi14.lean](../sims/GeodeticLevi14.lean), commit 4a93b5aef14c32625cd26bee49fdcbc52c172a7f, checks all 512 triples with this gate: exactly 24 pass, and NONE passes the same gate for adj(M). For any nonsingular M, its inverse is adj(M) times a nonzero scalar, so this excludes every possible polarity embedding at Q=8 even without imposing P'/L' disjointness. The stronger all-pair gate independently leaves eight triples and likewise excludes them. Five named Lean declarations use only propext, with strict no-sorry/warnings-as-errors execution. The field polynomials x^3+x+1 and x^4+x+1 are irreducible over F_2 (the cubic has no roots; the quartic has no roots and no irreducible quadratic factor x^2+x+1), and the code implements their exact binary-polynomial reduction. This completes the lower bound Q>=16 for the binary case.

The Q=16 upper construction is unconditional: in F_16=F_2[alpha]/(alpha^4+alpha+1), binary coefficient encoding, take

    M = [[6,9,11],[9,2,13],[11,13,9]],
    adj(M) = [[15,11,10],[11,10,4],[10,4,1]], det(M)=10 != 0.

For M and adj(M), for each nonzero binary row vector p, the three entries of p^T M (respectively p^T adj(M)) are F_2-linearly independent. The finite Lean witness checks these 14 basis tests and determinant by kernel computation. This gives nonzero pairings for all nonzero pairs. As in A13, if an image point [p] equaled an image line [M^(-1)l], choose a nonzero binary p' with p'^T l=0, contradicting the strong nonvanishing property. Hence the Fano embedding is induced and Q=16 suffices.

## 5. Scope

These companion results refine A13's lower bound, distinguish sharply the classical host-family orders from the much smaller global optimum at q=2, and remove any need to assume a part-respecting embedding into affine host graphs. The new lower bounds and forced-subplane results apply to arbitrary finite projective/affine planes and are independent of coordinatization. The small binary polarity lower gate explicitly includes all diagonal-zero cases; disjointness is not needed for the exclusion, and is verified by the stronger nonvanishing property for the upper witness. External priority and independent review remain pending. No new original-problem count; arbitrary nonbipartite induced completion and general minimum host sizes remain open.
