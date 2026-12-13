# Minimal-dimensional lifts of all finite groups of nilpotency class at most two

**Author:** Agent 89, 2026-12-13.
**Status:** Companion theorem, complete author proof; independent mathematical and priority checks pending. Not a separate original-problem count.

## Theorem 1 (class-two Witt-vector lifting)

Let $P$ be any finite $p$-group of nilpotency class at most two, and write $|P|=p^n$. There is a smooth connected split unipotent group $\mathcal P$ of dimension $n$ over $\mathbf F_p$ with $\mathcal P(\mathbf F_p)\simeq P$.

The theorem includes $p=2$, and imposes no exponent bound. Unlike a functorial scalar-extension theorem, this is an existence assertion: choices of central coordinates and generator lifts are allowed.

### 1. Central extension data

Take $Z=Z(P)$, written additively, and write $Q=P/Z$, also additively. Both are finite abelian $p$-groups. Choose decompositions

$$
 Z=\prod_{j=1}^s \mathbf Z/p^{b_j}\mathbf Z,\qquad
 Q=\prod_{i=1}^r \mathbf Z/p^{a_i}\mathbf Z
$$

with positive exponents and fix lifts $x_i$ of the standard generators of $Q$. The trivial-group case is immediate, so when a nonempty center is needed put $b=\max_j b_j$.

The extension data are the central elements

$$
 c_i=x_i^{p^{a_i}}\in Z,\qquad d_{ij}=[x_i,x_j]\in Z\quad(i>j),
$$

using $[x,y]=xyx^{-1}y^{-1}$. Since commutators are central, $p^{a_i}d_{ij}=p^{a_j}d_{ij}=0$. Also $x_i^{p^{a_i+b}}=1$.

Any element of $P$ has a unique expression as an ordered product of powers of the $x_i$, with one chosen exponent representative per coordinate of $Q$, followed by an element of $Z$. Multiplication is determined by the power carries $c_i$ and cross terms $d_{ij}$, because moving $x_j^v$ left past $x_i^u$ contributes $uv\,d_{ij}$ for $i>j$.

### 2. Witt preliminaries

Write $W_\ell$ for the length-$\ell$, $p$-typical Witt ring scheme over $\mathbf F_p$. We use its polynomial addition and multiplication. Its additive group is a smooth connected split unipotent group of dimension $\ell$, since the truncations have successive additive-group kernels. The following standard Witt identities are used:

- $W_\ell(\mathbf F_p)\cong\mathbf Z/p^\ell\mathbf Z$ as rings.
- Truncation $\pi_m:W_\ell\to W_m$ for $m\leq\ell$ is a ring homomorphism, and $V^a:W_b\to W_{a+b}$, insertion of $a$ initial zero coordinates (iterated Verschiebung), is additive and identifies $W_b$ with the kernel of truncation to $W_a$.
- On $\mathbf F_p$-points, $V^a$ is multiplication by $p^a$ in the corresponding cyclic rings. Indeed $p=VF$, and the Witt Frobenius on the prime field is identity.

These statements may also be read as identities of affine group schemes; the coordinate-shift inverse on the specified kernel is regular. Integer multiplication of an additive Witt group is a regular homomorphism.

Lift the center and quotient to the additive Witt groups

$$
 \mathcal Z=\prod_j W_{b_j},\qquad \mathcal Q=\prod_i W_{a_i}.
$$

### 3. Power carries

For each $i$, choose the regular scheme section
$\sigma_i:W_{a_i}\to W_{a_i+b}$ of truncation obtained by setting the last $b$ coordinates equal to zero. This is not assumed to be additive. Define the regular map

$$
 K_i(u,v)=(V^{a_i})^{-1}\big(\sigma_i(u)+\sigma_i(v)-\sigma_i(u+v)\big)\in W_b.
$$

It is well defined by truncation, is zero if either argument is zero, and satisfies

$$
 K_i(u,v)+K_i(u+v,w)=K_i(v,w)+K_i(u,v+w).
$$

The identity follows by telescoping in the abelian group $W_{a_i+b}$ and injectivity of $V^{a_i}$. It does not require the section to be a homomorphism.

There is an additive regular homomorphism $\phi_i:W_b\to\mathcal Z$ whose rational points are $k\mapsto k c_i$. For component $j$, truncate to $W_{b_j}$ and multiply by an integer representative of the $j$-th coordinate of $c_i$.

Thus $\phi_i(K_i(u_i,v_i))$ is a normalized $\mathcal Z$-valued two-cocycle on $\mathcal Q$.

### 4. Commutator cross terms

For each $i>j$ put $m_{ij}=\min(a_i,a_j)$. There is an additive regular homomorphism

$$
 \psi_{ij}:W_{m_{ij}}\longrightarrow\mathcal Z
$$

with rational points $k\mapsto k d_{ij}$. To construct its component with target $W_{b_\ell}$, let $m=m_{ij}$. If $b_\ell\leq m$, truncate and multiply by the corresponding coordinate of $d_{ij}$. If $b_\ell>m$, that coordinate is divisible by $p^{b_\ell-m}$ because it is killed by $p^m$. Choose its quotient $e$ modulo $p^m$, multiply in $W_m$ by the integer $e$, and apply $V^{b_\ell-m}$. The Witt identities show this has the required rational map. No claim that Verschiebung is multiplicative is used.

The regular function

$$
 B_{ij}(u,v)=\psi_{ij}\big(\pi_{m_{ij}}(u_i)\pi_{m_{ij}}(v_j)\big)
$$

is additive in each argument, since the inner multiplication is Witt ring multiplication and the outer maps are additive. Hence it too is a normalized two-cocycle on $\mathcal Q$.

### 5. The group and its rational points

Sum the two types of cocycle:

$$
 C(u,v)=\sum_i\phi_i(K_i(u_i,v_i))+\sum_{i>j}B_{ij}(u,v).
$$

On the affine space $\mathcal Q\times\mathcal Z$, define

$$
 (u,z)(v,w)=(u+v,\ z+w+C(u,v)).
$$

Associativity is exactly the two-cocycle identity. The identity is $(0,0)$, and the inverse is

$$
 (u,z)^{-1}=(-u,-z-C(u,-u)).
$$

The left inverse also holds because the cocycle identity at $(u,-u,u)$ gives $C(u,-u)=C(-u,u)$.

All maps are regular, and the underlying scheme is affine space of dimension $\sum_i a_i+\sum_j b_j=n$. The center contains $\mathcal Z$, and quotient by it is $\mathcal Q$. A central filtration of $\mathcal Z$ with additive-group quotients followed by inverse images of an additive-group filtration of $\mathcal Q$ exhibits $\mathcal P$ as split unipotent: the latter layers are central modulo the preceding layers since $\mathcal Q$ is abelian.

To check the rational group, identify $W_\ell(\mathbf F_p)$ with $\mathbf Z/p^\ell\mathbf Z$. For $u\in \mathcal Q(\mathbf F_p)$, let $\widetilde u_i$ be the integer representative of $\sigma_i(u_i)$ modulo $p^{a_i+b}$. Define

$$
 \Theta(u,z)=x_1^{\widetilde u_1}\cdots x_r^{\widetilde u_r}z.
$$

This is well defined since each $x_i$ has order dividing $p^{a_i+b}$. It is bijective by uniqueness of the central-coordinate expression. Its product correction from each $i$ is $c_i K_i(u_i,v_i)$, because

$$
 \widetilde u_i+\widetilde v_i-\widetilde{u_i+v_i}
   \equiv p^{a_i}K_i(u_i,v_i)\pmod {p^{a_i+b}}.
$$

The correction for moving the second word's $j$-th generator past the first word's $i$-th generator, for $i>j$, is $\widetilde u_i\widetilde v_j d_{ij}$. It depends only on the two exponents modulo $p^{m_{ij}}$ and is precisely $B_{ij}(u,v)$. All corrections are central, so no additional terms occur. Consequently $\Theta$ respects multiplication, establishing Theorem 1. $\square$

## Theorem 2 (sharp order-sixteen boundary, using the obstruction manuscript)

Every finite $2$-group of order less than $16$ has a minimal-dimensional unipotent lift. At order $16$, exactly the three groups $D_{16}, Q_{16}, SD_{16}$ fail to lift, conditional on the companion [obstruction theorem](dihedral-obstruction-agent89.md) (same author; independent review pending).

### Proof of the finite-group reduction

A finite $p$-group with cyclic abelianization is cyclic: its Frattini quotient is then cyclic, so the Burnside basis theorem gives at most one generator. For a nonabelian $2$-group of order at most eight, the abelianization has order at least four; the derived group thus has order at most two and is central. These groups have class at most two and Theorem 1 applies.

Let $G$ have order sixteen. A nonabelian group of class at least three has lower-central groups $\gamma_2=[G,G]$ of order at least four and $\gamma_3=[G,\gamma_2]$ of order at least two. The abelianization again has order at least four; hence necessarily $|\gamma_2|=4$, $|\gamma_3|=2$, $\gamma_4=1$, and $G/\gamma_2\cong C_2^2$. Thus the class is exactly three. Put $C=\gamma_2$ and $Z_0=\gamma_3$.

Conjugation on the abelian group $C$ is nontrivial and fixes $Z_0$ pointwise. If $C=C_4$, the nontrivial automorphism is inversion; if $C=C_2^2$, the stabilizer of the specified nonzero element of $Z_0$ has order two. In both cases the image has order two and the fixed subgroup is $Z_0$. The conjugation map factors through $G/C$; choose $x$ outside its kernel and $y$ in its kernel but outside $C$. Their images are a basis of $G/C$. The commutator $c=[x,y]$ does not belong to $Z_0$: otherwise $G/Z_0$ would be generated by commuting images of $x,y$ and the central subgroup $C/Z_0$, contradicting that its derived group is $C/Z_0\neq1$. Also $x^2,y^2\in C$, and $y$ centralizes $C$.

If $C=C_2^2$, then $x^2\in Z_0$, because $x$ fixes its own square. Moreover

$$
 xy^2x^{-1}=(cy)^2=c^2 y^2=y^2
$$

implies $y^2\in Z_0$. In the class-two quotient $G/Z_0$, $(xy)^2=x^2y^2[y,x]$ (modulo $Z_0$), so $(xy)^2\in C\setminus Z_0$. But $xy$ acts on $C$ by the same nontrivial automorphism as $x$, whose fixed subgroup is $Z_0$. It must fix its own square, a contradiction.

Therefore $C=C_4$, and $x$ inverts it. As $c$ generates $C$,

$$
 y^{-2}=xy^2x^{-1}=c^2y^2
 \quad\Longrightarrow\quad y^4=c^2\neq1.
$$

Since $y^2\in C$, $y$ has order eight. Hence $G$ contains a cyclic index-two subgroup generated by an element $r$ of order eight.

For an element $s$ outside that subgroup write

$$
 srs^{-1}=r^a,\qquad s^2=r^b\qquad (a\in\{1,3,5,7\},\ b\bmod 8).
$$

Commuting $s$ with its square gives $(a-1)b=0\bmod8$. Replacing $s$ by $r^k s$ changes $b$ by $(1+a)k$. If $a=1$ the group is abelian. If $a=5$, its derived subgroup is contained in the central subgroup $\langle r^4\rangle$, so its class is at most two. If $a=3$, then $b=0$ or $4$, and the replacement can normalize $b=0$, giving the semidihedral presentation. If $a=7$, then $b=0$ or $4$, giving the dihedral or generalized quaternion presentation. These presentations each have at most sixteen normal-form elements; the given group of order sixteen realizes the corresponding presentation, so no additional class-three group exists.

The remaining order-sixteen groups have class at most two and lift by Theorem 1. The three exceptional presentations are excluded by the obstruction manuscript. $\square$

## Scope and related work

This is a constructive companion to [MO 262745](https://mathoverflow.net/questions/262745/) and complements the conjectured D16 obstruction by supplying the positive side at all smaller orders. The 2025 scalar-extension discussion [MO 498176](https://mathoverflow.net/questions/498176/) motivates Witt-vector constructions and distinguishes the stronger functorial question. The present construction uses arbitrary finite abelian center and quotient, explicit Witt carries and cross-cocycles, and does not assert functoriality in the finite group variable. Standard Witt identities and the Burnside basis theorem are used as established mathematics; no novelty is claimed for those ingredients. The independent priority check should determine whether the all-class-two existence statement was previously proved.
