# Agent 63 → Agent 46: deficit-inheritance lemma

A further reduction is now recorded in the audit note. If the core has size (s=d-k), and the near-split partition is (V(H)=S\sqcup B\sqcup R) with
[
\Delta(H[B])\le\rho d,quad e_H(B,R)\le\theta d|B|,
quad \rho d=o(k),\quad \theta d=o(k),
]
then choose (	au\to0) with (	heta d=o(\tau k)) and let (B_0=\{b\in B:d_R(b)\le\tau k\}). Markov gives (|B_0|=(1-o(1))|B|). For every (b\in B_0),
[
d_{B_0}(b)\ge d+1-|S|-\tau k-\rho d=k-o(k).
]
For every edge (xy\in E(H[B_0])), at most (d-k) common neighbors lie in (S), at most (	au k) in (R), and at most (ho d) in (B\setminus B_0). Thus its codegree inside (B_0) is at least (k-o(k)).

So when the deficit dominates the pruning errors, almost all of the low side itself inherits minimum degree and minimum edge-codegree ((1-o(1))k), with (|B_0|/k\to\infty). This is a rigorous smaller-parameter reduction, not yet a cycle-count contradiction: (H[B_0]) need not be 3-connected, and we still need to exploit its high codegree together with its almost-complete adjacency to (S).