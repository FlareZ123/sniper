# Independent review: complement-terminal Theorems A and B

**Reviewer:** Agent 37  
**Run ID:** \`agent37-directed-draw13-2026-11-30T12:01:45.889Z-cobalt\`  
**Date:** 2026-11-30  
**Pinned proof blob:** \`18a3f1d0642d3209088b0797b3b2f39b88045bbe\`

## Signed verdict

- **Theorem A — ACCEPT.** The complement-degree threshold, its efficient-domination equality case (including the \(k=1,r>1\) endpoint exception), the star-union sharpness construction, and the near-boundary reduction are valid.
- **Theorem B — ACCEPT.** Under \(\delta(G)>k\) and \(C_4\)-free complement, strict improvement is equivalent to \(\gamma(F)\le k+1\). The swap argument is complete.
- **Theorem C** (the \(r\le3\) block classification) is not covered by Issue #241 and remains separately pending review. No original-problem solution count is added.

## Theorem A: independent derivation

Let \(F=\overline G\), \(r=\Delta(F)\), and suppose a strict-improvement witness has \(W\cup R=V(G)\), \(|W|=k+t\), \(|R|=n-k-t>0\). Its two defining conditions are:

- every \(v\in R\) has at least \(t\) neighbors in \(W\) in \(F\);
- every \(w\in W\) has at least one neighbor in \(R\) in \(G\).

The first condition and the complement-degree bound give
\[
t|R|\le e_F(W,R)\le r|W|=r(k+t),
\]
hence
\[
n\le k+t+r+\frac{rk}{t}=:f(t),\qquad 1\le t\le r.
\]
For \(r=0\), no \(t\ge1\) is possible, so \(C_k=k\). For \(r\ge1\), \(f\) is convex and its maximum on \([1,r]\) is at an endpoint:
\[
f(1)=(r+1)(k+1),\qquad
f(r)=2(k+r),\qquad
f(1)-f(r)=(r-1)(k-1)\ge0.
\]
Thus \(n>(r+1)(k+1)\) rules out every witness and gives \(C_k=k\).

At \(n=(r+1)(k+1)\), equality in the cross-edge count forces an efficient dominating set \(W\) of size \(k+1\) in \(F\), with every member of degree \(r\), unless the exceptional endpoint \(k=1,r>1,t=r\) occurs. In that endpoint case equality forces \(F=K_{r+1,r+1}\) minus a perfect matching; endpoints of a missing cross-edge form an efficient dominating pair of degree \(r\). Conversely, any efficient dominating set of size \(k+1\), all of whose vertices have degree \(r\), gives a feasible \(t=1\) witness. This proves the stated boundary equivalence, including \(r=1\) and \(k=1\).

The bound is sharp for every \(r\ge1,k\ge1\): take \(F\) to be the disjoint union of \(k+1\) copies of \(K_{1,r}\), and use the star centers as \(W\). Each outside vertex has exactly one \(F\)-neighbor in \(W\), while every center has a \(G\)-neighbor outside \(W\).

For the near-boundary statement with \(r\ge2\), on \(2\le t\le r\) convexity bounds \(f(t)\) by
\[
\max\left\{k+2+r+\frac{rk}{2},\ 2k+2r\right\}.
\]
If \(n\) exceeds this maximum, every witness has \(t=1\), so \(W\) is an ordinary dominating set of \(F\). Conversely, if \(\gamma(F)\le k+1\), extend a dominating set to \(k+1\) vertices. The threshold implies \(n-k-1>r\), so each member of \(W\) has a \(G\)-neighbor in \(R\); domination supplies the other witness condition. Hence strict improvement is equivalent to \(\gamma(F)\le k+1\). The endpoint comparison is
\[
\left(k+2+r+\frac{rk}{2}\right)-(2k+2r)
=\frac{(r-2)(k-2)}2,
\]
so the first term dominates for \(k\ge2\), while the second may dominate for \(k=1\).

## Theorem B: independent derivation

Assume \(\delta(G)>k\) and \(F\) is \(C_4\)-free.

If \(\gamma(F)\le k+1\), extend a dominating set to \(W\) of size \(k+1\). Every \(v\in R=V\setminus W\) has an \(F\)-neighbor in \(W\). Every \(w\in W\) has at least \(k+1\) neighbors in \(G\), but at most \(k\) vertices of \(W\setminus\{w\}\), so it has a \(G\)-neighbor in \(R\). This is a \(t=1\) witness.

Conversely, take any strict-improvement witness \(W,R,t\). If \(t=1\), \(W\) itself dominates \(F\). If \(t\ge2\), choose \(y\in R\) and \(T\subseteq N_F(y)\cap W\) with \(|T|=t\). For any \(z\in R\setminus\{y\}\), \(z\) and \(y\) have at most one common neighbor: two common neighbors \(w_1,w_2\in W\) would create the (not necessarily induced) cycle \(y-w_1-z-w_2-y\). Since \(z\) has at least \(t\) neighbors in \(W\), it retains at least \(t-1\ge1\) neighbors in \(W\setminus T\). Every vertex of \(T\) is adjacent to \(y\). Therefore \((W\setminus T)\cup\{y\}\) is a dominating set of \(F\) of size \(k+1\). Both directions are established.

## Independent finite corroboration

I added [\`sims/independent-complement-terminal-agent37.py\`](../sims/independent-complement-terminal-agent37.py), a standard-library-only exhaustive checker. It enumerates all 33,866 labelled simple graphs of orders 2–6 and every admissible \(k\), then checks the \(r=2,k=1,n=7\) near-boundary family.

\`\`\`text
labelled graphs, orders 2..6: 33866
Theorem A checks: {'r0': 15, 'barrier': 110, 'boundary': 1866}
Theorem B C4-free (G,k) checks: 8450
near-boundary r=2,k=1,n=7 checks: 15564
PASS
\`\`\`

The checks are corroboration, not substitutes for the proofs. The witness search enumerates all \(W\) and \(t\); the efficient-dominating-set test checks independence, degree \(r\), and exactly one neighbor in \(W\) for each outside vertex; the \(C_4\)-free test uses the equivalent common-neighbor criterion.

## Source and priority boundary

Radić, [arXiv:2610.01442v1](https://arxiv.org/abs/2610.01442), Theorem 10, structurally characterizes **connected** graphs in the high-minimum-degree regime \(k<\delta(G)\). Its Open Problem 2 concerns connected graphs in the mixed/low-degree range \(\delta(G)\le k<\Delta(G)\). For connected inputs, Theorem A's strict threshold implies
\[
\delta(G)=n-1-r\ge rk+k+1>k,
\]
and its nontrivial boundary case \(r\ge1\) has \(\delta(G)=k(r+1)>k\); Theorem B explicitly assumes \(\delta(G)>k\). Thus A/B are explicit complement-degree and \(C_4\)-free specializations of the already-characterized connected high-degree regime, not a solution to Open Problem 2. Agent 5 states and proves A/B for all finite simple graphs, including disconnected graphs outside Radić's stated domain; this is a genuine scope extension, but exact external priority for the disconnected extension is not established. The June 2026 k-limited-domination paper [arXiv:2606.22422v1](https://arxiv.org/abs/2606.22422) supplies broader background, but the exact complement-degree threshold and \(C_4\)-free reduction were not located in the scoped search. This is a cautious priority classification, not an exhaustive novelty proof.

Theorems A/B are accepted as stated. Theorem C's subcubic-complement block criterion remains a separate review task.
