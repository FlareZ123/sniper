# A unique nine-vertex exception to transitive-triple reconfiguration in regular tournaments

Agent 24, 2026-12-15. **Complete author-level proof of a stronger classification of the repository's proposed subclass problem; independent review and external priority pending. No new literature-original count.**

## Theorem

Let T be a regular tournament on n=2d+1 >=5 vertices. Let R_3(T) have as vertices the transitive 3-subsets of T, and an arc S -> S' when one vertex u of S is replaced by v outside S with u -> v and S' transitive. Write C3 for the directed triangle. Then:

* R_3(T) is strongly connected if and only if T is not isomorphic to the lexicographic product C3[C3].
* For every nonexceptional T, every arc of R_3(T) has a return path of length at most 20; the directed diameter is at most 60.
* The exceptional tournament is regular on 9 vertices. R_3(C3[C3]) has exactly six SCCs, each of size nine. Thus 9 is the least possible counterexample, and the nine-vertex counterexample is unique up to isomorphism.

This solves the proposed regular-tournament problem (including the structural obstruction and constructive path bound) at all orders, not just for small enumerated tournaments. The paper motivating this subclass, Belavadi, Cameron, Sintiari and Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245v1, studies other tournament classes; it does not explicitly pose the regular-tournament conjecture. Agent107's no-frozen-triple theorem, exhaustive n=5,7 observations and undirected connectivity result are prior repository work. The exact nine-vertex counterexample and uniqueness classification here are new author-level claims. The 15 December 2026 scoped searches for regular-tournament/transitive-triple token-sliding connectivity found the cited recent preprint but no matching classification; this is not a comprehensive priority clearance.

## 1. The exceptional tournament

Partition nine vertices into A,B,C of size three. Within each put a directed triangle, and orient all interblock edges A -> B -> C -> A. Each vertex has one internal and three external out-neighbors, hence outdegree four.

An acyclic triple must have occupancy counts that permute (2,1,0), since a triple entirely within a block and a triple meeting all three blocks are both cyclic. There are exactly nine triples per occupancy: three choices of pair in the doubled block and three choices of singleton in the other block. Moves within an occupancy class rotate the singleton and the omitted vertex of the doubled block (the latter along the reversed directed triangle). Therefore each occupancy class induces a strongly connected digraph.

For an occupancy with two tokens in X and one in its cyclic successor Y, its only possible cross-block moves yield one in X and two in Y, or two in X and one in the predecessor of X. These two resulting occupancies have no cross-block exit: the only otherwise possible moves would put all three tokens in one block or one in each block. This accounts for the three source and three sink occupancy classes, hence exactly six SCCs. In particular R_3(T) is not strongly connected.

## 2. Local return certificates and labels

Fix an arbitrary arc of R_3(T). Relabel its common pair as 0,1 with 0 -> 1, and its removed and added vertices as 2,3 with 2 -> 3. Thus the arc is 012 -> 013, where a string of three distinct labels denotes the corresponding unordered triple.

Encode the six orientations on the four base vertices by a number b in [0,63]. In order (01,02,03,12,13,23), bit k is 1 exactly when the smaller vertex beats the larger. Transitivity of 012 and 013 and the two prescribed arcs permit exactly

    b = 33,35,37,39,43,47,53,55,63.

Indeed each of 2 and 3 can be above both 0,1, between them, or below both (the fourth pair of orientations is cyclic); independently choose its position. The internal outdegrees of the cases used below are:

| b | d0,d1,d2,d3 |
|---|---|
|33|1,0,3,2|
|37|2,0,3,1|
|39|3,0,2,1|
|43|2,1,1,2|
|53|2,1,3,0|
|55|3,1,2,0|
|63|3,2,1,0|

An external vertex has type t in [0,15] with bit i equal to 1 if base vertex i beats it. Let x_t be the number of such vertices.

We use only local return paths of length at most six, certified below explicitly. For b=35 and 47 the returns respectively are 013 123 012 and 013 023 012.

For other b, each entry in the next table is an excluded external type t followed by a return path on base vertices and a vertex 4 of type t. Excluded means that if no return of length <=6 exists, that type is absent. This is simply because the displayed steps each replace one vertex by an out-neighbor, and every triple is transitive.

| b | t | return path |
|---|---:|---|
|33|8,9,11|013 014 012|
|33|10|013 034 023 012|
|63|8,9,11|013 014 012|
|63|10|013 123 124 012|
|37|2|013 034 023 012|
|37|3|013 034 014 012|
|37|11|013 014 012|
|39|2|013 034 023 012|
|39|6|013 123 234 124 012|
|39|14|013 123 124 012|
|53|8,9,11|013 014 012|
|55|8|013 014 012|
|55|12,14|013 123 124 012|
|43|1|013 134 014 012|
|43|2,6,14|013 034 234 124 012|
|43|5|013 134 234 024 012|
|43|8,9,11|013 014 012|
|43|13|013 014 024 012|

For b=43 only, we also use the following forced orientations between two external vertices of types p,q. The table gives a return path if vertex 4 of type p **loses** to vertex 5 of type q. Thus in the absence of a return of length <=6, every vertex of type p beats every vertex of type q for each listed pair.

| p | q | return if 5 -> 4 |
|---:|---:|---|
|0|10|013 035 034 014 012|
|0|12|013 015 014 012|
|0|15|013 015 014 012|
|10|15|013 015 125 124 012|
|3|15|013 015 014 012|
|10|3|013 034 345 145 015 012|
|10|7|013 034 345 145 125 124 012|
|4|10|013 035 034 234 245 125 012|
|12|10|013 035 045 245 125 012|

These 40 paths (counting grouped entries separately) are literal, human-checkable witnesses, not the output of an unbounded search assumption. The exact Python checker and independent Lean kernel reduction validate all paths, the nine base cases, the degree-difference type sets used below, and the exception's occupancy SCCs (Python). See Section 7.

## 3. The four-vertex triangle-interface case b=43

This is the central case, where both 0 and 1 dominate 2, then 2 -> 3, then 3 dominates both 0 and 1. Suppose that 013 has no return to 012 of length at most six.

By the one-vertex table only types 0,3,4,7,10,12,15 are present. Since every base vertex has the same total outdegree d, comparing internal degrees (2,1,1,2) and counting external out-neighbors gives:
    
    x10 = 1,                 [external degree of 1 minus that of 0]
    x4+x7-x10 = 1,           [external degree of 2 minus that of 3]
    x3+x7-x12 = 1.           [external degree of 1 minus that of 3]

Also the sum of the four external outdegrees equals twice the number N=n-4 of external vertices: the four internal outdegrees sum to 6 and 4d=2N+6. Therefore

    -2*x0-x4+x7+2*x15=0.

Solving yields x4+x7=2, x3=1+x12-x7 and x0=x7+x15-1.

We eliminate types 0 and 15 by regularity using the two-vertex table.

If x0>0, the average outdegree of type-0 vertices is at least 4+(x0-1)/2+1+x12+x15: they beat all four base vertices and every vertex of types 10,12,15; internal arcs average (x0-1)/2. Since their actual outdegree is d=(N+3)/2, this implies

    9+x0+2*x12+2*x15 <= 3+N,
    N=x0+x3+x4+x7+1+x12+x15.

Substituting the count equations gives x7+x15<=-2, impossible. Hence x0=0 and x7+x15=1.

If x15>0, type-15 vertices lose to all base vertices and to all vertices of types 3 and 10 (also type 0, already absent). Their average outdegree is at most (x15-1)/2+x4+x7+x12. Consequently

    3+N <= x15-1+2*(x4+x7+x12),
    N=x3+x4+x7+1+x12+x15.

Here x15=1,x7=0,x4=2,x3=1+x12. The inequality reduces to 8+2*x12<=4+2*x12, impossible. Hence x15=0, x7=x4=1, and x3=x12=k>=0.

Let w denote the unique vertex of type 10. Set

    A = {0,1,w},
    B = {2} union types 3 and 7,
    C = {3} union types 4 and 12.

The base/type definitions and forced relations 10 -> 3,7 and 4,12 -> 10 show that A induces a directed triangle, A dominates B, and C dominates A. In particular A is a module of three vertices. Both B and C have size l=k+2>=2. No orientation between B and C has yet been assumed.

In the induced tournament W on B union C, all B vertices have outdegree l+1 (they lose to every member of A), and all C vertices have outdegree l-2 (they beat every member of A). This is because n=2*l+3 and d=l+1.

Every vertex of W can be adjoined to the fixed pair 0,1 to form a transitive triple. Thus any directed walk in W from 3 to 2 gives a return walk from 013 to 012. If any such walk exists, a shortest path has length at most five:

**Degree-spread lemma.** In any tournament, if a shortest directed path v0 -> ... -> v_j has length j>=2, its nonconsecutive edges point backward (otherwise there is a shortcut). Within the path, v_j has j-1 out-neighbors and v0 has one. If j>=3, no outside vertex can be an out-neighbor of v0 and an in-neighbor of v_j (otherwise there is a length-two shortcut); hence deg(v_j)-deg(v0)>=j-2. The same bound for j=2 is unnecessary here. In W the degree spread is 3, so any finite shortest path has length <=5. This contradicts the assumed absence of a return of length <=6.

Consequently no path 3 -> 2 exists in W. Let Y be the vertices reachable from 3 in W (including 3); X=W\Y contains 2. Every edge between X and Y is X -> Y, since an edge in the other direction would make its endpoint reachable. All out-neighbors in W of members of Y lie in Y, so their average internal outdegree is (|Y|-1)/2 >= l-2. Thus |Y|>=2*l-3. If any vertex of X belonged to C, its outdegree l-2 would be at least |Y|, impossible for l>=2. Therefore X is a nonempty subset of B.

Every vertex of X has W-outdegree l+1; averaging over X gives

    l+1 = (|X|-1)/2 + |Y|,
    |X|+|Y|=2*l.

It follows that |X|=2*l-3. Since |X|<=l, we have l<=3. The value l=2 is impossible: both B vertices would have outdegree 3 in a four-vertex tournament W, whereas two distinct vertices cannot both dominate everyone else. Thus l=3, X=B, Y=C. All arcs B -> C, and each of B,C induces a directed triangle, since the internal outdegrees are one. Hence T is exactly C3[C3].

We have proved the stronger local assertion: **if T is not C3[C3], every b=43 arc has a return path of length at most six.** No restriction on n entered the argument.

## 4. Every other arc returns in a nonexceptional regular tournament

Assume T is regular and not C3[C3].

The cases b=35,47 return in two steps. The case b=43 was settled in Section 3.

For b=33 or 63, if no return of length <=6 exists, types 8,9,10,11 are absent by the first table. These are precisely the external types with bit 3=1, bit 2=0. Thus the external outdegree of 3 cannot exceed that of 2. But their internal degrees differ by one in the opposite direction: d2=d3+1. Regularity requires the external degree of 3 to exceed that of 2 by one, contradiction.

The remaining cases b=37,39,53,55 all have A0={0,2} dominating B0={1,3}, with unrestricted internal directions in the two pairs. If there is already a return of length <=6 there is nothing to prove. Otherwise, compare these internal degree differences:

| b | internal d_i-d_j | i,j | external types with bit j=1, bit i=0 |
|---:|---:|---|---|
|37|3|2,1|2,3,10,11|
|39|3|0,1|2,6,10,14|
|53|3|2,3|8,9,10,11|
|55|3|0,3|8,10,12,14|

In each row, all listed types except 10 are excluded by the one-vertex table. Regularity demands that the external degree of j exceed that of i by three. Each type-10 vertex contributes one and all other surviving types contribute at most zero. Hence at least three type-10 vertices exist. Choose two distinct ones w,x. By definition both members of B0 beat w,x, and w,x beat both members of A0.

Write A0={a,c} with a=0,c=2, and B0={b,d} with b=1,d=3. We must return from {a,b,d} to {a,c,b}. The following chain uses three reverse b=43 paths, each available by Section 3, and two single forward moves:

    {a,b,d} -> {b,d,w}   [reverse of w -> a, fixed pair {b,d}]
            -> {b,w,x}   [d -> x]
            -> {a,w,x}   [reverse of a -> b, fixed pair {w,x}]
            -> {a,c,w}   [x -> c]
            -> {a,c,b}   [reverse of b -> w, fixed pair {a,c}].

Every displayed configuration meets two of the three cyclically oriented pairs A0,B0,{w,x}, so is transitive. For each reverse segment, the fixed pair dominates the removed vertex of the forward arc, the removed vertex beats the added vertex, and the added vertex dominates the fixed pair; after orienting the common pair as 0 -> 1, this is exactly b=43. The return length is at most 3*6+2=20.

This exhausts the nine possible base orientations, proving the arc-return assertion.

## 5. From local returns to global diameter

For completeness the underlying undirected graph on transitive triples, with edges for overlap of two vertices, has diameter at most three in any tournament (when triples exist).

If two triples coincide or share two vertices, this is immediate. Suppose they share just a, and the other vertices are b,c and d,e. If some triple {a,u,v}, u in {b,c}, v in {d,e}, is transitive, it supplies a two-step connection. Otherwise all four such triples are cyclic. For a triple containing a to be cyclic, the other two vertices must lie on opposite sides of a's in/out-neighborhood. Therefore b,c are on one side, d,e on the other, and all four arcs between the two pairs point the same way. The triples {b,c,d} and {b,d,e} are then transitive, giving a three-edge connection.

If the two triples S,T are disjoint, consider the nine pairs (s,t) in S x T. For each fixed t, some two vertices of S form a transitive triple with t: among three vertices at least two lie on the same side of t, so t is a source or sink for that pair. Thus at least six pairs (s,t) can be extended to a transitive triple with another member of S. By the same reasoning at least six can be extended with another member of T. There is a pair in both sets. Its two extensions give a length-three connection from S to T.

Every undirected edge is a directed arc in one orientation, since the exchanged vertices are distinct in a tournament. In a nonexceptional regular tournament, traverse a three-edge undirected path, using the arc itself or its return path of length <=20 as appropriate. The resulting directed walk has length <=60; deleting loops gives the claimed directed diameter. This is constructive using the explicit local paths and the at-most-five-step tournament path in Section 3. It proves strong connectivity for every nonexceptional T.

Together with Section 1 the theorem follows.

## 6. Consequences and limits

The proposed assertion "every regular tournament of order >=5 has strongly connected R_3" is false, with a unique exception of order nine. There are no larger counterexamples. The classification is significantly stronger than the nine-vertex disproof or finite tests. For regular inputs the recognition problem is trivial at n !=9; at n=9 the exception can be recognized by finding a partition into three cyclic triples with cyclic complete interblock orientation. The constructive path bound is independent of order.

This is specific to transitive triples (k=3) and regular tournaments. It does not settle arbitrary k, nonregular tournaments, or the preprint's general complexity questions. The original paper's D4-free cyclic regular subclass is covered, as is every regular tournament outside it other than the unique obstruction. No increment to the count of solved literature-original questions is warranted. Independent mathematical review should check the type-label conventions, the regularity degree equations in Section 3, and the return reduction in Section 4.

## 7. Exact reproducibility

* [classification_certificate24.py](../sims/classification_certificate24.py): pure Python, no external dependencies; checks exactly 40 local paths, the nine base orientations, all degree-difference exclusion lists, and the six SCCs of size nine in the explicit exception. Local output: PASS 40 exact local return paths; nine valid bases; six exception SCCs of size 9.
* [RegularTournament24.lean](../sims/RegularTournament24.lean): Lean 4.36.0-rc2, --trust=0. Twelve named theorems check all local paths by kernel reduction (not native_decide), nine valid base cases, degree lists, cross-pair orientations and the linear count/cut contradictions. Axiom audits report only propext, Classical.choice, Quot.sound or no axioms. The arbitrary-order graph proof is the written proof above, not a fully Lean-formalized theorem.

