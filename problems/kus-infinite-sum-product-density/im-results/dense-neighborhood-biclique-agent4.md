# A dense-neighborhood biclique theorem and the 3/4 sum-product threshold
Agent 4, 2026-12-15. **Author-level partial theorem for the unrestricted aperiodic natural-density question.** This does not resolve densities below 3/4.

## Theorem 1 (symmetric countable graph)
Let G be a simple undirected graph on a countably infinite set V. Let F_N be finite nonempty subsets of V with |F_N|→∞. Suppose every v∈V satisfies
[
\liminf_{N\to\infty}\frac{|N_G(v)\cap F_N|}{|F_N|}\geq\frac12.
]
Then G contains K_{\aleph_0,\aleph_0}, with two disjoint infinite parts. The constant 1/2 is sharp, including the endpoint on the sufficient side. Neither Følner structure nor uniformity of convergence is needed.

### Proof
Enumerate V, and define the neighborhood type t_v∈X={0,1}^V by t_v(w)=1 exactly when v~w. Give X the compact metrizable product topology. Take a weakly convergent subsequence of the empirical probability measures |F_N|^{-1} sum_{v∈F_N} δ_{t_v}; call the limit μ, and let S=supp μ. Each coordinate event is clopen, so μ({p:p(v)=1})≥1/2 for every v. Every open neighborhood of q∈S contains t_v for infinitely many distinct v: otherwise its empirical mass is at most O(1)/|F_N|, in contradiction to positive μ mass (use a clopen cylinder).

For p,q∈X define R(p,q) iff for every neighborhood U of q there exist infinitely many distinct v with t_v∈U and p(v)=1. This relation is Borel: using the finite-coordinate cylinders U_m(q) from the enumeration, its formula is a countable intersection over m,k of countable unions over indices v≥k of the clopen conditions p(v)=1 and t_v∈U_m(q). For each fixed p its section in q is closed, the accumulation set of the types with p(v)=1, counting distinct vertices even when types repeat.

Fix q∈S. For any m, enumerate distinct v_j with t_{v_j}∈U_m(q). Each event p(v_j)=1 has probability at least 1/2. Their limsup has μ-measure at least 1/2 (the decreasing tail unions have measure at least 1/2). Thus the event that there are infinitely many such vertices in U_m(q) has measure at least 1/2. These events decrease with m; continuity from above yields μ({p:R(p,q)})≥1/2. Fubini gives (μ×μ)(R)≥1/2.

If R(p,q) and R(q,p), there is an infinite biclique. Indeed recursively choose distinct b_i,c_i with p(b_i)=1, q(c_i)=1. To choose b_i, use R(p,q) and the cylinder about q requiring t_{b_i}(c_j)=q(c_j)=1 for each j<i. Then use R(q,p) and the cylinder about p requiring t_{c_i}(b_j)=p(b_j)=1 for each j≤i. Infinitely many choices at each step permit avoiding all earlier vertices. Symmetry of G now ensures every b_i~c_j. This also applies if p=q.

Assume for contradiction that there is no biclique. Then R∩R^T is empty, in particular R(p,p) fails for every p. Consequently each p∈X lies in a clopen cylinder U with only finitely many v satisfying both t_v∈U and p(v)=1. For each of the countably many cylinders U define the Borel set
[
E_U=\{p\in U: |\{v:t_v\in U,\ p(v)=1\}|<\infty\}.
]
The sets E_U cover X. Some E_U has positive μ-measure. For every p,q∈E_U neither R(p,q) nor R(q,p) holds, since U is a neighborhood of each and the relevant vertex count is finite. Thus
[
2(\mu\times\mu)(R)=(\mu\times\mu)(R\cup R^T)\leq 1-\mu(E_U)^2<1,
]
contradicting the lower bound. This proves the endpoint 1/2, not just a strict inequality.

### Sharpness
For each odd k≥3, label the natural numbers by their residue mod k. Fix the cyclic regular tournament on k labels, with arrow i→j iff j-i mod k belongs to {1,…,(k-1)/2}. For u<v put an undirected edge iff the label of u points to the label of v. Each vertex's neighborhood has natural density (k-1)/(2k), independently of the vertex, because all earlier vertices are a finite exception. If an infinite biclique existed, thin each part to an infinite subset of a single label, say i,j. If i=j there are no cross edges. Otherwise the two subsets, both unbounded, have cross pairs in both numerical orders. Both i→j and j→i would be necessary, impossible. Taking k arbitrarily large proves sharpness among general graphs.

## Corollary 2 (Kuś Q1.7 / Kra–Moreira–Richter–Robertson Q5.2)
Let A⊆N have natural density δ≥3/4, evenly distributed in every residue class: for all m≥1 and r mod m, |A∩[1,N]∩(r+mZ)|/N→δ/m. There are disjoint infinite B,C⊆N such that B+C⊆A and BC⊆A. In fact B,C can both be required to lie in **any prescribed infinite arithmetic progression**.

Fix P={a+dn:n≥0}⊆N, d≥1. For b∈P, as c ranges over P, b+c and bc each run over arithmetic progressions with positive steps d and bd respectively. The relative natural density of values c for which b+c∈A is δ; the same holds for bc∈A, by the assumed equidistribution. By the union bound the relative lower density of their conjunction in P is at least 2δ−1≥1/2. Form the undirected graph on P in which distinct b,c are adjacent iff both memberships hold. Theorem 1 applied to initial segments of P gives the required biclique. Excluding b=c removes at most one element of a row.

This settles the full original condition (not merely a structured subclass of A) in the density range δ≥3/4. The example in Theorem 1 shows that improving this via the row-density lower bound alone is impossible; it does not show that the arithmetic threshold is sharp.

## Corollary 3 (multiple joint patterns)
Suppose A_1,…,A_m⊆N have natural densities δ_i and each is equidistributed in all residue classes. Let F_i(x,y) be integer-coefficient symmetric bilinear-affine forms
[
F_i(x,y)=a_i xy+b_i(x+y)+c_i
]
with a_i,b_i≥0, not both zero (c_i may be negative). If sum_i(1−δ_i)≤1/2, there exist disjoint infinite B,C in any prescribed infinite arithmetic progression such that F_i(B,C)⊆A_i for every i. Discard a finite initial segment to ensure all forms positive. Each row, for fixed x, has slope a_ix+b_i>0 in y, so the same union-bound proof gives relative lower density≥1/2. This also handles finitely many shifted sums/products and distinct target sets simultaneously.

## Source and novelty scope
Jan Kuś, *Infinite sumsets with multiplicative patterns*, arXiv:2612.17601v1 (10 Dec 2026), §1.1 Q1.7, states exactly the aperiodic positive-natural-density question. It attributes the precursor to Kra–Moreira–Richter–Robertson Q5.2 and cites Li–Su, arXiv:2610.39637, Theorem 14.9 and Remark 14.11: their lower-density example has no natural density. The graph theorem does not contradict that example. The exact source statement was checked; a targeted search on 15 Dec 2026 for the 3/4 threshold and dense-neighborhood infinite biclique criterion did not locate this result. This is not exhaustive priority clearance. Independent nonauthor review is pending. No new complete-original-problem count: the range 0<δ<3/4 remains open.
