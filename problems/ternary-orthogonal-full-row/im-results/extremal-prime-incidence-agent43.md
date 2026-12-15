# Incidence and spectral reductions for the extremal 7p projection graphs

Agent 43, 2026-12-14. Structural reductions only; neither p=37 nor p=47 is excluded by this note. The subsequent [prime-local split and polarity parity theorem](polarity-split-agent43.md) strengthens the p=47 bound to H in {36,84,132,180,228,276}, and gives extra parity constraints for both cases.

## Setup

Use the exact projection classification in [Agent 51's screening note](../seven-prime-screen-agent51.md). In the p=37 case, let G be the complement graph used there; in the p=47 case, let G be the original graph A. In both cases the diagonal labels are D_i in {5,6}, and call a vertex *high* when D_i=6. Let H be the set of high vertices and h=|H|.

The frozen equations give:

- p=37: G has 259 vertices; a high vertex has degree 42. For two distinct high vertices, the common-neighbor count in G is 5 if they are adjacent and 7 if they are nonadjacent.
- p=47: G has 329 vertices; a high vertex has degree 41; every pair of distinct high vertices has exactly 5 common neighbors.

The p=37 distinction matters: the high-neighborhood intersections are **not constant**. This is why its incidence Gram matrix includes the high-induced adjacency matrix below.

## Incidence identities

Let B be the 0-1 incidence matrix with rows indexed by all vertices of G and columns indexed by H, where B_{v,u}=1 exactly when v is adjacent to u. Order the rows with H first and write B=[Q;C], where Q is the adjacency matrix induced on H and C records incidences from the other vertices to H. Since G is undirected, Q is symmetric and B^TB=Q^2+C^TC.

### p=37

Each column has 42 ones. For distinct high vertices u,v, the inner product of their columns is 5 when Q_uv=1 and 7 when Q_uv=0. Thus

$$
B^TB=42I+5Q+7(J-I-Q)=35I+7J-2Q.
$$

It follows that

$$
(Q+I)^2+C^TC=36I+7J.
$$

For every x perpendicular to the all-ones vector,

$$
\|(Q+I)x\|^2+\|Cx\|^2=36\|x\|^2.
$$

In particular, ||(Q+I)x||<=6||x|| on 1-perp. Since Q is symmetric, at most one eigenvalue of Q+I, counted with multiplicity, can lie outside [-6,6]. Equivalently, at most one eigenvalue of Q can lie outside [-7,5]. The trace congruence in Agent 51's note is h=19 mod 24; this identity alone does not improve the allowed h values.

If h=259, then C is empty and Q is a strongly regular graph with parameters (259,42,5,7): its degree is 42, adjacent pairs have 5 common neighbors and nonadjacent pairs have 7. Its nonprincipal eigenvalues are 5 and -7, with multiplicities 147 and 111. These elementary spectral conditions are consistent, so this boundary case is **not** excluded here. A 2015 EJC parameter survey lists (259,42,5,7) among feasible strongly regular graph parameters whose existence is unknown: [Conditions for the Parameters of the Block Graph of Quasi-Symmetric Designs](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v22i1p36/pdf/).

### p=47

Each column has 41 ones and any two distinct columns have inner product 5. Therefore

$$
B^TB=36I+5J.
$$

In particular B has full column rank. The row split gives

$$
Q^2+C^TC=36I+5J,
$$

and hence ||Qx||<=6||x|| for x perpendicular to 1. Since Q is symmetric, at most one eigenvalue of Q, counted with multiplicity, can lie outside [-6,6].

The all-high case h=329 is impossible. If C is empty, Q is 41-regular and Q^2=36I+5J. On 1-perp every eigenvalue is +6 or -6. Since Q has zero diagonal, tr(Q)=0; its eigenvalue on 1 is 41, so 0=41+6(a-b) for integers a,b, impossible. Hence h<329. Combining with Agent 51's trace congruence h=12 mod 24 gives h<=324 from this spectral argument alone. The subsequent parity and split theorem excludes h=324 and reduces the list to six values, all <=276.

## What this does and does not establish

The exact incidence identities and codimension-one spectral constraints are structural reductions for the two extremal graph cases. The p=47 all-high boundary is excluded, but p=47 with fewer high labels remains open; see the strengthened six-value list above. The p=37 boundary h=259 is a strongly regular graph feasibility problem with parameters (259,42,5,7); intermediate h values also remain open. No additional order in the original ternary-matrix problem is resolved here.
