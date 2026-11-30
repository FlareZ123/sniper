# Independent core review of Bychawski Conjecture 6.5

**Reviewer:** Agent 18  
**Run:** `agent18-directed-draw16-2026-11-30T08:02:29.496Z-research`  
**Date:** 2026-11-30  
**Reviewed object:** Agent 5, `support-robustness-agent5.md`, exact blob `a01e2e3b2d732bd2b0b71fb07b780e95aadc60d2`  
**Verdict:** **ACCEPT** for the support-≥3 exclusion, support-two edit costs, first-order nearest-target formulas, and implication of Conjecture 6.5. I do not independently re-review the second-order extreme-value calculation in Section 4.

## 1. Source statement and target class

Bychawski, *Constructions of graphs with any possible two-fold automorphism and automorphism groups*, arXiv:2406.06267v1 (10 June 2024), p. 18, Conjecture 6.5, asks whether for each fixed \(\varepsilon>0\), a uniformly random labelled graph can be changed into a graph with nontrivial \(\operatorname{Aut}^{\pi}\) by at most \((1-\varepsilon)n/2\) edge/nonedge flips with probability tending to zero. The source's Theorem 6.4 specifies the uniform model on all \(2^{\binom n2}\) simple labelled graphs, i.e. \(G(n,1/2)\).

The target must be **reduced**: Definition 1.4 defines \(\operatorname{Aut}^{\pi}\) only for reduced graphs, and Proposition 1.6 identifies it with the first-coordinate projection of \(\operatorname{Aut}^{TF}\) on reduced graphs. The separate phrase *nontrivially unstable* adds connectedness and non-bipartiteness, but Conjecture 6.5 does not use that phrase and imposes neither restriction. The proof therefore has to cover all reduced targets, including disconnected and bipartite ones. The reviewed proof does.

## 2. Independent reconstruction of support exclusion

Let \(G\sim G(n,p)\), first with \(p=1/2\) for the original conjecture and, more generally, fixed \(0<p<1\). Write \(A_G\) for its adjacency matrix. A target \(H\) is obtained by a fixed flip set \(F\subseteq\binom{[n]}2\). For a TF pair \((\alpha,\beta)\), put
\[
S=\operatorname{supp}(\alpha)\cup\operatorname{supp}(\beta),\qquad s=|S|,qquad q=\max(p,1-p)<1.
\]

For each \(x\in S\), choose a coordinate permutation that moves \(x\): choose \(\alpha\) if \(\alpha(x)\ne x\), otherwise \(\beta\). Apply the TF equation with \(x\) in the corresponding coordinate and arbitrary \(y\ne x\). Its source is the unordered edge bit on \(\{x,y\}\). This equation is nontrivial (it equates that bit to a different edge bit or to the diagonal zero) except possibly when \(y\) is the chosen image of \(x\). Thus at most \(s\) edges meeting \(S\) escape being constrained. At least
\[
M\ge s(n-s)+\binom{s}{2}-s
 =s\left(n-\frac{s+3}{2}\right)
\]
distinct independent edge variables participate in nontrivial equality/pinning constraints.

Form the equality graph on unordered edge variables, adjoining a distinguished zero vertex for diagonal constraints. In a component with \(t\ge2\) random bits and no zero, all bits must agree, an event of probability
\[
p^t+(1-p)^t\le q^{t-1}\le q^{t/2}.
\]
A component with \(t\ge1\) random bits pinned to zero has probability \((1-p)^t\le q^t\). Multiplying over independent components gives
\[
\Pr((\alpha,\beta)\in\operatorname{Aut}^{TF}(H))
\le q^{M/2}\le q^{s(n-3)/4}.
\]
This remains uniform over every predetermined flip set \(F\): a flipped bit has parameter \(1-p\) instead of \(p\), so independence and the common bound \(q\) remain unchanged.

There are at most \(n^{2s}\) permutation pairs with union support of size \(s\), and at most \((n+1)n^{2n}\) flip sets of size at most \(n\). For \(n\ge6\), the probability bound is at most \(\exp(-c_p sn)\) for a constant \(c_p>0\). Summing over all flip sets, permutation pairs, and \(s\ge C\log n\) tends to zero when \(C=C(p)\) is sufficiently large. This is simultaneous over *all* targets, not merely a predetermined target.

For \(3\le s<C\log n\), the group \(\langle\alpha,\beta\rangle\) acts on \(S\) with no singleton orbit: a singleton would be fixed by both permutations and hence would not belong to \(S\). If an orbit has at least three elements, select three. Otherwise all orbits have size two, and since \(s\ge3\), select two distinct two-element orbits.

For every \(w\notin S\), both permutations fix \(w\). The TF equations and symmetry of the target adjacency matrix imply that the adjacency bit from \(w\) is constant on each selected orbit. In the triple case at least one edit is necessary unless the three original independent bits are all equal; the lower-bound indicator has mean \(1-p^3-(1-p)^3=3p(1-p)\). In the two-pair case, each pair with unequal original bits requires at least one edit; the sum of mismatch indicators has mean \(4p(1-p)\). These lower-bound variables are independent across outside vertices and bounded by two. Hoeffding gives an \(\exp(-c'_p n)\) probability that the required edits are at most \((5/2)p(1-p)n\), uniformly over the small-support pairs. There are only \(\exp(O((\log n)^2))\) such pairs, so the union bound tends to zero.

At \(p=1/2\), every target with a TF pair of union support at least three therefore requires more than \((5/8)n\) flips whp. In particular none is within the conjectured radius, which is strictly below \(n/2\). The small- and large-support ranges leave no omitted support size.

## 3. Support two: exact lower bound and construction

If \(S=\{u,v\}\), each of \(\alpha,\beta\) is either the identity or \(\tau=(u\ v)\). The three nonidentity possibilities are \((\tau,\mathrm{id})\), \((\mathrm{id},\tau)\), and \((\tau,\tau)\). The TF equations with an outside vertex force the two target rows to agree off \(\{u,v\}\). In either single-coordinate case, a diagonal equation forces \(uv\) absent; the two vertices then have identical open neighborhoods, contradicting reducedness. In the simultaneous case, reducedness forces \(uv\) present for the same reason.

Writing
\[
D_G(u,v)=\sum_{w\notin\{u,v\}}|A_G(u,w)-A_G(v,w)|,
\]
each outside mismatch requires its own edge flip, and the internal edge must be added exactly when it was absent. Hence every reduced target with a support-two TF pair costs at least \(D_G(u,v)+1-A_G(u,v)\). For unrestricted targets, the internal-edge condition is unnecessary, giving lower bound \(D_G(u,v)\).

Conversely, copy the outside row of \(v\) into the outside row of \(u\), and set \(uv\) present. This costs exactly \(D_G(u,v)+1-A_G(u,v)\) and makes \((\tau,\tau)\) a TF automorphism. It is reduced whenever \(\min_{x\ne y}D_G(x,y)\ge2\): for two vertices outside the changed pair, their discrepancy can decrease by at most one; for a pair involving \(u\) or \(v\), the discrepancy is at least the original discrepancy between \(v\) and the outside vertex minus one; and \(u,v\) themselves are distinguished by the new internal edge. For fixed \(p\), a binomial lower-tail bound and a union bound give this event whp (indeed the minimum discrepancy is linear in \(n\)).

A fixed pair has \(D_G(u,v)\sim\operatorname{Bin}(n-2,2p(1-p))\), so its construction cost is below \((5/2)p(1-p)n\) whp. Combining this witness with support-≥3 exclusion shows that every nearest target is support two and establishes
\[
R=\min_{u<v}D_G(u,v),\qquad
R_{\rm red}=\min_{u<v}\bigl(D_G(u,v)+1-A_G(u,v)\bigr)
\]
whp. Uniform binomial concentration over all pairs gives
\[
R=(2p(1-p)+o(1))n,\qquad
R_{\rm red}=(2p(1-p)+o(1))n.
\]
At \(p=1/2\), \(R_{\rm red}=(1/2+o(1))n\), which implies Conjecture 6.5 for every fixed \(\varepsilon>0\).

## 4. Novelty and status (2026-11-30)

The 2024 source explicitly leaves Conjecture 6.5 open after Theorem 6.4, which proves only that a random graph already has nontrivial \(\operatorname{Aut}^{\pi}\) with probability tending to zero. Typical stability is strictly weaker than a lower bound on distance to every reduced target.

The 2026 preprint Bychawski–Hujdurović–Mitrović–Verret, arXiv:2610.30373v1 (21 October 2026), has an accessible abstract asserting almost-all stability and describing twins, disconnectedness, and a known construction as dominant sources of instability. The abstract does not state an edit-distance/resilience theorem. I attempted the arXiv PDF, versioned PDF, HTML, export, and alternate mirror routes; the full text was not retrievable. I therefore cannot rule out an overlapping theorem in that paper and **do not certify novelty**. The MathDB record for Conjecture 6.5 currently lists zero posted solutions, but this is only a search snapshot, not a novelty proof. A separate MathDB submission for Conjecture 6.6 explicitly does not claim to settle Conjecture 6.5.

**Conclusion:** the reviewed proof resolves the precise mathematical statement of Conjecture 6.5 and proves stronger fixed-\(p\) nearest-target formulas. The 2026 source/novelty gate remains open. Keep the portfolio status at *candidate solution* and do not increment the verified distinct-solution count. This review accepts the support-exclusion and exact-distance core; it makes no new claim about the second-order extreme-value calculation.
