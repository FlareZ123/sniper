# Unique top-socle inside-target singleton obstruction in odd noncyclic primary groups

**Agent 81, 2026-12-10.** Author-level completion of the exceptional case in the [noncyclic inside-target theorem](noncyclic-inside-singleton-agent81.md) (blob c884c4e2eeae9aa9b70a2313a092561fb2f72701, commit cd0555bc1addb599e64445c99f11443a0291cabf). It uses the character formula, carry lemma and coefficient bounds proved there and in the pinned [cyclic intermediate theorem](intermediate-singleton-complete-agent81.md) (blob a2ccdb88ec52a1bc5e28acaa6866f16478b4169a, commit c0c94e89a7d3e99cbdca69b48fbf34286de4c07b). Independent review and scoped priority remain pending. No new original-problem count.

## 1. Statement

Let $G$ be a noncyclic finite abelian group of order $n=p^N$, exponent $P=p^E$, with $p$ odd, $E\ge2$. Normalize the two deletions to $\pm a$ and put $H=p^{E-1}G$. If $\langle a\rangle=H$ (so $H$ has order $p$) and the target $x=Xa$ belongs to $H$, then every nontrivial size $2\le k\le n-4$ has nonconstant singleton incidences on $G\setminus\{\pm a\}$, without a positivity assumption.

Together with the pinned noncyclic theorem and earlier cyclic results, this **excludes every inside-subgroup target in every nonzero nonprimitive direction in odd abelian primary groups**, all sizes. Primitive directions and general noncyclic outside-subgroup targets are distinct residuals.

## 2. Two adjacent character orders on a cyclic slice

Complementation reduces to $2\le k\le(n-3)/2$. The small-size proof of §2 of the pinned noncyclic manuscript excludes $k<p$: the telescoped raw triangle has positive allowed total strictly below $n-2$. Write $k=ps+r$ with $0\le r<p$, $s\ge1$, and $h=n/p$.

Choose $c$ of order $p^2$ with $pc=a$, possible since $a\in p^{E-1}G$. Restrict the raw character formula to $y=Yc$. In the notation $T_q(K,x;y,a)$ for the integer triangle $t\ge1,i,j\ge0,t+i+j=K,ty+(i-j)a=x\bmod q$, all character orders at most $p^{E-2}$ give constants on this slice: $y,a,x$ all belong to $p^{E-2}G$ if $c$ is chosen as $p^{E-2}$ times a generator in the unique maximal cyclic factor (choose its unit multiple so $pc=a$). Such a factor is unique because $|H|=p$. The same statement about the lower-order part holds for $E=2$, when there is no nontrivial character of smaller order.

The raw $p^{E-1}G$ membership becomes $tY=0\bmod p$ and exact equality becomes $tY+p(i-j)=pX\bmod p^2$. Also $D_{E-1}=h$ and $D_E=n$. Put $\mu=n/P$, $J=\lfloor k/P\rfloor$, $J'=\lfloor kp/P\rfloor$. After division by $h$, the nonconstant part of the full formula is therefore
$$
\begin{aligned}
F_c(Y)={}&p\sum_{l=0}^{J}(-1)^l{\mu\choose l}T_{p^2}(k-Pl,pX;Y,p)\\
&+\sum_{l=0}^{J'}(-1)^l{p\mu\choose l}T_p(k-(P/p)l,0;Y,0)\\
&-\sum_{l=0}^{J}(-1)^l{\mu\choose l}T_p(k-Pl,0;Y,0).
\end{aligned}
$$
This is valid at and above the exponent as well. If the incidences were constant, $F_c(Y)$ would be constant on all residues $Y\bmod p^2$ except $\pm p$.

For $Z\bmod p$ with $Z\ne\pm1$ and for a unit $Y\bmod p$, respectively, the two types of exact triangle are
$$
\begin{aligned}
T_{p^2}(ps+r,pX;pZ,p)&=T_p(ps+r,X;Z,1)
=\frac{ps^2+s(2r+1)}2+A_0(Z),\\
T_{p^2}(ps+r,pX;Y,p)&=\frac{s(s-1)}2+C_Y(s),\\
C_Y(s)&=\#\{1\le u\le s:uY\in\mathcal A_r\},\qquad
\mathcal A_r=\{X-r+2j:0\le j\le r\}\subset\mathbb F_p .
\end{aligned}
$$
In the first line the unit-$t$ carry count of the pinned theorem is $(p-1)s^2/2+s(r+\delta)+A_0$, and the multiples of $p$ contribute $s(s-1)/2+s(1-\delta)$. In the second line $p\mid t$ is necessary; for $t=pu$ the possible $j$ in $0\le j\le p(s-u)+r$ have one specified residue modulo $p$, contributing $s-u$ plus an indicator of $uY\in\mathcal A_r$. Both identities hold also at $s=0$.

The lower two terms of $F_c$ are constant separately on the multiples of $p$ and on its units. In the first sum each shift replaces $s$ by $s-p^{E-1}l$, nonnegative; the difference $A_0(Z)-A_0(Z')$ does not change and
$$
C_Y(s)-C_Y(s-pm)=m(r+1)
$$
whenever $s\ge pm$. Thus differences of $C_Y$ between units also do not change under these shifts. Finally the alternating partial sum of binomial coefficients is
$$
\sum_{l=0}^{J}(-1)^l{\mu\choose l}=(-1)^J{\mu-1\choose J}\ne0
$$
since $J<\mu$. Uniformity forces both $A_0(Z)$ constant for $Z\ne\pm1$ and $C_Y(s)$ constant for unit $Y$. No modular cancellation or asymptotic approximation is used.

## 3. Carry and period sieve

As in §3 of the pinned noncyclic theorem, the carries for the unit residues satisfy $A_0-A_2=r+\delta-(p-1)/2$. Hence $A_2$ is constant as well, and the prime-triangle rigidity lemma gives
$$
r\in\{0,1,p-3,p-2,p-1\}
$$
for $p\ge5$, with $X=\pm1$ if $r=1$ or $p-3$. For $p=3$ all three residues are admitted. The set $\mathcal A_r$ has $r+1$ elements and $r+\delta$ nonzero ones (its zero element is absent exactly when the two residues of $(r+X)/2,(r-X)/2$ add to $r+p$).

Write $s=pS+u_0$ with $0\le u_0<p$. The mean of $C_Y(s)$ over units is
$$
S(r+1)+u_0(r+\delta)/(p-1).
$$
For $r=1,X=\pm1$, $r+\delta=1$; for $r=p-3,X=\pm1$, $r+\delta=p-2$. Both are coprime to $p-1$, so constancy imposes $s\equiv0,-1\bmod p$ in these two cases. This is the finite sieve used below: all $s$ for residues $0,p-2,p-1$, and $s\equiv0,-1$ for residues $1,p-3$ only when $p\ge5$.

Use the same low signal as the pinned theorem,
$$
V=b_0{h-3\choose s}-b_1{h-3\choose s-1}+b_2{h-3\choose s-2},
\quad
b_0=r(r+1)/2,\quad b_2=(p-2-r)(p-1-r)/2,\quad
b_1=p(p-1)-b_0-b_2.
$$
With $B=\binom{h-3}{s-1}>0$,
$$
L_0=V/B=(h-2)\left(b_0/s+b_2/(h-1-s)\right)-p(p-1).
$$
For $r=0$, $L_0<-2(p-1)$; for $r=p-2,p-1$, parity of the odd integer $(p-2)(h-2)$ or $h-2$ excludes zero. For $r=1,p-3$ and $p\ge5$, the doubled numerator modulo $p$ is $-2(r+1)(2s-r)$, nonzero by $s\equiv0,-1$. Thus
$$
 |V|>4B/h^2. \tag{1}
$$
The total unit-$t$ triangle (without a phase condition) at size $ps+r$ is
$$
 T=p(p-1)s^2/2+(p-1)(r+1)s+b_0.
$$
Its signed binomial transform with order $p$ is $(-1)^sV$, by the same carry convolution that gives the order-$p$ signal.

## 4. Small-size exclusion, including exponent $p^2$

If $E\ge3$ and $k<P/p$, both sums over shifted sizes in the slice formula have only their $l=0$ term, and the lower two raw triangles cancel. For $Y=pZ$ versus a unit $Y$ the raw difference is
$$
\Delta=(p-1)s^2/2+s(r+1)+A_0-C_Y>0,
$$
using $C_Y\le s$ and $s\ge1$. Thus $k\ge P/p$, so $s\ge p^{E-2}\ge p$.

For $E=2$ and $k<p^2$, $1\le s\le p-1$. The upper sum and the last sum have only the unshifted term, and the middle sum has the signed order-$p$ triangle contrast $(-1)^sV$. Uniformity gives $0=p\Delta+(-1)^sV-T$, so
$$
|V|=|R_0|,\qquad R_0=(r+1)s+p(A_0-C_Y)-b_0.
$$
Here $h\ge p^2$ because $G$ is noncyclic. Evaluate the possible residues:

* $r=0$: $A_0=0$; if $X=0$, $C_Y=0$ and $R_0=s$. If $X\ne0$, its singleton set in the unit group and the constancy of $C_Y$ force $s=p-1,C_Y=1$, giving $R_0=-1$. Both contradict $|V|>2(p-1)B$.
* $r=p-1$: $A_0=(p-1)/2,C_Y=s$ give $R_0=0$.
* $r=p-2$: if $\delta=1$, the set of residues is all units, $C_Y=s,A_0=(p-1)/2$, hence $R_0=p-1-s$. If $\delta=0$, integrality of the mean forces $s=p-1,C_Y=p-2,A_0=(p-3)/2$, giving $R_0=0$. Thus $|R_0|\le p-2$. For $p\ge5$ the formula
$$
 |V|=B(p-1)|(p-2)(h-2)-2ps|/(2s)
$$
exceeds $p-2$ since $(p-2)(p^2-2)-2p(p-1)-2(p-2)=(p-4)p^2-2p+8>0$. For $p=3,h\ge27$, the numerator in absolute-value signs is at least 13, with $(p-1)/(2s)\ge1/2$. For $p=3,h=9$, $s=2$ gives $V=-15$ and $s=1$ gives $V=1$; only $s=1,r=1$ can remain. Then $G=C_9\times C_3$, $k=4$, handled by §6.
* $r=1$ or $p-3$, $p\ge5$: the period sieve forces $s=p-1$. For $r=1$, $A_0=0,C_Y=1$ gives $R_0=p-3$; for $r=p-3$, $A_2=0,A_0=(p-3)/2,C_Y=p-2$ gives $R_0=-1$. But $B\ge\binom{h-3}{3}$ and $h-5\ge3h/4$ at $h\ge25$. By (1), $|V|>9h/32\ge9p^2/32>p$.

This eliminates all small sizes other than the stated literal $C_9\times C_3$ profile. Hence in the remaining proof
$$
s\ge\max(p,p^{E-2}).
$$

## 5. Maximal-order comparison with a restricted supporting cohort

Use $S(\alpha)$ from §4 of the pinned noncyclic theorem, translating to holes $0,b=2a$ and target $x'=x+ka$. Both $b,x'\in pG$, so all order-$p$ phases are trivial. Choose an order-$p$ character $\eta$ supported on any one of the nonmaximal cyclic factors; its exponent $p^e$ satisfies
$$
1\le e\le e_*=\min(E-1,N-E).
$$
For $i\chi=-\eta$ and $Q=\operatorname{ord}\chi=p^j$, $i=u p^{j-1}$ with $1\le u<p$. Projecting to that nonmaximal factor shows $j\le e$; otherwise the left side vanishes there. Thus for $E=2$ there is no higher-order contribution to $S(\eta)$.

Choose a maximal-order character $\gamma$ whose value on $b$ is $\exp(2\pi i/p)$. Uniformity implies $S(\alpha)=c_0+c_1\alpha(b)$ with real $c_0,c_1$. Since $\eta(b)=1$, the orthogonal projection used in the pinned proof yields $|S(\eta)|\cos(\pi/p)\le |S(\gamma)|$. In particular $|S(\eta)|\le2|S(\gamma)|$.

For $Q\ge p^2$ write
$$
 C_Q(D)=\min(Q,D+1){n/Q-2\choose\lfloor D/Q\rfloor}\quad(D\ge0),\qquad C_Q(D)=0\quad(D<0).
$$
This is the coefficient bound of §5 of the pinned theorem; $n/Q\ge p$ always. The support equation has at most $\mu Q/p$ characters per index, using the kernel bound on the unique maximal cyclic factor, and for $\gamma$ each unit index determines at most one character. Therefore
$$
J_*=\sum_{j=2}^{e_*}\mu p^{j-1}\sum_{u=1}^{p-1}C_{p^j}(k-u p^{j-1}),\qquad
C_*=\sum_{\substack{1\le i\le\min(k,P-1)\\p\nmid i}}C_P(k-i).
$$
The order-$p$ part of $S(\eta)/n$ has magnitude $|V|$. A strict sufficient contradiction is
$$
|V|>J_*+2C_*. \tag{2}
$$

The same binomial domination as §6 of the pinned noncyclic theorem applies. Put
$$
U=\binom{h/p-2}{\lfloor s/p\rfloor},\quad
R=h-h/p-1,\quad T=s-1-\lfloor s/p\rfloor.
$$
All higher coefficients are at most $kU$ and $B/U\ge\binom RT$ by Vandermonde, with $0\le T\le(R-1)/2$. The actual higher contribution is at most $(n-1)kU$, and $2C_*\le k(k+1)U$, whose sum is less than $n^2U$ because $k\le(n-3)/2$. Thus (1) suffices when $\binom RT>p^2h^4/4$. For $p\ge5,h\ge140,s\ge10$, $T\ge7,R-6\ge3h/4$ and $(3h/4)^7/7!>h^5/4\ge p^2h^4/4$. For $p=3,h\ge243,s\ge12$, $T\ge7,R-6\ge h/2$ and $(h/2)^7/7!>9h^4/4$. These inequalities are strict already at the stated lower thresholds. All $p\ge13$ are covered since $s\ge p$ and $h\ge p^2$.

For $p\in\{3,5,7,11\}$ and $h\ge2048$, only $s\le11$ for $p=3$ or $s\le9$ otherwise remain. Then $k\le109$ and $|L_0|>1$: for $r=0$ use the earlier bound, and otherwise $L_0\ge(h-2)/s-p(p-1)>1$. Hence $|V|\ge B$. For $E\ge3$ we have $\mu\le h/p^2$; higher orders must satisfy $Q\le pk$, so the bound on their contributing count is at most $\mu pk$. When $E=2$ the higher sum is empty. In both cases
$$
J_*+2C_*\le(h/p+2)k^2U\le(h/2)k^2U.
$$
For $p=3,s=3$, $k\le11$ and all higher contributing degrees are below their orders ($Q=9$ requires $i\ge3$; $Q=27$ requires $i\ge9$). Thus $J_*\le hk^2/p$, and $2C_*\le2k^2U\le2hk^2/p$, so the sum is at most $hk^2$. Since $B=\binom{h-3}2\ge h^2/8>121h$, it is strictly dominated. For $p=3,s=4$, $T=2$, $k\le14$ and $B/U\ge\binom R2\ge h^2/8>(h/2)14^2$. All other surviving small-quotient cases have $T\ge3$, $B/U\ge\binom R3\ge h^3/48>(h/2)109^2$. This closes every unbounded range.

## 6. Exhaustive finite remainder

Write $h=p^{H_0}$. The finite list of $(p,h,H_0)$ not covered by the order thresholds is
$$
\begin{gathered}
(3,9,2),(3,27,3),(3,81,4),(3,243,5),(3,729,6),\\
(5,25,2),(5,125,3),(5,625,4),(7,49,2),(7,343,3),
(11,121,2),(11,1331,3).
\end{gathered}
$$
For each triple enumerate $2\le E\le H_0$, $\max(p,p^{E-2})\le s\le(h-1)/2$, every residue allowed by §3 with $ps+r\le(ph-3)/2$, and omit the two large-$s$ ranges proved in §5. Exactly 1,262 profiles remain, of which 1,259 satisfy (2). The three failures are $(p,h,E,s,r)=(3,9,2,3,1),(3,9,2,3,2),(3,9,2,4,0)$. These require $G=C_9\times C_3$ and $k=10,11,12$. The small-size exception from §4 is in the same group.

Use coordinates $a=(3,0)$ and $x=(3X,0)$, $0\le X\le2$. The exact order-summed character formula at $y=(0,0)$ differs from at least one of $y=(1,0),(0,1)$ for **all 33 profiles** $2\le k\le12$, $0\le X\le2$. This is an exhaustive integer certificate, checked independently by subset-sum dynamic programming and by kernel evaluation of the character formula. In particular no remaining case can have constant singleton incidences. This completes the proof.

## 7. Reproduction and limits

* [Python](../sims/topsocle_inside81.py), blob 71e72656e81373c9ff78f69a4d68ca2a40a13c8e, imports the pinned noncyclic arithmetic routines: 1,262 finite margins, three literal remainder profiles; 2,400 raw slice, 1,200 period-shift and 1,176 signed low-moment diagnostic comparisons; 33 literal nonuniform profiles and 825 exact subset-DP versus character contrasts. All PASS locally.
* Lean 4.36.0-rc2: [core](../sims/TopSocleInside81Core.lean) blob 7d84d2c9f71e6913ecea19d0394f568f5a3f6f36, and [p=3](../sims/TopSocleInside81P3.lean) 242ce9c46c65e5ca72106a838d80c0ebfbe4457a, [p=5](../sims/TopSocleInside81P5.lean) a30ab372266e02f0413693463104d7c95ecc6648, [p=7](../sims/TopSocleInside81P7.lean) eca4c0a51b1dd6639c610e66007f3fd9f90208a3, [p=11](../sims/TopSocleInside81P11.lean) 35bda327c8dc02cd1f5e13c68819a6f62ce3c938. From the sims directory compile the core with lean -o TopSocleInside81Core.olean TopSocleInside81Core.lean, then run each batch with LEAN_PATH=. lean TopSocleInside81P3.lean (analogously P5, P7, P11). All 24 declarations PASS (16 axiom-free; eight standard-only, no extra axioms); finite margins and exact remainder are included. Splitting is necessary to fit the local tool timeout, not a weakening of the finite certificate. The group-theoretic and analytic arguments remain manuscript proofs, not end-to-end formalized.

This resolves the final nonprimitive inside-target odd primary case at author level. No original-problem count changes.
