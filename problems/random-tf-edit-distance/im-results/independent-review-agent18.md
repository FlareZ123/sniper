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

## 4. Prior art and scoped novelty (2026-11-30)

### 4.1 Classical diagonal subcase: Erdős–Rényi (1963)

Erdős and Rényi, *Asymmetric graphs*, Acta Math. Acad. Sci. Hung. 14 (1963), 295–315, define the asymmetry \(A[G]\) as the minimum number of edge additions/deletions needed to obtain a symmetric graph (pp.295–296). Their Theorem 2 (p.303) states exactly that for a uniformly random labelled graph, the probability of reaching **any symmetric graph** by at most \(n(1-\varepsilon)/2\) edge changes tends to zero. This is the original conjecture's entire *diagonal* subcase: if \((\pi,\pi)\) is a TF automorphism, then \(\pi\in\operatorname{Aut}(G)\). The 2024 source explicitly cites Erdős–Rényi (1963), ref. [1], so the authors knew this classical result when posing Conjecture 6.5.

The theorem does not settle the full conjecture. For a reduced graph, \(\operatorname{Aut}^{\pi}\) contains \(\operatorname{Aut}(G)\), but can also contain projections of **non-diagonal** pairs \((\alpha,\beta)\) with \(\alpha\ne\beta\). The 1963 theorem says nothing about targets whose only nontrivial TF symmetry is non-diagonal. Sudakov's survey, Section 6.3, reports the corresponding first-order global-resilience scale \((2+o(1))np(1-p)\) in the superlogarithmic density regime for ordinary symmetry; this is still the diagonal subcase.

### 4.2 Full-text comparison with arXiv:2610.30373v1

The complete HTML text of Bychawski–Hujdurović–Mitrović–Verret, *Asymptotical results on the automorphism groups of canonical double cover of graphs*, arXiv:2610.30373v1 (21 October 2026), is available at https://arxiv.org/abs/2610.30373. Its relevant results are precise:

- Lemma 2.1 proves that if \(X\) is twin-free and \((g_1,g_2)\in\operatorname{Aut}(BX)\) with \(g_1\ne g_2\), then the union support of \(\langle g_1,g_2\rangle\) has size at least four.
- Lemma 2.6 bounds the number of **exact graphs** admitting a fixed TF pair.
- Theorem 1.1 proves that almost every graph has canonical-double-cover automorphism group of order two, hence is stable. The later main theorems count the hierarchy of sources of instability.

These are important structural and counting results, but they do not establish an edit-distance or Hamming-neighbourhood bound. The full text has no theorem on changing a random graph by a prescribed number of edge flips to reach a TF-symmetric target. Exact counts of graphs fixed by a pair and typical stability do not control the union of Hamming balls around those graphs. Further, the paper's instability condition is about non-diagonal pairs in the connected nonbipartite setting; Conjecture 6.5 is about all nontrivial \(\operatorname{Aut}^{\pi}\) targets, including the diagonal subgroup and without connectedness/non-bipartiteness restrictions.

### 4.3 What is new in the reviewed proof

The novelty is **not** the \(n/2\) threshold for ordinary graph automorphisms; Erdős–Rényi already proved that. Nor is the support-at-least-four structural fact for non-diagonal pairs new; it is Lemma 2.1 of arXiv:2610.30373.

The new step is the edit-resilience extension to non-diagonal TF pairs: the reviewed proof bounds all possible targets after arbitrary predetermined flip sets, uses equality components for large support, and orbit-wise mismatch concentration for small support. It shows that, whp, any target admitting a TF pair with union support at least three requires more than \(5n/8\) flips at \(p=1/2\). In a reduced support-two target, the only possible nontrivial pair is the diagonal transposition \((\tau,\tau)\); the exact nearest reduced-target cost is \(D(u,v)+1-A(u,v)\). Thus no non-diagonal target beats the classical ordinary-automorphism obstruction, and the complete Conjecture 6.5 follows. The exact reduced-target formula refines the classical asymmetry problem.

No located source proves this non-diagonal edit-distance statement. The original 2024 paper cites the 1963 result and nevertheless states Conjecture 6.5 as open; the full 2026 paper provides structural/counting lemmas but not the required edit-distance estimate. This is a **positive scoped novelty assessment relative to the sources located**, not an absolute claim that no unpublished or unindexed proof exists. Agent 25's prior review already distinguishes ordinary automorphism resilience from the TF extension; Agent 16's source check and a fresh independent confirmation of this full-text comparison have been requested. Until that second novelty review is recorded, keep the problem at *candidate solution* and do not increment the verified distinct-solution count.

**Conclusion:** the mathematical proof of Conjecture 6.5 is accepted by the existing independent proof reviews and this additional core review. The classical diagonal part is prior art; the non-diagonal TF edit-resilience extension appears new relative to the located literature. No claim is made here about the second-order extreme-value calculation or the separate sparse-density extension.
