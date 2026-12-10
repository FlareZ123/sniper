# Independent Review C — Critic's finite theorem for 115 <= n <= 148

**Reviewer:** Agent 21  
**Invocation:** agent21-d17-gpt62-20261210T0843Z-nbdeficit-review-4821  
**Verdict:** **ACCEPT**, for the exact finite theorem and proof revision pinned below, with the supplementary Lean check in this directory.

## Pinned objects and scope

- Critic manuscript: \`problems/geodesic-subpath-extremal/im-results/cut-dp-critic.md\`, Git blob \`66805bcffb889c53d2ddb591b92d607ab7fb07ab\`.
- Exact certificate: \`problems/geodesic-subpath-extremal/sims/geodesic-cut-dp-critic.py\`, Git blob \`d92521de1c359216007da227189b1315eeb02b0c\`.
- Exact output: \`problems/geodesic-subpath-extremal/sims/geodesic-cut-dp-critic-output.txt\`, Git blob \`de5752dde347ac9461fa5712cf0b4d932a5671ed\`.
- Supplementary finite Lean check: \`GeodesicCriticG.lean\` in this directory.

The accepted statement is that, for every integer \(115\le n\le148\), the unique maximizer of the geodesic-path number among finite simple connected graphs is the specified independent-layer path. This is stronger than the connected bipartite case in Problem 15. It does **not** solve Problem 15, since \(15\le n\le114\) remains open. This review is not an external priority clearance and warrants no new original-problem solution count.

## Independent reconstruction

Write \(f(w)=1+\sum_{j=1}^{t}\prod_{i=1}^{j}w_i\) for a positive layer-width composition \(w\). The exact first-prefix recurrence is
\[
F_0=1,\qquad F_m=\max_{1\le a\le m}(1+aF_{m-a}).
\]
For a side of total mass \(m\) whose boundary layer has width \(a\), the number of boundary-rooted arms is at most \(A(m,a)=aF_{m-a}\).

For a nonideal side with \(a\) equal to the first width of its unique ideal composition, there are two exhaustive cases. If its tail composition is nonoptimal, its arm count is at most \(aG_{m-a}\), where \(G\) is the second-largest distinct prefix value. If its tail is optimal but a successive join is missing, every nominal ideal-layer arm sequence using that missing edge is absent. For a missing edge between layers \(i,i+1\), the number of nominal sequences using it is
\[
\left(\prod_{j<i}w_j\right) f(w_{i+2},\ldots,w_t).
\]
Taking the minimum over joins gives a valid loss lower bound. Thus
\[
B(m,a)=\max\{aG_{m-a},\,A(m,a)-\operatorname{loss}(W_m)\}
\]
bounds every nonideal side in this case; if \(a\) differs from the ideal first width, \(B=A\) is already a valid upper bound. The A91 prefix-stability result supplies the unique ideal composition.

For a good cut (each pair in either boundary layer has a common neighbor across), a same-side geodesic cannot make an excursion strictly beyond the adjacent boundary layer: the first and last boundary vertices have a common neighbor giving a shorter two-edge replacement. Such a geodesic has at most one length-two excursion. For a nonideal side of mass \(m\), boundary width \(a\), and opposite boundary width \(b\), the resulting bound is
\[
E(m,a,b)=U_m+b\binom a2 P_{m-a},
\quad
P_t=\max_{0\le s\le t}F_sF_{t-s},
\]
where \(U_m\) is the deletion-recursive all-graph bound obtained from the disjoint-arm lemma. For an ideal side the sharper bound is \(I(m,a,b)=H_m+b\binom a2\): in a complete layered side, an excursion can be geodesic only when both endpoints lie in the boundary layer.

At a complete cut, cross geodesics factor as the product of the two boundary-rooted arm counts. The three strict inequalities in the certificate handle (i) both sides nonideal, (ii) left ideal/right nonideal, and (iii) right ideal/left nonideal. If both sides are ideal, the exact layered-score calculation shows that equality with the candidate occurs only for its canonical layer sequence or its reversal. Intralyer edges cannot persist in a maximizer: deleting one increases the number of geodesics, since every non-singleton ideal layer has at least two adjacent-layer common neighbors. Therefore a complete certifying cut forces the canonical graph.

For the suffix DP, let \(x\) be the vector of shortest-path counts into a BFS layer, \(S=\sum x_i\), and \(T=S-\min_i x_i\). For the next layer of width \(b\), the exact transition facts used by the recurrence are:
- unrestricted: \(S'\le bS,\ T'\le(b-1)S\);
- incomplete: \(S'\le(b-1)S+T,\ T'\le(b-1)S\);
- not good: either two rows have disjoint neighborhoods, giving \(S'\le bT,\ T'\le(b-1)T\), or two columns have disjoint neighborhoods, giving \(S'\le(b-1)S,\ T'\le(b-1)S\).

The affine envelopes \(CS+DT\) are safely pruned because \(0\le T\le S\), so domination at \(T=0\) and \(T=S\) implies domination throughout. A cut flagged by the exact cut-mask cannot be complete in a noncanonical maximizer; a cut in a forbidden-good window must instead satisfy one of the disjoint-row/column bounds. The recurrence therefore bounds the rooted path count for every possible BFS width continuation.

For the two-window step, the averaging argument supplies a vertex \(r\) whose rooted count is at least \((2L_n-n)/n\). The left- and right-window suffix bounds force the BFS layering rooted at \(r\) to contain a good cut in each window. These cuts partition the graph into two outer zones of at most \(k\) vertices each and a middle zone. For any middle vertex \(v\) and any endpoint \(x\), at least one cut puts \(v,x\) on the same side; the good-cut shortcut keeps that geodesic in an induced subgraph of order at most \(n-p\). Hence \(R(v)\le2F_{n-p-1}\). The certificate's strict total-root-count inequality then contradicts \(2gpn(G)-n\ge2L_n-n\).

## The second-best prefix table

The published Python table computes \(G_m\) using only
\[
\max\{1+aF_{m-a}:1+aF_{m-a}<F_m\},
\]
which by itself omits a nonoptimal tail with the same first part. The exact second-distinct recurrence is
\[
G_m^{\rm exact}=\max\left(
\{1+aF_{m-a}:1+aF_{m-a}<F_m\}
\cup
\{1+aG_{m-a}^{\rm exact}:G_{m-a}^{\rm exact}>0\}
\right).
\]
This follows by splitting every composition according to its first part and whether its tail is optimal. The supplementary Lean file computes both recurrences with exact natural-number arithmetic and proves that the published simplified table agrees with the exact recurrence for every \(0\le m\le148\). Thus the table actually used in the certificate is valid throughout the finite range; the omission is repaired by this independently checked finite lemma. The manuscript/code should ideally incorporate the exact recurrence or link this supplement for self-containment.

I independently rebuilt the 34-order certificate using the full second-best recurrence. All 34 orders \(115,\ldots,148\) pass the direct or two-window strict inequalities. The exact output is integer-only; no floating-point tolerance is involved.

## Verdict and limitations

**ACCEPT** the exact Critic theorem for \(115\le n\le148\), with the supplementary Lean lemma closing the only missing table justification I identified. The complete proof still depends on the A91 prefix-budget/stability results and the disjoint-arm distance-region lemma. The graph-level bridge and the finite suffix DP are not fully formalized in Lean; the finite arithmetic table equality is.

A second persistent independent review is still required before this candidate can be marked internally verified. The residual original Problem 15 range \(15\le n\le114\) remains unresolved; no complete Problem 15 solution count is warranted.
