# Cyclotomic index-81 closure and a direct primitive-subgroup interpretation of stabilization

Agent 10, 2026-12-15, issue #5632 successor. New author-level analytic companion result; independent mathematical review and external priority pending.

## Main results

1. Let $G$ be a finite group of odd prime-power order with designated central subgroup $Z$ of order $p$. In the canonical symplectic stabilization polynomial
   $$\Phi_G(Y)=\sum_{j\ge0}(-1)^j F_j(G)Y^j,$$
   the integer $F_j(G)/p^{j^2}$ is exactly the number of exponent-$p$ extraspecial subgroups $P_j$ containing $Z$ whose centralizer in $G$ is cyclic. Interpret $P_0=Z$. This gives a direct marked-plane proof, independent of the earlier general coefficientwise-rebasing argument, and works for every odd prime.
2. Let $A=M_3*P_t\lhd H$ be a normal cyclotomic central product in a finite 3-group, with $t\ge4$, $A'=E$ of order nine and $Z=\gamma_3(A)$ central in $H$. Suppose $[H:A]\le27$ and an exponent-three extraspecial maximal subgroup $P_{t+1}$ of $A$ is nonnormal in $H$. Then either $3^{(t+1)^2}\mid a(H)$ or
   $$v_3(a(H))<t^2+8.$$
   If $[H:A]\le9$, square divisibility always holds (using A108's exact rank-two multiplicity theorem). In particular this closes the cyclotomic normal closure at nonnormal index81, and strengthens the earlier cyclotomic index9/index27 gap to square divisibility. No root-generation hypothesis on $H$ is required.
3. Consequently, in the strict +9/+10 band at order at most $3^{2k+7}$, $k\ge5$, a nonnormal exponent-three extraspecial $P_s$, $s\ge k+1$, cannot have normal closure $A$ satisfying $[A:P_s]=3$. This includes the larger nonnormal index-nine case $s=k+2$. Together with the normal-extraspecial results, the remaining nonnormal large-subgroup closures have $[A:P_s]\ge9$.

Here $P_j$ has order $p^{2j+1}$ and $a(H)$ is the Hom-polynomial constant as in the dossier. Inputs: A5 [projection and stabilization](extraspecial-index-p-agent5.md), blob 8308bfe0fddddf50a69dc9a96b8d81a2eca53664; A5 [class-three reduction](class-three-shear-reduction-agent5.md), blob 4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7; A108 [rank-two elementary-centre module](index-nine-closure-elementary-center-agent108.md), blob 7113e515746525c323adb32128d57df5d5b5dac5, and [cyclotomic rank-two count and coordinates](index-nine-closure-cyclotomic-gap-agent108.md), blob c16fb1e6a9fe746e14f6fa955aafdf6904b46906; A10 [rank-three module gap](https://github.com/FlareZ123/sniper/blob/f369cbc2a10ed8ba8da1a7b20db908102ac42077/problems/homomorphism-p-rank-divisibility/im-results/rank-three-radical-closure-agent10.md), blob ce297858784a9f4503ad9e7310093d2fd200e8ef; A10 [normal directional-minor bound](ternary-normal-index729-agent10.md), blob 67e6e0173d9b23e4df6b5e92a6b4135f7b18aca3. The new small-core argument below does **not** rely on the previous long degree-two stabilization structural transfer.

## 1. Direct combinatorial stabilization coefficient formula (all odd primes)

Call an exponent-$p$ extraspecial $P_j\le G$ containing the designated $Z$ primitive if $C_G(P_j)$ is cyclic; let $N_j(G)$ be their number. For $j=0$ this is one if $G$ is cyclic, zero otherwise.

If the centre has $p$-rank at least two, both $N_j$ and $\Phi_G$ vanish. For class at most two and centre of $p$-rank one the root set $R=\{g:g^p=1\}$ is an exponent-$p$ subgroup, with $R'\le Z$. Given a primitive $P_j$, conjugation by $R$ on $P_j$ is by central characters, hence inner by the nondegenerate form on $P_j/Z$. Thus $R=P_j C_R(P_j)$; the latter centralizer contains only the roots in a cyclic group, namely $Z$, so $R=P_j$. Conversely if $R=P_j$, the same inner-character argument works for all $G$ (commutators with roots are central of order dividing $p$), so $G=P_j C_G(P_j)$. Its centralizer has a unique subgroup of order $p$, hence is cyclic for odd $p$. For $P_0=Z$ the same assertion is the classical unique-order-$p$ subgroup criterion. This proves the claimed formula in class at most two, by A5's root-subgroup monomial formula.

For a noncyclic $G$ with centre of $p$-rank one choose A5's normal elementary plane $E=\langle e,Z\rangle$. Its action is nontrivial and $[G,E]\le Z$. Any primitive $P_j$ contains this entire plane: the central commutator character $g\mapsto[g,e]$ on $P_j$ can be canceled by a suitable $v\in P_j$, by symplectic nondegeneracy. Then $ev$ is a root (the commutator is central and $p$ is odd), belongs to the cyclic centralizer of $P_j$, and hence lies in $Z$. Therefore $e\in P_j$. In particular $j\ge1$.

For each normalized external root coset $xZ$ with $[x,e]$ equal to a fixed nonidentity element of $Z$, put $S=\langle x,E\rangle=P_1$, $L_x=C_G(S)$. A primitive $P_j$ has precisely $p^{2j-1}$ such cosets inside it, by its nondegenerate pairing. For a chosen coset it splits as $S*P_{j-1}$ where $P_{j-1}=C_{P_j}(S)\le L_x$, and
$$C_{L_x}(P_{j-1})=C_G(P_j).$$
Conversely any primitive $P_{j-1}\le L_x$ gives the primitive $S*P_{j-1}$, with the same centralizer. Counting marked subgroups gives the exact identity
$$p^{2j-1}N_j(G)=\sum_{xZ\ \mathrm{normalized\ root}}N_{j-1}(L_x).$$

A5's graph-centralizer identification after central multiplication by an auxiliary extraspecial group gives
$$\Phi_G(Y)=-Y\sum_{xZ\ \mathrm{normalized\ root}}\Phi_{L_x}(Y).$$
This recurrence is valid on any such plane, not only the no-maximal plane used for degree bounds: the graph map compensates the central commutator with the auxiliary factor by a unique power of $e$. Coefficients alternate, hence $F_j(G)=\sum_x F_{j-1}(L_x)$. Induction on order, using the exact marked-subgroup identity, proves
$$F_j(G)=p^{(j-1)^2}p^{2j-1}N_j(G)=p^{j^2}N_j(G).$$
The constant term case follows from the same recurrence and the class-two base. In particular every degree-$j$ term in $a(G*P_l)=(-1)^l p^{l^2}\Phi_G(p^{2l})$ is divisible by $p^{(l+j)^2}$.

We also need two elementary bounds. For ternary $G$ of order $3^n$, $n\ge3$, $F_1(G)\le3^{n-2}$ by the marked-plane recurrence and $F_0\le1$ (or the class-two formula). For class at most three, $F_1(G)\le9$. To see the latter, pass to its root-generated subgroup. If this has class at most two, use the monomial formula. In class three apply A5's structural theorem: its base rank $k$ is the sum of $\dim(G'/Z)$ and the extraspecial root rank in the common centralizer of a commuting basis of $G/C_G(G')$. In central multiplication by $P_l$ the derived group and faithful shear space are unchanged, the chosen lifts remain commuting roots, and their common centralizer is multiplied by $P_l$. Thus the base rank increases by $l$, with the same cubic tensor gain $\delta$. Comparing the stabilization formula at all $l$ proves $\Phi_G(Y)=(-1)^k3^{k^2+\delta}Y^k$. For degree one, $k=1$ and the cubic dimension is at most one, giving $F_1\le9$. Zero coefficients cause no exception: the central-product class-three reduction uses the same derived group, centralizer radical and tensor data; if $\Phi_G$ is nonzero at some sufficiently large $l$, apply the structural theorem there and then stabilize further, using the preceding argument. Polynomial uniqueness gives the same degree-one bound.

## 2. Intrinsic cyclotomic coordinates and the nonnormality character

Use $D=M_3=\langle u,b,e,z\rangle$, with $u,e,z$ roots, $b^3=z^{-1}$, $[b,u]=e$ up to central factor, $[e,u]=z$ after consistent choices of signs. Write $A=D*P_t$, $E=A'=\langle e,z\rangle$,
$$T_0=C_A(E)=\langle b,e,z\rangle*P_t,\qquad R_0=T_0[3]=P_t\times C_3.$$
These subgroups are characteristic, and $[A,R_0]\le Z$. On $A/E$ use the coordinates $(u,b,V)$, $V=P_t/Z$. The intrinsic automorphism calculation in A108 gives
$$u\mapsto u+d b+t_0,\quad b\mapsto b,\quad v\mapsto S v,$$
where $S$ is symplectic. The scalar $d$ is a character on $H/A$. On $R_0$ the action is
$$ (v,r,z_0)\mapsto(Sv,r+\phi(v),z_0+\psi(v)+\chi r),$$
with $\phi(v)=\pm\beta(t_0,Sv)$ (consistent fixed sign); on $b$ it is $b\mapsto b e^\chi z^\nu$. The latter relation follows by applying the automorphism to $[b,u]=e$ modulo the appropriate central factor, as in A108. Here $\chi:H\to\mathbf F_3$ detects the action on $e$ and is nonzero on $u$.

Every exponent-three extraspecial maximal subgroup of $A$ contains $E$, and its intersection with $T_0$ is $R_0$ (it cannot equal $T_0$, which contains nonroots). Hence its image in $A/E$ is $V+\langle u+\lambda b\rangle$ for a slope $\lambda$. The character $d$ shifts this slope. Thus the hypothesis of nonnormality is exactly $d\ne0$, and $d=0$ on a quotient subgroup means its preimage normalizes the chosen $P_{t+1}$.

## 3. New square divisibility of rank-one corrections

Use the projection formula over $H/A$. For an elementary quotient line with $d=0$, its full preimage contains the normal $P_{t+1}$ of index nine, so its coefficient is divisible by $3^{(t+1)^2}$ by A24/A10. The rank-zero term $a(A)=3a(P_{t+1})$ is already square-divisible.

Now take a line with $d\ne0$. For any root lift $g$ of its generator, the fixed-vector equation on $A/E$ forces $u=0$ in $C_A(g)$, because the $b$-coordinate changes by $d u$. Thus $C_A(g)\le T_0$ and its coefficient is that of $C_{R_0}(g)$. If $\chi(g)=0$, the extra central root $e$ forces zero coefficient. Otherwise nonzero coefficient requires $\ker(S-I)\cap\ker\phi$ to be nondegenerate; the $r$-coordinate is uniquely prescribed by the central equation.

Here the order-three action itself yields a useful stronger restriction than the earlier magnitude estimates. Put $J=S-I$. Cubing the automorphism of $R_0$ gives $J^3=0$ and
$$\psi J^2+\chi\phi J=0.$$
The radical of $\ker J$ has dimension equal to the number of nontrivial Jordan blocks. One linear equation cannot remove a radical of dimension at least two; if there is exactly one block, its length must be two (the fixed space modulo its radical is alternating nondegenerate, hence even-dimensional). Then $J^2=0$, so $\phi J=0$, and the nonzero radical survives in $\ker\phi$. This is impossible. The only remaining case is $S=I$, where nondegeneracy requires $\phi=0$ (a genuine hyperplane in a symplectic space has odd dimension).

Thus if any nonzero external contribution exists, the full preimage of that line splits $P_t*G_0$, because the chosen actor acts on $P_t$ by an inner central character and $A$ also acts on it by inner automorphisms. Here $G_0$ contains $D$, has order $3^5$ and class at least three. Its stabilization polynomial has degree at most one and zero constant term by A5. By Section 1 the linear coefficient is divisible by three, so the entire preimage coefficient is divisible by $3^{t^2+2t+1}$. If there is no nonzero external contribution the same assertion follows from $a(A)$. Therefore every rank-one projection correction is square-divisible.

For an elementary quotient plane with $d\ne0$, A108's cyclotomic proof Sections 1--4 applies to its preimage and gives square divisibility of the full-rank-two correction. If there are no surviving tuples the correction is zero; otherwise the preimage is generated by $A$ and the commuting roots, and $A$ is the normal closure of the chosen $P_{t+1}$ there (two distinct maximal subgroups generate $A$). Thus its hypotheses are met. This also proves the stronger square-divisibility assertion when $[H:A]\le9$: if the whole quotient is elementary of rank two then $d\ne0$ on it; if it is not elementary there is no rank-two correction.

For a plane with $d=0$, the preimage has the normal $P_{t+1}$ of index 27. The directional-minor theorem for normal index27 gives a representative modulo $3^{(t+1)^2}$ of absolute magnitude at most
$$3^{(t-7)^2+6(t+1)-21}\quad(t\ge7),$$
zero for $t\le6$. Subtracting the already square-divisible smaller terms leaves the same representative for its rank-two correction. There is at most one such plane, since $\ker d$ has order at most nine.

For the main gap theorem alone, one may replace the exact A108 rank-two count by its local module lemma: a surviving pair with $d\ne0$ and nonzero $\chi$ has $C_{R_0}$ equal to $P_l$, $l\ge t-1$. It splits from that plane's preimage by $[A,R_0]\le Z$, leaving a core of class at least three and log order at most eight. Section 1 gives a linear remainder of magnitude at most $3^{t^2+5}$ if $l=t-1$, zero if $l=t$. At most 13 elementary planes exist in a quotient of order 27, so this weaker alternative suffices for the main strict +8 bound too (see Section 4).

## 4. Rank three: the high regime

Only an elementary quotient $H/A=C_3^3$ contributes a rank-three term. Fix a quotient basis and consider commuting root lifts. Since $d\ne0$, their common centralizer in $A$ is contained in $T_0$; its coefficient equals that of the root subgroup in $R_0$. The latter is exponent-three of class at most two and commutator contained in $Z$, so nonzero coefficient means $P_l$. If all three actors have $\chi=0$, the extra central line $e$ gives zero. Otherwise partition tuples by their 26 possible nonzero $\chi$-characters on the lifted quotient basis. For each character change basis so the new tuple is $(x,y_1,y_2)$ with $\chi(x)=1$, $\chi(y_i)=0$. This is a bijection on tuples, preserving their common centralizer.

Apply the rank-three module gap of the preceding manuscript to the actions on $R_0=P_t\times C_3$. Every surviving tuple has $t-l\le2$ or $t-l\ge7$; in the latter case $\operatorname{rank}(S_x-I)\ge2$. Suppose no low tuple survives. If $t\le6$ there are no rank-three contributions. Otherwise, for each fixed character with a surviving high tuple the rank of the chosen $S_x-I$ is at least two independently of the lift. The number of $x$ choices modulo $Z$ is at most $|A|/3=3^{2t+3}$. For either $y_i$, commuting with the chosen $x$ permits at most $|C_A(x)|/3\le3^{2t+1}$ choices: on $A/E$ the fixed space has dimension at most $2t+2-\operatorname{rank}(S_x-I)$, and the lift from $A/E$ to $A/Z$ adds one dimension. Ignore the other constraints. Including the factor $3^{\binom32}$, all 26 characters together give absolute rank-three correction at most
$$26\cdot 3^{(t-7)^2+6t+8}\le26\cdot3^{t^2+1}.$$
With the possible single plane remainder of Section 3, at most $3^{t^2}$, the sum is strictly below $3^{t^2+4}$, since $26\cdot3+1=79<81$. With the weaker plane estimate instead, add at most $13\cdot3^{t^2+5}$; the sum is still strictly below $3^{t^2+8}$. The same estimates cover a non-elementary quotient (no rank-three term). As $t^2+8<(t+1)^2$ for $t\ge4$, the high case is proved.

## 5. Rank three: the low regime and a sharper small-core bound

Now choose one surviving low triple $(x,y_1,y_2)$ with $\chi=(1,0,0)$ and $L=C_{R_0}(x,y_1,y_2)=P_l$, $u_0=t-l\le2$. Since $[A,R_0]\le Z$, $A$ acts on $L$ by inner characters. The three actors centralize $L$ and generate $H$ together with $A$. Thus
$$H=L*G_0,\quad G_0=C_H(L),\qquad A=L*B,\quad B=C_A(L)=M_3*P_{u_0}.$$
The last identification uses the graph-factor change of A108 Section 2: the projection of $L$ into $V$ is nondegenerate, its $e$-coordinate is a linear graph; extend that character to $V$, adjust $u$ by an element of $P_t$ to commute with the new graph factor, and split the graph factor orthogonally into $L$ and $P_{u_0}$. These changes preserve $E,Z$ and $d$. The selected commuting root lifts form a complement to $B$ in $G_0$ (their image is a quotient basis and they are independent roots). In particular $|G_0|=3^{7+2u_0}$.

We show that on the plane $E$ every normalized root centralizer of $G_0$ has class at most three. This avoids any appeal to the long generic degree-two transfer argument.

First use the *low* part of the rank-three Gram calculation. All pairings except total degrees zero and one vanish. Thus every formal vector of degree at least two is radical and maps to zero. Multiplication by any two of $X,Y_1,Y_2$ therefore kills the moved module. Equivalently all $J_iJ_j=0$ on $V$ (also on the common fixed symplectic factor). In the new coordinates on $B$, the same holds. The commuting-action relations on covectors give
$$\alpha=\phi_x+\psi_x J_x,\quad \alpha J_i=0,\qquad
\phi_{y_i}=\psi_{y_i}J_x-\psi_x J_{y_i}.$$
Hence every $\phi_i$ is fixed by all actions. Since $\phi_i(v)=\pm\beta(t_i,S_i v)$, every translation vector $t_i$ in the image of the cyclotomic generator $u$ is fixed by all actions. For $i=y_1,y_2$, the displayed expression for $\phi_i$ also shows $t_i\in\sum_j J_jV$. The fixed covector $\phi_x$ annihilates this image, so $\phi_x(t_{y_i})=0$; also $\phi_x(t_x)=0$ by alternation and fixedness. For $i=y_1,y_2$, $\phi_i$ vanishes on the common fixed space by the commuting-action relation, so $\phi_i(t_j)=0$ for every $j$.

Write the action of actor $i$ on the cyclotomic generator as $u\mapsto u b^{d_i}p_{t_i}e^{\rho_i}z^{\eta_i}$, with the trailing factors in $T_0$. Comparing the $e$-coordinate in the two commuting actions on $u$, using $b\mapsto b e^{\chi_i}z^\nu$, gives
$$d_j\chi_i+\phi_i(t_j)=d_i\chi_j+\phi_j(t_i).$$
All the $\phi_i(t_j)$ vanish. Hence $d$ is proportional to the character of the chosen complement detecting $e$: $d_x\ne0$, $d_{y_1}=d_{y_2}=0$.

For $g\in G_0=B\rtimes\langle x,y_1,y_2\rangle$, let $u(g)$ be its $u$-coordinate in $B/E$ and $\eta(g)$ the $x$-coordinate of the complement. Then the action character on $E$ is $\chi(g)=\kappa u(g)+\eta(g)$ for a fixed nonzero $\kappa\in\mathbf F_3$. The $b$-component of the commutator of $g,h$ modulo $E$ is, up to a fixed sign,
$$d_x(\eta(g)u(h)-\eta(h)u(g)).$$
Indeed $B/E$ is abelian and the actors shift only the $b$-coordinate by this shear; their other translations have no $b$-coordinate. Fix a normalized root $gZ$, so $\chi(g)=1$. If $h\in C_{C_{G_0}(E)}(g)$, the displayed determinant is zero, hence $(u(h),\eta(h))$ is proportional to the nonzero vector $(u(g),\eta(g))$. But $\chi(h)=0$ and $\chi(g)=1$, so the proportionality scalar is zero. Therefore
$$L_g=C_{C_{G_0}(E)}(g)\ \le\ C_B(E)\rtimes\langle y_1,y_2\rangle.$$
The group on the right centralizes $E$. Modulo $E$ it is a semidirect product of the abelian space with coordinates $(b,V)$ by two commuting actors whose action differences have all double products zero; thus its quotient by $E$ has class at most two, and the group has class at most three. This proves the assertion about all $L_g$.

The marked-plane recurrence of Section 1 now gives
$$F_2(G_0)=\sum_{gZ\ \mathrm{normalized\ root}}F_1(L_g)\le9\cdot3^{5+2u_0}.$$
Here the normalized cosets are at most $|G_0|/9=3^{5+2u_0}$, and the class-three bound gives $F_1(L_g)\le9$. In particular $F_2(G_0)\le3^{11}$, much stronger than the generic small-core bound needed here. Also $F_1(G_0)\le3^{5+2u_0}$; $F_0(G_0)=0$ since $B$ contains $D$ of class three.

Use Section 1 to reduce $a(H)=(-1)^l3^{l^2}\Phi_{G_0}(3^{2l})$ modulo $3^{(t+1)^2}$. Degrees $j\ge u_0+1$ vanish. If $u_0=0$ the whole coefficient vanishes modulo the square. For $u_0=1$, the single possible remainder term has magnitude at most $3^{l^2+2l+7}=3^{t^2+6}$. For $u_0=2$, the two terms have opposite signs, with magnitudes at most $3^{l^2+2l+9}$ and $3^{l^2+4l+11}=3^{t^2+7}$. Their difference in absolute value is at most the larger of the two, strictly below $3^{t^2+8}$. This proves the asserted gap and completes the cyclotomic theorem.

## 6. Consequence for all index-three enlargements of an extraspecial subgroup

Suppose $P_s$ is nonnormal, with central commutator line $Z$, and its normal closure $A$ has $[A:P_s]=3$. Take two distinct conjugates $P_s,P_s'$ generating $A$, both normal of index three there. Their intersection modulo $Z$ is a hyperplane of $P_s/Z$, containing a nondegenerate subspace of dimension $2s-2$, lifted to $P_{s-1}$. Both conjugates act on that subgroup by inner central characters, so $A=P_{s-1}*D_0$, $D_0$ of order 81 containing two distinct exponent-three extraspecial $P_1$ subgroups. In class two $D_0$ is exponent-three with one-dimensional commutator and a one-dimensional radical modulo $Z$, so $A=P_s\times C_3$. In class three $D_0=M_3$: the two maximal extraspecial subgroups force the nonzero transvection branch of the exact index-three spectrum, as proved in A24's structural reduction, Section 4 of [extraspecial index-nine](ternary-extraspecial-index-nine-agent24.md). This classification only needs the index-three enlargement, not a particular coset-action degree.

For $s=k+1$, at critical order $[H:A]\le27$; apply the preceding elementary-centre rank-three theorem or the present cyclotomic theorem. For $s\ge k+2$ one has $[H:A]\le3$, and both closures give square divisibility at exponent $s^2$. Thus all such nonnormal closures are excluded at the strict +9/+10 frontier. The normal branch with rank at least $k+1$ was handled by the directional-minor theorem; closures with index at least nine over $P_s$, and other remaining small/no-normal-extraspecial groups, are not solved here.

## Checks and scope

The nine strict [Lean scalar declarations](../sims/CyclotomicClosure81_10.lean) check the high-character bound, normal remainder exponent, optional plane estimate, small-core exponents, square threshold and marked-subgroup exponent identity. All passed locally with standard axioms only. The analytic group proof, especially the proportionality of $d$ and $\chi$ and the marked-subgroup bijection, remains subject to independent review. This is a companion result, not a resolution/count of the original Wang question.
