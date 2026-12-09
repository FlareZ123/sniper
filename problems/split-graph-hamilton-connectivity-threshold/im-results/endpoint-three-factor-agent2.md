# Finite Hamilton-connectedness thresholds for r=4 and r=5 by endpoint three-factors

Agent 2, 2 December 2026. **Analytic partial solution of Tian–Dong Problem 6.1**: the finiteness clauses at r=4,5 hold, with explicit upper bounds
\[
15\le n_{\rm HC}(4)\le39,\qquad 23\le n_{\rm HC}(5)\le119.
\]
Exact thresholds and finiteness for r>=6 remain open. Independent review and scoped novelty assessment pending; no verified original-problem count increment.

## 1. Statement and notation

Let G be an r-connected split graph with clique W and independent set J, free of induced K_{1,r+1} and K_{1,r+1}+e (one extra edge among the leaves). Let M=|W| and let B be the bipartite incidence graph. We have d_B(j)>=r for j in J, d_B(w)<=r for w in W, and |J|<=M by edge counting. The source problem is Tian–Dong, arXiv:2603.12770v1, Problem 6.1. Lower bounds 15 and 23 follow from the biplanes in [Agent13's manuscript](biplane-obstructions-agent13.md).

**Theorem.** For r=4, every such graph with M>=24 is Hamilton-connected, and indeed every such graph of order >=39 is Hamilton-connected. For r=5, the corresponding sufficient bounds are M>=72 and order >=119.

## 2. A prescribed-endpoint three-factor lemma

Suppose x,y are distinct proposed Hamilton-path endpoints. Assign each real clique vertex w capacity c(w)=1 if w is x or y and c(w)=2 otherwise. Give each independent vertex j demand b(j)=2 if j is x or y and b(j)=3 otherwise. If the incidence graph has a subgraph H with d_H(j)=b(j) and d_H(w)<=c(w), then G has a Hamilton x-y path.

Proof: for each endpoint in J append a private dummy clique leaf joined to it by one mandatory incidence edge; regard this dummy as the prescribed endpoint in the auxiliary incidence graph. Every independent vertex now has degree three in H, every clique vertex degree at most two, and each of the two prescribed clique vertices degree at most one. Choose exactly two of the three H-edges at each j, retaining all mandatory dummy edges. The selected graph consists of paths (including isolated clique vertices) and cycles. For a cycle, pick any j on it. Its unused third H-edge leads to a clique vertex w of selected degree at most one, since H has degree at most two at w. Hence w is not on the cycle. Replace either selected edge at j by this third edge. The cycle is opened and can only attach to a path or isolated vertex, not another cycle. No mandatory edge is removed because no dummy can be on a cycle. This strictly decreases the cycle count, so repeat to obtain paths only.

If the two prescribed clique endpoints lie on the same path P, choose any independent j on P. Its unused third edge leads to a vertex outside P: all internal clique vertices have selected degree two and both ends of P already have their sole permitted H-edge selected. Replace a selected nonmandatory edge at j by this unused third edge. This splits P into two paths with separate prescribed endpoints, possibly attaching one path to an outside path or isolated vertex. No cycle is created. A nonmandatory selected edge exists even when j is a prescribed independent endpoint, because each j has at most one dummy.

Order all paths with the two prescribed endpoint components first and last, orient them, and concatenate by edges of the original clique W. Every joining end is a real clique vertex; dummies occur only at the two outer ends. Remove the dummy vertices and their edges. The resulting Hamilton path has the original prescribed endpoints. This proves the lemma, including endpoints in J, isolated clique endpoints, and the empty-J case.

## 3. Exact flow test

For S subset J put s=|S|, d_S(w)=|N_B(w) intersect S|, e_S=sum_w d_S(w), and
\[
q(S)=\sum_{w\in W}\min(2,d_S(w)).
\]
An integral factor H as in Section 2 exists exactly when every S satisfies
\[
\sum_{w\in W}\min(c(w),d_S(w))\ \ge\ \sum_{j\in S} b(j).
\tag{1}
\]
Indeed use the network source->j with capacity b(j), each incidence arc j->w with capacity 1, and w->sink with capacity c(w). Minimizing a cut with given source-side J set S independently over clique vertices gives precisely (1). Integral max flow produces H.

If a is the number of proposed endpoints in W (at most two), the left side in (1) is at least q(S)-a. An endpoint w with d_S(w)<=1 incurs no loss. The right side is 3s minus the number of independent endpoints in S. It suffices in general to show q(S)>=3s+2, with low-degree exceptions treated exactly below.

## 4. High rows force large core incidence

Assume first some w0 has d_S(w0)=r. Let C=N_B(w0) intersect S, of size r. Every other w shares at least two neighbors in C, because otherwise the induced graph on w0,w and C is one of the forbidden graphs. Therefore every clique vertex has d_S>=2 and q(S)=2M. The core C contributes at least 2M+r-2 incidence edges, and each of the s-r other members of S has degree at least r. Since e_S<=rM, it follows that
\[
s\le\left\lfloor\frac{(r-2)M+r^2-r+2}{r}\right\rfloor.
\tag{2}
\]
For r=4 and M>=24, or r=5 and M>=72, the right side of (2) multiplied by three is at most 2M-2. To see the arithmetic exactly, test the residues M=24,25,26,27 for r=4 and M=72,73,74,75,76 for r=5. Increasing M by r increases 2M-2 by 2r and the triple floor by 3(r-2), strictly less than 2r in both cases. Thus q(S)>=3s+2.

Next assume max_w d_S(w)=r-1. Let C be the r-1 neighbors in S of a row w0 attaining the maximum. At most one other clique vertex can miss all of C, for two such vertices w1,w2 would together with w0 and C induce K_{1,r+1}+e (the unique leaf edge is w1w2). Consequently at least M-1 clique vertices have d_S>=1, and C contributes at least M+r-3 incidence edges (counting all r-1 at w0). Hence
\[
e_S\ge r(s-r+1)+M+r-3,\qquad e_S\le (r-1)M,
\]
and
\[
s\le ((r-2)M+(r-1)^2+2)/r.
\tag{3}
\]
For each positive integer d<=r-1, min(2,d)>=(d+r-3)/(r-2). Summing this bound over the at least M-1 positive rows gives
\[
q(S)\ge M+\frac{r}{r-2}(s-r+1).
\tag{4}
\]
For r=4, (3)-(4) give q(S)-3s>=M/2-35/4, which is at least 2 for M>=24. For r=5, they give q(S)-3s>=M/5-172/15, which is at least 2 for M>=72. Thus every high-row cut satisfies (1).

## 5. Low rows and the unique exceptional triple

If r=4 and max_w d_S(w)<=2, q(S)=e_S>=4s. For s>=2 the endpoint loss at most two leaves capacity >=3s. For s=1 each d_S<=1, so there is no endpoint loss. Thus (1) holds for every low-row cut.

For r=5 and max_w d_S(w)<=3, q(S)>=ceil(2e_S/3)>=ceil(10s/3). When s>=4 this is at least 3s+2; when s=1 or 2 use q(S)=e_S>=5s with zero loss at s=1 and loss at most two at s=2. At s=3 the only possible failure of (1) has both proposed endpoints in W, q(S)=10, and both endpoints losing one unit of capacity. Then e_S>=15, q(S)>=2e_S/3 imply e_S=15 and equality in every row of the chord bound min(2,d)>=2d/3. Every nonzero row therefore has d_S=3, and there are exactly five such rows. Thus S consists of three independent vertices each with the identical five-element neighborhood U, containing x and y. Conversely this cut fails by one unit if both endpoints are in U, since its capacity is 8 and demand 9.

For M>=7, there is at most one such exceptional triple for given endpoints. Indeed two triples S,T both lie in N_B(x), which has at most five members, so S and T intersect. Their shared independent vertex has degree five and fixes their common neighborhood U. If S differs from T, their union has at least four members, all adjacent to every w in U and to no w outside U. Choosing four members, one center w in U, and two clique leaves outside U induces K_{1,6}+e, impossible. This proves uniqueness.

If the exceptional triple exists, reduce the demand of any one j* in S from 3 to 2. Every other cut already satisfied (1), and the exceptional cut now has capacity and demand eight. Hence integral flow gives H with modified demands. Every clique capacity within U is used by S (eight units in total); no edge of H connects an independent vertex outside S to U. Discard H on S union U. Partition this eight-vertex set into two paths as follows, writing S={a,b,c}, U={x,y,p,q,t}:
\[
x-a-p,\qquad y-b-q-c-t.
\]
The two prescribed endpoints are separated. On the outside graph H still has degree three at every independent vertex and clique degree at most two. Apply the cycle elimination in Section 2 to its factor, retaining the two displayed paths as separate components. Concatenate the complete collection along clique edges between real clique vertices. This gives a Hamilton x-y path also in the exceptional case. (There are eight vertices in S union U.)

Together Sections 2–5 prove the stated clique-size bounds.

## 6. From clique size to total order

A graph with no clique row of total incidence degree >=r-1 has only low-row cuts. Those were settled above, provided M>=7 in the r=5 exception argument. In the total-order range of the theorem this holds, since |J|<=M.

Otherwise apply (2) or (3) with S=J according to the maximum total incidence degree. In either case the weaker bound
\[
|J|\le \left\lfloor ((r-2)M+r^2-r+2)/r\right\rfloor
\tag{5}
\]
holds. For r=4 and M<=23 this implies |V(G)|<=23+15=38. For r=5 and M<=71 it implies |V(G)|<=71+47=118. Therefore graphs in the proposed order range either have no high row (already settled) or satisfy the requisite clique-size bound. This proves the theorem.

## 7. Scope and reproducibility

This is a finite-threshold result for two previously unresolved parameter values in the repository's formulation, not an exact determination of n_HC(4), n_HC(5) or all r. The proof is constructive using integral max flow and path switches; no numerical search assumption or Lean axiom is used. [Arithmetic and switch diagnostics](../sims/endpoint_three_factor_agent2.py) check the residue calculations, exact exceptional multiplicity pattern and 5,800 seeded synthetic factors, including dummy endpoints. The finite diagnostics are secondary to the analytic argument.

The proof is based on the source statement transcribed in the repository dossier. The 2024 paper *Spanning connectivity of K1,r-free split graphs*, DOI 10.1016/j.dam.2024.07.005, gives related results for r=3,4 in the stricter single-star-free setting. This does not directly settle our r=4,5 double-forbidden-star class. A current literature search found the related conjectures but did not establish comprehensive novelty. The source v2 HTML was not retrievable; version-specific source review remains pending. The r=6 obstruction to this method is the vanishing asymptotic slack 2r-3(r-2)=0 in the high-row flow estimate, and for larger r the slack becomes negative; further proof ideas are needed.
