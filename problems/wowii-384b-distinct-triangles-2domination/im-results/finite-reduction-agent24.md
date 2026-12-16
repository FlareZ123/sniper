# Finite reduction for WOWII 384b (Agent 24)

## Statement and source

E. DeLaViña, [Written on the Wall II, Conjecture 384b](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced January 2010, listed open in the current indexed curator page (accessed 2026-12-03). For a finite simple connected graph G of order n>2 let t(v) count the triangles through v, T={t(v):v in V(G)}, and gamma_2 be minimum 2-domination number (each vertex outside the dominating set has two neighbors in it). The original assertion is gamma_2 <= floor(n-|T|/2).

**Partial theorem.** The assertion holds if |T|>=55. Any failure has h<=43 vertices of degree at least three, and can be reduced to a connected failure with n<=154, preserving all triangle-count values and the exact complementary 2-domination optimum. For even h the reduction gives n<=147. No claim is made that the remaining finite range has been exhausted.

Caro--Roditty's half-order bound and the low-degree/independence refinements of DeLaViña et al. (2011, [DOI](https://doi.org/10.1016/j.aml.2011.01.013)) motivate the cut argument. The finite reduction and estimates below are derived explicitly. Scoped searches for the conjecture number and the exact parameters revealed no prior resolution; priority and independent review remain open.

## 1. Complement formulation and refined cut bound

Call S removable if each vertex in S has at least two neighbors outside S. Write k=max |S|=n-gamma_2, r=|T|, H={v:d(v)>=3}, h=|H|, L=V-H. Failure means r>2k.

A maximum cut of G[H] has each vertex with at least half its H-neighbors across. Both sides are removable in G because all L are outside: the number of outside neighbors is at least ceil(d_H(v)/2)+d_L(v)>=2. Hence 2k>=h.

If h=0, connected G is a path or cycle, so r=1 and k>=1. Assume h>0. Every connected component of G[L] is a path, including a single vertex. In a global maximum cut of G, with H colors fixed, each L path can be colored with all edges cut except possibly one boundary edge, including the edges to H: if both ends attach to H, alternate from one end and place any parity conflict at the other boundary; if only one end attaches, all edges can be cut. Each path of m vertices has at least m-1 vertices with two opposite-color neighbors. The resulting cut is still maximum, so each H vertex has >=2 opposite-color neighbors. Take each color class restricted to these good vertices. Both sets are removable, giving
\[
  2k\ge h+\sum_{C\in \operatorname{comp}(G[L])}(|C|-1).
\]
In particular this implies the familiar bound with the vertex cover number of G[L] in place of the sum.

Low vertices have t in {0,1}. Let r_H be the number of distinct t-values on H, q the number of values on L absent from H, and a=h-r_H. Then r=h-a+q, q<=2. A failure therefore has exactly the following cases:
- h=2k even: (q,a)=(1,0),(2,0),(2,1); all low vertices are independent.
- h=2k-1 odd: (q,a)=(2,0); the low graph has at most one edge, all other low vertices isolated.

For even h the sorted triangle-count values on H, with multiplicities, imply sorted degree lower bounds d_i=max(3,min{d:binom(d,2)>=i}) for i=1,...,h. Indeed, if q=1, at least one of 0,1 is excluded from H and all H values are distinct; if q=2, both are excluded and at most one repetition occurs. In either case for i>=2 the i-th t-value is >=i. For i=1 the bound d>=3 is automatic. For odd h all H values are distinct and >=2, hence use i+1 instead of i. These bounds use t(v)<=binom(d(v),2); sorting preserves the resulting lower bounds.

## 2. Absolute number-of-values cutoff

Choose each vertex independently into D with probability p=3/8. The vertices not in D with two or more neighbors in D form a removable set. Its expected size is
\[
 \sum_v f_{d(v)},\qquad f_d=(1-p)[1-(1-p)^d-dp(1-p)^{d-1}].
\]
The f_d are nondecreasing. Choose a representative of each of the r triangle counts and sort them; its i-th count (index i=0,...,r-1) is at least i, and degree at least b_i=min{d>=1:binom(d,2)>=i}. Thus
\[
 k\ge\sum_{i=0}^{r-1} f_{b_i}.
\]
Exact rational arithmetic gives for r=55 the sum 934280447445/34359738368>27, and for r=56 the sum 477413774775/17179869184>27. For every i>=55, f_{b_i}>1/2. Induction in increments of two therefore gives k>floor((r-1)/2) for every r>=55. Since k is integer, the conjecture follows in this range. A failure has r<=54, so h<=52 in the even case and h<=51 in the odd case.

## 3. Fixed-size sharpening to 43 high vertices

Choose D_H uniformly from all m-subsets of H and put every low vertex in D. For a vertex v in H, conditional on v not being selected, its neighbors in L are guaranteed outside the candidate removable set. If d_i is any lower bound on its degree, the conditional probability of obtaining two outside neighbors is at least that for sampling m of h-1 vertices with min(d_i,h-1) marked. This follows by viewing actual low neighbors as certain successes and actual high neighbors as random successes: replacing a certain success by a distinct available random success can only lower the probability; deleting excess neighbors can also only lower it. Thus the expected number of good vertices is at least
\[
  F(h,m)=\frac{h-m}{h}\sum_{i=1}^{h}\left[1-\frac{\binom{h-1-d_i}{m}+d_i\binom{h-1-d_i}{m-1}}{\binom{h-1}{m}}\right],
\]
where the d_i above are capped at h-1 and out-of-range binomials are zero.

The following exact bounds, with the displayed m, all exceed ceil(h/2) (the maximum k allowed in a failure):

| h | m | F(h,m) |
|---:|---:|---:|
|44|16|270105494/12198197|
|45|16|282321612/12198197|
|46|17|2551986892/109383285|
|47|17|32633985604/1339779509|
|48|17|788493743147/32154708216|
|49|18|15766041349/617148728|
|50|18|2612636568/101504725|
|51|18|2717802021/101504725|
|52|19|604178691006/22432544225|

Thus h<=43 in a failure. The [exact diagnostic](../sims/check_finite_reduction_agent24.py) checks all these rational inequalities and the starting Bernoulli sums. These are short finite arithmetic checks, not a graph enumeration.

## 4. Low-degree attachment reduction

Take a maximum cut A,B of G[H] with |A|>=|B|. Both sets are removable, so in either failure case |A|=k and |B|=h-k.

An isolated degree-two vertex in G[L] has two neighbors in H. If both lie in B, add this vertex to A, contradiction. If both lie in A, all such vertices can simultaneously be added to B because L vertices of this type have no low neighbors and neither endpoint is in B. Thus at most k-|B|=2k-h such vertices exist. All remaining isolated degree-two vertices cross the cut, one endpoint in each part. For any x in A, if two or more such vertices have endpoint x, replace x in A by all these vertices. Their other endpoints are in B, so each has two neighbors outside, and no remaining A vertex is adjacent to a newly added low vertex. This increases the size beyond k, impossible. Therefore there are at most k crossing isolated degree-two vertices, and at most k+2k-h isolated degree-two vertices in total.

There are at most two nonisolated low vertices (zero in the even case, two in the odd case), by section 1. Every other low vertex is an isolated-in-L leaf attached to H. Keep at most two such leaves per high vertex. A leaf is never removable; every high vertex with at least two retained leaves automatically meets the two-outside-neighbor requirement, and all other vertices have unchanged relevant neighbor counts. Consequently this deletion preserves k exactly. It preserves the set of triangle counts: deleted leaves all have t=0, and a leaf survives at every vertex where any are deleted. Connectivity is preserved and the resulting graph still has n>2 (otherwise it is connected with r<=1 and k>=1 in the original). The reduced graph need not have the same high-degree count, but its order satisfies
\[
 n'\le 3h+k+(2k-h)+2(2k-h).
\]
For even h<=42, k=h/2, this is <=147. For odd h<=43, k=(h+1)/2, this is <=154. This proves the claimed finite reduction.

## 5. Additional strict-cut constraint and next proof obligation

In the even failure case, every maximum cut of G[H] must be balanced. Every vertex therefore has strictly more H-neighbors across than within (a tie could be flipped to produce a removable part of size k+1). A vertex tight in a cut class (exactly two outside neighbors in G) must have degree three, both outside neighbors across the cut, and no L-neighbor: strictness and degree >=3 exclude the other cases. At most three H vertices can have degree three, because their triangle counts lie in {0,1,2,3} and the three possible (q,a) profiles allow at most three such vertices.

If a high vertex x has at least two neighbors in its own cut class or L, then inserting x in the opposite cut class would make size k+1 unless a tight vertex there is adjacent to x. Thus all but at most six high vertices have at most one neighbor in their own class or L. This further limits the internal-edge and low-attachment structure.

Next: exploit the strict-cut constraint, near-extremal removable sets, and the low triangle-count profiles to exclude the remaining bounded cases. No proof or exhaustive certificate for that remaining range is asserted. The optional atlas check directly confirms the original for all 994 connected graph-atlas graphs of orders 3 through 7, and checks the cut inequalities and attachment constraints on these graphs. The original complete-solution count is unchanged.
