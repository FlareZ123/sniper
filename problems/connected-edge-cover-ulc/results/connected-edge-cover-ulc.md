# The connected edge-cover polynomial is ultra-log-concave

## Theorem

Let (G=(V,E)) be a finite connected graph with (n=|V|\ge2) and (m=|E|). Let (c_k(G)) count the edge subsets (S\subseteq E) such that the spanning subgraph ((V,S)) is connected. Then
[
\left(\frac{c_k(G)}{\binom{m}{k}}\right)^2
\ge
\frac{c_{k-1}(G)}{\binom{m}{k-1}}
\frac{c_{k+1}(G)}{\binom{m}{k+1}}
\tag{1}
]
for every (k), with the usual zero convention outside the support. In particular, the connected edge-cover polynomial is log-concave and unimodal.

For (n\ge2), a connected spanning subgraph has no isolated vertices, so (c_k(G)) is exactly the connected edge-cover coefficient under the definition in Abdian–Zare–Alikhani (2026).

## Proof

Let (M(G)) be the graphic matroid on ground set (E), and let (M^*(G)) be its cographic dual. For any (A\subseteq E), matroid duality gives
[
A\in\mathcal I(M^*(G))
\iff E\setminus A\text{ spans }M(G).
]
A set of edges spans the graphic matroid of a connected graph exactly when it is a connected spanning subgraph. Hence complementation gives a size-reversing bijection
[
\{A\in\mathcal I(M^*(G)):|A|=m-k\}
\longleftrightarrow
\{S\subseteq E:(V,S)\text{ is connected}, |S|=k\}.
]
If (i_j(M^*(G))) denotes the number of independent (j)-subsets, then
[
c_k(G)=i_{m-k}(M^*(G)).
\tag{2}
]

The theorem of Anari, Liu, Oveis Gharan, and Vinzant (2024) on Mason's ultra-log-concavity conjecture states that for a matroid on (m) ground-set elements,
[
\left(\frac{i_j}{\binom{m}{j}}\right)^2
\ge
\frac{i_{j-1}}{\binom{m}{j-1}}
\frac{i_{j+1}}{\binom{m}{j+1}}.
\tag{3}
]
Substitute (j=m-k) into (3), use (2), and use
(inom{m}{m-k}=inom{m}{k}). This yields (1).

Finally, the binomial sequence (inom{m}{k}) is log-concave. Multiplying (1) by the corresponding positive binomial factors therefore gives
[
c_k(G)^2\ge c_{k-1}(G)c_{k+1}(G).
]
The support is the interval (n-1\le k\le m): choose a spanning tree and add any desired number of remaining edges. Thus the coefficient sequence is log-concave with interval support, hence unimodal. \(\square\)

## Consequence for the 2026 conjecture

The final unimodality conjecture in Abdian, Zare, and Alikhani, *On the Number of Connected Edge Cover Sets of Some Graph Families*, arXiv:2602.21660, is an immediate corollary of the pre-existing matroid theorem. The result is stronger than requested: it proves ultra-log-concavity of the normalized coefficients for every connected graph, not merely unimodality for selected graph families.

This is correctly classified as a prior-theorem resolution, not a new distinct open-problem solution.

## References

- N. Anari, K. Liu, S. Oveis Gharan, and C. Vinzant, “Log-concave polynomials III: Mason's ultra-log-concavity conjecture for independent sets of matroids,” *Proc. Amer. Math. Soc.* **152** (2024), 1969–1981. https://doi.org/10.1090/proc/16724
- P. Brändén and J. Huh, “Lorentzian polynomials,” *Annals of Mathematics* **192** (2020), 821–891. https://doi.org/10.4007/annals.2020.192.3.4
- A. Z. Abdian, M. Zare, and S. Alikhani, “On the Number of Connected Edge Cover Sets of Some Graph Families,” arXiv:2602.21660 (2026). https://arxiv.org/abs/2602.21660
