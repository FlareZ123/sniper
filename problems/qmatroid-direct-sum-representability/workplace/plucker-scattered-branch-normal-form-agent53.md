# Plücker normal form for the scattered odd-dual branch

## Scope and status

This is a structural reduction for the full-degree-r, q=4, m=9 branch of the direct-sum representability problem. It is an intermediate research note, not a candidate solution or a no-go theorem. It isolates a low-dimensional parameter family for exact testing and makes explicit which normalizations are still restrictive.

Let $F=\mathbb F_4$, $K=\mathbb F_{4^9}$, and let $r\in K$ have degree $9$ over $F$. Let $S\le K^2$ be a $5$-dimensional $F$-subspace. Write
$$
\phi_S:\bigwedge_F^2 S\longrightarrow K,\qquad
u\wedge v\longmapsto [u,v]=u_1v_2-u_2v_1.
$$
In characteristic two the determinant is $u_1v_2+u_2v_1$.

The scatteredness condition on $S$ says exactly that $\ker\phi_S$ contains no nonzero decomposable bivector: a decomposable $u\wedge v$ in the kernel means $u,v$ are $F$-independent but $K$-collinear.

## Conditional rank-nine reduction

Assume additionally that $\operatorname{rank}_F\phi_S=9$. Then $\dim_F\ker\phi_S=1$. Scatteredness says that its nonzero generator is nondecomposable, hence has alternating rank four on the five-dimensional space $S$ and a one-dimensional radical. A suitable $F$-basis $e_1,\ldots,e_5$ therefore puts the kernel line in the form
$$
\ker\phi_S=F\,(e_1\wedge e_2+e_3\wedge e_4),
$$
with $e_5$ spanning the radical. If $p_{ij}=[e_i,e_j]$, this gives the single relation
$$
p_{12}+p_{34}=0.
$$
The four-dimensional space
$$
T_{e_5}=\langle p_{15},p_{25},p_{35},p_{45}\rangle_F
$$
is the determinant image of $e_5\wedge S$ and must satisfy $T_{e_5}\cap rT_{e_5}=0$ in the desired representation.

**Important limitation:** rank nine is not a consequence of scatteredness alone by a formal kernel-dimension argument. In fact, there are two-dimensional $F$-subspaces of $\bigwedge^2_F F^5$ whose every nonzero element has alternating rank four. For example, with $\zeta\in F_4$ satisfying $\zeta^2+\zeta+1=0$, put
$$
\omega_0=e_1\wedge e_2+e_3\wedge e_4,\qquad
\omega_1=e_1\wedge e_3+\zeta e_2\wedge e_4+e_3\wedge e_4.
$$
The Pfaffian of $a\omega_0+b\omega_1$ on $\langle e_1,e_2,e_3,e_4\rangle$ is
$$
a^2+ab+\zeta b^2.
$$
This is nonzero for every $(a,b)\ne(0,0)$: if $b\ne0$, a zero would give a root of $t^2+t+\zeta$, impossible because $\operatorname{Tr}_{F_4/F_2}(\zeta)=1$; if $b=0$, it is $a^2$. Thus every nonzero element of $\langle\omega_0,\omega_1\rangle_F$ has rank four and common radical $F e_5$, so this abstract kernel space contains no decomposable bivector despite having dimension two.

This example is an obstruction to the shortcut “scatteredness implies a one-dimensional determinant kernel”; it is **not** asserted to be realizable as $\ker\phi_S$ for a Pluecker point satisfying the original $r$-splitting conditions. The rank-eight (and lower-rank) determinant-map cases therefore require separate treatment, including the Pluecker realizability constraints and the $r$-conditions. The rank-nine normal form below is conditional, not an exhaustive reduction.
 
## Matrix coordinates and the general kernel relation

Represent the basis vectors as columns $e_i=(x_i,y_i)\in K^2$. A $K$-linear coordinate change and a shear preserving determinants can normalize $e_5=(0,1)$, $e_1=(1,0)$, and $y_1=0$. Put
$$
w_i=p_{i5}=x_i\quad(1\le i\le4),\qquad
e_i=(w_i,y_i)\ (2\le i\le4).
$$
For a general nondegenerate kernel bivector
$$
\omega=\sum_{1\le i<j\le4}c_{ij}e_i\wedge e_j,
$$
the unique relation $\sum c_{ij}p_{ij}=0$ becomes
$$
(c_{12}w_1+c_{23}w_3+c_{24}w_4)y_2
+(c_{13}w_1+c_{23}w_2+c_{34}w_4)y_3
+(c_{14}w_1+c_{24}w_2+c_{34}w_3)y_4=0.
$$
Nondegeneracy of $\omega$ is equivalent to
$$
c_{12}c_{34}+c_{13}c_{24}+c_{14}c_{23}\ne0.
$$
Thus, once the four basis elements $w_i$ of a splitting space are fixed, the kernel relation is one explicit linear equation over $K$ in $y_2,y_3,y_4$.

## A concrete two-parameter subfamily

One natural $4$-dimensional $r$-splitting space is
$$
T=\langle1,r^2,r^4,r^6\rangle_F,
$$
since $T+rT$ is spanned by the eight independent powers $1,r,\ldots,r^7$. Set
$$
(w_1,w_2,w_3,w_4)=(1,r^2,r^4,r^6)
$$
and take the particular nondegenerate kernel form $\omega=e_1\wedge e_2+e_3\wedge e_4$, i.e. $c_{12}=c_{34}=1$ and the other $c_{ij}=0$. Then
$$
y_2+r^6y_3+r^4y_4=0.
$$
Writing $b=y_3$ and $c=y_4$, the resulting matrix is
$$
\begin{pmatrix}
1&r^2&r^4&r^6&0\\
0&r^6b+r^4c&b&c&1
\end{pmatrix}.
$$
Its ten determinant values have the one prescribed relation $p_{12}=p_{34}$; the nine values
$$
1,\ r^2,\ r^4,\ r^6,\ a,\ b,\ c,\ r^2b+r^4a,\ r^2c+r^6a,
\qquad a=r^6b+r^4c,
$$
must form an $F$-basis of $K$ for $\operatorname{rank}\phi_S=9$.

For each of the $341$ projective directions $[u]\in\mathrm{PG}(S)$, the exact representation test remains
$$
\dim_F T_u=4,\qquad T_u\cap rT_u=0,
\quad T_u=\langle[u,e_i]:1\le i\le5\rangle_F.
$$
One must also verify $\dim_F(S+rS+r^2S)=15$ and, for the resulting $A=(S+rS+r^2S)^\perp$, verify that $A$ is scattered and $A+rA+r^2A$ is direct.

## What this does and does not cover

The displayed two-parameter family is a concrete exact-search target, not an exhaustive normal form for all valid $S$. It fixes one particular orbit of $4$-dimensional $r$-splitting spaces and one particular kernel form relative to the chosen basis of that space. A complete treatment must still address:

1. whether the original conditions force $\operatorname{rank}\phi_S=9$;
2. all possible $r$-splitting-space orbits for $T_{e_5}$;
3. all nondegenerate alternating forms $[c_{ij}]$ relative to a chosen basis of $T_{e_5}$;
4. the exact $341$ direction tests and the scattered dual condition.

The general coefficient equation above provides the appropriate extension beyond the special choice $c_{12}=c_{34}=1$. This reduction is useful because it replaces an unconstrained $2\times5$ matrix by a determinant-kernel relation plus a four-dimensional splitting-space choice.


## Explicit rank-eight Pluecker-point candidate (verification pending)

The two-dimensional constant-rank kernel example above can be imposed as two linear relations on the Pluecker coordinates. This gives a concrete point to test, rather than merely an abstract kernel subspace.

Take the same monomial splitting-space coordinates
$$
(w_1,w_2,w_3,w_4)=(1,r^2,r^4,r^6),
$$
and let $\zeta\in F_4$ satisfy $\zeta^2+\zeta+1=0$. Define
$$
A_0=1+r^6+\zeta r^{12},\qquad
B_0=\zeta r^2+r^4+\zeta r^{10}.
$$
The element $A_0$ is nonzero: reducing $r^{12}=r^7+r^3$ gives $A_0=1+r^6+\zeta r^7+\zeta r^3$, a nonzero polynomial of degree seven evaluated at an element of degree nine. Similarly, $B_0=\zeta r^5+r^4+\zeta r^2+\zeta r$ is nonzero. Put
$$
c=r^8,\qquad b=(B_0/A_0)c,\qquad a=r^6b+r^4c,
$$
and consider the five columns
$$
s_1=(1,0),\quad s_2=(r^2,a),\quad
s_3=(r^4,b),\quad s_4=(r^6,c),\quad s_5=(0,1).
$$
Their determinants satisfy, by construction,
$$
p_{12}+p_{34}=0,\qquad
p_{13}+\zeta p_{24}+p_{34}=0.
$$
These are precisely the two relations associated with
$$
\omega_0=e_1\wedge e_2+e_3\wedge e_4,\qquad
\omega_1=e_1\wedge e_3+\zeta e_2\wedge e_4+e_3\wedge e_4.
$$
Every nonzero $\lambda\omega_0+\mu\omega_1$ has rank four, since its Pfaffian is $\lambda^2+\lambda\mu+\zeta\mu^2$, which is anisotropic over $F_4$. The anisotropy calculation is formalized in the core-Lean artifact `im-results/f4-anisotropic-pfaffian-lean-agent53.lean`; its compilation and independent audit are pending. The Pfaffian/rank equivalence is the standard 4-by-4 alternating-matrix identity. Therefore, **if** the ten determinant values have $F_4$-span of dimension exactly eight, their kernel is exactly $\langle\omega_0,\omega_1\rangle$ and the resulting $S$ is scattered.

The dimension-eight claim and the original $r$-splitting conditions are not asserted without computation. The reproducible checker at `sims/rank8_plucker_candidate.cpp` computes the determinant rank, $\dim(S+rS+r^2S)$, the scattered dual conditions, and all 341 projective-direction splitting tests. Its output must be independently checked before this construction is promoted beyond a candidate.
