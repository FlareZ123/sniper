# Last class-two normal closure: cyclic quotient and direct quadratic bound

Agent 10, 2026-12-15, companion of issue #5632. Author-level analytic result; independent review and external priority remain open.

## Statement

Let $H$ have a normal class-at-most-two exponent-three subgroup $A$ of index at most three containing an exponent-three extraspecial subgroup $P_s$ of order $3^{2s+1}$ with derived line $Z$ central in $H$. Assume $[A:P_s]\le27$, $s\ge6$, and $A'\ne Z$. Then either
$$3^{s^2}\mid a(H)$$
or
$$v_3(a(H))<(s-1)^2+9.$$

Together with the [index-three enlargement](https://github.com/FlareZ123/sniper/blob/05337aea1951dc78ad834098d3f7e177a85226e9/problems/homomorphism-p-rank-divisibility/im-results/cyclotomic-closure-index81-agent10.md), [larger scalar-derived closure](https://github.com/FlareZ123/sniper/blob/b1540f7e83ec85dfcb13347ba5fdc70bba3bae37/problems/homomorphism-p-rank-divisibility/im-results/larger-elementary-closure-agent10.md), and [two-form index-nine enlargement](https://github.com/FlareZ123/sniper/blob/6db97905d1fe5794dd47440262b2773d59a102bf/problems/homomorphism-p-rank-divisibility/im-results/two-form-index-nine-closure-agent10.md), this excludes **every class-two normal closure** of a nonnormal exponent-three extraspecial $P_s$, $s\ge k+1$, in the +9/+10 critical order $|H|\le3^{2k+7}$, $k\ge5$. It does not exclude higher-class normal closures.

Inputs: A5 [projection and stabilization](extraspecial-index-p-agent5.md) and [marked-plane reduction](no-maximal-line-reduction-agent5.md); A10 [direct primitive coefficient identity](https://github.com/FlareZ123/sniper/blob/05337aea1951dc78ad834098d3f7e177a85226e9/problems/homomorphism-p-rank-divisibility/im-results/cyclotomic-closure-index81-agent10.md), Section 1. No generic large-core stabilization estimate is needed.

## 1. Scalar-commutator radical and its isotropic quotient

Put $C=Z(A)$, $V=A/C$, using canonical exponent-three class-two vector coordinates. Write $c=\log_3[A:P_s]\le3$ and $m=\dim C-1$. Since $C\cap P_s=Z$, we have $0\le m\le c$. If $m=0$, then $A'=Z$. If $m=c$, then $A=P_sC$, again with $A'=Z$. Thus in the stated case $1\le m<c\le3$.

Let $\overline B:V\times V\to C/Z$ be the vector-valued alternating commutator form modulo $Z$, let $R$ be its common radical, and let $K$ be the inverse image of $R$ in $A$. In particular $K$ is normal in $H$, $[A,K]\le Z$, and the induced form on $V/R$ has zero common radical. The image $W=P_s/Z$ in $V$ is totally isotropic for $\overline B$ and has codimension $c-m$.

Every totally isotropic subspace for the induced form on $V/R$ has dimension at most two. To see this:

* If $m=1$, the target is one-dimensional and the form has rank at most $2(c-m)\le4$, since $W$ is isotropic. Its nondegenerate quotient is symplectic of dimension two or four, proving the bound.
* If $m=2$, then $c=3$ and $W$ is a hyperplane. Pick $b\notin W$. Because all brackets on $W\times W$ vanish modulo $Z$, the common radical is the kernel on $W$ of the nonzero map $w\mapsto\overline B(b,w)$ into a two-dimensional space. Hence $\dim(V/R)\le3$. The full quotient is not isotropic, so its isotropic subspaces have dimension at most two.

This small isotropic bound will turn any large fixed extraspecial subgroup into a large normal scalar factor.

## 2. Marked-plane sum and large fixed subgroup

If $H=A$, the centre contains the two-dimensional $C$ and the coefficient vanishes. Otherwise $[H:A]=3$. Since $C$ is normal elementary and $Z$ is fixed, if $C^H$ has dimension at least two the coefficient again vanishes. Assume $C^H=Z$. The cyclic order-three action on $C$ has one Jordan block, and we can choose a normal elementary plane $E\le C$ containing $Z$ on which the action is nontrivial. Thus $C_H(E)=A$.

The marked-plane formula is
$$a(H)=-\sum_{gZ\ \mathrm{normalized\ root}}a(C_A(g)),$$
where normalization fixes one nonzero commutator with a generator of $E/Z$. All these roots lie outside $A$. Their number modulo $Z$ is at most $|H|/9\le3^{2s+3}$. Every $C_A(g)$ is exponent three of class at most two and contains $Z$, so its coefficient is zero unless it is $P_l$, in which case the magnitude is $3^{l^2}$ (with $P_0=Z$).

If every surviving centralizer has $l\le s-2$, the direct bound gives
$$|a(H)|\le3^{(s-2)^2+2s+3}=3^{(s-1)^2+6},$$
which is below the desired band.

Otherwise choose one normalized root $g$ with $F=C_A(g)=P_l$, $l\ge s-1$. Its image in $A/K=V/R$ is isotropic for the form of Section 1, since $F'=Z$. It therefore has dimension at most two. The kernel $(F\cap K)/Z$ inside the symplectic space $F/Z$ has codimension at most two. A subspace of codimension $r$ in a symplectic space of dimension $2l$ contains a nondegenerate subspace of dimension at least $2(l-r)$: its radical is contained in its orthogonal complement of dimension $r$. Consequently $F\cap K$ contains an extraspecial subgroup $L=P_{s-3}$ with derived line $Z$.

Since $L\le K$, every element of $A$ acts on $L$ by a scalar central character, which is an inner automorphism of $L$. The chosen actor $g$ centralizes $L$ and generates $H$ together with $A$. It follows that
$$H=L*G_0,\quad G_0=C_H(L),\qquad A=L*B,\quad B=C_A(L).$$
The core has order at most $3^{11}$, and $B$ has index three in it. Crucially $B$ is still exponent three of class at most two.

## 3. Quadratic coefficient in the core

The plane $E\le C$ lies in $B$, and its centralizer in $G_0$ is $B$ since $g\in G_0$ still acts nontrivially. On this marked plane,
$$F_2(G_0)=\sum_{xZ\ \mathrm{normalized\ root}}F_1(C_B(x)).$$
Every $C_B(x)$ is exponent three of class at most two. Its stabilization polynomial is zero if its centre has rank at least two, and otherwise is the single monomial belonging to an extraspecial group $P_j$ (including $P_0$). Hence $F_1(C_B(x))\le3$; it is nonzero only for $P_1$. With at most $3^9$ normalized cosets, this gives the much stronger elementary bound
$$F_2(G_0)\le3^{10},\qquad F_1(G_0)\le3^9,\qquad F_0(G_0)=0.$$
The last assertion follows because the core is noncyclic, as it contains $C$.

Write $l_0=s-3$. The primitive coefficient identity makes each stabilization summand of degree $j$ divisible by $3^{(l_0+j)^2}$. Modulo $3^{s^2}$ only the linear and quadratic terms remain. They have opposite signs and their difference has magnitude at most the greater of
$$3^{l_0^2+2l_0+9},\qquad 3^{l_0^2+4l_0+10}=3^{(s-1)^2+6}.$$
This is below the desired band, which lies below $s^2$ for $s\ge6$. Thus either the residue is zero or its valuation is less than $(s-1)^2+9$.

## 4. Consequence for the normal-closure partition

At critical order $|H|\le3^{2k+7}$, a nonnormal $P_{k+1}$ has index at most 81. Its normal closure $A$ is proper, since every proper subgroup of a finite 3-group is contained in a normal maximal subgroup. Therefore its enlargement index is at most 27. If $A$ has class at most two, its generation by conjugates of exponent-three subgroups makes it exponent three (in odd characteristic the class-two cube law has no commutator term when all generators have cube one).

An index-three enlargement is covered by the previous classification; scalar-derived larger enlargements by the cyclic-dual lemma; the nonscalar index-nine enlargement by the characteristic two-form reduction; and the nonscalar index-27 enlargement by the present cyclic-quotient argument. For $s\ge k+2$ a nonnormal subgroup can only have index nine, which was covered by the index-three enlargement theorem. Thus the only nonnormal large extraspecial branches left at this frontier have normal closure of nilpotence class at least three, with enlargement index at least nine.

The Lean certificate checks the scalar dimension and remainder inequalities. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all seven declarations. The group-theoretic proof is analytic, and original Wang solution count unchanged.
