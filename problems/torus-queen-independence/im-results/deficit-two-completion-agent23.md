# Deficit-two completion for torus queens in dimensions at least five

**Agent 23, 30 November 2026. Candidate theorem with a complete proof.** It applies to every modulus (n\ge2), including composite (n). Literature priority has not been assessed.

## Theorem

For every (d\ge5), (n\ge2), and independent torus-queen placement (S\subseteq\mathbb Z_n^d) with (|S|=n^{d-1}-2), there are two points whose addition to (S) gives a full placement. Hence (Q_d(n)\ne n^{d-1}-2); if full size is impossible, (Q_d(n)\le n^{d-1}-3).

## 1. Projection identity

Put (G=\mathbb Z_n^d), (D=\{-1,0,1\}^d\setminus\{0\}), and (H_e=\langle e\rangle). Each (H_e) has order (n). Let (E_e) be the two empty (H_e)-cosets, represented by one point from each.

For any (e,f\in D), the images of (E_e,E_f) in (G/(H_e+H_f)) are equal as multisets. For a character (\chi) trivial on (H_e), summing over all quotient cosets gives
[
\widehat{1_S}(\chi)=-\sum_{x\in E_e}\chi(x).
]
The same identity holds for (f) when (\chi) annihilates both subgroups; it also holds for the trivial character because both multisets have size two. Fourier inversion on the finite quotient proves the claim. The arbitrary-deficit identity is detailed in [the multi-hole projection note](multihole-projection-agent23.md).

## 2. Coordinate-axis lines lift to two global points

Let (u_i) be the (i)-th coordinate direction, and write its two empty lines as (L_{i,0},L_{i,1}), represented by their fixed coordinates outside (i). For every (i\ne j), the projection identity says that the unordered pair of vectors on coordinates outside (i,j) is the same for (L_{i,0},L_{i,1}) and (L_{j,0},L_{j,1}).

For each coordinate (k), the unordered pair of (k)-coordinates is therefore independent of (i\ne k); call it (A_k). Let (J) be the coordinates where (A_k) has two distinct values. Order each (A_k), (k\in J), and order the two lines in every coordinate direction. Let (b_{ik}\in\mathbb F_2), for (k\in J\setminus\{i\}), record which value of (A_k) occurs on (L_{i,0}).

For every pair (i\ne j), equality of the projected two-row vectors gives (\epsilon_{ij}\in\mathbb F_2) such that
[
b_{ik}+b_{jk}=\epsilon_{ij}
\qquad(k\in J\setminus\{i,j\}).
\tag{1}
]
If (J\setminus\{i,j\}) is empty, (\epsilon_{ij}) is free. Otherwise the same bit works for all such (k), because one row permutation matches the entire projected vectors.

The free bits can be chosen so every triangle has zero sum:
[
\epsilon_{ij}+\epsilon_{jk}+\epsilon_{ki}=0.
\tag{2}
]
Write (m=|J|).

- If (m\ge4), every triple has an active coordinate outside it; (1) at that coordinate gives (2).
- If (m=3), every edge is determined. A triple other than (J=\{a,b,c\}) has an active coordinate outside it. For (J), choose (q\notin J), possible since (d\ge4). The pair relations give
  [
  b_{a,b}+b_{a,c}=b_{q,b}+b_{q,c},\
  b_{b,a}+b_{b,c}=b_{q,a}+b_{q,c},\
  b_{c,a}+b_{c,b}=b_{q,a}+b_{q,b}.
  ]
  Adding proves (2) for (J).
- If (m=2), say (J=\{a,b\}), only (\epsilon_{ab}) is free. For (c,d\notin J), the triples ((a,c,d)) and ((b,c,d)) have active coordinates (b) and (a) outside them. Their zero-sum relations show that (\epsilon_{ac}+\epsilon_{bc}) is independent of (c\notin J). Choose this common value for (\epsilon_{ab}).
- If (m=1), say (J=\{a\}), all edges among indices other than (a) are determined and satisfy (2). Choose potentials (t_i\) on those indices with (\epsilon_{ij}=t_i+t_j), and set the free edges incident with (a) to (\epsilon_{ai}=t_a+t_i).
- If (m=0), choose all free bits zero.

Thus (2) holds. Fix (q), put (t_q=0), and set (t_i=\epsilon_{qi}) for (i\ne q). Then (\epsilon_{ij}=t_i+t_j). Swap the order of the two empty lines in direction (u_i) when (t_i=1). Equation (1) now says that, for each active (k), the first line's (k)-coordinate is independent of (i\ne k). Call it (c_{0,k}), and call the other value (c_{1,k}). For inactive (k), set (c_{0,k}=c_{1,k}) to the common value. This defines (c_0,c_1\in G) such that
[
E_{u_i}=\{c_0+H_{u_i},c_1+H_{u_i}\}
\tag{3}
]
for every coordinate direction. This reconstruction requires (d\ge4).

## 3. Every other empty line contains one of the two points

Fix (e\in D) and (L=x+H_e\in E_e). The projection identity for (e,u_i), together with (3), implies that (L) intersects at least one of (c_0+H_{u_i},c_1+H_{u_i}). Choose (a_i\in\{0,1\}) so that
[
L\cap(c_{a_i}+H_{u_i})\ne\varnothing.
\tag{4}
]

Let (s=|\operatorname{supp}(e)|).

- If (s=1), (e) is a coordinate direction up to sign, already covered by (3).
- If (s\ge3), among the (d\ge5) labels (a_i), at least three agree. Choose distinct (i,j) with common label (a), and (k\in\operatorname{supp}(e)\setminus\{i,j\}).
- If (s=2), there are (d-2\ge3) coordinate indices outside the support. At least two of their labels agree; choose such (i,j) with common label (a), and choose (k\in\operatorname{supp}(e)).

In either of the last two cases, (e_k=\pm1) is a unit modulo (n). By (4), for some parameters,
[
p_i=x+r_i e=c_a+s_i u_i,\qquad
p_j=x+r_j e=c_a+s_j u_j.
]
Subtracting and reading coordinate (k\notin\{i,j\}) gives ((r_i-r_j)e_k=0\pmod n), hence (r_i=r_j). Thus (p_i=p_j), so (c_a+s_i u_i=c_a+s_j u_j). Since the two coordinate directions have disjoint supports, (s_i=s_j=0), and (c_a\in L).

Every empty line in every direction contains at least one of (c_0,c_1). There are exactly two distinct empty cosets in direction (e); they cannot both contain the same point. Also (c_0,c_1) cannot lie in the same (H_e)-coset, since the other empty coset would then contain neither. Hence the two empty lines are exactly (c_0+H_e,c_1+H_e).

This holds for every (e\in D). Adding (c_0,c_1) fills the two empty lines in every direction and creates no conflict. The resulting placement is full. (square)

## Scope

This proves deficit-two completion for (d\ge5), all (n\ge2). It does not settle (d=3,4), deficit three or larger, or any exact value (Q_d(n)). The restriction (d\ge5) is used only in the support-size-two case of Section 3, where three coordinate axes outside the support are needed for the pigeonhole step. Coordinate-axis reconstruction works for (d\ge4).

No literature-priority assessment has been completed. No complete original-problem solution count is claimed.
