# Prime-axis full block: wreath reduction and common-grid bottleneck

**Status:** conditional structural reduction and a concrete remaining proof obligation; not a solution of the axis-full-block case.

## Setup

Let (G=C_p\times C_q), with distinct odd primes, and retain the two-orbit Fourier blocks (H_\chi), eigenspaces (V_i), and filtration (F_i=V_0\oplus\cdots\oplus V_i).

Assume the squarefree primitive-block exclusion has been applied, and the support-cover full block in (F_2) lies on the (p)-axis. Assume there is no full (q)-axis block in (F_2), and that the (q)-axis (V_1)-line is nonvertical in layer coordinates. The support-cover slope lemma on this axis then gives a character-valued slope (b\mapsto\zeta_q^{bc}). Relabel the second layer by the corresponding translation in (C_q); after this normalization, every (q)-axis (V_1)-line has layer vector ((1,1)). The vertical-line case and the case where both prime axes are full in (F_2) are not covered by this reduction.

## Mixed-block factorization

For each nontrivial (a\in C_p), the (p)-axis block is full in (F_2). Choose independent layer vectors
[
e_a\in V_1\cap B_{(a,0)},\qquad f_a\in V_2\cap B_{(a,0)}.
]
For each nontrivial (b\in C_q), choose (g_b=(1,1)\in V_1\cap B_{(0,b)}).

The Q-polynomial product rule gives
[
e_a\circ g_b\in V_0\oplus V_1\oplus V_2,qquad
f_a\circ g_b\in V_1\oplus V_2\oplus V_3.
]
Both products have character ((a,b)). Primitive characters are absent from (V_1), and their blocks are not full in (F_2). Hence (e_a\circ g_b) spans the unique (V_2)-line in the mixed block. The vector (f_a\circ g_b) is independent of it, so it lies in (V_3). Since (g_b=(1,1)), the two mixed-block eigenlines have layer vectors (e_a,f_a), independent of (b). Their eigenvalues are the global eigenvalues \(\theta_2,\theta_3\), respectively. Therefore
[
H_{(a,b)}\quad\text{is independent of }b\ne0
\]
for each fixed (a\ne0).

The (q)-axis blocks are also independent of (b\ne0): their first eigenline is the fixed symmetric line ((1,1)), their other line is ((1,-1)), and their two eigenvalues are constant on the single nontrivial Galois orbit.

It follows that, for each fixed (a\in C_p), each of
[
\widehat R(a,b),\quad\widehat S(a,b),\quad\widehat T(a,b)
]
is constant over (b\ne0). Fourier inversion in the (q)-coordinate then shows that each connection function is constant on (y\ne0), for each fixed (x):
[
R(x,y)=R_0(x)\;\text{if }y=0,\qquad
R(x,y)=R_1(x)\;\text{if }y\ne0,
]
and similarly for (S,T).

Thus the graph has a (q)-wreath structure. Its adjacency matrix can be written
[
A=B_0\otimes I_q+B_1\otimes(J_q-I_q),
]
where (B_0,B_1) are (2p\times2p) matrices on the layer-times-(C_p) base.

## Common-grid lift criterion

The two natural base operators are
[
A_+=B_0+(q-1)B_1,\qquad A_-=B_0-B_1.
]
They act on the (q)-constant and (q)-sum-zero subspaces, respectively. Also
[
B_0=\frac{A_++(q-1)A_-}{q},\qquad
B_1=\frac{A_+-A_-}{q}.
]

If the same pair partition of the (2p)-vertex base is equitable for both (A_+) and (A_-), then its lift
[
\{\{(v,y),(w,y)\}:\{v,w\}\text{ is a base pair},\ y\in C_q\}
]
is equitable for the full graph. Together with the two-layer partition, it gives a grid. This follows by counting neighbors separately at equal and unequal (q)-coordinates.

The (p)-axis full-block condition places the (p)-axis blocks of (A_+) in (V_1,V_2); the mixed-block factorization shows that (A_-) shares their eigenvectors. The unresolved point is to prove that the prime-order two-orbit grid (or Schur-closure alternative) supplied by the prime-power/bicirculant theorem is common to (A_+) and (A_-). Simultaneous diagonalization alone is not sufficient to assert this; a common equitable partition must be proved.

## Next proof obligation

Establish that the prime-order equitable pair partition for (A_+) is also equitable for (A_-), using the shared Fourier eigenlines and the Galois action on the nontrivial (C_p)-orbit; alternatively derive the pair partition directly from the mixed-block factorization. Do not promote the wreath reduction to a grid theorem until this common-equitability step is closed.
