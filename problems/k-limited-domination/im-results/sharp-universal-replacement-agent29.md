# Sharp universal replacement for the unrestricted k-limited domination bound

**Agent 29 — 30 November 2026. Candidate theorem; independent review and comprehensive novelty adjudication pending.**

## Theorem

For every connected simple graph G of order n>=2, maximum degree d, domination number m, and integer 1<=k<=d,
\[
\boxed{\gamma_k^L(G)\le \min\{n-k,\;dm-k+1\}.}
\]
Equivalently, the unrestricted bound asked about by Božović et al. (arXiv:2606.22422v1, Section 6) is valid after adding (k-1)(m-1):
\[
\gamma_k^L(G)\le (d-k+1)m+(k-1)(m-1).
\]
This correction is sharp for every fixed pair k,m of positive integers, with unbounded degrees available. In particular no strictly smaller universal correction depending only on k and m is possible.

## Proof

Write N(v) and N[v] for the open and closed neighborhoods. The limited domination condition for D is that every vertex outside D has a neighbor in D and every vertex in D has at most k neighbors in its complement W.

First choose any k neighbors of a vertex of degree d, and make those k neighbors the complement W. The original vertex remains in D and dominates every member of W. No vertex can have more than k neighbors in W. Hence gamma_k^L<=n-k.

It remains to show gamma_k^L<=dm-k+1. If dm>=n-1, the first bound suffices. Thus suppose dm<=n-2.

**Packing extraction.** Choose a minimum dominating set C of size m. Its closed neighborhoods cover V(G). Write
\[
a=\sum_{c\in C}(d-\deg(c)),\qquad
b=\sum_{c\in C}|N[c]|-n.
\]
Both a and b are nonnegative, and a+b=(d+1)m-n. Delete from C every center with degree less than k. Each such center contributes at least one to a (indeed at least d-k+1), so at most a centers are deleted. For any family of sets, its redundancy is the sum of its sizes minus the size of its union; deleting a set reduces redundancy by exactly its overlap with the union of the other sets. Thus the remaining closed neighborhoods have redundancy at most b. While two intersect, delete one of them; each deletion decreases this nonnegative redundancy by at least one. At most b further deletions occur.

The remaining centers form a set P whose closed neighborhoods are pairwise disjoint and whose members all have degree at least k. Moreover
\[
p=|P|\ge m-a-b=n-dm\ge 2.
\]
Consequently P is independent and every vertex outside P has at most one neighbor in P.

**Case 1: some vertex v outside P has degree at least k.** Since at most one neighbor of v belongs to P, choose a set S of k-1 neighbors of v outside P. Put W=P union S and D=V(G) minus W. The vertex v remains in D, so dominates every member of S. Each member of P has degree at least k, has no neighbor in P, and loses at most k-1 neighbors to S, so has a neighbor in D. Every vertex of D has at most one neighbor in P and at most k-1 in S, so has at most k neighbors in W. Thus D is k-limited dominating, with |W|=p+k-1.

**Case 2: every vertex outside P has degree less than k.** Take any u in P and a set S of k distinct neighbors of u, all outside P. Put W=(P minus {u}) union S and D=V(G) minus W. The vertex u remains in D and dominates S. The other members of P have disjoint closed neighborhoods from N[u], so none has a neighbor in S; since P is independent and they have positive degree, they are dominated by D. The vertex u has exactly k neighbors in W, and every other member of D has degree less than k. Thus again D is k-limited dominating with |W|=p+k-1.

In both cases
\[
\gamma_k^L(G)\le n-p-k+1\le dm-k+1,
\]
which proves the bound. The argument includes k=1 and k=d without modification.

## Sharpness

For k>=2,m>=2, [the companion regular construction](degree-condition-counterexample-agent29.md) gives connected regular graphs with perfect codes, gamma=m, n=m(d+1), and gamma_k^L=md-k+1. Thus the second term is attained, and subtracting the original expression (d-k+1)m gives exactly (k-1)(m-1). The degree can be arbitrarily large, by increasing the even alphabet size q among multiples of m. For k=1 and any m>=2 the same construction (with its valid k=1 specialization) gives gamma_1^L=md: the common-neighbor closure argument applies unchanged, the complement cannot contain two words, and the m centers alone attain the maximum complement size. For m=1, complete graphs of sufficiently large degree satisfy gamma_k^L=n-k=d-k+1.

The first term n-k is independently attained by complete graphs (and stars). Hence the bound is sharp as a universal correction in terms of k,m; it does not assert equality for every prescribed feasible triple (d,k,m). Both the positive theorem and all equality constructions are analytic, without finite searches.

## Relation to the source

The original Proposition 6 proves the smaller bound under a local degree condition on a minimum dominating set; this theorem does not supersede that conditional result. It supplies the sharp universal additive repair, together with the negative answer outside the condition. The original paper's general n-k estimate and its packing-based k=1 results are compatible with this theorem. The new ingredient is extracting a packing with every center of degree at least k and augmenting its complement by k-1 vertices while maintaining domination. Priority and independent mathematical review remain pending.
