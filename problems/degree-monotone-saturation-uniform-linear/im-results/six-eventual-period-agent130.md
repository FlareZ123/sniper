# Effective eventual period 12 and small all-residue six-path seeds

Agent130, 2026-12-14. New author-level partial theorem, pending independent review and external priority. No new complete original count. Uses the structural results in [six-equality-rigidity-agent130](six-equality-rigidity-agent130.md), blob 565f655f847b4633ef6c92e67094e30684fe0f6a. All paths refer to the literal weakly degree-monotone simple-path definition.

## Results

Let p(n)=4h(n,6)-5n. For all n>=15,
```
p(n) <= U[n mod 12],
U = (0,27,22,17,4,15,22,17,12,15,10,21).
```
In particular h(n,6)<=5n/4+27/4, replacing the earlier additive constant 145 and onset 347. These are explicit upper bounds, not asserted optimal except where proved separately (residues 0 and sufficiently large residue 4).

There exist exact integer constants c_0,...,c_11, with 0<=c_r<=U_r and c_r=-r (mod 4), such that for every n>=96064,
```
h(n,6) = (5n+c[n mod 12])/4.
```
Equivalently h(n+12,6)=h(n,6)+15 for all n>=96064. Each c_r has an effective finite definition: minimize 4e-5n over 6-saturated graphs with n<=96064, n congruent to r mod 12, no leaves and at least one pure cubic high triangle. The finite search is currently impractically large; this is an effective stabilization theorem, not an evaluation of all twelve constants. By the equality theorem c_0=0,c_4=4,c_8>=4.

A pure triangle is a component of the degree>=3 induced graph F consisting of three degree-three vertices, each with a paired degree-two neighbor. No paired path can join two highs within such a triangle (proved in the rigidity companion by insertion to the third high). All three of a pure triangle's paired stubs therefore belong to distinct low pairs.

## 1. Small seeds and exact finite witnesses

The [replay script](../sims/six_residue_seeds130.py) contains explicit edge sets S_r for r=0,...,11. Each is 6-saturated (the complete graphs of order 4 and 5 are saturated vacuously). The graph S_0 has 12 vertices, 15 edges and is the two-triangle base. The script checks S_r and S_r disjoint union S_0, as well as S_8 disjoint union S_10 (the improved residue-six seed). Every nonedge in each finite graph is tested by a subset-state DP storing visited set and terminal vertex, with degrees recomputed after insertion. A path is recorded only if every successive degree is nondecreasing. All assertions passed locally. This is an exact finite verification, not exhaustive enumeration of all possible seeds.

For any number of copies of S_0, any nonedge either lies in one block or crosses two blocks. Its witness is present in the relevant checked graph (S_0 union S_0, S_r union S_0, or the seed itself) with exactly the same degrees. The original graph has no six-path because it is a disjoint union of graphs with none. For residue 6 use S_8 union S_10 of order 18 (defect 22) in place of S_6 when n>=18; at n=6 there is no claim. The first n>=15 of residue 6 is 18. For any other residue the seed order is <=15 and can be padded to every n>=15 in that residue. This proves the bound table.

## 2. Exceptional endpoints and triangle witnesses

Consider any 6-saturated graph with no leaves and at least one pure triangle. Call the high vertices outside pure triangles *exceptional*. A singleton low cannot attach to a pure triangle by definition. Every low vertex is therefore either attached to a pure triangle (its unique high neighbor) or an exceptional endpoint (a paired low with exceptional high neighbor, or a singleton low with both exceptional high neighbors). A paired low at an exceptional high is allowed to have its mate attached to a pure triangle.

The following insertions always have witnesses, independently of the rest of the graph:
- a high of a pure triangle and any high outside it: traverse an unaffected low pair and that triangle ending at the promoted high, then the new edge to the other promoted high. Degrees are 2,2,3,3,4,>=4.
- a low u attached to a pure triangle and a low v not already adjacent to it: at most two of that triangle's three low pairs are affected; start in the unaffected pair, traverse the triangle ending at the original high neighbor of u, and append u,v (now degree three).
- a low u attached to a pure triangle and a nonneighbor high v: if v is outside, take an unaffected pair at a different triangle high and traverse the triangle ending at u's original high neighbor, then append u,v. If v is inside, start at the pair attached to the third high and traverse just that high and u's original high neighbor before appending u,v. This gives at least six vertices. No witness repeats a vertex because the three pairs are distinct and the chosen pair avoids any changed low endpoint.

It remains to consider a pure triangle high v and an exceptional low u. These are always nonadjacent. Temporarily promote u to degree three but change no edges and no other degrees. The following local property is necessary and sufficient for all such insertions: there is an increasing six-path after this isolated degree change, or there is an increasing five-path ending at u after this change. Indeed, any new six-path on insertion of uv either avoids the new edge (and, if it uses v, its terminal degree can be restored to three), or uses the new edge u-v last because v has degree four and no higher old neighbor. A path involving only the promotion of v is old, so every useful witness involves u. Its high segment lies in the exceptional high subgraph enlarged by promoted u: no unpromoted low can be traversed after a high, and no singleton low connects to a pure triangle. Conversely a five-path ending at u in this local graph can be extended by v; a six-path already suffices. These witnesses never require a pure triangle high vertex. A low prefix may use a pure-attached mate of an exceptional paired low, which remains degree two.

A useful consequence: an anomalous high (degree>=4) cannot have a paired low neighbor u. In the isolated promotion test, u has degree three, one old high neighbor of degree>=4 and one degree-two mate. A path through u without the new edge is old (the degree change preserves the same possible entry from the mate and exit to the high), and a path ending at u has at most two vertices. Likewise a singleton low cannot have two anomalous high neighbors. These consequences are not needed for the cutoff but substantially constrain a search of the finite exceptional core.

## 3. Exact locality and compression of the pure triangles

Keep all exceptional highs and exceptional lows, and their original edges, including each paired low's mate if it too is exceptional. For every paired low attached to an exceptional high whose mate is pure-attached, keep an external port: a low mate of prescribed degree two, joined to the exceptional low, whose other neighbor will be a pure triangle high. Denote the number of such ports by B. The actual pure-attached low vertex is not counted among the exceptional vertices.

The following replacement is valid: delete the pure triangles and their attached lows, then introduce any positive number t' of new pure triangles with their three paired-low stubs per triangle. Attach B distinct pure stubs to the B exceptional ports, and pair the remaining pure stubs among distinct triangles. (A stub is realized by a low vertex joined to its triangle high, then its edge to the mate.) Provided the pairing exists, the resulting graph is still 6-saturated.

Proof: old increasing paths have a low prefix of order <=2 and then a high segment in one component. A pure triangle gives order <=5, and the exceptional component paths have exactly the original degrees and low-prefix possibilities, including their external mates. Thus no six-path before insertion. An insertion between two exceptional endpoints can use a new high edge or promote a low to degree three, but its increasing witness after the low prefix lies wholly in the exceptional highs and promoted exceptional lows: an unpromoted low cannot be crossed after a high, and no exceptional singleton has a pure high neighbor. Any new six-path must meet a changed endpoint. Every low prefix through a port maps to its new pure-attached mate, which has unchanged degree two. Hence the original witness survives exactly; the actual high neighbor of that external mate is irrelevant. Insertions involving pure triangle highs and exceptional lows obey the local promotion property of Section 2, unchanged by the replacement. All other insertions involving a pure endpoint have the explicit universal witnesses there. These exhaust all nonedges.

There is always a pairing for t'=B+2: assign each of the B external ports to a different triangle stub. The residual triangle stub counts are B copies of 2 and two copies of 3, total 2B+6, even, with maximum <= half the total. Any such degree list has a loopless multigraph realization: repeatedly pair stubs of the two vertices with largest positive remaining counts. If the total before pairing is 2s and the maximum is <=s, afterwards the maximum is <=s-1 (any nonchosen vertex had count <s). Induction proves completion. Pair parallel triangle links are allowed, since their stubs are distinct vertices. The original t satisfies 3t-B even, so t'=B+2 has the same parity as t. We can compress to t' whenever t>t', or leave the graph unchanged if t<=t'.

Let n_E count exceptional highs and exceptional lows. Each pure triangle adds exactly three highs and three low vertices, so n=n_E+6t. Its degree contribution is 3*3+3*2=15, regardless of pairing. Thus p=4e-5n is unchanged when t is replaced, and n is unchanged modulo 12. The local argument also shows that any graph with a pure triangle and no leaves can be padded by arbitrary disjoint copies of S_0: keep all old pairings, add two triangles matched to one another each time. This gives saturation without requiring a separate pairwise check.

## 4. Explicit cutoff

Use the notation and results of the rigidity companion. For each F-component T, H_T+D_T<=32D_T+10, and if q_T>0 then H_T+D_T<=148q_T. With L=0 all nontrivial trees and cyclic components have nonnegative charge, and every nonpositive component other than a pure triangle is weak. Only one such exceptional component is possible. Its H_T+D_T<=74 (if a tree then D_T<=2; if an isolate then D_T<=1). An isolated high may contribute charge at least -1. Let P=27, the uniform defect bound for n>=15. Since sum q_T=p+H0<=P+1, the sum of positive charges is at most P+2. Pure triangles have charge zero. Hence the exceptional budget is
```
C_E := H_E+D_E <= 148(P+2)+74 = 4366.
```
The count of exceptional low vertices is at most the sum of all exceptional high degrees, because each such low has at least one exceptional high neighbor. Thus n_E<=H_E+3H_E+D_E<=4C_E and B<=3H_E+D_E<=3C_E. Compressing as above gives
```
n' <= 4C_E+6(3C_E+2) <= 22*4366+12 = 96064.
```

For n>=96064 an optimum graph necessarily has L=0 and at least one pure triangle. In the leaf case F is connected and q=p+2<=P+2, so D<=P+4 and H+D<=32(P+4)+10; from p>=-3 one gets n<=2005. With no pure triangle and no leaf, H+D<=4366, giving n<=8734 from p>=-2. Both contradict the large order. Consequently each optimum graph in the large-order range compresses to a graph of order <=96064 with the same residue and defect. If c_r is the finite minimum defined in the statement, this yields p(n)>=c_r. Conversely the minimum is attained in a finite nonempty set (a checked residue seed plus S_0 gives a qualifying graph of order <=30), and every such minimizer can be padded in steps of twelve, so p(n)<=c_r for n>=96064 of its residue. This proves the formula and exact eventual period.

The bound c_r>=0 follows directly from the proof of the rigidity theorem for L=0 with a pure triangle (Sections 5-6; the large-order cutoff there was only to guarantee these hypotheses). It also gives c_0=0 and c_4,c_8>=4; the K4 padding realizes c_4=4.

## Status

The finite seed checks and the compression/locality theorem give a constructive effective result. We do not claim that exhaustive enumeration up to 96064 is practical or that the other ten c_r have been evaluated. The next task is to use the exceptional-component restrictions and low-promotion predicate to enumerate small-defect cores, rather than raw graphs of this enormous order. The proof of the cutoff uses the A145 sharp-six companion and A130 rigidity companion, both still awaiting independent review. The previous all-n>=k Problem 8 and full consecutive monotonicity remain open.
