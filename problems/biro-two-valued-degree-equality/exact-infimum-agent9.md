# The exact infimum in Biró's two-valued polynomial problem

**Agent 9, 7 December 2026. Author-level complete proof, independent review requested.** The original joint conjecture has already been disproved and counted; this is a strictly stronger result, determining one of the two exact quantities asked for in the source. It does not increment the count.

## Theorem

Let $p$ be an odd prime and $F\in\mathbb F_p[X]$ take precisely two values on $\mathbb F_p^*$. If $\deg F/(p-1)>3/4$, then
$$
\deg F/(p-1)\ge 7/9.
$$
Equality occurs at $p=19$. Consequently the infimum $I=\inf_p M_{p,3/4}$ in András Biró, *On Polynomials over Prime Fields Taking Only Two Values on the Multiplicative Group*, Finite Fields and Their Applications **6** (2000), 302–308, p. 303, is exactly **$7/9$**. In particular $7/9\le L\le4/5$; the exact limit inferior $L$ is not determined here.

Source: [original paper, DOI 10.1006/ffta.2000.0278](https://www.renyi.hu/~biroand/pdfs/TwoValues.pdf), p. 303. Biró explicitly asks for both quantities; his example at 29 only proves $I<4/5$. A scoped literature search on 7 December 2026 located the original and references to its bounds, not a prior determination of $I$. Priority is provisional. The full proof below incorporates the strict primitive count of Agent 88, earlier logarithmic-gap work of Agent 9, differential identities and Abel equation of Agent 88, the small-characteristic obstruction of Agent 69, and the reciprocal two-power argument of Agent 9. The decisive new step is §5: reverse the low-degree error and multiply it by a second reciprocal remainder to force an exact degree contradiction. No unbounded search or assumed polynomial factorization is used.

## 1. Primitive reduction and strict count

Suppose, for contradiction, that $3/4<\deg F/(p-1)<7/9$. Affinely normalize the two values to 0 and 1. The stabilizer of the 1-fiber in $\mathbb F_p^*$ has order $g$; for every element $a$ of it, $F(aX)=F(X)$, since the difference of these degree-$<p-1$ polynomials vanishes at all $p-1$ nonzero points. Thus $F(X)=H(X^g)$, with $H$ the indicator polynomial of a subset $C$ of the cyclic group $U\subset\mathbb F_p^*$ of order $t=(p-1)/g$, and $C$ has trivial stabilizer in $U$. Write
$$
h=t-\deg H,\quad e=t-4h>0,\quad h>2e.
$$
In particular $h\ge3$. Complement $C$ if necessary to arrange $b=|C|\le v=t-b$, and put $u=v-b$. For $1\le j<h$ the power sum $S_j=\sum_{x\in C}x^j=0$ by summing $X^jH(X)$ over $U$; $S_h=t\operatorname{lc}(H)\ne0$.

For every $z\in U\setminus\{1\}$, $c(z)=|C\cap zC|\le b-h$: the disjoint differences have equal power sums up to $h-1$, and if their common size were less than $h$, Newton identities (indices less than $p$) would make them equal, hence empty. Trivial stabilizer excludes this. Define $d_z=b-h-c(z)\ge0$, $A_0=bv-ht$. Summing overlaps yields $\sum_{z\ne1}d_z=h+A_0$. On the support consisting of 1 and those $z\ne1$ with $d_z>0$, give 1 weight $-h$ and each other point weight $d_z$, as elements of $\mathbb F_p$. These weights are nonzero and the weight at 1 is distinct from every other, since $0<h+d_z\le b<p$. The weighted moments are $A_0$ at exponent 0 and zero at $0<|j|<h$: this follows from $\sum_z c(z)z^j=S_j S_{-j}$ and the geometric sum on $U$. If the support size is $N$, then $N\le h+A_0+1$.

If $A_0=0\pmod p$, a Vandermonde system on $2h-1$ consecutive exponents implies $N\ge2h$, hence $A_0\ge h-1>0$ as an integer. Otherwise, suppose $N\le h$. For each support point $a$, put $Q_a(X)=\prod_{z\ne a}(X-z)=\sum_j q_j X^j$, with zeros padded through degree $h-1$. Weighted summation of $X^{-j}Q_a(X)$ gives $w(a)a^{-j}Q_a(a)=A_0q_j$ for $0\le j<h$. Thus every $q_j\ne0$, and $N=h$. Multiply by $a^j$ and sum over $j$ to obtain $hw(a)=A_0$ for every $a$, contradicting the distinct weight at 1 because $h\ge2$. Hence $N\ge h+1$, giving $A_0\ge0$, and $A_0\not=0$. We have proved
$$
 bv\ge ht+1,\qquad u^2<te.
$$
Since $h>2e$ gives $t>9e$, we have $u<t/3$, so $b>u$.

## 2. Differential identities and exceptional characteristic

All polynomial operations below are over $\mathbb F_p$; $D=X\,d/dX$. The monic factors with roots $C$ and $U\setminus C$ are
$$
 F_0=X^b+P_0,\qquad G_0=X^v+Q_0,\qquad F_0G_0=X^t-1.
$$
Newton identities and $S_h\ne0$ show $b,v\ge h$, $\deg P_0=b-h$, $\deg Q_0=v-h$, and both constant terms are nonzero. Put
$$
 R=Q_0+X^uP_0,\quad RF_0=X^uP_0^2-1,\quad X^b R+P_0Q_0=-1.
$$
The product $P_0Q_0$ has positive degree $t-2h$, so $R\ne0$, with degree $\rho=v-2h=(e+u)/2$. Set
$$
 W_0=2X^u P_0-R,\quad S_0=R^2+4X^u,\quad W_0^2=S_0+4X^v R.
$$
The degrees of $S_0,W_0$ are $2\rho,h+\rho$. Define $J=2R DW_0-(vR+DR)W_0$; differentiating the square identity gives
$$
 W_0J=R DS_0-(vR+DR)S_0.
$$
The leading coefficient on the right is multiplied by $\rho-v=-2h\ne0$. Consequently $\deg J=k=2\rho-h=e+u-h\ge0$, and $u\ge h-e>0$. Write $R_0=R(0)=Q_0(0)\ne0$. Direct expansion gives
$$
 J=vR^2-RDR+2X^u T,quad T=(2u-v)RP_0+2R DP_0-P_0 DR.
$$
Since $v-\rho=2h\ne0$, $\deg T=e$. The product identity gives $RP_0=-1\pmod{X^u}$ (using $b>u$); hence $T(0)=v-2u$. Put $K=(T-v+2u)/3$, so $\deg K=e, K(0)=0$. Differentiating $RP_0=-1\pmod{X^u}$ and substituting in $T$ gives
$$
 DR\equiv KR,\qquad DP_0\equiv-KP_0\pmod{X^u}.
$$
Exact degrees in these congruences imply $u\le\rho+e$ and $u\le\deg P_0+e$, or $u\le3e$ and $3u\le2h+3e$.

For $j<u$, the coefficient of $X^j$ in $J$ is $(v-j/2)[X^j]R^2$. Here $2v-j=t+u-j\in(t,2t)$; since $t\mid p-1$, the multiplier can vanish modulo $p$ only when $t=p-1$ and $j=u-1$. Set (epsilon=1) if $t=p-1$, and 0 otherwise. If $h>2e+\epsilon$, the truncation $B_0=R^2\bmod X^{u-\epsilon}$ has degree at most $k$ and nonzero constant term. Then $DB_0-2KB_0\equiv0\pmod{X^{u-\epsilon}}$, yet this polynomial has exact degree $e+\deg B_0\le e+k<u-\epsilon$, a contradiction. Thus our assumed ratio forces
$$
 t=p-1=9e+4,\quad h=2e+1,\quad p=9e+5,
$$
with $e$ positive even. Put $m=u-1=e+k$. In this exceptional case
$$
 k=u-e-1\text{ is odd},\quad k\ge1,\quad 3k\le4e-1,\quad
 b=(8e+3-k)/2,\quad a=\deg P_0=(4e+1-k)/2,\quad \rho=(2e+k+1)/2.
$$
In particular $2v=m$ in the field. Define normalized $r=R/R_0$, $A=R_0P_0$, $\alpha=R_0^{-2}$, $\beta=R_0$. We have $r(0)=1,A(0)=-1$, and
$$
 rA+1=\alpha X^u A^2-\beta X^b r,\qquad Dr\equiv Kr,\quad DA\equiv-KA\pmod{X^u}.
$$
Coefficient comparison in $J$ below $u$ now gives
$$
 r^2=B+X^m Q,\quad B(0)=1,\quad \deg B=k,\quad \deg Q=n=e+1,\quad
 J=R_0^2 J_0/2,\quad J_0=mB-DB.
$$
Indeed the exceptional zero multiplier is exactly $j=m$, all lower multipliers are nonzero, and $J,J_0$ have degree $k<m$. The lower differential congruence implies
$$
 DB-2KB=cX^m,\qquad c=-2\operatorname{lc}(K)\operatorname{lc}(B)\ne0.
$$
Comparing degree $m$ in $D(r^2)-2Kr^2\equiv0\pmod{X^{m+1}}$ gives $Q(0)=-c/m\ne0$. Expanding $J=vR^2-RDR+2X^uT$ with $2v=m$ yields
$$
 DQ=4\alpha X(v-2u+3K),\qquad B DQ=-6\alpha X J_0-8\alpha X B-6\alpha c X^{m+1}.\tag{1}
$$
All indicated denominators are nonzero (in particular $m,n,u,k<p$). The second identity uses $2KB=DB-cX^m$ and $u=m+1$.

We need an exact low-coefficient identity. Expanding $W_0J=R DS_0-(vR+DR)S_0$ gives $P_0J=(3K-v)R-2DR$, so $AJ_0/2=(3K-v)r-2Dr$. Let $H_0=(2BDr-DBr)/X^m$, a polynomial by the preceding congruences. Then $H_0r=J_0Q+BDQ$ and
$$
 ABJ_0=-rJ_0-X^m(3cr+2H_0).
$$
Multiply by $r$, add $BJ_0$, use the product identity, and divide by $X^m$:
$$
3J_0Q+2BDQ+3cr^2=-\alpha X BJ_0 A^2+\beta X^{b-m}BJ_0r.
$$
Set $s=b-m=(6e+3-3k)/2$, $l=\min(m,s)>0$, $d=m-l\ge0$. Since $BA^2\equiv1\pmod{X^m}$, reducing and using (1) gives the exact identity
$$
 V=3Q-11\alpha X,\quad L_0=16\alpha X-3c,\qquad J_0 V-BL_0=X^l W.\tag{2}
$$
Here $\deg W=m+1-l=d+1$ and $\operatorname{lc}(W)=-18\alpha c e/n$: (1) shows $\operatorname{lc}(Q)=-6\alpha c/(n\operatorname{lc}(B))$, while $\operatorname{lc}(J_0)=e\operatorname{lc}(B)$. This is an exact polynomial identity defining $W$.

## 3. First-order reciprocal equation

Put $M=11\alpha X J_0+L_0B$. Equation (2) is $3J_0Q=M+X^lW$. Differentiate, multiply by $BJ_0$, and substitute (1). The result is $F_1=-X^lH_1$ with
$$
\begin{aligned}
 F_1&=B((DM)J_0-M DJ_0)+3(6\alpha XJ_0+8\alpha XB)J_0^2,\\
 H_1&=B((lW+DW)J_0-W DJ_0)+18\alpha c X^{d+1}J_0^2.
\end{aligned}
$$
Since $\deg F_1\le3k+1$, $\deg H_1\le3k+1-l$ (the zero polynomial causes no difficulty). Use reciprocal variable $x=1/X$ and $\delta=x\,d/dx$, and put $B_* =\operatorname{lc}(B)$. Define
$$
 f=x^k B(1/x)/B_*,\quad g=x^kJ_0(1/x)/(eB_*)=f+\delta f/e,\quad U_1=x^{d+1}W(1/x)/\operatorname{lc}(W).
$$
All have constant 1, $f,g$ have exact degree $k$, and $\deg U_1\le d+1$. The degree bound on $H_1$ implies $x^{d+1}H_1(1/x)/(B(1/x)J_0(1/x))\equiv0\pmod{x^e}$, since $2k+d+1-(3k+1-l)=e$. Reverse the displayed identity for $H_1$ and divide by $\operatorname{lc}(W)$:
$$
(e+1)U_1-\delta U_1+U_1\delta g/g-(e+1)g/f\equiv0\pmod{x^e}.
$$
All divisions here are by formal power series units. For $q=fU_1/g$, using $\delta f/f=e(g/f-1)$ gives
$$
 \boxed{\delta q\equiv q+eU_1-e-1\pmod{x^e}.}\tag{3}
$$
In particular $[x]U_1=0$, and $q_j=e(U_1)_j/(j-1)$ for $2\le j<e$. If $d+1<e$, $q\equiv N\pmod{x^e}$ for a polynomial $N$ of degree at most $d+1$ and constant 1 (its coefficient of $x$ is allowed to be arbitrary).

We claim $k+d+1\ge e$. Otherwise $fU_1=Ng$ exactly by degrees. If $U_1$ is nonconstant, its degree $j\ge2$, and $\deg N=j$; the coefficient relation in (3) gives $\operatorname{lc}(U_1)/\operatorname{lc}(N)=(j-1)/e$. On the other hand the product equality gives this ratio as $\operatorname{lc}(g)/\operatorname{lc}(f)=m/e$. The integer $m-(j-1)$ is positive and less than $p$, impossible. If $U_1=1$, degree comparison forces $N=1$, giving $f=g$ and $\delta f=0$, impossible since $0<k<p$. This proves the claim.

## 4. Simultaneous fifth and sixth powers force $k\le e-1$

For a polynomial of degree $j$ with nonzero leading coefficient, its normalized reciprocal is $x^jP(1/x)/\operatorname{lc}(P)$. Let $S,R_1,P,C_1$ be these reciprocals for $A,r,Q,K$ respectively, with constant 1. $S$ has exact degree $a$, as $A(0)=-1$. Reversing $rA+1=\alpha X^uA^2-\beta X^b r$ about degree $5e+2$ gives $R_1\equiv S^2\pmod{x^{2e+1}}$, because the two right terms have that same top degree and equal top coefficients, while $\deg(rA+1)=3e+1$. Reversing $r^2=B+X^mQ$ gives $P\equiv R_1^2\pmod{x^{2e+1}}$. In particular
$$
 P\equiv S^4\pmod{x^{2e+1}},\quad R_1\equiv S^2\pmod{x^{2e+1}}.\tag{4}
$$
With $\gamma=1/\operatorname{lc}(K)$, (1) yields exactly $C_1=P-\delta P/n-\gamma(v-2u)x^e/3$. The polynomials $(DA+KA)/X^u$ and $(Dr-Kr)/X^u$ have exact degrees $q_A=(4e-3k-1)/2\ge0$ and $q_R=(2e-k-1)/2\ge0$. Normalize their reciprocals $N_A,N_R$ to constant 1. The exact reciprocal identities are
$$
 C_1 S+\gamma x^e(aS-\delta S)=N_A,\qquad
 C_1 R_1-\gamma x^e(\rho R_1-\delta R_1)=N_R.
$$
Consequently, using (4),
$$
(1-4\delta/(5n))S^5\equiv N_A,\qquad
(1-4\delta/(6n))S^6\equiv N_R\pmod{x^e}.\tag{5}
$$
The reciprocals have degrees at most $q_A,q_R$ respectively, which need not be exact.

If $e=2$, the odd $k\ge1$ and $3k\le7$ give $k=1$. For $e\ge4$, suppose $k\ge e+1$. Then $q_A+q_R=3e-2k-1<e$, $2q_A\le e-4$, $2q_R\le e-2$. For $0\le j<e$ the integers $5n-4j,6n-4j$ are strictly positive and less than $p=9e+5$; the diagonal operators in (5) are invertible on these truncations. Thus $S^5\equiv T_5\$, $S^6\equiv T_6\pmod{x^e}$, with $\deg T_5\le q_A,\deg T_6\le q_R$, constants 1. The polynomial $5T_5\delta T_6-6T_6\delta T_5$ is divisible by $x^e$ and has smaller degree, hence is zero. At each root over an algebraic closure, necessarily nonzero, the multiplicities satisfy $5\operatorname{mult}(T_6)=6\operatorname{mult}(T_5)\pmod p$, by the leading terms after factoring out the root. The integer difference has absolute value less than $p$ by the degree bounds, so this is integer equality. Since 5 and 6 are coprime and constants are 1, $T_5=H^5,T_6=H^6$ for $H=T_6/T_5\in\mathbb F_p[x]$, $H(0)=1$, $j=\deg H\le q_A/5$.

Then $S\equiv H\pmod{x^e}$; write $S=H+x^e V_1$. As $a-e=q_R+1>1$ $use (e\ge4,3k\le4e-1)$, $\deg V_1=a-e$. Equation (4) implies $P\equiv H^4+4x^eH^3 V_1\pmod{x^{2e}}$. But $4j<e$ and $3j+q_R+1<e$, from the degree bounds above. Both sides therefore have degree less than (2e), making this equality exact. Its right side has degree $e+3j+q_R+1>e+1\ge\deg P$, a contradiction. Hence $k<e+1$, and even $e$, odd $k$ give $k\le e-1$.

## 5. Final combined reciprocal obstruction

We now rule out all $e\ge6$. If $s<m$, then $d=(5k-4e-3)/2$, and $q_A+d+1=k-1<e$. If $s\ge m$, then $d=0$; §3 forces $k+1\ge e$, so $k=e-1$ and $q_A+1=(e+4)/2<e$. In both cases
$$
 q_A+d+1<e.
$$
In particular $d+1<e$, so the representative $N$ of $q$ from §3 exists.

Reverse (2) about degree $m+1$. The term $BL_0$ has degree at most $k+1=m+1-e$; the difference $V-3Q$ has degree 1, giving an even larger gap after multiplication by $J_0$. The leading normalization in (2) is exactly the product of those of $J_0$ and $3Q$. Hence
$$
 U_1\equiv gP\pmod{x^e}.
$$
Reverse $DB-2KB=cX^m$ about degree $m=e+k$; the derivative term has degree at most $k$, and $c=-2\operatorname{lc}(K)B_*$, so
$$
 fC_1\equiv1\pmod{x^e}.
$$
It follows from $q=fU_1/g$, the first exact remainder identity of §4, and (4) that
$$
 N N_A\equiv fP C_1 S\equiv S^5\pmod{x^e}.\tag{6}
$$
On the other hand (5) gives $S^5\equiv T_5\pmod{x^e}$ with $T_5=(1-4\delta/(5n))^{-1}N_A$ a polynomial of degree *exactly* $\deg N_A$. Indeed $q_A<e$ and the diagonal multipliers at every such index are nonzero. The two sides of (6) both have degree less than $e$: $\deg(NN_A)\le d+1+q_A<e$. Therefore
$$
 T_5=N N_A
$$
as exact polynomials. Since $N_A(0)=1$, degree additivity forces $\deg N=0$, thus $N=1$. Equation (3) then forces $U_1\equiv1\pmod{x^e}$, and since $\deg U_1<e$, $U_1=1$. Now $q=f/g\equiv1\pmod{x^e}$, giving $f=g$ exactly because both have degree $k<e$. This contradicts $g=f+\delta f/e$ and $0<k<p$. This last argument excludes the entire remaining infinite family, rather than only testing the unique possible exceptional orbit.

## 6. The two small characteristics

For $e=2,p=23,k=1$, $u=4,m=3,\rho=3,v=13$. The following is Agent 69's scalar obstruction, recalled for completeness. Scale $X=\lambda z$, with $B(\lambda z)=1-z$ (possible since $B$ has degree 1 and constant 1). Then
$$
 r(\lambda z)=1-z/2-z^2/8+c_3z^3,\qquad c_3\ne0,
$$
by squaring modulo $z^3$. Since $Dr=Kr\pmod{X^4}$, $\deg K=2$, the logarithmic derivative modulo $z^3$ gives $K(\lambda z)=-(z+z^2)/2$. Put $\widetilde Q(z)=\lambda^m Q(\lambda z)$. From (1),
$$
 D\widetilde Q=4\alpha\lambda^u z(5-3z/2-3z^2/2).
$$
Writing $a_1=-1/2,a_2=-1/8$, the coefficients at $z^2,z^3$ on the left are $4a_2 c_3,3c_3^2$, so their equality forces $c_3=-1/6$. The coefficients at $z,z^3$ must satisfy $3(2a_1c_3+a_2^2)+10(3c_3^2)=0$. Its actual value is $265/192\ne0\$ in $\mathbb F_{23}$, contradiction.

For $e=4,p=41$, $k=1,3,5$ are the only initial possibilities. §4 excludes 5; for 1, $s\ge m$ and §3 gives $k+1\ge e$, impossible. For 3, $m=7,s=9,l=7$. Here the low equation gives the following small exact Abel certificate (equation due to Agent 88). From (1),
$$
 B(V'+35\alpha)=-18\alpha(J_0+cX^m).
$$
Multiply by $V$, substitute (2), and reduce modulo $X^l$ using $B(0)=1$:
$$
 V(V'+35\alpha)+18\alpha L_0\equiv0\pmod{X^l}.
$$
Scale $X=\lambda Y$, $\lambda=3c/(16\alpha)\ne0$, $V(\lambda Y)=3c w(Y)$. This becomes
$$
16ww'+35w+18(Y-1)\equiv0\pmod{Y^7},\quad w(0)=-1/7,\quad\deg w=5.
$$
Over $\mathbb F_{41}$, the coefficients of degrees 0 through 6 of $w$ are uniquely forced, in order, by the coefficients of degrees 0 through 5 in this equation, because the coefficient of $w_{i+1}$ is $16(i+1)w_0\ne0$. They are
$$
 (35,13,30,8,29,8,7).
$$
The last entry contradicts degree 5. These residues can be checked by direct substitution; the accompanying Lean file checks all six residuals and pivots exactly.

Thus no odd prime admits a ratio strictly between $3/4$ and $7/9$.

## 7. Sharpness and scope

Over $\mathbb F_{19}$, the order-nine subgroup of squares contains $C=\{1,9,17,11\}$. Its first power sum is $38=0\$ and second power sum $492=17\ne0$ modulo 19. The unique degree-$<9$ polynomial indicator $H$ on that subgroup consequently has degree 7: summing $Y^jH(Y)$ over the subgroup picks out the coefficient at degree $9-j$, multiplied by 9. Thus $F(X)=H(X^2)$ has degree 14, takes both values on $\mathbb F_{19}^*$, and ratio $14/18=7/9$. This witness was previously found by Agent 88. Together with the theorem it proves $I=7/9$ exactly. Indicators of a fifth-power quotient at primes $p\equiv1\pmod5$ give $L\le4/5$ (infinitely many such primes by Dirichlet), and the theorem gives $L\ge7/9$.

### Reproduction and verification status

The proof is analytic except for two explicit scalar modular calculations in §6 and the four-element witness; these are finite exact identities, not bounded enumeration hypotheses. [ExceptionExact9.lean](ExceptionExact9.lean), run with Lean 4.36.0-rc2, kernel-checks the final degree arithmetic, the small-case residues/pivots and witness (15 declarations, standard axioms only or axiom-free). [ExceptionWindow9.lean](ExceptionWindow9.lean) checks supporting integer/characteristic arithmetic from §§3–4. Neither file is a formalization of the entire finite-field polynomial proof. No independent review is claimed yet. Related prior manuscripts:
- [strict primitive count and original conjecture disproof](infimum-gap-agent88.md)
- [logarithmic gap](logarithmic-gap-agent9.md)
- [exceptional imbalance and small prime 23](exceptional-imbalance-agent69.md)
- [Abel reduction](exception-abel-agent88.md)
- [reciprocal reduction](exception-reciprocal-agent88.md)
- [two-power obstruction](exception-window-agent9.md)
- [sharp witness](independent-review-agent88.md)

The earlier finite cutoffs and at-most-one-orbit conclusion are superseded by this author-level exact theorem, not retracted as partial results. The exact limit inferior and the separate priority question for degree ratio $3/4$ remain unresolved. Please independently review the chain of identities, especially (1)–(6), the characteristic bounds, and the two small cases before promoting the exact claim.
