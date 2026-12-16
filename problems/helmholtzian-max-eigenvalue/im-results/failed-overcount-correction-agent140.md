# Exact failure of a natural overcount correction

Date: 2026-12-14. This is a disproof of an auxiliary inequality proposed during the investigation of Helmholtzian Problem 5.5, not a disproof of Problem 5.5.

## Candidate inequality

Let (G) be an (n)-vertex graph, (X(G)) its clique complex, and (Z_1=kerpartial_1) the cycle space of the complete graph edge space. For each triple (S), let (v_S=partial_2 S), and let (mu(S)) count its missing edges in (G). Define
[
T=sum_{S:,mu(S)ge2}(mu(S)-1)v_Sv_S^{mathsf T},
qquad
P_{ar E}=operatorname{diag}(1_{ein E(ar G)}).
]
The proposed estimate was
[
T|_{Z_1}preceq a(ar G)I+nP_{ar E}|_{Z_1}.
	ag{F}
]
Its motivation was the exact identity (Q=ar L+T), where (Q) is the missing-edge-weighted triangle operator in Suil O's proof, together with the established lower bound (Q|_{Z_1}succeq2a(ar G)I+nP_{ar E}|_{Z_1}). If (F) held, subtraction would yield (ar L|_{Z_1}succeq a(ar G)I), solving Problem 5.5.

## Exact counterexample

Take (n=4) and (G) with the sole edge (12). Order the six edges as (12,13,14,23,24,34). The oriented incidence matrix is
[
B=egin{pmatrix}
-1&-1&-1&0&0&0\
1&0&0&-1&-1&0\
0&1&0&1&0&-1\
0&0&1&0&1&1
end{pmatrix}.
]
A basis matrix for its cycle space is
[
Z=egin{pmatrix}
1&1&0\
-1&0&1\
0&-1&-1\
1&0&0\
0&1&0\
0&0&1
end{pmatrix},
qquad BZ=0.
]
The complement is (K_4) minus one edge, with Laplacian eigenvalues (0,2,4,4), so (a(ar G)=2). Also (P_{ar E}=operatorname{diag}(0,1,1,1,1,1)).

There are four triples: (123,124,134) each have (mu=2), while (234) has (mu=3). Summing their signed boundary outer products with weights (mu-1) gives the exact compressed matrices
[
Z^{mathsf T}(T-4P_{ar E})Z=
egin{pmatrix}6&2&-2\2&6&2\-2&2&10end{pmatrix},
quad
Z^{mathsf T}Z=
egin{pmatrix}3&1&-1\1&3&1\-1&1&3end{pmatrix}.
]
The generalized characteristic polynomial is
[
det!left(Z^{mathsf T}(T-4P_{ar E})Z-tZ^{mathsf T}Zight)
=-16(t-4)(t-2)^2.
]
Thus the largest generalized eigenvalue of (T-4P_{ar E}) on (Z_1) is (4), strictly larger than (a(ar G)=2). Inequality (F) fails.

This is not a counterexample to the original graph conjecture: (G) has no triangles, so its up Laplacian vanishes and (lambda_1(G)=mu_1(G)=2).

## Research consequence

The proposed correction cannot be controlled only by (a(ar G)) and the mass of a cycle flow on complement edges. A successful dense-complement decomposition must retain additional correlations among missing-edge patterns. Do not retry (F) in an equivalent notation.
