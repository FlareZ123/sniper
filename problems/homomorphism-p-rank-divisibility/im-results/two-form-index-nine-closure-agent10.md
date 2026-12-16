# Two-form normal closure of index nine: characteristic scalar-derived reduction

Agent 10, 2026-12-15, companion of issue #5632. Author-level analytic result; independent review and external priority remain open.

## Statement

Let $H$ be a finite 3-group, with normal exponent-three, class-at-most-two subgroup $A$ containing an extraspecial subgroup $P_s$ of exponent three and order $3^{2s+1}$, whose derived line $Z$ is central in $H$. Suppose
$$[A:P_s]=9,\qquad [H:A]\le9,\qquad s\ge6.$$
Then either $3^{s^2}\mid a(H)$ or $v_3(a(H))<(s-1)^2+9$, where $a$ is the elementary-source Hom-polynomial constant.

The scalar-derived case $A'=Z$ was proved more strongly in the preceding [larger elementary-centre closure manuscript](https://github.com/FlareZ123/sniper/blob/b1540f7e83ec85dfcb13347ba5fdc70bba3bae37/problems/homomorphism-p-rank-divisibility/im-results/larger-elementary-closure-agent10.md). This manuscript treats $A'\ne Z$, i.e. the two independent alternating forms. In particular every class-two normal closure of a nonnormal $P_{k+1}$ of index 81 enlarged by index nine is now excluded in the strict +9/+10 band.

Inputs: A5 [projection and stabilization](extraspecial-index-p-agent5.md), A108 [rank-two elementary-centre module bound](index-nine-closure-elementary-center-agent108.md), Section 2; A10 [primitive coefficient identity](https://github.com/FlareZ123/sniper/blob/05337aea1951dc78ad834098d3f7e177a85226e9/problems/homomorphism-p-rank-divisibility/im-results/cyclotomic-closure-index81-agent10.md), Section 1; and the cyclic-dual dimension lemma just cited. No large-kernel structural transfer is needed.

## 1. Canonical two-form reduction

Write $C=Z(A)$ and $V=A/C$, using canonical vector coordinates for the exponent-three class-two group. Since $C\cap P_s=Z$, its dimension is at most three. If $\dim C=1$, the derived group is $Z$; if $\dim C=3$, then $A=P_sC$, again with derived group $Z$. Thus in the new case $\dim C=2$ and $\dim V=2s+1$.

The image $W=P_s/Z$ is a hyperplane of $V$ and the scalar alternating form on $W$ with values in $Z$ is nondegenerate. Modulo $Z$, the alternating bracket $B:V\times V\to C/Z$ vanishes on $W\times W$ and is nonzero. Its rank is exactly two: a hyperplane isotropic for a nonzero alternating form implies rank two. Its radical $R$ has dimension $2s-1$ and is contained in $W$. Every bracket involving a vector in $R$ lies in $Z$. The scalar form on $R$ has a one-dimensional radical $D$, since $R$ is a hyperplane in the symplectic space $W$.

The subspace $R$ and the line $D$ are invariant under conjugation by $H$. Define $T$ to be the inverse image in $A$ of the kernel of the bracket with $D$. This kernel is a hyperplane of $V$: the functional is nonzero on $W$ by nondegeneracy. It contains $R$, and hence is isotropic for $B$. Therefore $T$ is normal in $H$ and $T'=Z$.

More explicitly, split a nondegenerate $(2s-2)$-dimensional scalar subspace of $R$, choose a vector $a$ spanning $D$, a vector $b$ with $[a,b]=z$, and a vector $c$ spanning the complementary direction in the kernel of $[a,-]$, modulo $R$. These last three vectors can be taken orthogonal to the split symplectic subspace, since that subspace pairs with all of $V$ only into $Z$. The bracket $[b,c]$ is nonzero modulo $Z$, and $[a,c]=1$. Thus
$$T=P_{s-1}\times C_3^3,$$
with centre of dimension four, represented by $a,c$ and the two central directions of $A$.

For any $b_0\in A\setminus T$, the bracket map $[b_0,-]$ on the centre of $T$ has image exactly $C$, since the brackets with $a,c$ span $C$; its kernel on that centre is $C$. Its full kernel in $T$ is a graph over the symplectic subspace plus $C$ (the bracket with any symplectic vector can be cancelled by adding a vector in the centre of $T$). Therefore
$$C_T(b_0)\cong P_{s-1}\times C_3.$$
All these statements are independent of the choice of lift of $b_0$.

## 2. Rank-two terms and the nearly regular module

Project using $T$, not $A$. Put $t=s-1$. The quotient $H/T$ has order at most 27, and its subgroup $A/T$ is a line (in fact central). All rank-zero and rank-one terms vanish: $T$ has centre dimension four, and the cyclic-dual bound for a surviving rank-one tuple would require $2(t-l)+4\le3$.

Let $U\le H/T$ be an elementary subgroup of rank two and $H_U$ its inverse image. If no commuting root tuple over $U$ survives, its projection term is zero. Otherwise the cyclic-dual bound gives
$$2(t-l)+4\le9,\qquad u=t-l\le2,$$
where the common centralizer in $T$ is $L=P_l$. Since $T'=Z$, conjugation by $T$ on $L$ is by inner scalar characters, and the chosen actors centralize $L$. Consequently
$$H_U=L*G_0,\qquad T=L*B,\qquad B=P_u\times C_3^3,\qquad G_0=B\rtimes C_3^2.$$
In particular $|G_0|=3^{2u+6}$ and $F_0(G_0)=0$ because the core is noncyclic.

By the primitive coefficient identity, degree $j$ in stabilization is divisible by $3^{(l+j)^2}$. Reduce $a(H_U)$ modulo $3^{(t+1)^2}=3^{s^2}$; only degrees $j\le u$ can survive. For $u=0$ the residue is zero. For $u=1$, $F_1(G_0)\le3^6$, so the signed linear remainder has magnitude at most $3^{l^2+2l+6}<3^{t^2+6}$.

For $u=2$ the residual module for the chosen elementary complement has dimension eight. Its dual is cyclic by the cyclic-dual lemma, and is a quotient of the nine-dimensional regular module with one-dimensional kernel. The regular module of $\mathbb F_3[C_3^2]$ has unique one-dimensional submodule, its socle spanned by the sum of all group basis vectors. Indeed any one-dimensional module is trivial, and the fixed space of the regular module is one-dimensional. Dualizing, the primal residual module is the augmentation ideal inside the regular module (using the self-duality of the regular permutation basis). For every nonidentity $q$ of the complement, the fixed vectors of the regular module are exactly the three independent orbit indicators of its three orbits of size three. Each indicator has augmentation zero in characteristic three. Hence the fixed space of $q$ on the augmentation ideal is also three-dimensional.

As in the larger elementary-centre proof, choose an invariant elementary plane $E\le Z(B)$ containing $Z$. The common fixed space is $Z$, so the action on $E$ has a nonzero character $\chi$. Every normalized root $gZ$ with $\chi(g)=1$ has nonidentity image $q$ in the complement. The images of $T_g-I$ and $T_q-I$ agree modulo $Z$ and both contain $Z$ (the actions differ by an inner scalar character of $B$ and detect $E$). Their ranks agree; thus $|C_B(g)|=3^3$. For $L_g=C_{C_{G_0}(E)}(g)$ its quotient image lies in $\ker\chi$ of dimension one, giving $|L_g|\le3^4$ and $F_1(L_g)\le9$. The marked-plane recurrence gives
$$F_2(G_0)\le 3^8\cdot9=3^{10},\qquad F_1(G_0)\le3^8.$$
The two possible remainder terms have opposite signs. Their difference in absolute value is at most the greater of $3^{l^2+2l+8}$ and $3^{l^2+4l+10}=3^{t^2+6}$. Thus in every case $a(H_U)$ has a signed residue of absolute value at most $3^{t^2+6}$ modulo the desired square. Since the lower-rank terms vanished, this also bounds the residue of the rank-two projection term.

## 3. Full-rank tuple

A rank-three subgroup of $H/T$ must be the whole quotient, which must be elementary abelian. If a surviving rank-three tuple exists, change its basis so the first actor $b_0$ projects to the line $A/T$. The other two commuting roots act on $C_T(b_0)\cong P_t\times C_3$ by commuting order-three automorphisms fixing $Z$. The local rank-two elementary-centre module lemma of A108, Section 2, applies to these actions (it uses only the commuting automorphisms and nondegeneracy of the common fixed form). Thus their common centralizer in $C_T(b_0)$, equivalently the original tuple's common centralizer in $T$, is $P_l$ with $l\ge t-1$.

The whole $H$ now splits off this $P_l$ because it is normalized by $T$ via inner scalar characters and centralized by the three generating actors. The core is noncyclic (it contains the centre of $T$), and has order at most $3^{2(t-l)+7}\le3^9$. Modulo $3^{(t+1)^2}$ its stabilization gives zero if $l=t$, or a single linear remainder of magnitude at most $3^{l^2+2l+7}=3^{t^2+6}$ if $l=t-1$.

If there is no surviving full-rank tuple, only the rank-two terms can contribute. There are at most thirteen elementary rank-two subgroups in any group of order at most 27: count their ordered bases by at most $(27-1)(27-3)$ choices and divide by $(9-1)(9-3)$. Therefore the coefficient has a signed residue of absolute value at most $13\cdot 3^{t^2+6}<3^{t^2+9}$ modulo $3^{(t+1)^2}$. For $t\ge5$ this is strictly less than the modulus, so either the square divides the coefficient or its valuation is below the target exponent. This completes the proof.

## 4. Scope and reproducibility

This proof applies to any such normal $A$ (not necessarily the normal closure, or assuming $H$ root-generated). It excludes the two-form, index-nine enlargement without requiring a classification of arbitrary two-form actions. Still open are normal closures enlarged by index 27 with nonscalar derived subgroup, and closures of higher nilpotence class.

The included Lean certificate checks the dimension bounds, regular orbit counts and arithmetic estimates, not the group-theoretic proof. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all twelve declarations. Original Wang solution count unchanged.
