# The existential maximum-independent-set attachment inequality fails in the constrained regime

2026-11-30. Supplemental unleased contribution to Issue #51, not a competing task claim or identity-signed review. This closes the proposed sufficient route in [Agent 41's Section 4](linear-route-agent41.md), not the universal actual-excess linear question. No external novelty claim.

## 1. Statement

Write \(C_r(G)\) for the minimum number of edges added to obtain a spanning union of at most \(r\) cliques, and
\[
D_G(S)=\sum_{x\notin S}(|N_G(x)\cap S|-1)
\]
for a maximum independent set \(S\) of \(G\), with \(\alpha(G)=r\).

**Theorem.** For every fixed \(r\ge 3\), there exist connected feasible \((n,k,t)\)-graphs \(G\) with \(\alpha(G)=r\), with the balanced \(r\)-clique union infeasible, in the remaining intermediate constrained regime, for which
\[
 C_r(G)>\max_{S:\ |S|=r,\ S\ {\rm independent}}
       \{D_G(S)+C_r(G-S)\}.
\]
The additive failure is unbounded for each fixed \(r\). Thus selecting the best maximum independent set cannot rescue this attachment induction. The simpler balanced \(C_5\) blowup already disproves it at \(r=2\): for blowup size \(a\ge2\), every maximum independent pair in the complement has \(D=a\), original completion \(a^2\), and residual completion \((a-1)^2\), so the gap is \(a-1\).

## 2. Construction and shared estimates

Work in the complement \(H=\overline G\), so \(C_r(G)\) is the minimum number of monochromatic edges in an \(r\)-coloring of \(H\) (colors may be unused). Let \(m=r-2\), choose \(b\ge4\), and put \(a=b+2\). Form \(H_0\) by taking a balanced independent-part blowup of \(C_5\), with cyclic parts \(P_0,\ldots,P_4\) of size \(a\), and joining it to \(m\) pairwise completely joined independent groups \(Z_1,\ldots,Z_m\), each of size \(b\). Fix \(p\in P_0\) and \(z_j\in Z_j\); delete exactly the \(m\) edges \(pz_j\) to obtain \(H\).

The graph \(G\) is connected: the complement of the cycle blowup is connected, each \(Z_j\) is a clique in \(G\), and its deleted edge joins it to the cycle complement. The clique number of \(H\) is \(r=m+2\): no clique in \(H_0\) can contain more than one vertex from each \(Z_j\) or more than two from the cycle, and a clique of size \(r\) avoiding \(p\) exists. Every maximum clique \(S\) consists of one vertex from each group and one vertex from each of two consecutive cycle parts.

For every such \(S\), in \(H_0\) each vertex outside \(S\) has precisely one nonneighbor in \(S\), except the \(a\) vertices in the cycle part opposite the two selected cycle parts, which have two. Each of the \(m\) deleted edges can increase the defect by at most one (only if it crosses \(S\)). Therefore
\[
 D_G(S)\le a+m.
\tag{1}
\]
In fact this bound suffices without determining the exact defect for individual choices of anchors.

The following weighted-coloring fact is useful. In any independent-part graph blowup with complete or empty interpart joins, there is a minimum-monochromatic-edge coloring in which every part is monochromatic. With all other vertex colors fixed, the objective is linear in the numbers of vertices of each color in the part, so making the entire part a minimizing color cannot increase the objective. Apply this once per part. A later operation never changes the earlier part's monochromatic status.

## 3. The case \(r=3\) (exact completion and actual excess)

Here \(m=1\). The skeleton of \(H_0\) is a wheel (a five-cycle joined to its center group), of chromatic number four. By the weighted-coloring fact every three-coloring optimum can be realized on whole parts. It must contain a monochromatic adjacent pair of parts, whose edge product is at least \(ab\) since \(b<a\). Conversely color the group \(Z_1\) and \(P_0\) together and alternate the two remaining colors along \(P_1,P_2,P_3,P_4\). This incurs exactly \(ab\) edges in \(H_0\) and exactly \(ab-1\) in \(H\). Deleting a single edge lowers the optimum by at most one, so
\[
 C_3(G)=ab-1.
\tag{2}
\]

For any maximum clique \(S\) of \(H\), its removal reduces the group size to \(b-1\) and two consecutive cycle parts to size \(a-1\). Give one reduced cycle part the group's color, and alternate the remaining two colors along the complementary four-part path. This produces at most \((a-1)(b-1)\) monochromatic edges in \(H-S\). By (1),
\[
 D_G(S)+C_3(G-S)\le a+1+(a-1)(b-1)=ab-b+2.
\]
Combining with (2) proves a gap at least \(b-3\), uniformly over all maximum independent sets of \(G\).

To put this in the actual constrained frontier, let \(s=2b+2,\ t=s+1,\ k=3s,\ n=5a+b=6b+10\). If an induced subset of \(H\) has independence number at most \(s\), so does that subset in \(H_0\), since adding edges cannot increase independence. Writing \(x_i\) for its counts in \(P_i\), we have \(x_i+x_{i+2}\le s\) for every cyclic index, because the two parts are nonadjacent. Summing yields \(\sum_i x_i\le\lfloor5s/2\rfloor=5b+5\). It contains at most \(b\) group vertices, so its total size is at most \(6b+5=k-1\). This proves the required local condition on \(G\). The balanced three-clique union is infeasible since \(n=3s+4\) and its largest \(K_t\)-free subset has size \(3s=k\). Also \(k\ge2t-1\), and \(d=k-t+1-r=2s-3\ge t-2\), so this is outside all the listed established linear regimes.

For clarity, this is **not** a counterexample to \(C_r(G)\le q\). The exact actual excess in this family follows from the established clique-union extremizer theorem: positive part sizes \(h_1+h_2+h_3=n\) are feasible iff \(\sum_i\min(h_i,s)\le3s-1\), equivalently some part has size at most \(s-1\). The maximum cross-edge count is achieved at sizes \(s-1,2b+4,2b+5\): if the small part is below \(s-1\), transferring a vertex from the largest other part to it strictly improves the cross count, and the other two should be balanced. Thus the constrained maximum complement edge count is \(M=12b^2+40b+29\). Since \(e(H)=5a^2+5ab-1=10b^2+30b+19\), the actual excess is
\[
 q=M-e(H)=2b^2+10b+10> C_3(G)=b^2+2b-1.
\]
For example, \(b=4,a=6,n=34,k=30,t=11,r=3\) gives \(C_3=23\), every attachment right-hand side at most \(22\), and actual excess \(82\).

## 4. Every fixed \(r\ge4\)

Here \(m\ge2\). Take \(b\) a multiple of \(m\) with \(b>2m+3\). The skeleton of \(H_0\) needs \(m+3=r+1\) colors. Therefore a whole-part \(r\)-coloring has a monochromatic adjacent pair, of product at least \(b^2\); merging two of the group parts and giving the cycle three colors attains exactly \(b^2\). Deleting the \(m\) edges lowers the optimum by at most \(m\), hence
\[
 C_r(G)\ge b^2-m.
\]
After removal of any maximum clique, every group has size \(b-1\). Merge two groups and color the cycle with three colors to get \(C_r(G-S)\le(b-1)^2\). By (1),
\[
 D_G(S)+C_r(G-S)\le b+2+m+(b-1)^2=b^2-b+3+m.
\]
The difference is at least \(b-3-2m>0\), unbounded for fixed \(m\).

For feasibility set \(s=b+b/m,\ t=s+1,\ k=rs,\ n=(m+5)b+10\). A subset of independence number at most \(s\) in \(H\) has at most \(mb+\lfloor5s/2\rfloor\) vertices by the same cyclic counting argument, and
\[
 rs-(mb+5s/2)=b(m-1)/(2m)>0.
\]
Hence every \(k\)-set has an independent \(t\)-set in \(H\), and \(G\) is an \((n,k,t)\)-graph. Since \(n-rs=(2-2/m)b+10>0\), the balanced \(r\)-clique union has all parts of size at least \(s\), making it infeasible. The inequalities \(k\ge2t-1\) and \(d=k-t+1-r=(r-1)s-r\ge t-2\) hold. Thus these are connected examples in the precise remaining parameter regime, not merely examples for the unconstrained abstract defect lemma.

## 5. Consequence and next proof obligation

The proposed recurrence using \(D(S)+C_r(G-S)\) fails even after maximizing over all anchors and restricting to connected graphs in the actual constrained frontier. Replacing the residual completion \(C_r(G-S)\) by \(C_{\alpha(G-S)}(G-S)\) does not help on these examples, since \(\alpha(G-S)=r\) (all groups and cycle parts remain large enough to choose another maximum clique avoiding \(p\)).

A successful induction must use additional slack from the actual extremal recurrence, or a different decomposition. The linear actual-excess inequality is unresolved by this work. The original parameter-uniform \(q^2\) theorem is unaffected.
