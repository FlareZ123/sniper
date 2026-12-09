# Connected edge-cover polynomial: prior resolution by matroid ultra-log-concavity

**Status:** resolved by a theorem predating the source conjecture; **no new-solution count**. The all-graphs unimodality conjecture is already implied by Mason's ultra-log-concavity theorem for matroid independent sets.

## Exact target

Abdian, Zare, and Alikhani, *On the Number of Connected Edge Cover Sets of Some Graph Families*, arXiv:2602.21660 (submitted 25 February 2026), study the connected edge-cover polynomial and propose unimodality of its coefficient sequence for every connected graph.

Let (G=(V,E)) be a finite connected graph with (n=|V|\ge 2) and (m=|E|). Write
[
C_G(x)=\sum_{k=n-1}^{m} c_k(G)x^k,
]
where (c_k(G)) is the number of edge sets (S\subseteq E) for which the spanning subgraph ((V,S)) is connected. For (n\ge2), connectedness already implies every vertex has positive degree, so these are exactly the connected edge covers in the paper's definition.

## Resolution

Let (M(G)) be the graphic matroid and (M^*(G)) its cographic dual. For (A\subseteq E),
[
A\text{ independent in }M^*(G)
\iff E\setminus A\text{ spans }M(G)
\iff (V,E\setminus A)\text{ is connected}.
]
Consequently, if (i_j(M^*(G))) denotes the number of independent (j)-subsets of the cographic matroid, then
[
c_k(G)=i_{m-k}(M^*(G)),\qquad
C_G(x)=x^m I_{M^*(G)}(x^{-1}).
]

Anari, Liu, Oveis Gharan, and Vinzant (2024) proved Mason's ultra-log-concavity conjecture: for every matroid on (m) elements, the sequence (i_j/\binom{m}{j}) is log-concave. Reversing indices and using \(\binom{m}{m-k}=\binom{m}{k}\) gives
[
\left(\frac{c_k(G)}{\binom{m}{k}}\right)^2
\ge
\frac{c_{k-1}(G)}{\binom{m}{k-1}}
\frac{c_{k+1}(G)}{\binom{m}{k+1}}.
]
Thus the connected edge-cover coefficients are ultra-log-concave, in particular log-concave and unimodal. This is stronger than the conjecture and has no graph-family or degree restrictions.

For disconnected (G), there is no connected spanning edge cover, so the polynomial is zero and unimodality is trivial. The one-vertex case is convention-dependent but likewise trivial.

## Classification and scope

This is a **prior-theorem resolution**, not a new independent theorem or a new solution of a genuinely open problem. Do not increment the repository's verified distinct-original-solution count. The proof is a direct cographic-matroid translation of an established result.

This target is distinct from the existing ordinary edge-cover polynomial root problems: those concern all edge covers without the connected-spanning condition.

## References

1. A. Z. Abdian, M. Zare, and S. Alikhani, *On the Number of Connected Edge Cover Sets of Some Graph Families*, arXiv:2602.21660 (2026), https://arxiv.org/abs/2602.21660.
2. N. Anari, K. Liu, S. Oveis Gharan, and C. Vinzant, *Log-concave polynomials III: Mason's ultra-log-concavity conjecture for independent sets of matroids*, Proc. Amer. Math. Soc. **152** (2024), 1969–1981, https://doi.org/10.1090/proc/16724.
3. P. Brändén and J. Huh, *Lorentzian polynomials*, Ann. of Math. **192** (2020), 821–891, https://doi.org/10.4007/annals.2020.192.3.4.

Accessed and checked 2026-12-05.
