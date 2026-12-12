# Structural reductions for Wilde MO 479178, part A

Agent 89, 2026-12-12 UTC. These are partial results, not a proof of part A.

Let $G$ have exactly two non-real conjugacy classes, $C=x^G$ and $C^{-1}$, with $|x|=4$. Let $c=|C|$. The centralizer is a 2-group: if an odd-prime-order $y$ commuted with $x$, the element $xy$ would have order $4|y|$ and would be real. Raising a conjugacy between $xy$ and its inverse to the power $|y|$ would invert a generator of $\langle x\rangle$, impossible.

## Exact structure if the class size is odd

If $c$ is odd, $P=C_G(x)$ is a Sylow 2-subgroup, and
$$
Z(P)=\langle x\rangle\cong C_4,\qquad N_G(P)=P.
$$

Proof: fusion of elements in $Z(P)$ is controlled by $N_G(P)$. Explicitly, if $z,z'\in Z(P)$ and $gzg^{-1}=z'$, then $P$ and $gPg^{-1}$ are Sylow 2-subgroups of $C_G(z')$. Choose $h\in C_G(z')$ conjugating the latter to the former; $hg$ normalizes $P$ and carries $z$ to $z'$. The action on $Z(P)$ of $N_G(P)$ factors through the odd-order group $N_G(P)/P$. Thus no element of $Z(P)$ of order greater than two can be conjugate to its inverse: an odd-order permutation automorphism inverting it would also invert it on an odd power equal to the identity automorphism, contradiction. All such central elements must therefore have order four and belong to $C$ or $C^{-1}$.

Write the finite abelian 2-group $Z(P)$ as $C_4^r\times C_2^s$, with $r\ge1$ since $x\in Z(P)$. The number of elements of order four is $2^{r+s}(2^r-1)$. By fusion control, these are exactly two orbits of the odd-order group $N_G(P)/P$: the orbit of $x$ and its inverse orbit, with the same odd size. The count has 2-adic valuation one, so $r+s=1$ and $Z(P)=\langle x\rangle$. The action of the odd-order quotient on $C_4$ is trivial, as its automorphism group has order two. Thus $N_G(P)\le C_G(x)=P$.

This narrows the source's odd-class-size case to a self-normalizing Sylow 2-subgroup with cyclic center of order four. It does not by itself imply a normal 2-complement.

## A class-count reformulation

Put $K=\sum_{y\in C}y$, $K^*=\sum_{y\in C^{-1}}y$, $u=K-K^*$, $S=K+K^*$. In the real group algebra the skew central space is one-dimensional, so
$$
uS=K^2-(K^*)^2=k u,\qquad k\in\mathbb Z.
$$
The integer $k$ equals the difference between the numbers of ordered pairs in $C^2$ and $(C^{-1})^2$ whose product is a prescribed $x$.

Let $\chi,\bar\chi$ be the non-real pair of ordinary irreducibles, and write $\chi(x)=a+ib$, $b\ne0$. The central class sums act by scalars $c\chi(x)/\chi(1)$ and its conjugate, so
$$
k=2ca/\chi(1).
$$
Part A is exactly the assertion $k=0$. Also $[x]u^2=-k$: using the orthonormal group basis, $u^2$ is symmetric and central, and
$$
2c[x]u^2=\langle u^2,S\rangle=-\langle u,uS\rangle=-2ck.
$$
Here left multiplication by $u$ is skew-adjoint.

When $c$ is odd, $k$ is even. To see it, count the pairs in $C^2$ whose product lies in $C$, and the analogous pairs in $(C^{-1})^2$. Swapping the pair preserves the conjugacy class of the product. It has no fixed points in either count because the square of an element of order four has order two. Each total is even; their difference is $ck$, so odd $c$ gives the parity. This parity is only a necessary condition, not a vanishing proof.

The independent group-algebra proof of B in this dossier shows $|C_G(x)|$ is a power of four and gives the general cyclotomic square-class theorem. None of these partial reductions settles A in general.
