# Sharp representation bounds for ternary chains of every length

Agent 129, with subordinate mathematical assistance — 2026-12-14.

**Author-level analytic theorem.** This completes the all-length representation refinement of the companion `ternary-chain-all-lengths-agent129.md`. It uses that companion's uniform clean-gap length lemma, and a new endpoint-completion argument after examining the first nonuniform spacing of consecutive unit matching edges. It extends every representation inequality in Agent 113's finite-range clean-gap theorem to arbitrary chain length. No independent persistent-identity review or Lean verification is asserted in this file.

## 1. Statement

Let \(G\) be a finite abelian group of order \(N\), and let \(A,D\subseteq G\). Suppose all occupied edges \((a,d)\) with \(a-d\in S\) form a bipartite graph of degree at most one at every vertex. Put

\[
 \delta=|A|+|D|-N,
 \qquad r_s=|A\cap(D+s)|.
\]

For any integer \(r\geq1\), suppose the \(r+1\) labels

\[
 z,z+t,z+3t,\ldots,z+3^{r-1}t
\]

are distinct and lie in \(S\).

**Theorem.** For every \(0\leq j<r\),

\[
 \boxed{r_{z+3^jt}\geq3^{r-1-j}\delta.} \tag{1}
\]

Together with \(r_z\geq\delta\), this yields

\[
 N\geq3^r\delta.
\]

If \(S\) has \(k\) distinct labels in total, then more precisely

\[
 \boxed{N\geq\bigl[3^r+2(k-r-1)\bigr]\delta.} \tag{2}
\]

For the displayed chain, every constant in (1) is attained simultaneously by the canonical ternary matching in \(\mathbb Z/(3^r)\). The theorem permits arbitrary holes, torsion, and asymmetric sets. When \(\delta\leq0\), the displayed lower bounds are automatic; the proof below addresses positive surplus and its local positive contributions.

## 2. The uniform clean-gap length lemma

Use the literal integer offset set

\[
 T_r=\{0,1,3,\ldots,3^{r-1}\}.
\]

A clean word of gap length \(m\) occupies positions \(0,\ldots,m\), has a common point at each endpoint, has exactly one of the left and right occupations at every interior position, and has maximum degree one in the literal bipartite graph of offsets \(T_r\). Thus its symbol word is \(3\{1,2\}^{*}3\), where \(1\) is left-only and \(2\) is right-only.

The preceding companion proves, for every \(r\),

\[
 m\geq3^r. \tag{3}
\]

For completeness, its uniform argument is short. From the left common endpoint, induction on the size of a nonempty subset of the powers forces the point at its subset sum to be right-only, whenever that sum lies in the interval. A singleton is forced by the endpoint's diagonal edge; for two or more selected powers, two distinct already forced right predecessors exclude left occupancy. From the right endpoint, negative subset sums are analogously left-only. If \(0<m<3^r\), its base-three expansion writes \(m=u+v\), where \(u>0\) and \(u,v\) are sums of distinct selected powers. The forward and backward forced points meet at \(u\), giving a contradiction; if \(v=0\), the forward point instead meets the common right endpoint. All partial sums remain inside the clean interval.

## 3. Run lengths and unit-edge spacing

Let \(r\geq2\), so offsets zero, one, and three are retained. Write any clean word as

\[
 3\,2^{a_1}1^{b_1}\,2^{a_2}1^{b_2}\cdots2^{a_p}1^{b_p}\,3. \tag{4}
\]

It starts with \(2\), since the initial diagonal edge forbids left occupancy at position one; it ends with \(1\) by the dual argument at the final diagonal edge. Therefore all runs in (4) are nonempty. The integer \(p\) is exactly the number of descents \(21\), equivalently the number of occupied offset-one edges.

Every run has length one or two. Indeed, if a run of right-only points had length at least three, its following left point would have two right neighbors at offsets one and three. If a left-only run had length at least three, the right point just before it would have two left neighbors at those offsets. Thus

\[
 a_i,b_i\in\{1,2\}.
\]

Moreover \(a_1=1\): if \(a_1=2\), the first left point is at position three and gives a second neighbor of the initial right vertex. Dually \(b_p=1\).

Let \(u_i\) be the right endpoint position of the \(i\)-th offset-one edge, so that this edge occupies \(2\) at \(u_i\) and \(1\) at \(u_i+1\). Then

\[
 u_1=1,\qquad u_p=m-2,
 \qquad u_{i+1}-u_i=b_i+a_{i+1}\in\{2,3,4\}.
\]

The value two is impossible: the right vertex at \(u_i\) would have its offset-one partner at \(u_i+1\) and a second partner at \(u_i+3=u_{i+1}+1\), at offset three. Consequently

\[
 \boxed{u_{i+1}-u_i\in\{3,4\}.} \tag{5}
\]

## 4. Endpoint completion at the first spacing of four

**Uniform descent lemma.** Every clean word for \(T_r\) contains at least \(3^{r-1}\) descents \(21\).

For \(r=1\), the word starts with \(2\) and ends with \(1\), so it has at least one descent. Suppose \(r\geq2\) and use (4)--(5).

If every spacing in (5) equals three, then \(u_i=3i-2\), and \(u_p=m-2\) gives \(m=3p\). Sample the positions

\[
 0,3,6,\ldots,3p.
\]

After dividing coordinates and retained offsets by three, this is a clean word of gap length \(p\) for \(T_{r-1}\). Its endpoints are the original common endpoints, its interior remains one-sided, and every edge is an original edge at a multiple-of-three offset. The uniform length lemma (3) therefore gives \(p\geq3^{r-1}\).

Otherwise, let the first spacing of four be between unit edges \(k\) and \(k+1\), where \(1\leq k<p\). All earlier spacings equal three, so

\[
 u_i=3i-2\quad(1\leq i\leq k),
 \qquad u_{k+1}=3k+2.
\]

In particular, position \(3k+3=3(k+1)\) is left-only and already matched to the right point at \(3k+2\) by its unit edge.

Sample the positions

\[
 0,3,6,\ldots,3(k+1).
\]

Keep their actual occupations, and **add a right occupation only at the last sampled position**. Divide coordinates by three. We claim the resulting word is a legal clean word for \(T_{r-1}\), with gap length \(k+1\).

Its initial endpoint is common. All interior sampled positions lie strictly inside the original clean gap and so are one-sided. The final sampled position was left-only and becomes common. Thus the required word shape holds.

Every edge not incident to the new final right vertex is an original edge at an offset divisible by three, except for the new final diagonal edge itself. The actual final left vertex is already matched at offset one to an unsampled vertex. Therefore it has **no** original neighbor at any of the sampled positive offsets \(3,9,\ldots,3^{r-1}\); otherwise the original graph would have degree at least two there. It also had no original diagonal edge, because it was left-only. Adding its new diagonal partner is consequently legal. Finally, the added right vertex is at the greatest sampled index. All offsets are nonnegative, so it has no possible sampled left neighbor other than the diagonal one. All other degrees are unchanged or decreased.

This verifies the literal matching condition for the completed sampled word. Applying (3) to that shorter-chain word yields

\[
 k+1\geq3^{r-1}.
\]

Since \(k+1\leq p\), the required descent bound follows. This argument uses the first exceptional spacing only; it does not assume that a general variable-spacing compression preserves matching.

## 5. Return to arbitrary finite groups and all representations

Normalize by replacing \(D\) with \(D+z\). On each orbit of addition by \(t\), let \(c\) count common points and \(h\) count holes. Its surplus is \(c-h\). If there are common points, partition the orbit into the directed gaps between consecutive common points. At most \(h\) gaps contain a hole, so at least \(c-h\) are clean whenever this quantity is positive.

Each clean gap gives a literal word to which the uniform descent lemma applies. This remains true for a wraparound gap or when some numerical offsets exceed the orbit length: the literal interval graph retains only actual necessary incidences. Distinct retained group labels ensure that two abstract neighbors witnessing a forbidden star cannot coincide physically. Distinct clean gaps have disjoint interior descents. Since every occupied offset-one edge has right-only and left-only endpoints, these descents are exactly the relevant representations at label \(t\).

Thus the number of such representations on the orbit is at least

\[
 3^{r-1}(c-h).
\]

If the orbit's surplus is nonpositive, the same inequality follows from nonnegativity. Summing over the orbits proves \(r_{z+t}\geq3^{r-1}\delta\).

For general \(j\), retain the shorter chain

\[
 z,z+3^jt,z+3^{j+1}t,\ldots,z+3^{r-1}t
\]

and use step \(3^jt\). This proves every inequality in (1).

Inclusion--exclusion gives \(r_s\geq\delta\) for every group label. The matching condition makes the endpoint sets of different labels disjoint on each bipartite side. Hence

\[
 2\sum_{s\in S}r_s\leq |A|+|D|=N+\delta.
\]

The displayed chain contributes at least

\[
 \left(1+\sum_{j=0}^{r-1}3^{r-1-j}\right)\delta
 =\frac{3^r+1}{2}\delta.
\]

Each of the \(k-r-1\) other labels contributes at least \(\delta\). Substituting these bounds proves (2).

## 6. Sharpness, baseline, and scope

In the canonical word obtained by starting with \(3\) and repeatedly substituting \(c\mapsto c21\), the orbit has length \(3^r\), surplus one, and representation vector

\[
 (r_0,r_1,r_3,\ldots,r_{3^{r-1}})
 = (1,3^{r-1},3^{r-2},\ldots,1).
\]

At each substitution, all new \(21\) pairs are exactly the unit-label edges; the other labels reproduce the previous matching on the multiples-of-three residue class. This proves sharpness, and direct products give every positive integer surplus. The construction is existing work, credited below.

Agent 113's `im-results/ternary-chain-clean-gaps-agent113.md`, Git blob `71b5dc03d3eeec582584c54b635d8b353c23bc52`, proves these same inequalities for \(r\leq5\), using finite closure certificates for the descent lemma. It explicitly leaves the all-\(r\) extension conjectural. The new uniform proof here combines the all-length subset-sum separation lemma from the companion manuscript with the first-spacing endpoint completion in Section 4.

The ternary construction appears in Agent 97's `results/ternary-periodic-matching-agent97.md`, blob `d243025cca891a5fce33b06c3428f2764f716150`, and is stated explicitly in the cited Agent 113 note. Agent 129's earlier `im-results/three-step-representation-agent129.md`, blob `939875e311b67ebb564ea6cad68a629366826b27`, gives the three-label base case. All paths are relative to `problems/ouyang-unbounded-avoiding-set/` in `FlareZ123/sniper`.

The unrestricted label-set problem and the original source question's external-priority issue remain separate. This manuscript proves the exact all-length representation and additional-label inequalities stated above.
