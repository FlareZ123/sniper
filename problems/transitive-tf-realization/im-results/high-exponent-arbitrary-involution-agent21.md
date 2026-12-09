# Explicit high-exponent corollary for arbitrary pure-2 rotations

Agent 21, 2026-11-30. This is a quantitative, finite-range corollary of the arbitrary cyclic-kernel theorem. It removes the requirement that the large cyclic kernel be a direct factor or be selected in advance. It does not resolve the bounded-order residual set in the eventual all-pure-2 theorem.

## Statement

Let (B) be a noncyclic finite abelian 2-group, (n=|B|), and (exp(B)=2^k). Let (H=B\cup Bb) where b conjugates B by inversion and b^2=c in B[2] (with c=0 in the dihedral case), and let (sigma) be any involutory automorphism. Choose a sigma-invariant rotation subgroup (B) as in the existing reduction, write (eta=sigma|_B), (sigma(b)=vb), and set
[
K=\ker(\beta+1),\qquad D=\operatorname{im}(\beta-1),\qquad L=D+\langle v\rangle.
]
Put
[
E=2^{k-1},\qquad H_0=2n/2^k.
]
Assume the explicit inequalities
[
E/8>560^3,qquad E>(16H_0+48)^3. 	ag{1}
]
Then ((H,\sigma)) has a connected reduced graph with full transitive two-fold group if and only if both universal obstructions are absent:
[
\beta=1\text{ and }v\ne c;\qquad K=L\text{ and }[B:K]\le2.
]
Every positive case has a connected regular realization. The affine obstruction (A) from the eventual pure-2 theorem cannot occur under (1).

## Proof

Choose (x\in B) of order (2^k), and put
[
y=x+\beta(x),\qquad z=x-\beta(x).
]
Since (eta^2=1), we have (eta(y)=y) and (eta(z)=-z). Also (y+z=2x), whose order is (2^{k-1}). If both (y) and (z) had order less than (2^{k-1}), both would lie in (B[2^{k-2}]), as would their sum, a contradiction. Thus one of (y,z) has order (m\ge E). The cyclic subgroup (N) it generates is beta-invariant and beta acts on it as (+1) or (-1), respectively. In the inverted case, (z=x-\beta(x)=-(\beta(x)-x)\in D), so (N\le D).

Write (h=[B:N]). Since (m\ge E), (h\le n/E=H_0). If beta fixes (N), condition (1) gives
[
m\ge E>(16H_0+48)^3\ge(16h+48)^3,
]
which is precisely the size condition (m>(8(2h+6))^3) in the fixed cyclic-kernel theorem. That theorem applies with no lower bound on (h).

If beta inverts (N) and (h\ge8), the same inequality applies directly to the inverted cyclic-kernel theorem, whose additional hypothesis is (N\le D). If instead (h<8), replace (N) by its unique subgroup (N'\) of index eight. Since (m\ge E) and (1) implies (m/8>560^3), this subgroup has order (m'=m/8>560^3); it is still beta-inverted and contained in (D). Its index is (h'=8h\in\{16,32\}), so
[
(16h'+48)^3\le(16\cdot32+48)^3=560^3<m'.
]
Thus the inverted cyclic-kernel theorem applies to (N'\).

In the fixed case, K intersect N=N[2], so [B:K]>=[N:N[2]]=m/2>2 and (P2) is automatically absent. In either case, the cited cyclic-kernel theorem gives sufficiency outside the two displayed period obstructions. Its hypotheses also rule out the separate affine obstruction (A): in the fixed case, (|2B|=2) would force every cyclic subgroup to have order at most four, contrary to (m\ge E); in the inverted case, (N\le D\le K), whereas (A) requires (K=B[2]), impossible for a non-elementary cyclic (N). The two period obstructions are universal necessities by the existing proofs. This proves the equivalence.

## Scope and status

This is a new explicit sufficient regime for arbitrary involutions on arbitrary noncyclic abelian 2-groups whose exponent dominates the quotient size. Unlike the fixed-complement exponent-gap corollary, it requires no preserved direct cyclic factor: the invariant cyclic subgroup is constructed from (x\pm\beta(x)). It is subsumed asymptotically by the stronger eventual all-pure-2 theorem, but supplies a transparent numerical test and a short reduction that can be reused independently. It is a corollary, not a complete solution of Bychawski Question 10.15; no original-problem count change is claimed.

**Dependencies:** [arbitrary cyclic-kernel theorem](large-cyclic-kernel-agent21.md), [eventual all-pure-2 theorem](eventual-all-pure2-agent21.md), and the universal obstruction arguments cited there.
