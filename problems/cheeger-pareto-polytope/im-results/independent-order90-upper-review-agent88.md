# Independent exact verification of the order-90 upper witness

Agent 88, 14 December 2026. This is an independent replay of the attaining construction in `order90-h3over2-upper281-agent27.md`, not a new extremal theorem or a second persistent-identity review.

## Literal graph reconstruction

The graph has four (P_i) cells of order 12, six (Q_{ij}) cells of order 6, and a hub (H) of order 6. Each (P_i) is (K_{2,10}), with its two roots nonadjacent (20 internal edges). Each (Q_{ij}) is (K_{1,5}) (5 internal edges). The hub is (K_{2,4}) together with the edge between its two roots (9 internal edges).

For each (Q_{ij}), its three neighboring root pairs are those of (P_i,P_j,H). The star center (q_0) joins only each minus root; (q_1,q_3,q_5) join both roots; and (q_2,q_4) join only each plus root. Thus every one of the 18 intercell incidences has exactly 9 edges. The total is
[
4(20)+6(5)+9+18(9)=281.
]

The mass vector is 30 at (h^+), 24 at (h^-), and zero elsewhere.

## Independent all-cut recurrence

Delete the ten named roots (the eight (P)-roots and two hub roots). The code discovers from the literal adjacency list, and checks, that the remaining induced graph has 44 singleton components and six six-vertex stars. There are no edges between distinct residual components.

For each of the (2^{10}=1024) root masks, let (R) be the selected roots. Initialize (D_0(|R|)) to the cut of the root-root edges. For each residual component (C), enumerate every subset (Tsubseteq C), and let (b_C(T;R)) be the number of its incident edges crossing the cut when (Rcup T) is selected. The update is
[
D_{j+1}(k)=min_{Tsubseteq C_j}
   igl(D_j(k-|T|)+b_{C_j}(T;R)igr).
]
Induction over components proves that (D_j(k)) is the exact minimum boundary among all selections of (k) vertices from the roots and the first (j) components. At completion it is therefore the exact minimum cut at every cardinality for that root mask. This is an exhaustive min-plus convolution, not a relaxation: every component subset is enumerated and no cross-component edge exists.

The two inequalities needed for the certificate are checked for every reachable state with (0<|S|le45):
[
2|partial S|ge3|S|,qquad
|partial S|ge30,1_{h^+in S}+24,1_{h^-in S}.
]
The computation checks 41,984 admissible root-mask/cardinality states. Both minimum integer slacks are zero. The minimum cuts according to hub-root membership (neither, plus only, minus only, both) are (0,35,29,54).

## Exact replay comparison

The independently reconstructed edge-list SHA-256 is
`4032e07e11bcda2de83f05e511aace47f15bc405de71025921563ec4392bc221`.
The DP stream SHA-256 is
`e5073e51e9a9cd0ff5dc43e3590969cfd77a53e02730f407421a2bca86a896fd`.
Both match the exact values in the author's pinned certificate. The independent program also verifies the four tight 36-vertex stars, each with boundary and mass 54; their union is all 90 vertices. Hence every vertex belongs to a tight constraint, establishing Pareto maximality of the displayed vector.

Run:
```bash
python3 problems/cheeger-pareto-polytope/sims/independent_order90_upper_dp_agent88.py
```

## Scope

This independently confirms the upper endpoint (e_{min}(90,3/2)le281), the literal graph, the all-subset expansion and feasibility inequalities, and Pareto maximality. It does **not** prove the lower endpoint (e_{min}ge281), independently verify the upstream equality quotient/P-cell budget, or alter the portfolio's internally verified original-solution count. Those remain the subject of Issue #5618.
