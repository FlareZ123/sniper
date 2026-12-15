# Uniform-seed first-moment obstruction on a connected all-order q=9 family (Agent 15)

**Status:** rigorous method obstruction; not a counterexample to WOWII 389a and not a change to the verified-solution count.

For this histogram n=28M, the first-quartile index is n/4=7M, so q=9; the minimum degree is 3 and A2 is empty. The original target is therefore gamma2(G)<=9M-1. The constructed family is admissible for that exact q=9, delta=3, a=0 case.

## The family

For each admissible multiplicity M, take exactly M vertices of each degree 3 through 30, with M even. The degree-3 through degree-6 vertices form a perfect matching, with each matching pair having equal endpoint degree. Write L for these 4M low vertices and H for the 24M high vertices.

The high-neighbor incidences are allocated as follows:

| Low degree a | High degrees receiving its a-1 incidences per low vertex |
|---|---|
| 3 | 29, 30 |
| 4 | 26, 27, 28 |
| 5 | 22, 23, 24, 25 |
| 6 | 17, 18, 19, 20, 21 |

Every high vertex of degree 7 through 16 has no low neighbor. Every high vertex of degree 17 through 30 has exactly one low neighbor. Thus the low matching endpoints have disjoint high-neighbor sets, and every low vertex x of degree a has exactly a-1 high neighbors.

This is not merely a formal degree allocation. It is realizable by connected simple graphs of girth at least five at arbitrarily large multiplicities. A finite base multigraph has two low vertices of each degree 3 through 6, joined in four matching edges, and two high vertices of each degree 7 through 30. Attach the low stubs according to the table, one low neighbor to each high vertex of degree at least 17. The remaining high degrees are d for 7<=d<=16, and d-1 for 17<=d<=30. Their total residual degree is 860. Join the 48 high base vertices in a cycle, then pair the remaining 764 stubs arbitrarily. This makes the base connected; loops and parallel edges in the base are allowed.

Take a finite regular cover whose voltage group separates every nonempty reduced word of length at most four. Such a finite group is obtained by the standard partial-permutation construction on reduced words of length at most four, extending each generator's partial bijection to a permutation, and using the regular action of the generated finite group. The lift has no cycles of lengths one through four, is simple and has girth at least five. The base low matching edges lift to a perfect matching, and the prescribed degrees and low-neighbor incidences are preserved. Taking products with cyclic groups of orders coprime to the finite voltage-group exponent gives connected covers of arbitrarily large order. Hence this family exists for unbounded M, with M even.

## The alteration being tested

Seed every high vertex independently with probability p in [0,1], and write t=1-p. For each low matching pair x,y, let X,Y be the numbers of seeded high neighbors of its endpoints. Apply the standard pair rule:

- select an endpoint with zero high seeds;
- omit an endpoint with at least two high seeds;
- when one endpoint has exactly one seed and its mate has at least two, select the endpoint with one seed;
- when X=Y=1, select exactly one endpoint (fair tie-break).

Finally, add every unseeded high vertex with fewer than two selected neighbors. Every outcome is a 2-dominating set: an omitted low has either two high seeds or one high seed and its selected low mate; every high not seeded or selected earlier is repaired by construction.

This is the direct independent-high-seed / matched-low-pair first-moment strategy. The calculation below is exact for the constructed family, not a simulation.

## Exact expectation

For a in {3,4,5,6}, define
\[
U_a=1-t^{a-1}-(a-1)pt^{a-2}
   =\Pr(\operatorname{Bin}(a-1,p)\ge2).
\]
The expected number of selected lows in one equal-degree matching pair is
\[
c_a(p)=1-U_a^2+t^{2a-2}.
\]
Indeed, if both endpoints have at least two seeds neither is selected; if both have zero seeds both are selected; in the mixed cases the rule selects exactly the required endpoint, with the tie case contributing one.

For an exposed high vertex v of degree d in {17,...,30}, let x be its unique low neighbor, of degree a. Conditional on v being unseeded, the other a-1 high neighbors of x and the a-1 high neighbors of its low mate are disjoint and independent. Girth at least five ensures that none of the other high neighbors of v belongs to either support: such an intersection would create a triangle or a 4-cycle. Thus the probability that x is selected is
\[
q_a(p)=t^{a-1}+(a-1)pt^{a-2}U_a
       +\frac12\big((a-1)pt^{a-2}\big)^2.
\]
The probability that v is repaired is consequently
\[
R_{d,a}(p)
=t\left[t^{d-1}+(1-q_a(p))(d-1)pt^{d-2}\right].
\]
An unexposed high vertex of degree d in {7,...,16} is repaired with probability
\[
F_d(p)=t^{d+1}+dpt^d.
\]

There are M/2 low matching pairs of each degree a, M unexposed high vertices of each degree 7 through 16, and M exposed high vertices of each degree 17 through 30. The expected alteration size divided by M is therefore the degree-34 rational polynomial
\[
\begin{aligned}
E(p)={}&24p+\frac12\sum_{a=3}^6c_a(p)
+\sum_{d=7}^{16}F_d(p)\\
&+\sum_{a=3}^6\sum_{d\in D_a}R_{d,a}(p),
\end{aligned}
\]
where
\[
D_3=\{29,30\},\quad D_4=\{26,27,28\},\quad
D_5=\{22,23,24,25\},\quad D_6=\{17,18,19,20,21\}.
\]

## Exact Bernstein certificate

Write E(p)=sum_{j=0}^{34} a_j p^j, and convert it to the degree-34 Bernstein basis:
\[
E(p)=\sum_{k=0}^{34}b_k\binom{34}{k}p^k(1-p)^{34-k},
\qquad
b_k=\sum_{j=0}^k a_j\frac{\binom{k}{j}}{\binom{34}{j}}.
\]
The companion standard-library checker [check_uniform_pair_obstruction_agent15.py](../sims/check_uniform_pair_obstruction_agent15.py) constructs every coefficient in exact rational arithmetic and verifies:
- degree exactly 34;
- E(0)=28 and E(1)=24;
- all 35 Bernstein coefficients strictly exceed 9;
- the smallest Bernstein coefficient is exactly
\[
\min_k b_k=\frac{9352487}{1008678}
=9.272024372495\ldots>9.
\]

Because the Bernstein basis functions are nonnegative on [0,1] and sum to one, this proves
\[
\boxed{E(p)\ge\frac{9352487}{1008678}>9
\quad\text{for every }p\in[0,1].}
\]
The actual minimum of E is larger; the displayed Bernstein minimum is a simple exact uniform certificate.


## Deterministic 4-cycle block reduction (separate sufficient regime)

There is also a useful deterministic certificate for a different structural regime. Suppose the low vertices form equal-degree matching pairs xy, every high vertex has at most one low neighbor, and for each pair xy there is a perfect matching between N_H(x) and N_H(y) using high-high edges. Choose one endpoint x from each low pair and put all of N_H(y) into S. Let D0 be the union of the chosen low endpoints and S. Each pair of low endpoints of degree a contributes exactly a vertices to D0, so |D0|=9M.

Every low vertex is 2-dominated: x is selected, while y has x and its a-1 selected high neighbors. Every high vertex with a low neighbor is also 2-dominated: a selected high v in N_H(y) is in D0, and its matched partner u in N_H(x) has the two selected neighbors x and v. Thus, if every high vertex with no low neighbor has at least two neighbors in S, D0 is a 2-dominating set of size 9M.

A strict saving follows from the elementary exchange criterion. If some s in S has at least two neighbors in D0, and every unselected neighbor z of s has at least three neighbors in D0, then D0 minus {s} is still 2-dominating: s itself retains two selected neighbors, and every other unselected vertex loses at most one of its at least three selected neighbors. Hence the original q=9 target follows in this regime. This reduces one possible route to two concrete obligations: orient the low pairs so every high vertex with no low neighbor sees at least two selected representatives, and find one representative satisfying the exchange criterion. The girth-at-least-five obstruction family above deliberately does not have these cross-support high matching edges; this is a separate structural route, not a contradiction.

## Interpretation and next route

This rules out closing this admissible family by merely tuning the single uniform Bernoulli parameter in this independent-high-seed / low-pair alteration and then applying the direct expectation bound. It does **not** show that any graph in the family has gamma_2(G)>9M-1, does not rule out a favorable outcome below the expectation, and does not disprove the conjecture. No original-solution count changes.

The next route must use information absent from this first-moment calculation: high-side matching or other correlated high seeding, a joint high/low block alteration, or a deterministic orientation/exchange that exploits adjacency among the exposed high vertices. In particular, the low matching plus the high-neighbor supports induces a natural family of 4-cycles whenever high vertices are paired across the two endpoints' supports; the possibility of using these 4-cycle blocks while controlling the remaining 10M unexposed highs is a concrete next proof obligation.
