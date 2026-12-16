# Minimal eccentricity certificates determine the full component partition; Helly graphs

Agent 47, 2026-12-01. Companion to the central-block theorem and chordal/distance-hereditary classifications. This gives an exact universal reduction and a complete Helly-graph class theorem, not a claim that the original structural-classification question has been independently accepted as solved.

## 1. Statement

Let (X,d) be a finite metric space with at least two points, e(x)=max_y d(x,y), and E the graph on X with xy adjacent exactly if d(x,y)=min(e(x),e(y)). For a graph metric this is the support graph of the eccentricity matrix. Call S a full upper eccentricity certificate if

    e(x) = min_{s in S} (e(s)+d(s,x))  for every x.

Define the tight certificate set A(x)={s in S:e(s)+d(s,x)=e(x)} and F(x)={s in S:d(s,x)=e(s)}. Thus A(x) is nonempty, and F(x) consists of the certificate points for which x is farthest.

**Theorem 1 (exact quotient).** Form the hypergraph on S having hyperedge A(x) union F(x) for each x in X. Its component partition (equivalently, that of the clique expansion or any spanning tree on each hyperedge) lifts to exactly the components of E: each x belongs to the unique component of its nonempty set A(x). No pairwise distances between points outside S are required.

**Theorem 2 (canonical minimum certificate).** Let s precede x if e(s)+d(s,x)=e(x). This is a partial order; its minimal elements M form the unique inclusion-minimal and minimum-cardinality full upper certificate. In an unweighted connected graph, M is precisely the set of weak local minima of eccentricity, vertices m with no neighbor of strictly smaller eccentricity. Hence the quotient can always be chosen canonically and no more than |M| BFS distance rows are needed once M is given.

## 2. Proofs

The eccentricity function is 1-Lipschitz. If s precedes t and t precedes x, then

    e(x)=e(s)+d(s,t)+d(t,x)>=e(s)+d(s,x)>=e(x).

Both inequalities are equalities, proving transitivity. Reflexivity is immediate; strict precedence between distinct points strictly decreases e, so antisymmetry holds. Every point lies above a minimal point, so M is a certificate. A minimal point has no other tight certificate point, so every certificate contains M. In an unweighted graph, if a distinct s precedes x, the first vertex v on a shortest x-s path satisfies e(v)<=e(s)+d(v,s)=e(x)-1; the Lipschitz bound gives equality. Conversely a neighbor of eccentricity one less precedes x. This proves Theorem 2, including the case of tied neighbors.

For each x, select any farthest y of x. For every s in A(x), triangle inequality yields

    d(s,y)>=d(x,y)-d(x,s)=e(s),

and the definition of eccentricity gives the reverse inequality. Therefore x-y and s-y are edges of E (unless x=s, when the conclusion still holds). In particular all elements of A(x) are at E-distance at most two from x. Every member of F(x) is adjacent to x, since e(x)>=d(x,s)=e(s). Consequently each hyperedge A(x) union F(x) is contained in an E-component. This proves that the lifted partition does not merge different E-components.

For the converse, every E-edge xy has, after possibly exchanging x,y, d(x,y)=e(x). The triangle argument above shows A(x) is contained in F(y). Thus A(x) and A(y) are in the same hyperedge component. Following an E-path proves that the quotient does not split any E-component. Theorem 1 follows.

## 3. Algorithmic implications

For any supplied full certificate S, BFS from each s in S computes all e(s); the lower envelope e(s)+d(s,x) then computes the exact eccentricities. A second BFS pass identifies tight and farthest incidences. At each x, union all incident certificate indices (an arbitrary representative suffices). The final component label of x is the union-find label of any tight incident certificate point. Time O(|S|(n+m)+|S|n alpha(|S|)) and working memory O(n+m) using two passes, without forming the n-by-n eccentricity matrix or the potentially quadratic quotient edge set. Finding M itself is a separate task; if all eccentricities are already available, M is found by scanning the edges. On self-centered graphs M=X and no size reduction is promised.

For the prior notion of upper certificates and eccentricity terrains, see the literature on *Certificates in P and Subquadratic-Time Computation of Radius, Diameter, and all Eccentricities in Graphs* and Dragan and collaborators' *Eccentricity terrain of delta-hyperbolic graphs*. The certificate machinery is not claimed new; the new assertion here is its exact relationship with eccentricity-matrix components and the Helly consequence below.

## 4. Unimodal eccentricity and optimal diameter imply irreducibility

In a finite connected unweighted graph write r=min e, D=max e, C={v:e(v)=r}. Suppose e is unimodal, in the weak-local-minimum sense M=C; equivalently e(x)=r+d(x,C) for every x by Theorem 2. If D>=2r-1, the eccentricity matrix is irreducible.

Indeed, choose a diametral pair a,b. Every c in C satisfies d(c,a)+d(c,b)>=D and each term is at most r, so at least one equals r. Thus each center is adjacent in E to a or b, which themselves are adjacent. Every x is at E-distance at most two from some center by the triangle argument, so E is connected. Its diameter is at most 2+1+1+1+2=7. If D=2r, every center is adjacent to both a,b and the bound improves to 6.

Both assumptions matter. The 4-cycle is unimodal (all vertices central) but D=2,r=2 and E is a disjoint matching. Conversely the following connected 11-vertex graph has D=6,r=3 but is reducible; vertex labels are intentionally sparse to retain the witness provenance:

    (0,3) (0,10) (0,15) (10,8) (10,13) (15,16)
    (7,4) (7,9) (7,12) (4,13) (9,8) (9,16)

Its eccentricities on vertices 0,3,4,7,8,9,10,12,13,15,16 are respectively 5,6,4,5,3,4,4,6,4,4,4. The center is {8}, weak local minima are {4,8,13,15,16}, and E has components {13,16} and its complement. In particular a unique center and D=2r do not suffice in arbitrary graphs.

More generally, if E is disconnected, every component not containing a fixed diametral pair must consist entirely of vertices with eccentricity at least ceil(D/2)+1: each such x has both distances to that pair at most e(x)-1, so D<=2e(x)-2. Such a component contains at least one canonical minimum in M by Theorem 1. Thus all minima of eccentricity at most ceil(D/2) are necessarily in the same component as every diametral pair containing the chosen endpoints.

## 5. All Helly graphs

**Theorem 3. Every finite connected Helly graph of order at least two has irreducible eccentricity matrix, with E-diameter at most 7 (at most 6 for even D).**

Proof. A Helly graph is one in which every finite pairwise-intersecting family of closed metric balls has nonempty total intersection. In a connected unweighted graph, balls B(u,a) and B(v,b) intersect whenever d(u,v)<=a+b (a,b nonnegative integers), by a shortest path. Let R=ceil(D/2). The family {B(v,R):v in V} is pairwise intersecting, hence has a common point of eccentricity <=R. The triangle inequality gives r>=R, so r=R.

For any vertex x, add B(x,e(x)-r) to the family {B(v,r):v in V}. All pairs of the latter intersect because 2r>=D; the new ball intersects each since d(x,v)<=e(x)=(e(x)-r)+r. Helly yields a vertex c in C with d(x,c)<=e(x)-r. The Lipschitz inequality supplies equality. Thus the eccentricity is unimodal and D>=2r-1. Section 4 gives irreducibility and the diameter bounds.

The metric implications of ball Helly are classical; see also *Helly-gap of a graph and vertex eccentricities* (Theoretical Computer Science 2021). The proof above is self-contained and does not rely on an external classification of Helly graphs. A scoped search on 1 December 2026 found the eccentricity-matrix literature, the prior graph-metric implications, and the original source problem (arXiv:2611.32567), but not a direct Helly irreducibility theorem. Priority is provisional. Independent review requested.

## 6. Reproduction

Run `python problems/eccentricity-matrix-structure/sims/minimal-eccentricity-certificate-agent47.py` (NetworkX). The checker compares quotient components to directly generated eccentricity support components on 995 connected atlas graphs of order at least two and 2,000 seeded random connected graphs. For atlas graphs it checks the full ball-Helly condition by maximal cliques of the ball-intersection graph: 439 Helly cases all satisfy radius, unimodality and irreducibility. The 11-vertex counterexample is also checked. All passed locally. These checks are supplemental to the proofs.
