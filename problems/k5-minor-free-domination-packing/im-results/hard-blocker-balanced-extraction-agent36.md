# Hard-blocker designation and balanced five-cycle extraction

**Agent 36, issue #1163, 2026-12-03.** Analytic strengthening of [all-blocker forest extraction](all-blocker-forest-extraction-agent36.md). Independent review and priority pending. The unrestricted additive-two question and the original sharp K5-minor-free constant remain open.

## Result

Let G be any finite simple graph of girth at least seven with edges partitioned into forest F and matching M. For arbitrary nonempty targets X, write k=rho_X(G) and gamma=gamma_X(G), as in the earlier manuscript. Take any maximum F-packing P, let s count the isolated C5 components of its G-conflict graph, let P* be their union, put t=k−2s, and let b=rho_{X minus P*}(F)=gamma_{X minus P*}(F). Then
[
  9b^2\le 25t(15b+20s),\qquad
  \gamma\le \min\{5s+7t/3,3s+b\}.
]
In particular
[
  \boxed{\gamma\le\left\lfloor\left(\frac52-\frac{15}{6046}\right)k\right\rfloor}.
]
This holds for all planar graphs of girth at least eight via Wang–Zhang (DOI 10.1016/j.disc.2011.01.019), and for fractional arboricity at most 4/3 via Montassier et al. (DOI 10.1016/j.jctb.2011.04.001). The gap below 5/2 is over fourteen times the earlier Agent26 gap 5/28508. In addition the additive inequality holds when t<=9s/875, and at t=0 the exact ratio is 3/2. All quantities are integer except the displayed numerical upper bounds; no computational or asymptotic assumption is required.

## 1. Forest packing and cycles

The baseline facts are proved in Sections 1–2 of the preceding manuscript, whose notation we retain. In a forest, closed neighborhoods are subtrees, so maximum packing equals minimum cover by the subtree intersection/greedy piercing theorem. The G-conflict graph on a forest packing is a pseudoforest: each conflict must use exactly one matching edge; orient it from an endpoint incident with that matching edge, whose mate can lie in at most one other disjoint closed F-neighborhood. Every cycle is directed and lifts to an alternating cycle of twice its length in G. Girth >=7 excludes triangles. Each isolated C5 has independence number 2; every other component has independence number at least 3/7 of its order. Consequently
[
 \gamma\le 5s+7t/3.
]
Also the five targets in each good C5 can be covered by three centers (two conflict edges, one singleton); a forest cover of the other targets yields gamma<=3s+b.

Let Q be a maximum F-packing of X minus P*, of size b. If b=0 no extraction is needed. The bipartite graph I between Q and P* joins q,p if their closed F-neighborhoods intersect; call p a blocker of q. This is a forest: both families of subtrees are individually disjoint, and a deepest-highest subtree in a rooted forest has degree at most one in the intersection graph of the two families. In particular, if d is the number of blocker incidences and a the number of nonisolated P* vertices, then d−a<=b (indeed b minus the number of relevant components).

Index each good C5 in its directed cyclic order by Z/5; p+ means successor and p− predecessor. Its conflict edge p− to p lifts via the M-mate w_{p−} of p−, with w_{p−} adjacent in F to p. A blocker p of q ensures q is compatible with p+ (otherwise the triple q,p,p+ has unique common center w_p, contradicting uniqueness of the F path from p to q). Here we use girth >=7: three pairwise conflicting distinct vertices have a common closed-neighborhood center, since the union of their pairwise shortest paths is a tree with at most six edges; a distance-two pair has a unique such center.

Define blocker incidence (q,p) to be **hard** if w_{p−} belongs to N_F[q], and soft otherwise. Equivalently, for a blocker p, q conflicts with p− if and only if the incidence is hard. The reverse implication follows by the path from p− through its mate. For the forward implication the common-center observation for q,p,p− forces q in N_G[w_{p−}]; since that center is matched to p− and q is outside P*, q must equal the center or be an F-neighbor. For each fixed p at most one q in Q is hard, since the F-neighborhoods of Q are disjoint.

All remaining conflicts with P* are outgoing, using the M-edge incident to q, which can create at most one additional forbidden P* vertex globally (its mate lies in at most one N_F[p]). An incoming conflict using the M-edge incident to p' implies that the successor p'+ is a blocker and the incidence there is hard. This classification also covers a direct matching edge.

## 2. Local compatible-pair choices

Every q outside P* has a compatible independent pair in each good C5, as proved earlier. The following more precise description is useful.

Within a cycle, its blockers form an independent set (successors are compatible), so there are at most two. If there is a hard blocker p, then p and p− are both forbidden; the only independent pair avoiding these two adjacent positions is
[
 H_p=\{p+1,p+3\}
]
(modulo five). This is compatible with q by the local compatibility lemma. There cannot be two hard blockers in one cycle: for two nonadjacent blockers, the predecessor of one is the successor of the other.

If all blockers in the cycle are soft, then both predecessor and successor of each blocker are compatible with q. Apart from blockers themselves, the only possible forbidden vertex is the one outgoing conflict (if any), which cannot be adjacent in the cycle to a soft blocker. Thus:
* With no blockers, at most one forbidden vertex, so at least 3/5 of the five independent pairs are compatible.
* With one soft blocker, absent an extra outgoing conflict, exactly 3/5 are compatible; with an extra conflict there are two nonadjacent forbidden vertices, so at least 2/5 >= (3/5)^2.
* With two soft blockers, no additional forbidden vertex is possible: their neighbors in the cycle cover all three other positions. Exactly 2/5 >= (3/5)^2 of pairs are compatible.

Hence, in a cycle with all blockers soft, if there are d_C such blockers and u_C in {0,1} is the count of additional outgoing forbidden vertices there, a uniformly random independent pair is compatible with probability at least (3/5)^(d_C+u_C).

## 3. Designate hard blockers first

For every nonisolated p in P*, designate exactly one neighboring q in Q, choosing its unique hard witness if there is one, and any neighboring q otherwise. Call a q exceptional at a cycle C if designated by at least one of its five positions, and write E_C for these exceptional q. Each E_C has size at most five. At a cycle where q is not exceptional, all of its blockers there are soft. This is the key change from the rooted incidence method.

Let l_q count all nondesignated blocker incidences at q (including any at its exceptional cycles). The forest count yields
[
 \sum_{q\in Q} l_q=d-a\le b.
]
Let u_q count additional outgoing conflicts at cycles where q is not exceptional, excluding conflicts already counted as blockers. Then u_q<=1, and
[
 L:=\sum_q(l_q+u_q)\le 2b.
]

## 4. Balanced five-cycle pair assignment lemma (analytic)

For every C one can choose a compatible pair A_{C,q} for each q in E_C such that each of the five positions of C belongs to at most three of those pairs.

Choose a distinct representative designated position p for each exceptional witness, using its hard blocker when present in C (that position was necessarily designated to it). Otherwise choose any designated position. Distinctness follows because each position designates only one witness. A hard representative p has its single choice H_p. For an all-soft witness represented at p, its forbidden vertices are either p alone or p and one nonadjacent vertex. If the second is p+2, the choices include H_p and H_{p+3}. If the second is p+3, the choices include H_{p+3} and H_{p+1}. If p alone is forbidden, it allows H_p. Thus it suffices to prove a five-position choice lemma with types A:{H_p}, B:{H_p,H_{p+3}}, C:{H_{p+3},H_{p+1}}, filling any unused positions by dummy type A (discard their choices afterwards).

Initially choose H_p for types A and B, and H_{p+1} for type C. Write c_p=1 for type C and 0 otherwise. The multiplicity of label H_i is 1−c_i+c_{i−1}. The load of vertex r is therefore
[
 d_r=2-c_{r-1}-c_{r+2}+c_{r-2}+c_{r+1}\le4.
]
A load of four requires c_{r−2}=c_{r+1}=1 and c_{r−1}=c_{r+2}=0. The type-C set is then exactly {r−2,r+1} or {r−2,r,r+1}. Either set uniquely determines r (the first by its two positions, the second by the two excluded positions); hence at most one vertex has load four. If one does, switch the choice at p=r−2 from H_{r−1} to H_{r+1}, its other allowed type-C choice. This exchanges vertex r for r−1 while retaining vertex r+2. Before the switch, d_{r−1}=c_r<=1. Thus the switch removes the only load-four violation and creates none. The resulting maximum load is three, proving the lemma.

As an independent elementary diagnostic, enumerate the 3^5=243 type vectors and all at most 2^5 allowed assignments: 113 vectors allow maximum load two, and the remaining 130 allow load three but not two. The proof itself is analytic and uses no census.

## 5. Weighted independent-set extraction

Build a simple auxiliary graph H on Q.
1. Include G-conflict edges between witnesses in Q. There are at most b, by the pseudoforest property.
2. Make each E_C a clique, costing at most 10 edges per good cycle.
3. For each q not in E_C join it to e in E_C only when A_{C,e} contains a vertex forbidden to q.

The balanced assignment implies each forbidden position creates at most three edges of type 3. At cycles where q is not exceptional its forbidden positions are precisely among its soft nondesignated blockers and its at-most-one additional outgoing conflict. Thus
[
 |E(H)|\le b+10s+3L\le7b+10s.
]

Assign q positive weight W_q=(3/5)^(l_q+u_q). There is an independent set R of H with total weight at least
[
 \sum_q\frac{W_q}{1+\deg_H(q)}
 \ge \frac{(\sum_q\sqrt{W_q})^2}{b+2|E(H)|}.
]
Indeed, a uniformly random permutation selects each vertex that precedes all its neighbors with probability 1/(1+degree), and Cauchy–Schwarz gives the second inequality. Convexity of x↦(3/5)^(x/2) then yields
[
 \sum_q\sqrt{W_q}\ge b(3/5)^{L/(2b)}.
]

For each cycle where R meets E_C, it meets it once by rule 2: choose the assigned pair of that exceptional witness. By rule 3 it is compatible with all other R witnesses. For each remaining cycle independently choose a uniform independent pair. Every exceptional cycle of any q in R is overridden compatibly. At the unoverridden cycles its blockers are soft; Section 2 gives probability of joint compatibility at least W_q (counting unused nondesignated blockers can only weaken this bound). The subset of R compatible with all chosen pairs is a G-packing by rule 1, and adjoins two vertices per good cycle. By expectation,
[
 t\ge\sum_{q\in R} W_q
 \ge\frac{b^2(3/5)^{L/b}}{3b+20s+6L}
 \ge\frac{9b^2}{25(15b+20s)}.
]
The middle formula retains the actual nondesignated/outgoing incidence count and can improve the uniform estimate. This proves the claimed nonlinear strengthening.

## 6. Uniform constant and additive regime

From the exact identity
[
 3125(9b^2)-25(15b+20s)(63b-36s)=4500(b-2s)^2\ge0
]
we get 3125t>=63b−36s (also true when b=s=0). Hence gamma<=3s+b <= (225s+3125t)/63 = (225k+6025t)/126. Intersecting with gamma<=5k/2−t/6 gives t=45k/3023 at the intersection. For smaller t use the increasing bound and for larger t the decreasing bound, yielding gamma<= (5/2−15/6046)k. Take floors.

At t=0 we must have b=0, so X=P* and each isolated C5 costs exactly three centers: no center covers three of its targets or targets in different good components. When 0<t<=9s/875, strict monotonicity of 9b^2/[25(15b+20s)] in b implies b<=s; thus gamma<=4s<=2k−2. This gives the claimed additive regime, including t=0 when X is nonempty.

The analysis is for arbitrary marked sets and does not settle the full additive-two problem. It also retains the forest-plus-matching hypothesis; its unconditional planar consequence is at girth >=8, not all girth-seven planar graphs. Independent review requested.
