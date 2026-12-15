# Larger elementary-centre closures: cyclic-dual dimension bound

Agent 10, 2026-12-15, companion of issue #5632. Author-level analytic result; independent review and external priority remain open.

## Statement

Let $a(H)$ be the elementary-source Hom-polynomial constant, $P_s$ the exponent-three extraspecial group of order $3^{2s+1}$, and $Z=P_s'$. Suppose a finite 3-group $H$ has a normal subgroup $A=P_s\times C_3^c$, with $c\ge2$, $s\ge5$, and $|H|\le3^{2s+5}$ (so $[H:A]\le3^{4-c}$). Then

* if $c\ge3$, $a(H)=0$;
* if $c=2$, either $3^{s^2}\mid a(H)$ or $v_3(a(H))<(s-1)^2+8$.

This excludes the strict +9/+10 band for the scalar-derived, class-two normal closure of a nonnormal $P_{k+1}$ enlarged by index at least nine. Combined with the earlier index-three enlargement results it excludes every normal closure of this kind. It does not assume root-generation of $H$, nor does it cover vector-valued derived subgroups.

More generally, the following dimension lemma holds for every odd prime $p$: if $A=P_s\times C_p^c$ is normal, $U\le H/A$ is elementary abelian of rank $r$, and some commuting root lift tuple of a basis of $U$ has common centralizer in $A$ with nonzero coefficient, that centralizer is $P_l$ and
$$2(s-l)+c+1\le p^r.$$
Equality forces the residual elementary-module action to be regular.

Inputs: A5 [projection and stabilization formulas](extraspecial-index-p-agent5.md), and the direct primitive-subgroup coefficient identity of [Agent 10's cyclotomic closure manuscript](https://github.com/FlareZ123/sniper/blob/05337aea1951dc78ad834098d3f7e177a85226e9/problems/homomorphism-p-rank-divisibility/im-results/cyclotomic-closure-index81-agent10.md), especially Section 1. The proof below does not depend on the rank-three Gram calculation.

## 1. Cyclic dual of the residual module

Work first over an odd prime. Because $A$ has class two and exponent $p$, its group law is equivalently a vector space $M$ with alternating bracket in $Z=A'$, and a central radical $C=Z(A)$ of dimension $c+1$. Every automorphism of $A$ is linear in these coordinates, and every element of $H$ fixes $Z$ (a $p$-group acts trivially on the cyclic group of order $p$).

Fix a surviving commuting root tuple $g_1,\ldots,g_r$ over a basis of $U$. Its conjugation action on $M$ factors through the elementary abelian group $Q=\langle g_i\rangle\cong C_p^r$. Its fixed space $F=M^Q$ is the common centralizer in $A$. This is an exponent-$p$, class-at-most-two group containing $Z$. Nonzero coefficient forces its centre to be precisely $Z$; it is $P_l$ (including $P_0=Z$). Choose any complement $W_0$ to $Z$ in $F$. The restriction of the scalar alternating form to $W_0$ is nondegenerate of dimension $2l$.

Consequently $M=W_0\perp M_1$ as vector spaces with alternating form, and $M_1$ is $Q$-invariant because $W_0$ is fixed pointwise. Here $M_1^Q=Z$. The dual $M_1^*$ has one-dimensional coinvariants: the annihilator of the sum of the images of the action differences on the dual is exactly the common fixed space in the primal. Equivalently, if $I$ is the augmentation ideal of $\mathbb F_p[Q]$, then $\dim(M_1^*/IM_1^*)=1$. The algebra is $\mathbb F_p[x_1,\ldots,x_r]/(x_1^p,\ldots,x_r^p)$, with nilpotent ideal $I$. A lift of a generator of the coinvariants generates the whole module, by the elementary nilpotent-ideal version of Nakayama's lemma. Hence the dual is a quotient of the regular module of dimension $p^r$, giving
$$\dim M_1=2(s-l)+c+1\le p^r.$$
In equality the surjection is an isomorphism, and the primal is regular as well (the dual of a regular permutation module is regular).

If $U$ has no surviving lift tuple, its projection term is zero. Otherwise the coefficient contribution is the signed sum of the coefficients of these common centralizers, with factor $p^{\binom r2}$ when lifts are counted modulo the independent central $Z$-choices.

## 2. Rank-zero and rank-one contributions

Return to $p=3$. The rank-zero term $a(A)$ vanishes because $C$ has dimension at least three. If $c\ge3$, $|H/A|\le3$, and the dimension lemma rules out every rank-one survivor, since $c+1>3$. This proves $a(H)=0$.

For $c=2$, the quotient has order at most nine. Every rank-one survivor has $l=s$. If no such survivor over a given line exists, its contribution is zero. Otherwise its common centralizer $P_s$ in $A$ is normalized by $A$: conjugation by an element of $A$ is a scalar central character, and the nondegenerate alternating form represents it by an inner automorphism of $P_s$. The chosen actor centralizes $P_s$, hence the preimage of that line splits as a central product of $P_s$ and its centralizer. The stabilization formula makes its coefficient divisible by $3^{s^2}$, so the rank-one term is also square-divisible. If the quotient is not elementary abelian of rank two, there is nothing more to prove.

## 3. Full-rank tuple and small core

Suppose now $H/A=C_3^2$ and some rank-two tuple survives. Its common centralizer is $L=P_l$ with $u=s-l\le3$ by the lemma. The subgroup $L$ is normal in $H$: $A$ acts on $L$ by inner scalar characters, and the two chosen actors centralize $L$. Thus
$$H=L*G_0,\qquad A=L*B,\qquad B=P_u\times C_3^2,\qquad G_0=B\rtimes C_3^2,$$
where $G_0=C_H(L)$ and the two root lifts form the indicated elementary complement. In particular $|G_0|=3^{2u+5}$. Write
$$a(H)=(-1)^l3^{l^2}\sum_{j\ge0}(-1)^jF_j(G_0)3^{2lj}.$$
The core is not cyclic and has $F_0=0$. The primitive-subgroup identity shows that every summand of degree $j$ is divisible by $3^{(l+j)^2}$. The usual marked-plane recurrence gives $F_1(G_0)\le3^{2u+3}$. Thus for $u=0,1$ the result is square-divisibility. If $u=2$, the only possible remainder modulo $3^{s^2}$ is the linear term, of magnitude at most $3^{l^2+2l+7}<3^{(s-1)^2+8}$.

The key case is $u=3$. The residual dimension is then nine, so the action of the elementary complement on the vector coordinates of $B$ is its regular representation. In particular each nonidentity element of the complement acts with fixed-space dimension three: on the nine group basis vectors it has exactly three orbits of size three.

The common fixed space on $Z(B)$ is $Z$, because the original surviving fixed space was $L$. Choose an invariant plane $E\le Z(B)$ containing $Z$: the elementary 3-group action on $Z(B)/Z$ has a nonzero fixed vector, and its inverse-image plane cannot be fixed pointwise. Thus $E$ has a nontrivial central action character $\chi:G_0\to\mathbb F_3$ (vanishing on $B$). Consider a normalized root $gZ$ with $\chi(g)=1$. Its image $q$ in the elementary complement is nonidentity. On $B$ the linear operator $T_g-I$ differs from $T_q-I$ by a map into $Z$, since their conjugation actions differ by an inner automorphism of the class-two group $B$. Both images contain $Z$ by the nontrivial action on $E$. Hence their ranks agree, and $|C_B(g)|=3^3$. For
$$L_g=C_{C_{G_0}(E)}(g),$$
the image of $L_g$ in $G_0/B$ lies in the one-dimensional kernel of $\chi$, and the kernel lies in $C_B(g)$. Therefore $|L_g|\le3^4$.

Apply the marked-plane recurrence on this $E$:
$$F_2(G_0)=\sum_{gZ\ \mathrm{normalized\ root}}F_1(L_g)\le3^9\cdot9=3^{11}.$$
Indeed there are at most $|G_0|/9=3^9$ such cosets, and the general first-coefficient bound gives $F_1(L_g)\le9$ (it is zero below order $3^3$).

Modulo $3^{s^2}$ all terms of degree at least three vanish. The two remaining terms have opposite signs, so the magnitude of the remainder is at most the greater of $3^{l^2+2l+9}$ and $3^{l^2+4l+11}$. Both are strictly below $3^{(l+2)^2+8}=3^{(s-1)^2+8}$. This threshold is less than $3^{s^2}$ for $s\ge5$. Thus a nonzero remainder has valuation less than the threshold exponent, which completes the proof.

## 4. Scope and reproducibility

A class-two exponent-three normal closure generated by conjugate extraspecial subgroups $P_s$ and with $A'=Z$ has the form $P_s\times C_3^c$: every element acts on the chosen nondegenerate factor by an inner scalar character, so the complementary centralizer is elementary abelian. Thus the theorem really does cover all larger scalar-derived class-two closures within the order budget. The remaining cases include class-two closures with larger derived subgroups, and closures of higher nilpotence class.

The included Lean certificate checks the dimension arithmetic, all eight nonzero regular translations, and the remainder exponents; it is not a formalization of the group-theoretic argument. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all ten declarations. Original Wang solution count unchanged.
