# Integer-average-degree refinement of the sparse asymmetric-depth bound

**Status:** exact author-derived lemma; independent literature-priority and proof review pending. This is a partial upper-bound improvement, not a complete solution of the open-order problem.

## Statement

Write
\[
\delta(u,v)=|(N(u)\triangle N(v))\setminus\{u,v\}|
=d(u)+d(v)-2|N(u)\cap N(v)|-2\mathbf 1_{uv\in E}.
\]
This is the endpoint-excluded neighborhood disagreement: the rank loss of the partial map swapping u and v and fixing all other vertices outside their disagreement set.

Let q≥2 be an integer and 0≤α<q/(q+1). If a finite simple n-vertex graph G satisfies
\[
\frac{2|E(G)|}{n}\le q+\alpha
\quad\text{and}\quad
n>\frac{(q+1)^2}{q-\alpha(q+1)},
\]
then its asymmetric depth satisfies
\[
D(G)\le 2q-2.
\]

In particular, when α=0, the threshold reduces to n≥q+3: if |E(G)|≤qn/2 and n≥q+3, then D(G)≤2q−2. Taking q=21 gives |E(G)|≤(21/2)n and n≥24 ⇒ D(G)≤40. The source sparse bound with c=21/2 tends to 42 as n grows, so this gives a strict asymptotic improvement by two in this integer-average-degree regime. For finite n, combine this with the source bound by taking the stronger of the two.

## Proof

Assume for contradiction that D(G)≥2q−1. Every pair u≠v then has δ(u,v)≥2q−1, since swapping u and v gives a partial induced-subgraph isomorphism of rank n−δ(u,v).

For all pairs,
\[
\delta(u,v)\le d(u)+d(v).
\]
Consequently at most one vertex has degree at most q−1: two such vertices would have δ≤2q−2. Let ε∈{0,1} indicate whether this exceptional vertex z exists. Partition the remaining vertices into
- L={v:d(v)=q};
- H={v:d(v)≥q+1}.

For distinct u,v∈L, the exact formula for δ shows that δ(u,v) is even and at most 2q. Since it is at least 2q−1, it must equal 2q. Hence u and v are nonadjacent and have no common neighbor. Thus L is independent, and every vertex outside L has at most one neighbor in L. Counting the q|L| edges incident with L gives
\[
q|L|\le |H|+\varepsilon. \tag{1}
\]

The degree sum and the edge budget give
\[
qn+|H|-q\varepsilon
\le q|L|+(q+1)|H|+d(z)
\le 2|E(G)|
\le(q+\alpha)n,
\]
where the middle lower bound is used only when ε=1 and d(z)≥0. Therefore
\[
|H|+\varepsilon\le\alpha n+(q+1). \tag{2}
\]
Since |L|=n−|H|−ε, (1) also gives
\[
\frac{qn}{q+1}\le |H|+\varepsilon. \tag{3}
\]
Combining (2) and (3),
\[
\left(\frac q{q+1}-\alpha\right)n\le q+1,
\]
contrary to the stated strict lower bound on n. Hence D(G)≤2q−2.

For q=21, α=0, the threshold is n>484/21, i.e. n≥24.

## Scope and next questions

- This argument uses only the transposition partial maps and the integer parity of their disagreement counts. It does not depend on regularity, connectedness, or Seidel rank.
- It does not show that the bound 2q−2 is attained.
- For nonintegral average-degree budgets, the threshold can be large as α approaches q/(q+1).
- The novelty relative to the cited sparse bound and other literature remains to be independently checked.
- Candidate sharpness route: in a d-regular graph of girth at least five, every pair has endpoint-excluded disagreement at least 2d−2, with equality for adjacent pairs. Such graphs therefore have no transposition witness better than the bound. To attain depth 2d−2 one must additionally rule out every non-transposition partial isomorphism with smaller deficiency; this ultra-rigidity condition is not established here.
- The source paper's prose abbreviates the pair metric as a neighborhood symmetric difference; the swap construction and degree-sum identity require removing the two swapped endpoints, as done explicitly here.
