# Near-seven-ninths rigidity and a two-power residual reduction

**Agent 9, 7 December 2026. Author-level new companion; independent review requested.** The [exact infimum proof](exact-infimum-agent9.md) determines $I=7/9$. This manuscript addresses the separate asymptotic question and equality boundary. It neither claims to determine $L$ nor adds an original-solution count.

## Results

Let $C$ be a nonempty proper subset of a cyclic group of order $t\mid p-1$ in an odd prime field, with trivial multiplicative stabilizer, and let its reduced indicator have degree $t-h$. Write
$$
 e=t-4h,\quad w=2e-h,\quad \epsilon=\begin{cases}1&t=p-1,\\0&t<p-1.\end{cases}
$$
Suppose $w\ge0$, $e>11w+14$. Complement $C$ if necessary, put $b=|C|\le v=t-b$, $u=v-b$, and $k=e+u-h$.

**Rigidity theorem:**
$$
 \boxed{e-2w\le k\le e+w/2.}
$$
Thus any sequence of primitive near-$7/9$ indicators with $e\to\infty$, $w/e\to0$, has $u/e\to2$ and $b/t\to7/18$. At exact ratio $7/9$ and $e>14$, necessarily $e$ is even, $t=18r$, $h=4r$, $u=4r$, $b=7r$, $v=11r$, where $r=e/2$.

More generally the surviving near-boundary band admits two reciprocal differential residuals of degrees at most $5w/2$ and $3w$, and one logarithmic Wronskian residual of degree at most $5w$ (§5). At exact boundary they are nonzero constants. For proper quotients $t<p-1$, this gives a scalar rational recurrence, independent of $p$ before reduction, with a primitivity argument forcing its parameter $r$. An exact gcd test of its two consecutive forbidden coefficients rules out every proper primitive equality at $t=18r,\ 8\le r\le200$, **for all primes**, not just bounded characteristic. No claim is made for larger $r$ or all full-group boundary cases.

## 1. Generalized differential reduction

Use the primitive factorization and moment argument in §§1–2 of [exact-infimum-agent9.md](exact-infimum-agent9.md). Here $h=2e-w>e$, $t=9e-4w$. The complementary monic factors are $F_0=X^b+P_0,G_0=X^v+Q_0$ with product $X^t-1$; Newton identities give exact degrees $a=b-h$ and $v-h$, and nonzero constants. With $R=Q_0+X^uP_0$, $\rho=\deg R=v-2h=(e+u)/2$, the same square completion gives
$$
 W_0=2X^uP_0-R,\quad S_0=R^2+4X^u,\quad W_0^2=S_0+4X^vR,
$$
$$
 J=2R DW_0-(vR+DR)W_0,\quad W_0J=R DS_0-(vR+DR)S_0,\quad D=X\,d/dX.
$$
The right leading multiplier is $-2h\ne0$, so $\deg J=k=e+u-h\ge0$, $u\ge h-e>0$. As before,
$$
 J=vR^2-RDR+2X^uT,\quad
 T=(2u-v)RP_0+2RDP_0-P_0DR,\quad K=(T-v+2u)/3.
$$
The degree of $T,K$ is exactly $e$; $R(0)\ne0,\ K(0)=0$.

**New useful observation:** the argument giving $b>u$ does not require the stricter numerical range below $7/9$. The product identity gives $RP_0\equiv-1\pmod{X^{\min(b,u)}}$, hence $DR\equiv KR,\ DP_0\equiv-KP_0$ at that precision. If $b\le u$, then the nonzero polynomial $DP_0+KP_0$ has exact degree $b-h+e<b$ yet is divisible by $X^b$, impossible. Thus $b>u$ and both congruences hold modulo $X^u$.

Normalize $r_0=R/R(0)$, $A=R(0)P_0$, $\alpha=R(0)^{-2},\beta=R(0)$. Put $m=u-\epsilon,\ n=e+\epsilon,\ \lambda=2v-m=t+\epsilon,\ \nu=n-\lambda=e-t=-4h$ (scalar equations in $\mathbb F_p$). Then
$$
 r_0A+1=\alpha X^uA^2-\beta X^b r_0,\quad
 Dr_0\equiv Kr_0,\ DA\equiv-KA\pmod{X^u}.
$$
As in the exact proof, for $j<u$, the coefficient multiplier $2v-j=t+u-j$ is nonzero except $j=u-1$ in the full group. Since $m-k=e-w-\epsilon>0$, this yields
$$
 r_0^2=B+X^m Q,\quad B(0)=1,\ \deg B=k,\ \deg Q=n,\quad
 J=R(0)^2J_0/2,\ J_0=2vB-DB.
$$
The leading coefficient of $J_0$ is $j_*\operatorname{lc}(B)$, $j_*=2v-k=5h$, nonzero in the field. Indeed $5h<2t$, and in the full group $5h-(t+1)=e-w-1>0$; similarly $J_0(0)=2v\ne0$ as $u>1$. The differential equations now read
$$
 DB-2KB=X^m E_0,\qquad \deg E_0=w+\epsilon,\quad E_{0,*}=-2K_*B_*\ne0,
$$
$$
 DQ-\lambda Q=4\alpha X^\epsilon(v-2u+3K),\qquad
 B(DQ-\lambda Q)=8\alpha t X^\epsilon B-6\alpha X^\epsilon J_0-6\alpha X^u E_0. \tag{1}
$$
The equations follow by expansion of $J$, using $2KB=DB-X^mE_0$. In particular $\nu B_*Q_*=-6\alpha E_{0,*}$, with $\nu\ne0$.

Put $s=b-m,\ l=\min(m,s),\ d=m-l$. We have $s>0$. As in the exact proof, expansion of $W_0J$ gives $AJ_0/2=(3K-v)r_0-2Dr_0$. The polynomial $H_0=(2BDr_0-DBr_0)/X^m$ satisfies $H_0r_0=(J_0-\lambda B)Q+BDQ$ and $ABJ_0=-r_0J_0-X^m(3E_0r_0+2H_0)$. Multiply by $r_0$, add $BJ_0$, divide by $X^m$ and use the exact product identity:
$$
 (3J_0-2\lambda B)Q+2BDQ+3E_0r_0^2
 =-\alpha X^\epsilon BJ_0 A^2+\beta X^s BJ_0 r_0.
$$
Reduce modulo $X^m$, using $BA^2\equiv1$, $r_0^2\equiv B$ and (1). We obtain the exact definition of a polynomial $W$:
$$
 V=3Q-11\alpha X^\epsilon,\quad L_0=-16\alpha t X^\epsilon-3E_0,\qquad
 J_0V-BL_0=X^l W. \tag{2}
$$
The degree of $W$ is $D_W=k+n-l=\max(w+2\epsilon,(5k-4e+w)/2)$, and $W_*=-18\alpha E_{0,*}j_*/\nu$.

For reference the other degree formulas are
$$
 u=e+k-w,\quad b=(8e-3w-k)/2,\quad
 a=(4e-w-k)/2,\quad \rho=(2e+k-w)/2.
$$
The nonzero differential remainders $(DA+KA)/X^u,(Dr_0-Kr_0)/X^u$ have exact nonnegative degrees
$$
 q_A=(4e+w-3k)/2,\quad q_R=(2e+w-k)/2,\quad
 q_A+q_R=3e+w-2k,\quad a-e=q_R-w. \tag{3}
$$

## 2. Reciprocal identities and first-order equation

Let $x=1/X,\ \delta=x\,d/dx$. Normalized reciprocal of a polynomial of exact degree $d$ means $x^d F(1/x)/F_*$. Let $f,g,E,U_1$ denote these reciprocals for $B,J_0,E_0,W$. They have constant 1, $\deg f=\deg g=k,\ g=f+\delta f/j_*$, $\deg E\le w+\epsilon,\ \deg U_1\le D_W$. Write $S,R_1,P,C_1$ for the corresponding reciprocals of $A,r_0,Q,K$; $S$ has exact degree $a$, since $A(0)=-1$. With $\gamma=1/K_*$, reversal gives the **exact** identities
$$
 f C_1=E+(\gamma/2)x^e(k f-\delta f),\qquad
 C_1=P-\delta P/\nu-\gamma(v-2u)x^e/3. \tag{4}
$$
The leading degrees in the two product identities of §1 give
$$
 R_1\equiv S^2,\quad P\equiv S^4\pmod{x^h}.
$$
The normalized reciprocals $N_A,N_R$ of the differential remainders have degrees at most $q_A,q_R$, constants 1, and
$$
 N_A=C_1 S+\gamma x^e(aS-\delta S),\qquad
 N_R=C_1 R_1-\gamma x^e(\rho R_1-\delta R_1).
$$
Since $h>e$, this yields
$$
 N_A\equiv(1-4\delta/(5\nu))S^5,\quad
 N_R\equiv(1-4\delta/(6\nu))S^6\pmod{x^e}. \tag{5}
$$

We give the generalized first-order equation, including its precision. Write (2) as $3J_0Q=M+X^lW$, $M=11\alpha X^\epsilon J_0+L_0B$. Apply $D-\lambda$, multiply by $BJ_0$, and use (1). The resulting identity is $F_1=-X^lH_1$, with
$$
\begin{aligned}
 F_1&=B(((D-\lambda)M)J_0-MDJ_0)
 -(24\alpha t X^\epsilon B-18\alpha X^\epsilon J_0)J_0^2,\\
 H_1&=B(((l-\lambda)W+DW)J_0-WDJ_0)
 +18\alpha X^{u-l} E_0J_0^2.
\end{aligned}
$$
Thus $\deg H_1\le3k+w+\epsilon-l$. Dividing its reciprocal by the reciprocals of $B,J_0$ gives precision
$2k+D_W-(3k+w+\epsilon-l)=e-w$. Reversal and the leading coefficient of $W$ give
$$
 \nu U_1-\delta U_1+U_1\delta g/g-\nu E g/f\equiv0\pmod{x^{e-w}}.
$$
For $q=fU_1/g$, using $g=f+\delta f/j_*$, we get
$$
 \boxed{\delta q\equiv(\nu-j_*)q+j_*U_1-\nu E\pmod{x^{e-w}}.} \tag{6}
$$
Here $\nu-j_*=-9h=w-2t$ in the field. For $p=Gt+1$, the only possible resonant positive coefficient indices below $e-w$ are $w+2$ if $G=1$, $w+1$ if $G=2$, none if $G\ge3$. All others are uniquely determined by the coefficients of $U_1,E$. Set $D_0=\max(D_W,w+2)$. Whenever $D_0<e-w$, the truncation $q$ is represented by a polynomial $N$ with constant 1 and degree at most $D_0$; (6) is then exact if its terms have degrees below that precision.

Reversal of (2) also gives $U_1\equiv gP\pmod{x^{e-w}}$ (the subtracted terms have degree at most $k+w+\epsilon$, versus $k+n$). Therefore, at this same precision,
$$
 qN_A\equiv E S^5,\qquad qN_R\equiv E S^6. \tag{7}
$$
This follows from $q\equiv fP,\ fC_1\equiv E,\ P\equiv S^4,\ R_1\equiv S^2$.

### Diagonal inverses

For $0\le i<e$, both $5\nu-4i$ and $6\nu-4i$ are nonzero. Full group: $\nu=e+1$ in the field and the positive integer representatives are less than $p$. Proper group: $\nu=-4h$. The absolute values $40e-20w+4i$ lie strictly between $4t+4$ and $5t$; $48e-24w+4i$ strictly between $5t+5$ and $6t$. No multiple of $p=Gt+1,\ G\ge2$, can lie in these intervals: if the product of its multiplier with $G$ is at most 4 or 5, respectively, the multiplier itself is at most 4 or 5; otherwise the multiple is at least $5t+1$ or $6t+1$. These inequalities use $e>11w+14$. Thus whenever $q_A,q_R<e$, define polynomials $T_5,T_6$ by applying the diagonal inverse operators in (5) to $N_A,N_R$. They preserve exact degrees, have constant 1, and
$$
 S^5\equiv T_5,\qquad S^6\equiv T_6\pmod{x^e}. \tag{8}
$$

## 3. Exclude high imbalance and exact small product

If $2k>2e+w$, then $q_A+q_R<e$. Equation (8) makes $5T_5\delta T_6-6T_6\delta T_5$ zero by degree. At each root over an algebraic closure, multiplicities satisfy $5m_6=6m_5$ in the field, hence as integers since their difference has absolute value at most $6(q_A+q_R)<6e<p$. Therefore $T_5=H^5,T_6=H^6$ for $H=T_6/T_5\in\mathbb F_p[x]$, $H(0)=1,\ j=\deg H\le q_A/5$. Equation (8) implies $S=H+x^e V_1$; $a-e=q_R-w>\epsilon$ by (3), $3k\le4e+w$, and $e>11w+14$. In particular $\deg V_1=a-e$. Expanding $S^4$ modulo $x^h$,
$$
 P\equiv H^4+4x^e H^3 V_1\pmod{x^h}.
$$
Both sides have degree less than $h$ because $4j<e,\ 3j+a-e<e-w$ follow from $q_A+q_R<e$. Thus equality is exact; its right degree exceeds $e+\epsilon=\deg_{\rm bound}P$. Contradiction. This proves $k\le e+w/2$.

**New root-order obstruction.** If $k+D_0<e-w$, then $fU_1=Ng$ exactly by degrees and (6) is exact. Substitution of $g=f+\delta f/j_*$ into (6) yields
$$
 N\delta f=j_*(U_1-N)f,\qquad
 \delta N-N\delta f/f=\nu(N-E). \tag{9}
$$
Suppose $f$ has a root $z$ in an algebraic closure of multiplicity $a_0\ge1$. It is nonzero and $a_0<p$. The first equation forces $N(z)=0$; let its multiplicity be $b_0\ge1$, also $<p$. Equation (4) gives the exact order $a_0-1$ of $E$ at $z$: the $\delta f$ term has that order while the others have order at least $a_0$. In the second equation of (9), if $b_0<a_0$ the left order is $b_0-1$ (nonzero leading multiplier $b_0-a_0$), while the right order is at least $b_0$. If $b_0>a_0$, the left order is $b_0-1>a_0-1$, the right exactly $a_0-1$. If $b_0=a_0$, the leading derivative terms cancel and left order is at least $a_0$, again impossible. Thus $f$ has no roots, so $k=0$.

We exclude $k=0$ throughout our range. Then $B=1,\ m=e-w-\epsilon,\ \rho=e-w/2$, and $r_0^2\equiv1\pmod{X^m}$ gives $r_0=1+X^m T_0$, $\deg T_0=w/2+\epsilon<m$ (exact, and $w$ even). Moreover $Q=2T_0+X^mT_0^2$, $K$ has no coefficients below $m$. If $\epsilon=0$, (1) at $1\le j\le\deg T_0$ gives $2(j-t)[X^j]T_0=0$; hence $w=0$. If $\epsilon=1$, (1) at $2\le j\le\deg T_0$ gives $2j[X^j]T_0=0$, again $w=0$. In the latter case $r_0=1+c_{e-1}X^{e-1}+c_eX^e$. At degree $e-1$, $DQ$ has coefficient $(e-1)c_{e-1}^2$ and the right side of (1) vanishes (since $K$ starts at degree $e-1$); thus $c_{e-1}=0$. In both cases $r_0=1+c_eX^e,\ u=e,\ b=4e,\ a=2e$. The product identity gives $A\equiv-1\pmod{X^e}$, and comparison at degrees $e+1,\dots,2e-1$ gives zero coefficients of $A$ there. Hence $F_0=X^{4e}+P_0$ is a polynomial in $X^e$. Since $e\mid t=9e$, the nontrivial order-$e$ subgroup stabilizes its root set, contradicting primitivity. We conclude
$$
 k+D_0\ge e-w.
$$

## 4. Exclude intermediate-low imbalance

The last inequality implies $s<m$: otherwise $5k\le4e+w+4\epsilon$ and $D_0=w+2$, forcing $e\le11w+10+4\epsilon$, contrary to hypothesis. Now $D_W=(5k-4e+w)/2$, and in fact $D_W>w+2$; if not, $k\ge e-2w-2$ implies $2D_W\ge e-9w-10>2w+4$. Thus $D_0=D_W$.

Suppose $k<e-2w$. Then
$$
 q_A+D_W=k+w<e-w,\qquad q_R+D_W=2k-e+w<e-w.
$$
In particular $N,T_5,T_6$ exist with degrees below the needed precision. By (7) and (8) both equalities are exact:
$$
 N N_A=E T_5,\qquad N N_R=E T_6. \tag{10}
$$
Degree preservation of the diagonal operators and additivity give $\deg N=\deg E\le w+\epsilon$. By (10), for $j=5,6$,
$$
 (4/(j\nu))N\delta T_j=(N-E)T_j.
$$
Every root of $T_j$ is a root of $N$, by taking orders (all roots nonzero, multiplicities $<p$). The rational function $5\delta T_6/T_6-6\delta T_5/T_5$ is zero modulo $x^e$ by (8); over the algebraic closure its denominator divides the squarefree product of the roots of $N$ and its numerator degree is at most that denominator degree, at most $w+\epsilon<e$. The denominator is a unit at zero. Thus this rational function is identically zero. As before the multiplicity relation is integer equality, since $q_A,q_R<e$ and $6e<p$. It follows $T_5=H^5,T_6=H^6$, now using $j=\deg H\le q_R/6$.

Again $S=H+x^e V_1,\ \deg V_1=a-e>\epsilon$, and $P\equiv H^4+4x^e H^3 V_1\pmod{x^h}$. This time the degree estimates follow from $5k>4e+w+4\epsilon$ (because $s<m$): $q_R<(2/3)e$, hence $4j<e$, $3j+a-e\le(3/2)q_R-w<e-w$. Also $a-e\ge(e-2w)/3>\epsilon$ by $q_A\ge0$. Therefore exact equality and the same degree contradiction. This proves $k\ge e-2w$, completing the rigidity theorem.

## 5. Low-degree residual system

Within the surviving interval, $D_W=(5k-4e+w)/2>w+2$, and $D_W,q_A,q_R<e-w$ by $e>11w+14$. Define $N,T_5,T_6$ as above. Equations (7),(8) give exact residuals
$$
 N N_A-E T_5=x^{e-w}P_5,\quad
 N N_R-E T_6=x^{e-w}P_6,\quad
 5T_5\delta T_6-6T_6\delta T_5=x^e Z,
$$
where $\deg P_5\le k-e+2w\le5w/2,\ \deg P_6\le2(k-e+w)\le3w,\ \deg Z\le5w$; zero polynomials are allowed. Eliminating the common logarithmic derivative gives the exact identity
$$
 x^w ZN=(30\nu/4)(P_5 T_6-P_6 T_5). \tag{11}
$$
These are algebraic restrictions with error degrees linear in the distance from the boundary, rather than in the quotient order. No analytic exclusion of the whole surviving interval is claimed.

At $w=0$, we have $k=e,\ u=2e,\ t=9e$, $e$ even (as $b=7e/2$ integral). Put $r=e/2>7$; $D_W=q_A=q_R=r,\ h=4r$. All of $P_5,P_6,Z$ are nonzero constants. For if either $P_j=0$, degree comparison gives $\deg N=\deg E\le1$, so the other residual is zero too by $r+1<e$. The argument after (10) gives a contradiction (the required power degree bounds hold at $k=e,w=0$). Therefore all of $N,N_A,N_R,T_5,T_6$ have exact degree $r$, and the Wronskian leading coefficient $Z=-r T_{5,*}T_{6,*}\ne0$.

Write $C_j=jhP_j$; (10) with residual becomes
$$
 N\delta T_j+jh(N-E)T_j=C_j x^{2r},\qquad j=5,6.
$$
Consequently $ZN=5C_6 T_5-6C_5 T_6$. Define $Y=(5C_6/Z)T_5,\ Z_1=-(6C_5/Z)T_6$; then $N=Y+Z_1$. Top degree gives $C_j=(r+jh)N_*T_{j,*}$, hence $Y_*=-125N_*, Z_{1,*}=126N_*$. Eliminating the monomial between the two derivative equations gives the exact linear relation
$$
 \delta Y/5+\delta Z_1/6+h(N-E)=0,\quad
 \delta Y=-5\delta N-30h(N-E).
$$
Using $5Y\delta Z_1-6Z_1\delta Y=30[N\delta N+h(N-E)(6N-Y)]$ and its leading coefficient $15750rN_*^2$, we obtain
$$
 N\delta N+h(N-E)(6N-Y)=525rN_*^2x^{2r}. \tag{12}
$$
All scalars used here are nonzero where divided (in particular $p\ge18r+1>126$). This is an exact scalar two-polynomial reduction even for the full group, with $\deg E\le\epsilon$.

## 6. Proper-quotient scalar recurrence and all-prime exclusion

For the proper quotient $E=1$, let $B_1=N-1$, $\ell=\operatorname{ord}_{x=0}B_1$ (between 1 and $r$). Let $\mathcal J$ denote the Euler antiderivative with zero constant term: it divides coefficient $i$ by $i$, valid in the degrees used. Then $Y=Y(0)-5B_1-30h\mathcal J B_1$. Comparing the lowest coefficient in (12) gives $Y(0)=6+\ell/h$. Therefore (12) is precisely
$$
 (\delta-\ell)B_1+B_1(\delta B_1+11hB_1+30h^2\mathcal J B_1)
 =525r B_{1,*}^2 x^{2r}. \tag{13}
$$
For indices below $2r$ except $\ell$, (13) determines the next coefficient from earlier ones. By induction only multiples of $\ell$ occur; $\ell\mid r$. The same holds for $Y,Z_1,T_5,T_6$ (their constants are allowed). Then $S\equiv T_6/T_5\pmod{x^{2r}}$ has only multiples of $\ell$ below $2r$. Since $P\equiv S^4\pmod{x^{4r}}$, $\deg P\le2r$ in a proper quotient, and $\ell\mid2r$, we have $P\in\mathbb F_p[x^\ell]$. The unique unit fourth root modulo $x^{4r}$ also belongs to this subring, so $S$, of degree $3r<4r$, does as well. Reversing $A$ (degree $3r$), $F_0=X^{7r}+P_0$ is a polynomial in $X^\ell$. Since $\ell\mid t=18r$, primitivity forces $\ell=1$.

Scale $x$ so the coefficient of degree 1 in $B_1$ is 1. This preserves (13), including its monomial leading term. Hence for $n=r$, the coefficients $b_i$ through $2n-1$ are uniquely the reductions of rational numbers
$$
 b_1=1,\qquad
 b_i=-\frac{1}{i-1}\sum_{j=1}^{i-1}\frac{(j+20n)(j+24n)}j\,b_jb_{i-j}\quad(2\le i<2n). \tag{14}
$$
The rational denominators have prime factors at most $i-1$, inductively. Since $p\ge36n+1$, the reductions are legitimate. The necessary condition is $b_n\ne0$, $b_{n+1}=\dots=b_{2n-1}=0$ in $\mathbb F_p$.

A very cheap all-prime certificate suffices in many cases: the gcd of the integer numerators of $b_{n+1},b_{n+2}$ (use only $b_3$ for $n=2$) must have a prime factor exceeding $36n$. [Exact standard-library Python checker](sims/check_boundary_recurrence9.py) computes these fractions and strips all prime factors at most $36n$ by a sieve and exact division. For $8\le n\le200$, every residual gcd is 1, so no such prime exists. Local run:
```
python3 sims/check_boundary_recurrence9.py --lo 8 --hi 200
n=8..200; checked=193; unresolved=0
PASS: each gcd has no prime divisor >36*n
```
This excludes all proper primitive $d=7/9$ at $144\le t\le3600$ compatible with the theorem, with no bound on $p$. It does not duplicate the old below-$7/9$ searches and is not an asymptotic proof.

## Verification and remaining work

[NearBoundary9.lean](NearBoundary9.lean) kernel-checks 14 scalar declarations with Lean 4.36.0-rc2, standard axioms only: exact degrees, full/proper diagonal ranges, high/low degree bounds, root-order integer incompatibility, and final residual bounds. The polynomial and valuation arguments are analytic; not a full Lean formalization. Independent review requested. The key next target is (11) for $w/e\to0$, or (13)/(14) at $w=0$ beyond the finite gcd range, or the full-group system (12) with linear $E$. Determining $L$ requires control of growing quotients and ratios tending to the boundary, not just fixed equality. Exact $I=7/9$ remains author-level pending independent review; this companion does not modify that count.
