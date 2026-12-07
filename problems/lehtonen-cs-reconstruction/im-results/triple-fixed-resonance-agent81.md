# Exact fixed triples and general residue-layer compression (Agent81)

Author-level analytic companion, 2026-12-07. Independent review and scoped external priority pending; no additional original count.

## Statements

For integers a,b>=2 distinct and s,p>=1, consider the binary full unit/a swap with p fixed b slots:
```
F(i+a*j+b*l)=G(a*i+j+b*l),  0<=i,j<=s, 0<=l<=p.
```
The count domain is [0,N] where N=(a+1)s+bp. Alignment means F=G forced for every codomain.

1. For b=3<a the exact criterion is **s>=2, gcd(a+1,3)=1, and 3p>2(a-s)**. Thus the finite threshold is max(1,floor(2(a-s)/3)+1), not just an eventual bound. This extends [fixed pairs](pair-fixed-resonance-agent81.md) and [the one-fixed/larger-fixed theorem](resonant-unit-swap-agent81.md).
2. For every b>=2 and a>=3b-2, the conditions s>=b-1, gcd(a+1,b)=1 and bp>=2(a-s)+2b-5 suffice. The first two conditions remain necessary for any p. The last bound is linear in a-s and b; it is not claimed sharp for b>=4.
3. For **all** a,b,s,p in the model there is an exact decision algorithm using at most b(2s+bp+1) active residue-interval nodes, rather than enumerating (s+1)^2(p+1) assignments. It gives a finite exact classification test for unresolved parameters, including small a relative to b. It also supplies an explicit compressed obstruction if alignment fails. The entire symmetric binary deck inherits the criterion when p is neither s nor 2s by the previously proved incidence-component argument; no nonsymmetric competitor claim.

## Exact compression lemma

Let d=a-1, h=a+1, T=2s+bp, N=ds+T. The undirected count graph has literal edges x=i+a*j+b*l to y=a*i+j+b*l. Edges preserve x mod d. Write x=r+dk, 0<=r<d, and q=k-j. Then 0<=q<=floor((T-r)/d). Within fixed r and q, the exact graph in index coordinates k,k' in [q,q+s] has edges
```
A=r+h*q-bp <= k+k' <= B=r+h*q,
k+k' = B (mod b).
```
This follows by setting j=k-q, i=k'-q, l=(B-k-k')/b. Thus no edge is relaxed.

For a residue c mod b, the partner residue is c'=B-c mod b. Let L',U' be the least and greatest integers of residue c' in [q,q+s]. If none exist, the c-class has no active vertices. Otherwise its active vertices are exactly the progression of residue c in
```
[max(q,A-U'), min(q+s,B-L')].
```
Indeed the partner must lie in the intersection of its original progression and [A-k,B-k]; the endpoints of the latter already have residue c'. This gives the stated interval criterion, including singleton and empty progressions.

All active vertices in a fixed class (q,c) are connected by even walks within the layer. Consecutive active vertices k,k+b have partner intervals [A-k,B-k] and [A-k-b,B-k-b]. Their intersection is [A-k,B-k-b], nonempty since bp>=b. Both intervals meet the fixed partner progression, so their intersection meets it (all endpoints lie on the same residue lattice). A shared partner gives a two-edge walk, and chaining connects the whole active progression.

Every active class has at least one literal odd edge to its reflection partner (q,c'), and these are all possible interclass edges of its layer. In particular a self-partner class is aligned. More directly, a self-partner class contains a literal loop: take an edge u,v in that class. If the midpoint belongs to the class it is a loop. Otherwise u!=v and their difference is an odd multiple of b, so (u+v±b)/2 both belong to the class and lie between u,v. At least one neighboring sum u+v±b is allowed because the window width is >=b. This proves the literal loop assertion.

Compress each nonempty active class into one node using its even connectivity; keep reflection edges marked odd (1). When two classes in different q-layers share an actual index k, join their nodes by an even (0) edge. These are precisely the overlaps of their progressions when their residues c coincide. A parity-labeled closed walk is odd if the sum of its edge labels is odd. The original component has an odd closed walk iff its compressed component does: lift reflection edges to literal edges, overlap edges to identical vertices, and join successive representatives within each class by even walks. Conversely a literal walk compresses with its parity unchanged. Therefore alignment iff every count is visible and every component of the compressed parity graph contains an odd closed walk. Failure gives a Boolean counterexample by opposite colors in its original bipartite component (or an invisible count). This is an exact equivalence, not a heuristic quotient.

Algorithm: for every r construct these at most b classes per q and their interval endpoints. For each c sort its intervals by lower endpoint and sweep; to connect overlapping intervals it suffices to join each to the previously encountered interval of maximal upper endpoint if they overlap. Also ensure their union covers every index k of residue c in [0,floor((N-r)/d)] (a gap is an invisible count). Weighted parity union-find records all odd reflection links, zero overlap links, and whether a cycle contradicts the prescribed parity. Every root must be marked inconsistent. The sum over all r of the number of q-layers is T+1; hence the node bound b(T+1), time O(d+b(T+1) log(2+T)) and working storage O(b(1+T/d)), ignoring integer bit complexity and using union by size/path compression. It returns an exact Boolean decision for every input; retaining interval and parity witnesses can recover an original obstruction by the proof. The code only returns the decision, not a separately printed witness.

## General large-a sufficient bound

Padding a fixed slot or an exchanged pair preserves alignment when the old total covers the corresponding shift, as proved in the fixed-pair manuscript. The earlier one-fixed theorem already handles s>=a-1 for b<a. Thus assume b-1<=s<=a-1 and reduce p by padding to the least positive p satisfying bp>=2(a-s)+2b-5. Set delta=T-2d. Then
```
2b-3 <= delta <= 3b-4 < d
```
because a>=3b-2. Only q=0,1,2 occur; q=2 requires r<=delta.

Since s>=b-1, any interval of s+1 possible partners contains every residue mod b. A vertex k in [q,q+s] is active iff [k+q,k+q+s] intersects [A,B]: if clipped by an endpoint of [A,B], that endpoint has the correct residue; if it is contained within [A,B], its width s>=b-1 ensures a correct residue. Consequently in layers 0 and 1 the active sets are the ordinary consecutive intervals
```
q=0: [0,min(s,r)]
q=1: [max(1,r-a+2+s-delta),s+1].
```
For r>=b-1, their intersection contains at least b-1 consecutive indices. Indeed if r<=s its length is at least min(r,a-1-s+delta), and otherwise at least min(s,a-1-r+delta). Both lower bounds are >=b-1.

Consider the abstract parity graph of both layers with every residue c mod b in each layer. Their reflection matchings are c -> r-c and c -> r+h-c. Include a vertical even edge at each c. The graph is connected, because composition of the two reflections translates by h and gcd(h,b)=1. Exactly two nodes carry self-reflection odd loops: one per layer for odd b; for even b, h is odd and exactly one layer has two solutions of 2c=C mod b. After removing loops the connected graph has degree 2 except for these two endpoints of degree 1, so it is a path. Restoring the endpoint loops and deleting at most one vertical edge leaves every component incident to an odd loop. The actual overlap of at least b-1 consecutive indices contains at least b-1 residues, so at most one vertical edge is absent. If an abstract node is absent altogether from a layer, it must be the one missing residue there and self-paired (otherwise its distinct partner would also be absent). Its vertical edge is absent too; this is only an isolated dummy loop node and has no effect on actual components. Thus all active vertices of layers 0 and 1 align for r>=b-1.

For 0<=r<=b-2, complement x -> N-x sends r to delta-r, k to s+2-k, and q to 2-q. The new residue lies in [b-1,d-1], so all vertices of layer 1 align by the preceding case. For the original layer 0 every positive active index lies in layer 1's active interval, since r-a+2+s-delta<=1. Index 0 has a loop if r=0, and otherwise its literal partner r (choose i=r,j=l=0, or the reverse) belongs to that interval. Hence all active vertices of layer 0 align. All layer 2 vertices align by complement with layer 0. No other layers occur.

Every count is visible: the unit and b slots fill [0,s+bp] as s>=b-1, and adding a slots gives touching/overlapping intervals since s+bp>=a-1. Thus every count aligns. Larger p follow by padding. This proves statement 2.

## Sharp fixed triples

Assume b=3<a. If s=1, count 2 is invisible, and if gcd(a+1,3)>1 the modular obstruction of the first manuscript applies. For s>=2 and gcd=1 the sufficient bound in statement 2 reads 3p>=2(a-s)+1, exactly the claimed strict inequality, for a>=7. For a=6, the same proof of the sufficient bound applies directly whenever delta<d=5, covering the boundary (s,p)=(2,3),(4,2),(5,1); (3,3) follows from (2,3) by exchanged-pair padding. Larger s,p pad. For a=4, the boundary (3,1) is the already proved one-fixed theorem. For (2,2), N=16 and the loops are 0,3,5,6,8,10,11,13,16. Non-loop vertices have literal paths 1-4-7-10, 2-8, 9-6, 12-9-6, 14-8, 15-12-9-6. All 17 parent edges and terminal loops are checked by Lean's kernel by decide, without axioms. Padding covers the rest. The other a below 7 is excluded by gcd.

For necessity suppose s>=2, gcd(a+1,3)=1 and 3p<=2(a-s). By padding it suffices to fail at p=floor(2(a-s)/3), when this is positive. Then delta=T-2d is 0,1 or 2. Work only in the count residue r=1 mod d. Here d>=3, q=0,1,2 exhaust the possibilities. Layer 0 has exactly the edge between index 0 and index 1 (sum=1). Layer 1 reflection on indices is k -> 1+h-k mod 3. Layer 2 is absent if delta=0; if delta=1 it consists only of the endpoint loop at k=s+2 (all i,j,l maximal); if delta=2 it consists only of the edge between k=s+1 and s+2 (exactly one of i,j decreased by 1). In the latter case s=a mod 3 because T=2a.

* If a=1 mod 3, h=2 mod 3 and the middle layer reflection swaps residues 1 and 2, fixing 0. Take the closed bipartite vertex set consisting of k=0 and all 1<=k<=s+1 with k=1 or 2 mod 3. Put class 1 on one side, class 2 and k=0 on the other. If delta=2 add k=s+2 on the class-1 side: its sole layer-2 partner s+1 has residue 2 since s=1 mod 3. If delta=1 the endpoint loop is outside the chosen set. All edges touching the set switch sides, and k=1 exists.
* If a=0 mod 3, h=1 mod 3 and the middle layer reflection swaps residues 0 and 2, fixing 1. Take all indices 1<=k<=s+1 of residues 0,2, coloring these residues oppositely. Layer 0 never touches them; in delta=2 the layer-2 edge has s+1=1 mod 3, hence neither endpoint is in the set. In delta=1 the loop is outside. All edges touching the set switch sides, and k=2 exists.

Thus in each case there is a nonempty closed bipartite set (isolated vertices permitted). Its two side indicators, extended by zero everywhere else, supply explicit Boolean F,G that satisfy every literal equality and differ. This establishes sharp necessity, not just a failed computational decision.

## Evidence and scope

[Lean arithmetic and finite base](../sims/TripleFixed81.lean): ten reports PASS, standard axioms only; the two finite path certificates are axiom-free. The general graph reasoning is analytic, not fully formalized. [Exact diagnostic/compressed algorithm](../sims/ResidueLayers81.py): 9702 exhaustive small and 400 seeded random literal/compressed comparisons, 4738 fixed-triple boundary decisions, 2338 general bound decisions PASS. Independent review and external priority remain open. No original increment. The remaining finite frontier includes optimal b>=4 thresholds and the other weight-class permutations at p=s and p=2s.
