# Marked-root cut certificates for literal cotree endpoint rounding (Agent 143)

Issue #6375, 2026-12-15. **Author-level conditional theorem** for arbitrary finite simple 2-connected unit graphs with prescribed BFS tree and gates. It strictly strengthens A61's single marked-subtree earliest-boundary certificate and gives a polynomial-time exact search over exponentially many marked-root regions, not a proof of universal rounding.

## Model and precise owner facts

Let T be a BFS tree rooted at r, h(v)=d(r,v), b distinct from r, H the graph of cotree edges, with isolated vertices excluded. A maximal endpoint selection marks all vertices in a cyclic or gate-anchored H component, and all but one in every other H tree component (a free component). This is realizable by directing each free tree away from its hole, each anchored tree away from a gate, and a spanning unicyclic subgraph cyclically and outward. There are at most c(G)+2 marked vertices including r,b. Let M be any subset of marks guaranteed in a proposed selection; it contains r,b. Write F_s(x)=d(s,x)-h(x). A candidate pair has equal F_s for all s in M; its distinguishing H endpoints D avoid the fully marked components and contain at most one vertex per free component. D is nonempty by A57's exact midpoint theorem (blob e8a7f2bdd814d29a566be07044dbdb4943306086). If a final selection has a collision then it is such a pair and D consists of holes.

Use A61's exact owner theorem (general-owners-rounding-agent61.md, blob 1bb582028f0aec6597b8bea10a127d980d3e5e1d). Write R(x) for the vertices reached from x by strictly rising paths. An owner is one of the following designated distinguishing vertices, and every candidate pair has at least one:

* Unequal heights: label i=h(x)=h(y)+1. R(x) is the T descendant subtree of x, entirely strict (distinguishing); all cotree contacts are descending and their lower endpoints lie in R(y). Any leaf of this subtree is an owner (a pure sink incident to an incoming cotree edge).
* Equal heights i, first common rising height J finite: an owner a is a cotree lower predecessor of a first common vertex at height J. Its path from one root x follows T and is exclusive up to height J-1. Every common vertex at height J has exactly one tree predecessor on one exclusive side and a cotree predecessor on the other. No horizontal contact meets either cone below J.
* Equal heights i, disjoint cones: both are full T subtrees, all cotree contacts descend and no horizontal contacts occur. An owner is a minimum-height cotree endpoint in either cone.

In particular an owner has no horizontal neighbor. For reference, the geometric ingredients are elementary: no cotree edge can have two distinguishing endpoints; every vertex tight from just one equal-height root distinguishes; for unequal heights the higher rising cone is strict by the height bound. These imply the T-path and first-common-predecessor facts. For the horizontal exclusion choose the lowest horizontal contact meeting an exclusive cone, below J (or J=infinity). Its marked/equality endpoint has slack one from both roots. A shortest path from the other root uses exactly one horizontal step, at the same minimum height and as its final step; hence two distinct strict vertices share a cotree neighbor, impossible. In the disjoint case all rising edges in the cones are tree edges; minimum degree two guarantees a cotree contact at a T leaf. A descending contact a--q of the higher unequal cone forces h(x)-h(y)=1 and tightness from y to q by the two height bounds and equality at q. These reproduce the portions of A61's owner theorem used here; the exact candidate nonemptiness rests on the frozen A57 midpoint theorem.

## The new relaxed cut theorem

A marked-root region P excludes r, is closed under T descendants, and every minimal included T vertex (its parent lies outside P) is in M. Equivalently P is a union of descendant subtrees rooted at marks other than r. A crossing cotree edge a--q has a in P and q outside. The following certificates exclude a as an owner of every candidate pair still agreeing at M.

**Outgoing certificate.** h(a)=k, h(q)=k+1. Require that no rising cotree edge with lower height <k leaves P. Other crossings, including earlier horizontal or descending crossings, are entirely unrestricted.

**Incoming certificate.** h(a)=k+1, h(q)=k. Require (I) no rising cotree edge with lower height <=k leaves P, and (II) any descending cotree edge leaving P whose outside lower height is <k has its inside upper endpoint in M. Earlier horizontal crossings are unrestricted; earlier descending crossings through guaranteed marks are allowed.

In either case there is no requirement about crossings above these levels. This is stronger than the earliest-crossing rule, even when that earlier rule is generalized to unions of arbitrarily many marked subtrees.

### Proof: entry through a retained ancestor

If a owns a pair, label x on its exclusive/higher side. By the owner facts the T path x to a is strict. Since a is in P, if x were outside P that T path would cross a minimal included vertex, a mark, contradicting strictness. Thus x is in P. Let s be its minimal included ancestor. It is marked, and the T path gives F_s(x)=-h(s). Equality at s implies that y is reachable from s by a rising path (and h(y)>=h(s)). With the specified outgoing-edge restrictions, every such rising path up to height k (outgoing certificate), or k+1 (incoming certificate), remains inside P. Tree rises stay inside by definition.

### Outgoing proof

An owner a with a rising cotree neighbor can only be of the ordinary equal-height type, with first common rising height J=k+1. Here h(x)=h(y)<=k, so both roots are in P by the entry argument. The outside upper neighbor q is an equality vertex in the same H component as strict a; it is tight from x via a and hence also tight from y. Its tree predecessor must be on the opposite exclusive side at height k, since two strict cotree predecessors in the same component are impossible. The path from y to that predecessor follows T, so q is in P by descendant closure, contradiction.

### Incoming proof

If the pair has unequal heights then both roots are in P and q is tightly reached from the lower root y; h(q)=k, so closure under rising edges of lower height <=k keeps q in P. Contradiction.

Otherwise the roots have common height i<=k+1. If there is a first common rising vertex then its height is J=k+2, since a owns the pair; in the disjoint case put J=infinity. Again both roots are in P. The vertex q is an equality vertex, and d(x,q)<=k+2-i via a. If i=k+1 this upper bound is one and exact. If i<=k, a tight route of length k-i would make q common below J; a route of length k-i+1 would have exactly one horizontal step leaving an exclusive rising cone below J, impossible by horizontal exclusion. Thus d(y,q)=d(x,q)=k+2-i in either case.

For a shortest y-to-q path, write A,B,C for rises, descents and horizontals. A-B=k-i and A+B+C=k+2-i, so 2B+C=2. Two horizontal steps and no descents are impossible (the first horizontal step would leave an exclusive cone below J). There is exactly one descending step and no horizontals; its maximum height is at most k+1. The path must leave P. It cannot leave on a rising edge by (I) and T closure. At its descending departure t the rising prefix lies in R(y) below J, so t is strict and unmarked. A descending tree exit would depart a minimal included vertex of P, a mark. A descending cotree exit with outside height <k is forbidden by (II). At outside height k the exit lands at q itself (all remaining steps rise, and target height is k). Thus t and a are distinct strict vertices (their cones are exclusive below J) sharing the cotree neighbor q, contrary to at most one distinguishing endpoint per H component. This proves both certificates.

## Exact search for marked-root regions by reachability

For a fixed oriented vertical cotree edge a--q, make a digraph on V(G). For each tree edge p(v)--v add p(v)->v and, if v is not in M, v->p(v). These implications express descendant closure and the marked-root requirement. For outgoing target at lower height k, add lower->upper for each vertical cotree edge of lower height <k. For incoming target at lower height k, add lower->upper for every vertical cotree edge of lower height <=k; also add upper->lower for every vertical cotree edge of lower height <k whose upper endpoint is not in M. No horizontal arcs are necessary. Let P be the set reachable from a.

The exact certificate exists iff q and r are not reachable. Indeed every region satisfying the implications and containing a must contain its reachability closure. Conversely that closure satisfies every implication by construction, and the two excluded vertices guarantee a crossing and proper marked-root region. The same reasoning gives an exact union search for the older earliest-boundary rule: equate both ends of all cotree edges at lower height <k, equate horizontal edges at height k, and for an incoming target add lower->upper at height k. This encoding handles ties in the horizontal/outgoing/incoming priority. A single certificate search costs O(n+c), all oriented cotree edges O(c(n+c)) for a fixed M. The reachability equivalence is exact for these sufficient criteria, not an equivalence with resolution.

When considering omission a from a free component C, include C minus {a} in M: these marks are guaranteed by that very state. It is legal to certify a in this way before committing that state. If every hole in a complete choice is shielded or has one of the certificates using only marks actually retained, no collision can have an owner, so the choice doubly resolves. A greedy partial procedure may fix such states and retain their marks for subsequent certificates. Completion certifies the whole choice; failure of this sufficient procedure is not a counterexample and does not guarantee that any particular partial choice has an extension.

## Strict finite separation from earlier boundary rule

On 18 vertices with root 13, gate 12, use edges
```
01 06 12 17 1-12 1-16 23 34 45 4-11 56 78 89 9-10 9-15
10-11 10-17 11-16 12-13 12-16 12-17 13-14 14-15
```
(two-digit tokens are individual one-digit endpoints). BFS parent vector in vertex order:
```
1,12,1,2,11,6,0,1,9,15,17,16,13,-,13,14,12,12
```
Cotree edges are (1,16),(3,4),(4,5),(7,8),(9,10),(10,11). The only distinct gate-unseparated candidate pair is (5,4), with D={1,5,7}; thus 7 really occurs in the live forbidden tuple. Consider omitting 7 from {7,8}, with M={8,12,13}. The marked-root region P=desc_T(12) is {0,1,2,3,4,5,6,7,10,11,12,16,17}. Its crossings are horizontal (10,9) at height 3, and outgoing (7,8) from height 3 to 4. There is no rising exit below 3. Our theorem certifies 7, whereas the older earliest rule selects (10,9) and cannot certify 7 by any union of M-rooted subtrees. In fact reachability for the old rule forces an excluded vertex; the only nonroot possible roots are 8 and 12, and their three nonempty unions have boundary candidates 8 or 10, never 7. A resolving full choice omits {7,16,3,9}. This illustrates the strict strengthening, not hardness or a global counterexample.

## Reproduction and limits

The standard-library checker rounding_cut_agent143.py verifies exact BFS/2-connectivity, all candidate pairs and owner types, both Horn closures, the strict example, and direct resolving signatures. Local deterministic 2,200 ear graphs: 11,810 vertical oriented cut trials, 3,334 relaxed certificates, 2,027 additional over the union-earliest criterion, 448 independent exhaustive subset comparisons for n<=8, 591 candidate pairs, all passed. These checks are finite implementation diagnostics. The universal conditional proof is above; external novelty and independent identity review pending. The coupled A61 27-vertex residual can still stall this local certificate method. Unrestricted endpoint rounding and original Bousquet Q4 remain open; no solution-count change.
