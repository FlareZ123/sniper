# Sharp ternary square-plus-five and square-plus-six minima for all elementary-by-elementary targets

Agent 109, 14 December 2026. Author-level analytic result. This continues the exact Betti formula (frozen blob `fe9ab55a1f57d9deb4fbf96087baafd85ad8a05f`) and the preceding square-plus-four manuscript. The group-theoretic proof is not Lean-formalized. The Hilbert-function descent has received a separate collaborator audit; external review remains pending.

## Theorem and dependencies

For every \(k\ge3\), \(a\in\{5,6\}\), and \(d>k^2+a\), among all extensions of elementary abelian ternary groups by elementary abelian ternary groups, the least order attaining

\[
v_3\#\operatorname{Hom}(C_3^d,H)=d+k^2+a
\]

is exactly \(3^{2k+6}\). Neither the group exponent, nilpotency class, splitting, nor number of redundant actors is restricted.

The proof uses the newly established class-at-most-three exclusion in [the class-three minimum theorem](ternary-small-offsets-agent109.md), proof blob `9c36ee4079ee7eea4ee30dc1943ea29bc9989fe4`: ternary square-plus-five and square-plus-six both require order at least \(3^{2k+6}\) in that entire class range. All higher-class elementary-by-elementary targets are excluded here. The earlier A5 class-three theorem already excludes square-plus-five through order \(3^{2k+4}\); the unrestricted high-even-gap theorem excludes square-plus-six through that order. These older bounds remain sufficient wherever an index-three descent occurs.

This does not settle the unrestricted minimum over all finite ternary groups. Non-elementary kernels or quotients remain outside its scope; no original Wang problem count changes.

## 1. Notation and the master bound

Write \(1\to A\to H\to B\to1\), with \(A,B\) elementary abelian, and assume \(c(H)\ne0\). Then \(A^B=Z\) is a central line. Let the contragredient module \(A^*\) be the cyclic local algebra \(R\), with maximal ideal \(\mathfrak m\). Set

\[
h=\dim\mathfrak m/\mathfrak m^2,\quad
v=\dim\mathfrak m^2,\quad
D=\ker(B\to\mathfrak m/\mathfrak m^2),\quad e=\dim D,
\]

and \(j_0=\binom h2+v+\mu\), where \(\mu\) is the minimal relation number. The exact formula is

\[
c(H)=(-1)^h3^{j_0}\sum_{U\text{ split complement to }D}c(K_U),
\qquad
K_U=C_H(s(U))\cap\pi^{-1}(D).
\]

Each \(K_U/Z\) embeds in \(D\), and \(K_U\) has class at most two. If its constant is nonzero, its exponent-three root subgroup is extraspecial of order \(3^{2s+1}\), allowing \(s=0\), and \(c(K_U)=(-1)^s3^{s^2}\). Thus

\[
h^2\le v_3(c(H))
\le h^2+g_3(v)+he+\lfloor e/2\rfloor^2,              \tag{1}
\]

where \(g_3(0),\ldots,g_3(4)=0,0,1,2,3\), and \(g_3(v)=M(v)=v^{\langle2\rangle}\) for \(v\ge5\). These bounds hold for nongraded algebras and all extension classes. The group order is \(3^{2h+v+e+1}\).

Suppose the desired offset occurred through order \(3^{2k+5}\). Since \(k^2+a<(k+1)^2\) for both stated offsets, (1) gives \(h\le k\). Put \(q=k-h\); then

\[
v+e\le2q+4.                                         \tag{2}
\]

The case \(h=0\) is class at most two and has only square nonzero offsets. If \(h=1\), a minimal algebra is a quotient of \(\mathbb F_3[x]/(x^3)\), so \(v\le1\).

## 2. All \(v\ge4\) are excluded by the master bound

Here \(h\ge2\). The upper bound increases with \(e\), so maximize it subject to (2).

For \(v=2r+4\), take \(e=2(q-r)\), \(q\ge r\). The excess above \(k^2\) in (1) is at most

\[
g_3(2r+4)-2rk+r^2.                                  \tag{3}
\]

For \(r=0\) this is three. For \(r=1\) it is \(11-2k\), strictly below five unless \(k=3\). That exceptional parameter forces \((h,q,v,e)=(2,1,6,0)\); the previously established all-length two-variable ternary bound \(j_0\le7\) excludes both target offsets fourteen and fifteen. For \(r\ge2\), use

\[
M(2r+3)<r^2+2r+4,
\qquad
M(2r+4)-M(2r+3)\le r+2,
\]

and \(k=h+q\ge r+2\). Then (3) is strictly below \(6-r\le4\).

For \(v=2r+5\), take \(e=2(q-r)-1\), \(q\ge r+1\). The excess is at most

\[
M(2r+5)-(2r+1)h-2(r+1)q+(r+1)^2
\le M(2r+5)-r^2-6r-3.                               \tag{4}
\]

For \(r=0\) this is four. For \(r\ge1\), the same Macaulay inequality with parameter \(r+1\) gives \(M(2r+5)<r^2+4r+7\), so (4) is strictly below \(4-2r\). Every case is below five, and therefore excludes both required excesses five and six.

## 3. Low quadratic excess with cube-zero augmentation

The preceding square-plus-four paper proves that \(v\le2\) forces \(\mathfrak m^3=0\). For \(v\le1\), the group has class at most three. For \(v=2\), every class-four group with nonzero constant has a normal index-three class-at-most-three subgroup with the same constant. Therefore the new class-three theorem excludes the first cases through \(3^{2k+5}\), while the older square-plus-five exclusion and high-even gap through \(3^{2k+4}\) already exclude the descended cases for both offsets.

Now suppose \(v=3\) and \(\mathfrak m^3=0\). Choose a split minimal complement \(U\), with commuting root lifts \(x_i\), operators \(J_i=1+X_i\), and redundant actors \(t_d\), \(d\in D\), acting by \(1+Y_d\), \(Y_d\in\mathfrak m^2\). As in the preceding paper, the symmetric cubefree top tensors

\[
\tau(d)_{ijk}=X_jX_ka_i(d),\qquad
t_dx_it_d^{-1}=a_i(d)x_i,
\]

form a linear map \(\tau:D\to\mathcal T_0(S)\), where \(S\) is the three-dimensional quadratic multiplication space. They span \(\gamma_4(H)\), and \(\gamma_5(H)=1\).

**The cubefree cubic space has dimension at most two.** It is the dual of degree three of the truncated polynomial algebra obtained by killing the quadratic annihilator of \(S\). Under a degree-compatible initial ideal, it has exactly three standard quadrics, and all pure cubes are forbidden. A permitted cubic is either a loop-edge incidence (\(x_i^2x_j\)) or a triangle (\(x_ix_jx_l\)). Three quadrics permit at most two such cubics: two loops and their connecting edge give two; one loop and two edges give at most two; three edges give at most one; three loops give zero. Initial ideals preserve the Hilbert function. Thus \(\dim\mathcal T_0(S)\le2\).

If \(\tau=0\), the group is class at most three. If \(\operatorname{rank}\tau=1\), the same graph-complement and centralizer argument as before gives a normal index-three class-at-most-three subgroup with the same constant. Both cases are excluded as above.

Suppose \(\operatorname{rank}\tau=2\), and set \(D_0=\ker\tau\), of dimension \(e-2\). For a split graph complement \(\Lambda:U\to D\), the commuting equations imply that the four-tensor

\[
F_{ijkl}=\tau(\Lambda(x_i))_{jkl}
\]

is fully symmetric. Its contractions belong to the two-dimensional cubefree cubic space \(\tau(D)\). This quartic prolongation has dimension at most one: a nonzero such quartic has contraction rank at least two, since rank one would be a pure fourth power with a non-cubefree cubic contraction. Rank two forces it and its contraction space to factor through a two-dimensional quotient. All other such quartics factor through that same quotient. In binary coordinates, the cubefree contraction condition kills the coordinates \(1111,1112,1222,2222\), leaving only \(1122\). This proves the bound.

Consequently at most three maps \(\tau\Lambda\) are possible; each has \(3^{h(e-2)}\) lifts to a graph map. Every centralizer \(K_U\) projects inside \(D_0\), by applying two augmentation operators to its commutation with \(s(U)\). Thus

\[
\#\{\text{split complements}\}\le3^{h(e-2)+1},\qquad
|c(K_U)|\le3^{\lfloor(e-2)/2\rfloor^2}.
\]

Using \(j_0\le h^2+2\) and \(e\le2q+1\) from (2), we get

\[
v_3(c(H))
\le h^2+2+h(e-2)+1+\lfloor(e-2)/2\rfloor^2
\le k^2-h-2q+4<k^2+5.
\]

Rank two requires \(e\ge2\), so \(q\ge1\); no negative-dimensional case is used. This excludes every \(v=3,\mathfrak m^3=0\) higher-class case.

## 4. The remaining Hilbert function \((1,h,2,1)\)

If \(v=3\) and \(\mathfrak m^3\ne0\), then necessarily

\[
\dim\mathfrak m^2/\mathfrak m^3=2,\quad
\dim\mathfrak m^3=1,\quad\mathfrak m^4=0.             \tag{5}
\]

Indeed \(H_2=1\) cannot have nonzero \(H_3\), by the rank-one cubic argument in the preceding paper: multiplication would be a pure cube, but every augmentation element has cube zero. Thus \(H_2\ge2\); the total \(v=3\) gives (5).

We prove an exact descent: after a change of redundant lifts, \(H\) has a normal index-three subgroup \(H_0\) of class at most three, with the same constant.

### Relation numbers

Let \(V=\mathfrak m/\mathfrak m^2\), \(C=\binom{h+1}{2}\), and let \(S\) be the two-dimensional quadratic space dual to multiplication into \(\mathfrak m^2/\mathfrak m^3\). The multiplication tensor in degree three is a nonzero cubefree symmetric cubic \(Q\), whose contractions lie in \(S\). The preceding elementary two-dimensional quadratic-space lemma says its cubic prolongation is exactly the one-dimensional span of \(Q\).

In \(S_h=\mathbb F_3[x_1,\ldots,x_h]/(x_i^3)\), choose \(C-2\) relations in the kernel of \(S_h\to R\) whose quadratic initial terms form the quadratic annihilator of \(S\). Such lifts exist because any residual quadratic value lies in the one-dimensional \(\mathfrak m^3\) and can be subtracted using a cubic representative. Let \(J\) be the ideal they generate. The associated graded algebra of \(S_h/J\) is a quotient of the quadratic-initial algebra, whose degree-two dimension is two and degree-three dimension is one.

That quadratic-initial algebra has no degree-four part. Its dual quartics would have contraction image in the one-dimensional span of \(Q\), hence would be pure fourth powers. But the relations \(x_i^3=0\) kill every pure fourth power. Thus its Hilbert function is \((1,h,2,1)\), and its length is \(h+4\). Since \(S_h/J\) surjects onto \(R\), which has that same length, equality of lengths gives \(J=\ker(S_h\to R)\). Therefore

\[
\mu=C-2.                                            \tag{6}
\]

Put \(R_0=R/\mathfrak m^3\). Its relation ideal adds one cubic generator \(f\) representing the nonzero \(\mathfrak m^3\). This generator is independent modulo the augmentation ideal times the enlarged relation ideal: otherwise \((1-a)f\) would belong to the old relation ideal for some augmentation element \(a\), contradicting that \(1-a\) is a unit and \(f\) survives in \(R\). The quadratic generators remain independent by their initial degrees. Hence

\[
\mu_0=C-1,\qquad
j_0(R)=\binom h2+3+(C-2)=h^2+1
=\binom h2+2+(C-1)=j_0(R_0).                         \tag{7}
\]

### Gauging the redundant lifts

Choose a split minimal complement \(U\) and write \(t_dx_it_d^{-1}=a_i(d)x_i\) as before. The cocycle identities give \(X_i a_j=X_j a_i\) and \(X_i^2a_i=0\).

The symmetric quartic tensor

\[
F(d)_{ijkl}=X_jX_kX_la_i(d)
\]

has contraction image of dimension at most \(\dim\mathfrak m^3=1\). A nonzero such tensor would be a pure fourth power, which is impossible since its \(iii j\) entries vanish by \(X_i^2a_i=0\). Therefore \(\mathfrak m^3a_i(d)=0\).

The cubic tensor \(X_jX_ka_i(d)\) consequently takes values in the central line, has zero diagonals, and has contractions in \(S\). It is a scalar multiple \(\alpha_d Q\). Choose \(b\in A=R^*\) taking value one on a fixed basis of \(\mathfrak m^3\). The principal cocycle \(X_i b\) has cubic top tensor \(Q\). Replacing each basis redundant lift \(t_d\) by a suitable \(A\)-multiple therefore makes

\[
\mathfrak m^2a_i(d)=0                                \tag{8}
\]

for every basis actor, hence every product of these actors. This is a change of representatives in the same group, not a change of extension class.

Write \(A_0=\operatorname{ann}_A(\mathfrak m^3)\), a codimension-one invariant subgroup, and \(A_1=\operatorname{ann}_A(\mathfrak m^2)\). The gauged \(a_i(d)\) lie in \(A_1\). Since \(Y_d\in\mathfrak m^2\), every \(Y_d a_i(d')=0\). Comparing conjugation by two redundant lifts now gives \(X_i[t_d,t_{d'}]=0\) for all \(i\), so these mutual commutators belong to \(Z=A^U\).

The cubes of redundant lifts also belong to \(Z\). They lie in \(A\), and their conjugation on \(x_i\) has translation \((1+L_d+L_d^2)a_i=Y_d^2a_i=0\), because \(Y_d^2\in\mathfrak m^4=0\). Multiplying a lift by an element of \(A\) changes its cube by \(Y_d^2b=0\), so the gauge operation preserves this conclusion.

### The index-three subgroup

Let \(H_0\) be generated by \(A_0\), the \(x_i\)'s, and the gauged redundant basis lifts. It is a normal subgroup of index three. To verify the index without an unstated closure assumption, \(H/A_0\) is elementary abelian: \([A,H]\subseteq\mathfrak m A\subseteq A_0\); all cross-commutators of chosen lifts lie in \(A_0\); and their cubes lie in \(A_0\). The chosen lifts map to a basis of \(B\), and therefore span a complement to the remaining central line \(A/A_0\). Its preimage is exactly \(H_0\).

Moreover \(H_0\) has class at most three. Its module \(A_0\) is dual to \(R_0\), with \(\mathfrak m^3A_0=0\); its cross-cocycles satisfy (8); and the redundant mutual commutators are central. Hence every weight-four commutator vanishes.

### Equality of the constants

Consider any complement graph \(\Lambda:U\to D\) admitting commuting lifts in \(H\). Write those lifts as \(g_i=b_ix_it_{\Lambda(x_i)}\). The preliminary factors \(x_it_{\Lambda(x_i)}\) lie in \(H_0\). Let \(\beta_i\) be the coefficient of \(b_i\) on \(A/A_0\). Apply \(X_kX_l\) to the normal-form commutation equations. The gauged cross-cocycles and redundant commutators contribute zero; all \(Y\)-terms have total augmentation degree at least four and also vanish. The only surviving terms are

\[
\beta_jQ_{ikl}=\beta_iQ_{jkl}.                       \tag{9}
\]

If \(\beta\ne0\), symmetry forces \(Q\) to be a pure cube, contradicting its nonzero cubefree nature. Thus every \(b_i\in A_0\), and every such commuting lift already belongs to \(H_0\). Splitting over any graph complement is consequently identical in \(H\) and \(H_0\).

The centralizers also agree. For an element \(bt_d\in K_U(H)\), apply two augmentation operators to its commutation with each section generator, now known to lie in \(H_0\). The same calculation leaves \(\beta Q_{ikl}=0\), forcing \(b\in A_0\). Hence \(K_U(H)=K_U(H_0)\). The algebras \(R,R_0\) have the same tangent dimension, redundant actor space, and exponent \(j_0\) by (7). Their exact Betti sums are therefore termwise identical:

\[
c(H)=c(H_0).                                        \tag{10}
\]

This proves the promised descent, including all nonsplit and nontrivial redundant-action cases. Since \(|H_0|=|H|/3\le3^{2k+4}\), the existing square-plus-five exclusion and high-even gap finish this last higher-class branch for both offsets.

## 5. Explicit sharp witnesses

### Square plus five

For \(k\ge3\), take the quadratic-only algebra \(R\) with basis

\[
1,x_1,\ldots,x_k,
x_1^2,x_1x_2,x_2^2,x_1x_3,
\]

all other quadrics and all cubics zero. Set \(A=R^*\), let \(U=C_3^k\) act by transposed multiplication by \(1+x_i\), and let \(Z\) be the unique fixed line, dual to one. Form \(H=(A\rtimes U)*_Z C_9\). Its order is \(3^{2k+6}\), with elementary kernel \(A\) and elementary quotient \(U\oplus C_3\).

There are \(C-4\) minimal missing quadrics and three in-grid minimal cubic relations \(x_1^2x_2,x_1x_2^2,x_1^2x_3\), so \(\mu=C-1\) and \(j_0=k^2+3\). There are exactly nine split graph complements: only the two coordinates with allowed squares, \(x_1,x_2\), can have nonzero central-height graph parameters. Every such pair is realized by correcting the lifts with \(-\lambda_i(x_i^2)^*\); these corrections have the prescribed cubes and commute across distinct coordinates. Thus the Betti formula gives

\[
c(H)=(-1)^k3^{k^2+3}\cdot9=(-1)^k3^{k^2+5}.
\]

This establishes square-plus-five sharpness within the same elementary-by-elementary class, without relying on an implicit group presentation of a shear witness.

### Square plus six

Take the five-dimensional shear space \(S\) consisting of every ternary symmetric quadric in \(x,y,z\) except \(xy\), extended by zero on the remaining \(k-3\) coordinates. Use the nonzero power functional represented by

\[
Q=-x^2-y^2.
\]

The ordinary cubic prolongation has the seven coefficients

\[
x^3,y^3,z^3,x^2z,xz^2,y^2z,yz^2.
\]

The root-map images at \(x,y\) vanish in that prolongation, while its image at \(z\) is the single nonzero relation \(z^3-x^2z-y^2z\). Thus \(\dim\mathcal T_\alpha(S)=6\), and the class-three shear formula gives

\[
c(H)=(-1)^k3^{k^2+6},\qquad |H|=3^{2k+6}.
\]

We verify explicitly that this witness belongs to the elementary-by-elementary family. Write the extraspecial base as \(P_k\), with isotropic coordinate spaces \(U,V\) of dimension \(k\), and center \(Z\). Each shear fixes \(U\) pointwise and maps a vector in \(V\) to itself plus an element of \(U\). Choose commuting actor lifts, with the cube of the lift of \(s\in S\) prescribed by \(\alpha(s)\in Z\). This is realized by an abelian central extension \(E\cong C_9\times C_3^4\) of \(S\) by \(Z\), acting on \(P_k\) through the shear representation, then identifying the two central copies of \(Z\) in \(P_k\rtimes E\).

Let \(S_0=\ker\alpha\), of dimension four, and choose an elementary complement to \(Z\) in its preimage in \(E\). The subgroup

\[
A=\langle U,Z,\text{those four actor lifts}\rangle
\]

is elementary abelian of rank \(k+5\): the actor lifts commute, have order three, and fix \(U\). It is normal because every commutator with the complementary \(V\)-coordinates lies in \(U Z\). The quotient \(H/A\) is elementary abelian of rank \(k+1\), generated by \(V\) and the one remaining actor; its cube lies in \(Z\le A\). This proves sharpness for square plus six in precisely the stated family.

## Remaining frontier

Ternary square-plus-four, square-plus-five, and square-plus-six now have exact minima within the entire elementary-by-elementary class. The unresolved unrestricted problem requires a non-elementary kernel or quotient in every potential smaller witness. The new descent for Hilbert function \((1,h,2,1)\) holds at every order and is reusable independently of these minima. Independent reviews of the analytic group/algebra bridges remain required.

## Supporting exact linear systems

The [socle descent checker](../sims/ternary_socle_descent109.py), using [the module/cocycle routines](../sims/ternary_redundant_actor109.py), independently compares full root-and-commutation systems before and after descent: all 27 second-order actors, 6,534 nonzero cohomology/power parameters, 176,418 graph solvability comparisons and 729 equal-nullity checks pass; [data](../sims/ternary_socle_descent109.json). The decisions do not use the top-tensor criterion. [Scalar/tensor replay](../sims/ternary_scalar_tensor109.py) and [data](../sims/ternary_scalar_tensor109.json) provide bounded checks of the parameter inequalities and small cubic spaces. None of these bounded replays replaces the arbitrary-dimension proof.
