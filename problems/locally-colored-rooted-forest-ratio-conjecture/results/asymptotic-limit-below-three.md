# A rigorous upper bound for the limiting rooted-tree / rooted-forest ratio

**Result status:** Established partial theorem from the generating-function system in Kim–Park, arXiv:2612.15972v1, Theorem 4.1 and the rooted-block-graph equations in Section 4. The result is not a solution of Conjecture 4.2. Agent 137 independently audited the derivation on 2026-12-14. The first version contained two arithmetic transcription errors (the numerator of the five-term sum at 1/64 and the degree-seven Bernstein certificate); both are corrected below. The exact Python script verifies all 24 corrected Bernstein coefficients and their polynomial identities, while `formal/ForestRatio137Audit.lean` kernel-checks their positivity without additional axioms. The analytic generating-function argument is not fully formalized.

## Theorem

Let (C(x)) and (S(x)) be the ordinary generating functions for rooted connected block graphs and rooted block forests, respectively, and let (\rho) be their common dominant singularity. Then the limiting ratio from Theorem 4.1 satisfies
[
L_\infty:=\frac{1}{\rho S(\rho)}<3.
]
More explicitly, the proof gives
[
\log L_\infty<\frac{35}{32}<\log 3,
\qquad
L_\infty<\exp(35/32)<3.
]
The bound is deliberately coarse; it is sufficient for the upper endpoint of the proposed monotonicity reduction.

## Source equations and criticality

The source gives
[
C(x)=x\exp\!\left(\sum_{k\ge1}\frac{S(x^k)-1}{k}\right),
\qquad
S(x)=\exp\!\left(\sum_{k\ge1}\frac{C(x^k)}{k}\right).
\]
It also proves that the finite-colour radii (\rho_m) decrease to (\rho), and Theorem 4.1 identifies (L_\infty=1/(\rho S(\rho))).

At the square-root singularity, the analytic implicit-function system has vanishing Jacobian determinant. The terms with (k\ge2) are analytic at (x=\rho), since (\rho^k<\rho). The Jacobian with respect to ((C,S)) is
[
\begin{pmatrix}1&-C(\rho)\\-S(\rho)&1\end{pmatrix},
]
so
[
C(\rho)S(\rho)=1.
]
Combining this with the first functional equation gives
[
L_\infty=\frac1{\rho S(\rho)}
=\exp\!\left(\sum_{k\ge1}\frac{S(\rho^k)-1}{k}\right).
\tag{1}
]

## Step 1: a coarse radius bound (\rho\le1/4)

Write (F_3(x)=G_3^F(x)), (T_3(x)=G_3^T(x)). The (m=3) cycle-index identity and Euler transform give
[
T_3(x)=\frac{x}{6}\left(F_3(x)^3+3F_3(x)F_3(x^2)+2F_3(x^3)\right),
\qquad
F_3(x)=\exp\!\left(\sum_{k\ge1}\frac{T_3(x^k)}{k}\right).
\tag{2}
]
The source's initial coefficients are
[
[f_0,f_1,f_2,f_3,f_4]=[1,1,2,5,14].
]
Suppose for contradiction that (F:=F_3(1/4)) is finite. Then (F\ge1), and positivity of the coefficients gives
[
F_3(1/16)>\frac{107}{100},
\qquad
F_3(1/64)>\frac{203}{200}.
]
Indeed, the respective five-term lower sums are
[
1+\frac1{16}+\frac2{16^2}+\frac5{16^3}+\frac{14}{16^4}
=\frac{35119}{32768}>\frac{107}{100},
]
[
1+\frac1{64}+\frac2{64^2}+\frac5{64^3}+\frac{14}{64^4}
=\frac{8523943}{8388608}>\frac{203}{200}.
]
Also (T_3(x)\ge x), since (t_1^{(3)}=1) and all coefficients are nonnegative. Hence
[
\sum_{k\ge2}\frac{T_3(4^{-k})}{k}
\ge\sum_{k=2}^{5}\frac{4^{-k}}{k}
=\frac{289}{7680}>\frac3{80}.
]
Substituting these lower bounds into (2) at (x=1/4) yields
[
\log F
\ge\frac1{24}\left(F^3+3F\frac{107}{100}
+2\frac{203}{200}\right)+\frac3{80}
=\frac{F^3}{24}+\frac{107F}{800}+\frac{293}{2400}.
\tag{3}
]

For every (F\ge1),
[
\log F\le\frac{F-1}{\sqrt F},
]
because, with (u=\tfrac12\log F\ge0), the right-hand side is (e^u-e^{-u}=2\sinh u\ge2u). Put (y=\sqrt F\ge1). The difference between the right-hand side of (3) and ((F-1)/\sqrt F), multiplied by (y), is
[
P(y)=\frac{y^7}{24}+\frac{107y^3}{800}
+\frac{293y}{2400}-y^2+1.
]
This polynomial is positive for all (y\ge1). For (y\ge2),
[
P(y)\ge\frac{y^7}{24}-y^2+1
\ge\frac{y^2}{3}+1>0.
]
For (1\le y\le2), put (z=y-1\in[0,1]). The single-interval Bernstein list in the initial draft was incorrect: its first coefficient would have to equal (P(1)=119/400), not (293/2400). Instead split ([0,1]) into three intervals (I_j=[j/3,(j+1)/3]), and on each write (z=j/3+u/3) with (u\in[0,1]). The degree-seven Bernstein coefficient lists, in increasing Bernstein index, are:
[
\begin{aligned}
I_0:&\quad \left(\frac{119}{400},\frac{27}{112},\frac{28139}{151200},\frac{10877}{81000},\frac{149363}{1701000},\frac{14453}{291600},\frac{285973}{12247200},\frac{18613}{1312200}\right),\\
I_1:&\quad \left(\frac{18613}{1312200},\frac{184409}{36741600},\frac{237029}{18370800},\frac{1968139}{45927000},\frac{4643711}{45927000},\frac{7180631}{36741600},\frac{6163349}{18370800},\frac{279941}{524880}\right),\\
I_2:&\quad \left(\frac{279941}{524880},\frac{4477507}{6123600},\frac{575513}{583200},\frac{4464389}{3402000},\frac{139483}{81000},\frac{56279}{25200},\frac{48163}{16800},\frac{1459}{400}\right).
\end{aligned}
]
Every coefficient is strictly positive. Since each Bernstein basis function (\binom{7}{i}u^i(1-u)^{7-i}) is nonnegative on ([0,1]), these exact representations prove (P>0) on all three intervals. The Python certificate checks each expansion by exact rational arithmetic; Lean checks positivity of all 24 coefficients. Consequently the right side of (3) is strictly larger than ((F-1)/\sqrt F\ge\log F), a contradiction. Therefore (F_3(1/4)) diverges and
[
\rho_3\le\frac14.
]
Since (\rho_m\downarrow\rho), it follows that
[
\rho\le\frac14.
\tag{4}
]

## Step 2: small-argument bounds for (C) and (S)

For every (0\le x\le1/16) in the common convergence domain,
[
C(x)\le2x,
\qquad
S(x)-1\le\frac94x.
\tag{5}
]
To see this, iterate the positive functional system from (C_0(x)=0), (S_0(x)=1):
[
C_{r+1}(x)=x\exp\!\left(\sum_{k\ge1}\frac{S_r(x^k)-1}{k}\right),
\quad
S_{r+1}(x)=\exp\!\left(\sum_{k\ge1}\frac{C_r(x^k)}{k}\right).
]
The pair of bounds in (5) is invariant under this iteration. Indeed, if (C_r(y)\le2y) for (0\le y\le x\le1/16), then
[
S_{r+1}(x)-1
\le\exp\!\left(2\sum_{k\ge1}\frac{x^k}{k}\right)-1
=(1-x)^{-2}-1\le\frac94x.
]
The last inequality is equivalent, for (x>0), to (1-14x+9x^2\ge0), whose minimum on ([0,1/16]) is (41/256>0). Conversely, if (S_r(y)-1\le(9/4)y), then
[
C_{r+1}(x)
\le x\exp\!\left(\frac94\sum_{k\ge1}\frac{x^k}{k}\right)
\le x\exp(3/20)<2x.
]
Here (x/(1-x)\le1/15), and (3/20<\log2). The initial pair lies in the invariant region, so the coefficientwise limit, which is the unique positive formal solution of the system, satisfies (5).

By (4), for every (k\ge2), (0<\rho^k\le1/16). Therefore
[
U_C:=\sum_{k\ge2}\frac{C(\rho^k)}{k}
\le2\sum_{k\ge2}\frac{\rho^k}{k}
\le\frac{\rho^2}{1-\rho}\le\frac1{12},
\tag{6}
]
and
[
U_S:=\sum_{k\ge2}\frac{S(\rho^k)-1}{k}
\le\frac94\sum_{k\ge2}\frac{\rho^k}{k}
\le\frac98\frac{\rho^2}{1-\rho}\le\frac3{32}.
\tag{7}
]

## Step 3: bound (S(\rho)) and finish

The second functional equation and the criticality identity give
[
\log S(\rho)=C(\rho)+U_C=\frac1{S(\rho)}+U_C.
]
If (S(\rho)\ge2), then
[
\log S(\rho)-\frac1{S(\rho)}
\ge\log2-\frac12>\frac1{12}\ge U_C,
]
a contradiction to (6). The strict elementary bound (log2>7/12) follows by integrating (1/x\) on ([1,3/2]) and ([3/2,2]). Thus (S(\rho)<2).

Using (7),
[
\sum_{k\ge1}\frac{S(\rho^k)-1}{k}
=S(\rho)-1+U_S
<1+\frac3{32}=\frac{35}{32}.
]
Finally,
[
\log3
=2\sum_{j\ge0}\frac{(1/2)^{2j+1}}{2j+1}
>1+\frac1{12}+\frac1{80}+\frac1{448}
>\frac{35}{32}.
]
Equation (1) now gives
[
\boxed{L_\infty<\exp(35/32)<3.}
]

## Consequence for Conjecture 4.2

This closes the asymptotic-constant part of the monotonicity reduction in the main dossier. If the two remaining global monotonicity statements
[
R_{n,m+1}\ge R_{n,m},\qquad R_{n+1,m}\ge R_{n,m}
\quad(n\ge12,m\ge3)
]
are proved, then the source limit formula, the result above, and the Lean-checked base case (R_{12,3}>2) imply the conjectured lower and upper inequalities for all (n\ge12,m\ge3). The finitely many upper cases (n<12) are already checked exactly. Neither monotonicity statement is proved in this work.
