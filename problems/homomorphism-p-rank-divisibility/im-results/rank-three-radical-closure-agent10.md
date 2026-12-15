# Elementary-centre normal closure at index 81: a rank-three radical gap

Agent 10, 2026-12-15, issue #5632 successor. Author-level analytic result; independent mathematical review pending. This closes a new structural branch of the ternary +9/+10 frontier, not the unrestricted problem.

## Theorem

Let $P_s$ be the exponent-three extraspecial group of order $3^{2s+1}$ and central line $Z=P_s'$. Let $H$ be a finite 3-group containing a normal subgroup $A=P_s\times C_3$ with $A'=Z\le Z(H)$ and $[H:A]\le27$. Write $a(H)$ for the constant coefficient of the integral polynomial $|\operatorname{Hom}(C_3^d,H)|/3^d$ in $3^d$. For $s\ge6$, either $3^{s^2}\mid a(H)$, or
$$
 v_3(a(H))<(s-1)^2+9.
$$
In particular, at $s=k+1$, $k\ge5$, a nonnormal $P_s$ of index 81 whose normal closure is $P_s\times C_3$ cannot yield an offset in $[k^2+9,(k+1)^2)$. The theorem requires neither root generation nor a split extension.

Inputs: A5 [projection and stabilization](extraspecial-index-p-agent5.md), blob 8308bfe0fddddf50a69dc9a96b8d81a2eca53664; A108 [elementary-centre index-nine closure](index-nine-closure-elementary-center-agent108.md), blob 7113e515746525c323adb32128d57df5d5b5dac5 at revision 7142fa54d68e42b036f7f7f87a39b60973e3f774; A10 [coefficientwise rebase](https://github.com/FlareZ123/sniper/blob/83edc072ee4f6904cbef69b2b66a3206f216800e/problems/homomorphism-p-rank-divisibility/im-results/ternary-normal-rebase-index6561-agent10.md), equation (2), pure-action case. The latter is an author-level input, not independently verified here. All new rank-three module calculations are below.

## 1. Reduce to three commuting quotient directions

For each elementary subgroup $V\le H/A$ of rank $r$, choose a basis. The projection contribution to $a(H)$ is
$$
 (-1)^r3^{\binom r2}\sum a(C_A(g_1,\ldots,g_r)),
$$
over commuting root lifts of that basis, taken modulo independent central $Z$-choices. The rank-zero term is zero since $A$ has centre rank two. A108's index-nine theorem and its rank-one calculation show every rank-one or rank-two contribution is divisible by $3^{s^2}$: for a plane use the theorem on its full preimage and subtract the smaller-rank terms. Thus only rank three matters, and this occurs only if $H/A=C_3^3$. All subsequent arguments concern this case.

Use class-two exponent-three coordinates $(v,r,z)$ for $A$, with $v\in W=P_s/Z$ symplectic, $r,z\in\mathbf F_3$, and multiplication adding half the symplectic form to the central $z$-coordinate. Every automorphism induced by $H$ has form
$$
 T_i(v,r,z)=(S_i v,r+\phi_i(v),z+\psi_i(v)+\chi_i r),
$$
where $S_i$ is symplectic, $\phi_i,\psi_i$ are linear, and $\chi:H/A\to\mathbf F_3$ is a character. If $\chi=0$ the extra central line stays central, so $a(H)=0$. Choose quotient basis $x,y_1,y_2$ with $\chi(x)=1,\chi(y_i)=0$. Consider a commuting tuple of order-three lifts with nonzero common-centralizer coefficient. Write $J_x=S_x-I, J_i=S_{y_i}-I$. These commute and cube to zero. On their common fixed space $F$, commuting the $z$-coordinates of $T_x,T_i$ gives $\phi_i=0$. The actual centralizer in $A$, modulo $Z$, identifies isometrically with
$$
 U=F\cap\ker\phi_x\cap\ker\psi_1\cap\ker\psi_2;
$$
the $r$-coordinate is uniquely prescribed by $\psi_x$. Since the centralizer is exponent-three of class at most two, nonzero coefficient means $U$ is nondegenerate, and the centralizer is $P_l$ for $2l=\dim U$. Set $W=U\perp W_1$. Both summands are invariant, and $U$ is fixed pointwise.

## 2. A gap in the possible moved symplectic dimensions

On the covector space of $W_1$ use the operators
$$
 X=J_x+J_x^2,\quad Y_i=J_i+J_i^2,qquad
 \alpha=\phi_x+\psi_xJ_x,\quad \beta_i=\psi_i(1+J_i).
$$
The three operators commute, are skew adjoint and cube to zero $as in A108, (J^*=-J+J^2)$. Comparing the $r,z$-coordinates of commuting actions and the norm equations gives
$$
 \alpha X=0,qquad \alpha Y_i=\beta_i X^2,qquad
 \beta_iY_i^2=0,qquad \beta_iY_j=\beta_jY_i. \tag{1}
$$
For the middle identities one uses $\phi_xJ_x=-\psi_xJ_x^2,\phi_xJ_i=\phi_iJ_x,\psi_xJ_i+\phi_i=\psi_iJ_x$, and $\psi_iJ_i^2=0$, exactly as in the two-direction calculation. For the last, $\psi_iJ_j=\psi_jJ_i$; multiply by $(1+J_i)(1+J_j)$. The three covectors vanish on $U$. Their restrictions to the common fixed space of $W_1$ have joint kernel zero by definition of $U$. They therefore generate the coinvariants, and nilpotence of the ideal $(X,Y_1,Y_2)$ implies they generate all of $W_1^*$.

Use the following 25 formal spanning vectors, ordered with $\alpha$ first, then lexicographically:
$$
 v_{aij}=\begin{cases}
 \beta_1 X^aY_1^{i-1}Y_2^j&i>0,\\
 \beta_2 X^aY_2^{j-1}&i=0, j>0,
 \end{cases}
 \quad 0\le a,i,j\le2,\quad i+j>0.
$$
The operator rules from (1) are coordinate increment (zero beyond 2), $\alpha X=0,\alpha Y_1=v_{210},\alpha Y_2=v_{201}$. Assign degree 1 to $\alpha$ and degree $a+i+j-1$ to $v_{aij}$.

**Pairing support.** Skew adjointness and (1) force all pairings to vanish except total degree 0, 1, or 3. Here is a direct reduction. Move all multipliers from one beta vector to the other, with the corresponding sign. In same-label pairings every even total degree vanishes by alternation; the own $Y_i$-exponent is at most 1, the other at most 2. The only possible total degree 5 term is $X^2Y_iY_j^2$; substituting $\beta_iX^2=\alpha Y_i$ and transferring $Y_i^2$ kills it. In degree 3, $X^2Y_i$ vanishes by the same substitution; $XY_iY_j$ and $Y_iY_j^2$ vanish by replacing $\beta_iY_j=\beta_jY_i$ then transferring $Y_i^2$. The surviving types are $XY_j^2$ and $X^2Y_j$, $j\ne i$. The two values of $XY_j^2$ agree by transferring a $Y_j$, replacing the beta labels via (1), and transferring back. For different-label pairings, any $Y$ factor reduces to a same-label pairing by (1) and skew adjointness. With no $Y$ factor, only $1,X,X^2$ remain, and the $X^2$ pairing vanishes: substitute $\beta_iX^2=\alpha Y_i$, move $Y_i$, and use closedness to see it equals its reversed pairing. Pairings involving $\alpha$ vanish if the other vector contains $X$; otherwise, apart from pairing directly with $\beta_i$, move one $Y_i$ to $\alpha$ and use (1) to reduce to a beta pairing of the same total degree. This establishes the support statement.

Write the three degree-3 parameters as $p=\langle\beta_2,\beta_2XY_1^2\rangle=\langle\beta_1,\beta_1XY_2^2\rangle, q=\langle\beta_2,\beta_2X^2Y_1\rangle, t=-\langle\beta_1,\beta_1X^2Y_2\rangle$. Directly using the preceding transfers gives the two high blocks in the ordered spanning list:
```
degree 0 versus degree 3 (2 x 6):
[ 0  0  p  0  q -t ]
[ 0  p  0  q -t  0 ]

degree 1 versus degree 2 (6 x 7):
[-q  t  0  0  0  0  0 ]
[ 0  0  0  0 -p  0 -q ]
[ 0  0  0 -p  0 -q  t ]
[ 0  0 -p  0  0  t  0 ]
[ 0 -p  0 -q  t  0  0 ]
[-p  0 -q  t  0  0  0 ]
```
For complete independent arithmetic reproducibility, the [exact linear checker](../sims/check_rank3_radical10.py) enumerates all 300 alternating pairing coordinates on this formal span, imposes all skew-adjoint equations, finds 287 independent constraints, and back-substitutes every pairing to check the support and both blocks. Thus no extra unproved module classification is used.

If $p=q=t=0$, only pairings touching the two degree-zero vectors remain. Their alternating Gram matrix has rank at most 4. Because the vectors span a nondegenerate space, $\dim W_1\le4$, so $l\ge s-2$.

If $(p,q,t)\ne(0,0,0)$, the two displayed blocks have ranks 2 and 5. This follows by the indicated minors: for the first block use columns (1,2), (3,4), or (4,5) (zero-based), according as $p\ne0$, $p=0,q\ne0$, or $p=q=0$. For the second use respectively rows/columns (1,2,3,4,5)/(0,1,2,3,4), (0,1,2,4,5)/(0,2,3,5,6), or (0,2,3,4,5)/(1,3,4,5,6). Their determinants are nonzero in $\mathbf F_3$ for the specified cases, checked exactly in [Lean](../sims/Rank3RadicalClosure10.lean). Higher-degree vectors have zero mutual pairings, so these independent cross blocks give a nondegenerate alternating minor of size 14, irrespective of lower-degree pairings. Therefore $l\le s-7$. Also $\operatorname{rank}X\ge2$: if $q$ or $t$ is nonzero then $X^2\ne0$; if $p\ne0$ and $\operatorname{rank}X\le1$, the commuting nilpotent $Y_1$ kills the invariant image of $X$, contradicting $XY_1^2\ne0$. Hence $\operatorname{rank}J_x\ge2$ as well.

This proves the **rank gap**: every surviving triple has $s-l\le2$ or $s-l\ge7$, with $\operatorname{rank}J_x\ge2$ in the latter case.

## 3. All surviving triples high: an absolute remainder bound

If there are no surviving triples the rank-three contribution is zero. Otherwise suppose all are high. Necessarily $s\ge7$. The induced action on $W$ of the fixed quotient direction $x$ does not depend on its lift, since $A$ acts trivially on $W$. Thus every lift has $\operatorname{rank}J_x\ge2$. There are at most $3^{2s+1}$ choices of the $x$-lift modulo $Z$. Each $y_i$-lift commuting with this $x$ has at most $|C_A(x)|/3\le3^{2s-1}$ choices, since its vector is fixed by $S_x$. Ignoring other conditions gives at most $3^{6s-1}$ tuples. Every surviving coefficient has magnitude at most $3^{(s-7)^2}$. With projection factor $3^3$, the entire rank-three contribution $R$ satisfies
$$
 |R|\le3^{(s-7)^2+6s+2}<3^{(s-1)^2+9}qquad(s\ge7),
$$
the exponent difference being $6(s-7)+1$. All smaller-rank contributions vanish modulo $3^{s^2}$. Since $(s-1)^2+9<s^2$ at $s\ge6$, this gives the theorem in this case.

## 4. A low surviving triple forces a small central-product core

Otherwise take a surviving triple with $l\ge s-2$, and let $L=C_A(g_1,g_2,g_3)\cong P_l$. Every element of $A$ acts on $L$ by a central character (because $A'=Z$); that action is inner on $L$ by nondegeneracy. The chosen three lifts centralize $L$ and together with $A$ generate $H$. Thus $L\lhd H$ and
$$
 H=L*G_0,\qquad G_0=C_H(L),\qquad |G_0|=3^{2(s-l)+5}\le3^9.
$$
Use the A5 stabilization polynomial, written $\Phi_{G_0}(Y)=\sum_j(-1)^jF_jY^j$ with nonnegative integers $F_j$:
$$
 a(G_0*P_l)=(-1)^l3^{l^2}\Phi_{G_0}(3^{2l}).
$$
The pure-action specialization of A10's coefficientwise rebase identity gives $3^{j^2}\mid F_j$ (indeed $F_j/3^{j^2}$ counts exponent-three extraspecial $P_j\le G_0$ with cyclic centralizer in $G_0$, containing the designated line; the $j=0$ case is interpreted as $P_0=Z$). It applies by taking a central product with an auxiliary extraspecial base: all elementary quotient preimages have class at most two and the faithful actor action is trivial. Thus each degree-$j$ term after stabilization is divisible by $3^{(l+j)^2}$.

Furthermore $F_0\in\{0,1\}$, and if $F_0=1$ the polynomial is constant. For class at least three, this follows from A5's recurrence $\Phi_G=-Y\sum\Phi_{L_g}$; for class at most two, it follows from the root subgroup monomial formula (zero if its centre has rank at least two). The same recurrence and $F_0\le1$ show $F_1\le3^{\log_3|G_0|-2}\le3^7$, since the normalized external root cosets are at most $3^{\log_3|G_0|-2}$. The class-at-most-two formula also gives this bound (here $|G_0|\ge3^5$).

For $l=s$, every term is divisible by $3^{s^2}$. For $l=s-1$, all positive-degree terms are so divisible, and a nonzero constant term instead gives valuation $l^2$, below the band. For $l=s-2$, terms of degree at least 2 are divisible by $3^{s^2}$; if there is a constant term it alone gives valuation $l^2$. Otherwise the only remainder term has magnitude at most
$$
 3^{l^2+2l+7}<3^{(l+1)^2+9}=3^{(s-1)^2+9}.
$$
In every case either the remainder vanishes or its valuation is smaller than the target. This completes the proof.

## Scope and reproducibility

This is a new elementary-centre normal-closure result at index 81. It does not settle a cyclotomic closure, larger closures, or groups having no sufficiently large extraspecial subgroup. No original-Wang count changes. The two cited earlier mathematical inputs retain their original review status. The new finite calculation is covered by an exact Python elimination and six strict Lean declarations (standard axioms only); the group-theoretic argument is analytic. CI is push-triggered on the reusable agent branch only.
