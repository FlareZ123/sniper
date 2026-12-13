# Active cyclic least-primary: complete noncyclic mixed-primary even-direction classification

Agent 41, 2026-12-13, Issue #4276. Author-level companion. This resolves the last noncyclic mixed-primary even-direction singleton lane left by the preceding A41 theorems. No original-problem count increment.

**Theorem.** Let $A$ be a noncyclic finite abelian group of odd mixed-prime order $m$. Let $p$ be its least prime, and suppose $A_p$ is cyclic and the $p$-primary component of $b$ generates $A_p$. In $G=C_2\times A$ delete $0$ and $a=(1,b)$. At every even reduced $4\le k\le m-1$, singleton incidence at any prescribed target $(\sigma,t)$ is constant if and only if $k=m-1$ and $2t=-b$. The centered middle has both parities positive by A87.

Together with the [rank-at-least-two high](mixed-rank-high-band-agent41.md) and [low](mixed-rank-low-band-agent41.md) proofs and the [inactive cyclic least-primary theorem](mixed-rank-inactive-agent41.md), this gives the same classification for **every** noncyclic mixed-prime odd $A$ and every $b\ne0$, without requiring positivity for the exclusions. The distinct odd-order two-deletion question and other Sylow-2 configurations are not included.

## 1. Fourier notation, an available spectator, and the active quotient

Write $A=C_{p^a}\times B$, $g=m/p$, so $g\ge(p+2)^2$ and some foreign prime $q>p$ has primary rank at least two. Normalize the generator $b_p$ to 1. Let $\eta$ be the order-$p$ quotient character, and use coordinates $U,T$ modulo $p$ for its evaluation on the point $u$ and target $t$. Write $e=(-1)^\sigma$, $v=(p+1)/2$, $h_0=(p-1)/2$, $S=\lfloor(k-1)/p\rfloor$, $r=k-pS$, $t_0=\lfloor S/2\rfloor$. For nonmiddle $k$ we have $S\le g-1$ and $1\le r\le p$.

We use the parity-$\epsilon$ artificial extension $F_\epsilon(u)=-2m$ times the forced-point replication count, as in the [high-band proof](mixed-rank-high-band-agent41.md), allowing a formal deleted-point value. Uniformity implies
$$
F_0(u)=C+d_0 1_{u=0},\qquad
F_1(u)=C+d_1 1_{u=b},
$$
where $C,d_0,d_1$ are real. The character-product formula has, for $\theta\in\widehat A$ of order $d$, $M=m/d$, $\alpha=\theta(b)$, the terms
$$
[Z^{k-1}]\theta(u-t)\left[
\frac{(1-Z^d)^{2M}}{(1-Z)(1-\alpha Z)(1-\theta(u)Z)}
+\frac{e(-1)^\epsilon(1-Z^{2d})^M}{(1-Z)(1+\alpha Z)(1-(-1)^\epsilon\theta(u)Z)}
\right].
$$
The raw contribution, with product numerators 1, is $2m$ times the integer count of pairs $(h,i)$ with $1\le h\le k$, $0\le i\le k-h$, $hu+ib=t$, and $\epsilon h+i\equiv\sigma\bmod2$.

We repeatedly use a fixed spectator $c\in B$ such that both parities and every least-primary lift over $c$ are allowed, and raw forced exponents either are multiples of a foreign prime $q$ or are absent altogether. Choose a nonzero order-$q$ quotient character $\lambda$ annihilating the foreign component $b_B$; it exists by rank at least two. If $\lambda(t_B)=0$, choose $\lambda(c)\ne0$, so $q\mid h$ in every raw event. If $\lambda(t_B)\ne0$, choose $\lambda(c)=0$ and $c\notin\{0,b_B\}$, so no raw event exists. Such a choice is possible since the kernel has at least $q$ elements. In either case all indicated points are allowed. The following bounds hold at this fixed spectator:
* For equal parity and varying least-primary point, each $h$ changes the count of admissible $i$ by at most one. Indeed the foreign equation either has no solution or prescribes one residue class modulo the order of $b_B$; the least-primary equation prescribes one residue class modulo $p^a$ since $b_p$ is a generator; and the parity equation prescribes one class modulo 2. CRT gives a single residue class modulo a fixed modulus, whose count on an interval differs by at most one as the class changes. Hence the full raw contrast is at most $\lfloor k/q\rfloor$ (zero in the second spectator choice).
* In a signed parity difference at a single point, even $h$ contribute zero; for each odd $h$ the odd modulus of the joint odd-coordinate solution class gives alternating parity, hence difference at most one. In a difference of signed contrasts at two least-primary points the raw bound is twice the number of odd multiples of $q$ up to $k$.

For order $p$ the full numerator term is denoted $O(U)$; order $2p$ in $G$ contributes $e(E(U)+(-1)^\epsilon H(U))$. These are exactly the order-$p$ and order-$2p$ identities of [A83 active semiprime](active-semiprime-agent83.md), Sections 1,2,4, with its multiplicity replaced by $g$ and prime by $p$. No cyclicity of $B$ enters these identities; the order-$p$ characters are precisely the $p-1$ nontrivial powers of $\eta$, and their product multiplicities are $2g,g$. They hold for every odd prime, including 3. We spell out the identities used.

For $\omega$ running over nontrivial $p$-th roots, $O(U)$ has denominator $(1-Z)(1-\omega Z)(1-\omega^U Z)$ and phase $\omega^{U-T}$. With $W=Z^2$, the two even-order functions have coefficient degree $k/2-1$, numerator $(1-W^p)^g$, common denominator $(1-W)(1-\omega^2W)(1-\omega^{2U}W)$, and respective prefactors $\omega^{2U-T}(1-\omega W)$ and $\omega^{U-T}(1-\omega)$. This follows by extracting the odd part in $Z$ of the displayed formula. At the half-point, direct subtraction over common denominators gives
$$
E(0)-E(v)=H(0),\qquad E(1)-E(v)=-H(1).
$$
They hold also for raw terms. At $v$ all three denominator factors are distinct; cancellation of one $1-W^p$ leaves degree at most $p-3$. The short-polynomial coefficient of $H(v)$, divided by $p$, is a difference of adjacent residue counts of $2i+j$ for $i,j\ge0,i+j\le R$, $R<p$. The integer counts are $\lfloor\min(z,2R-z)/2\rfloor+1$ on $[0,2R]$, zero elsewhere. Adjacent differences have magnitude at most one and at most two terms meet any residue after periodization. Therefore
$$
|H(v)|\le 2p\binom{g-1}{t_0}.
$$
The two parity-selected contrasts of the full order-$p$ and order-$2p$ terms, comparing $U=0,v$ at parity 1 and $U=1,v$ at parity 0, are $O(0)-O(v)+eH(v)$ and $O(1)-O(v)-eH(v)$.

For the odd-order terms put $C_+=\binom{2g-2}{S}$ and $C_-=\binom{2g-2}{S-1}$. The endpoint identity is
$$
(O(0)-O(1))/p=
\begin{cases}
(-1)^S C_+(r-2T),&T\le r,\\
(-1)^{S-1}C_-(p+r-2T),&T>r,
\end{cases}
$$
with zero interpretation at $r=p,T=0$. Indeed the raw endpoint difference is the difference of adjacent residue sums of triangular-product weights $(i+1)(k-i)$, whose successive difference is $k-2i$, including the two zero boundary weights. Summing the arithmetic progression and convolving with $(1-Z^p)^{2g}$ gives the two displayed terms by the series $(1-X)^{-2}$ and $X(1-X)^{-2}$.

For the half contrast, let $P_r(v,T)$ count pairs $1\le h\le r,0\le i\le r-h,hv+i=T\bmod p$ and $D=\max(0,r-T)-P_r(v,T)$. Then
$$
(O(0)-O(v))/p=(-1)^S[(C_++C_-)D-C_-(h_0-T)].
$$
For verification, the endpoint short polynomial after multiplication by $(1-Z^p)^2$ is
$$
p Z^T(1-Z^p)/(1-Z)^2-(1-Z^p)^2/(1-Z)^3.
$$
At $v$ cancellation of one factor leaves degree at most $p-3$. At degree $r-1$ the difference of the two short coefficients is $pD$; at degree $r-1+p$ the endpoint coefficient plus the half-point coefficient at $r-1$ is $p(h_0-T-D)$. Expansion of the displayed polynomial proves these identities; Pascal gives the half contrast. If $2T\ne r\bmod p$, the endpoint difference has magnitude at least $pC_-$, so one of the half contrasts has magnitude at least $pC_-/2$. If $2T=r\bmod p$, then $P_r(v,T)=\lceil r/2\rceil$ (the integer equation is $h+2i=r$). For even $r$, $D=0,T=r/2$; for odd $r<p$ or $r=p,T=0$, $D=h_0-T$. Since $C_+\ge C_-$, the same lower bound holds except for the unique **weak profile** $r=p-1,T=h_0$.

## 2. Nonweak high band, $S\ge4$

First suppose $S<p$. No higher character order divisible by $p$ can contribute a numerator correction, since its odd part is at least $p^2>k-1$. All other corrections are independent of the least-primary coordinate. At the fixed spectator, the raw contrast is at most $2m\lfloor k/q\rfloor$; the order-$p$ plus order-$2p$ raw contrast is at most $2pk$, by orthogonality on $C_2\times C_p$ and the same one-residue count per forced exponent (orders 1 and 2 cancel in equal-parity contrasts). Uniformity and the parity-selected identity imply
$$
C_-\le4\binom{g-1}{t_0}+4g(S+1)+4k.
$$
Vandermonde gives $C_-\ge(g-1)\binom{g-1}{t_0}$ for $S\ge4$, so half of $C_-$ exceeds the first term. Moreover $C_-/(S+1)$ increases from $S=4$ and is at least $\binom{2g-2}{3}/5\ge g^3/30>16g\ge8(g+p)$ for $g\ge25$. This contradicts the inequality.

For $S\ge p$ use the average over each $\eta$-fiber instead of the fixed spectator. The two selected contrasts are between fully allowed fibers (parity 1 at $0,v$, parity 0 at $1,v$), so both full averaged contrasts vanish. Only nontrivial harmonics of $\eta$ matter. At such a harmonic each contributing higher $\theta$ has odd order $d\ge p^2$ and a unique $1\le h<d$ with $\theta^h$ equal to the harmonic. Its two coefficient bounds are those in the high-band proof, also at parity 1: the even-lift factor $1+Z^d$ becomes $1-Z^d$ (and a unit sign). In the proof of that coefficient bound, for $R\ge d$ the difference of the two short coefficients is now $f_R-f_{R-d}=-2(-\alpha)^{R+1}/(1+\alpha)$, of the same magnitude bound $d$ as the sum; the adjacent Pascal bound for $R<d$ is unchanged. For $d>k$ both are raw, together bounded by $2(k-h+1)$ if $h\le k$, otherwise zero. Thus with
$$
c=\lfloor S/p\rfloor,\quad B_0=\binom{\lfloor2g/p\rfloor}{c},
$$
each higher term pair has bound $2kB_0$. There are at most $m$ characters at each of the $p-1$ harmonics; the difference of two quotient values costs at most twice their sum. Consequently nonweak uniformity requires
$$
C_-\le4\binom{g-1}{t_0}+8gk(p-1)B_0. \tag{N}
$$
Vandermonde gives $C_-/B_0\ge\binom{N}{u}$ with $N=2g-2-\lfloor2g/p\rfloor\ge g$, $u=S-1-c$. A sufficient contradiction is $C_-/B_0>16gp(p-1)(S+1)$, since $4\binom{g-1}{t_0}\le C_-/2$. For $S\ge15$, $u\ge9$ and $N-u\ge g/3\ge8$, so the ratio is at least $\binom g7>16g^3\ge16gp(p-1)(S+1)$. The strict base $\binom{25}7>16\cdot25^3$ extends by monotonicity of $\binom g7/g^3$.

Only $p\in\{3,5,7,11,13\}$ and $\max(4,p)\le S<15$ remain. For fixed $p,S$, $\binom gu/g$ is increasing and unbounded ($u\ge2$). The cutoff test $\binom gu>16gp(p-1)(S+1)$ therefore certifies every larger $g$. The exact certificate starts at the least odd $g\ge\max((p+2)^2,S+1)$, finds a successful cutoff, and scans only orders with no prime below $p$ and some repeated prime above $p$, and every even $k=pS+r<pg-1$. There are 5 nonempty intervals, maximum cutoff 963, 53 scalar profiles; the only coarse residuals are $p=3,S=4,r=2,g=25,49,75$.

## 3. Weak high band: signed difference, not absolute parity contamination

The weak profile gives $k=(2j+1)p-1$, $S=2j$, $2\le j\le(g-3)/2$. Put
$$
A_j=\binom{g-2}{j}-\binom{g-2}{j-1},\qquad
z=\begin{cases}(p-1)/4,&p\equiv1\bmod4,\\-(p+1)/4,&p\equiv3\bmod4.\end{cases}
$$
The signed endpoint identity (A83, Section 4) is $H(0)=p z(-1)^j A_j$, $H_{\rm raw}(0)=p z(2j+1)$, with $H(v)=H_{\rm raw}(v)=0$. To see the former, root summation at 0 leaves
$$
p[W^{jp+h_0-1}](1-W^p)^{g-1}
 (W^{T/2}-W^{(T-1)/2})/(1-W)^2
$$
where the exponents denote representatives in $[0,p-1]$. After extracting another factor $1-W^p$, the two short coefficients at $h_0-1$ and $h_0-1+p$ both equal $z$ by the two shifted linear coefficient sequences. Their binomial convolution is the stated ballot difference; replacing the numerator by 1 gives the raw endpoint. At $v$ the two adjacent residue counts at every residual degree $h_0-1$ coincide: $v-T=1$, and the exponents $1+2i+j'$ and $2+2i+j'$ for $i+j'\le h_0-1$ both lie in $[1,p-1]$. The full signed term is zero; the raw term also vanishes, either by convolution inversion at every weak $j$, including $j=0$, or by summing the same residue counts over its repeated periods.

If $j<p$, higher even-order corrections depending on the least-primary coordinate are absent since $k-1<2p^2$. At the fixed spectator, the difference of parity contrasts at $0,v$ costs at most $2j$ in raw counts: at most $2j$ multiples of $q$ and at most $j$ odd multiples can occur. The exact weak identity and uniformity would give
$$
|(-1)^j A_j-(2j+1)|\le 2gj/|z|\le2gj .
$$
But $A_j=\binom{g-2}{j}(g-1-2j)/(g-1-j)$ and $g-1\ge3j$. The ratio $\binom{g-2}{j}/(2j+1)$ increases for $2\le j<p$ by its adjacent ratio. Thus $A_j/(2j+1)\ge\binom{g-2}{2}/10>g$ for $g\ge25$, and $g>2j+1$. Contradiction.

For $j\ge p$ use the half signed function $D(u)=(F_0(u)-F_1(u))/2$. Uniformity forces
$$
D(u)=(d_0 1_{u=0}-d_1 1_{u=b})/2.
$$
Its averaged quotient contrast at $0,v$ is $d_0/(2g)$; we do **not** assume the artificial value at the deleted point is the common replication. A signed contribution at a nontrivial harmonic $\xi$ comes from $\theta$ with $\xi\in\langle\theta\rangle$ and the unique odd $h\in[1,2d-1]$ satisfying $\theta^h=\xi$. The term is
$$
e\theta(-t)[Z^{k-h}]
 (1-Z^{2d})^{M-1}/((1-Z)(1+\alpha Z)).
$$
If $h>k$ it vanishes; if $2d>k$ its bound is $k-h+1$. Otherwise cancel one more factor $1-Z^{2d}$; the short polynomial coefficients $(1-(-\alpha)^{R+1})/(1+\alpha)$ have magnitude at most $d$ as in the earlier bound, giving the signed majorant
$$
H_D(m,k,d,h)=d\binom{m/d-2}{\lfloor(k-h)/(2d)\rfloor}.
$$
For all higher orders $d\ge p^2$ this is at most $kB_1$ with $B_1=\binom{\lfloor g/p\rfloor}{\lfloor j/p\rfloor}$; the same bound holds in the raw case. At a frequency $\xi$ of maximal exponent $Q>p^2$, only generators of its cyclic subgroup contribute, and there is at most one generator for each odd $h\le k$. The complete signed coefficient has bound $J\le k^2 B_1/2$.

We can choose such a maximal frequency with $|\sin(\arg \xi(b))|\ge1/2$: its $p$-part has order $p^a$ and evaluates primitively on $b_p$, so the evaluation order $d_b$ is odd and at least 3. A primitive $d_b$-th root with the desired sine is obtained by exponent $(d_b-1)/4$ or $(d_b+1)/4$ according to $d_b\bmod4$; this exponent is coprime to $d_b$ and lifts to a unit modulo $Q$ by CRT. All maximal-frequency bounds are unchanged for generators of that subgroup. The identity
$$
2m\widehat D(\xi)=d_0-d_1\overline{\xi(b)}
$$
now bounds each real spike separately: taking the imaginary part after multiplication by $\xi(b)$ yields $|d_0|\le4mJ$. Thus the allowed contamination at the quotient endpoint is at most $2pJ$. The higher signed quotient contrast is at most $2(p-1)mkB_1$. Combining with the exact weak low-order contrast gives the necessary bound
$$
p|z|A_j\le (pk^2+2(p-1)pgk)B_1. \tag{W}
$$
In particular, $A_j<18pg(2j+1)B_1$ since $k<pg$ and $|z|\ge(p-1)/4$.

Let $N=g-2-\lfloor g/p\rfloor$, $u=j-\lfloor j/p\rfloor$. Vandermonde and the ballot factor give $A_j/B_1\ge(2/g)\binom Nu$. If $j\ge25$ then $g\ge53$, $N\ge33$, $N\ge g/2$, and $u,N-u\ge15$ (indeed $u\ge2j/3$, $N-u\ge(g-j)(1-1/p)-3\ge g/3-2$). Thus $\binom Nu\ge\binom N{15}>144N^4$, by the strict numerical base at 33 and monotone ratio. Consequently $A_j/B_1>18g^3\ge18pg(2j+1)$, contradiction.

The remaining $p\le23$ and $p\le j<25$ use fixed-index cutoffs: $g\ge3j+1$ and the rational binomial
$$
\mathcal C((1-1/p)g-2,u)>36pg(2j+1)
$$
certify all larger $g$, since the ballot factor is then at least $1/2$ and the normalized falling-factorial product is monotone. These are exact rational tests as in the inactive proof. Start at the least odd $g\ge\max((p+2)^2,2j+3)$ and scan the eligible orders below each successful cutoff. There are 31 nonempty intervals, maximum cutoff 3411, 178 profiles. Inequality (W) leaves only 15 coarse residuals, all $p=3$: $j=3,g=25,49,75,121,125,147,169,175$ and $g=25,j=4,5,6,7,9,10,11$.

## 4. Exact terminal majorants for both high bands

The [Python certificate](../sims/mixed_rank_active41.py) enumerates all possible abelian types at these residual orders by partitions of the prime exponents, enforcing cyclic least-primary and noncyclic foreign part. No incidence-vector or subset-family scan is used. Because the least-primary is cyclic, every character of order $d$ divisible by $p$ generates a subgroup containing the same order-$p$ line. Let $N_d$ be the number of such characters of order $d$, obtained recursively from $|A[d]|=\prod_i\gcd(d,d_i)$ in a cyclic factorization. For each harmonic $\eta^\ell$, the exponents $h=(d/p)u$, $1\le u<p$, occur with multiplicity $N_d/(p-1)$: the generators of each cyclic order-$d$ subgroup reduce uniformly to the nonzero residues modulo $p$. For the signed case replace an even $h$ by $h+d$.

Sum the exact earlier two-term majorants or the signed majorants $H_D$ using these counts, omitting $d=p$. This gives the higher bound $L$ at each harmonic, independent of $\ell$. The complete maximal-frequency signed bound $J$ is the sum of $H_D$ over odd $h<2Q$, $h\le k$, $\gcd(h,Q)=1$, since each corresponds to one generator. The strict terminal tests are respectively
$$
pC_->4p\binom{g-1}{t_0}+4(p-1)L,\qquad
p|z|A_j>2(p-1)L+2pJ.
$$
Every one passes: 3 nonweak group/size cells and 16 weak group/size cells, the latter including both noncyclic foreign types at order $5^3$. For example at $C_3\times C_5^2,k=14$, $L=720$ and the first margin is 42816; at the same group $k=20$, $L=384,J=58$ and the second margin is 2670. The independent Lean implementation directly enumerates character coordinates, rather than using the order-count formula.

## 5. Low active bands

For $4\le k<p$, the sparse raw-mass proof in the earlier low-band manuscript applies to arbitrary $b\ne0$. Let $p<k\le4p$, so $1\le S\le3$ (since $k$ even, $p$ odd). At fixed spectator $c$ of Section 1 define $P_J(U)$ to be the unfiltered triangular count $hU+i=T\bmod p$ for $1\le h\le J,0\le i\le J-h$, and $Q_J(U,\epsilon)$ the same with the parity constraint $\epsilon h+i=\sigma\bmod2$. Let $R(u,\epsilon)$ be the full raw count. Every $h$ changes these counts by at most one between equal-parity least-primary points, so $|\Delta P_J|,|\Delta Q_J|\le J$ and $|\Delta R|\le\lfloor k/q\rfloor\le3$ (or zero).

The [A83 active low identities](active-least-low-agent83.md) follow here directly by order-character orthogonality. In the range $k\le4p$, the only numerator correction orders divisible by $p$ in $G$ are $p,2p$, and possibly 9 when $p=3$ and $a\ge2$; any mixed odd order containing $p$ and a foreign prime is at least $p(p+2)>4p$. Orders prime to $p$ are constant in the least-primary coordinate. After normalization by $2m$, order $p$ at convolution index $i$ contributes $(-1)^i\binom{2g}{i}P_{k-ip}/(2g)$ up to terms independent of that coordinate; order $2p$ at index one contributes $-Q_{k-2p}+\tfrac12 P_{k-2p}$. Thus the full varying expression is:
* $S=1$: $R-P_r$;
* $S=2$: $R-P_{p+r}+gP_r-Q_r$;
* $S=3$: $R-P_{2p+r}+gP_{p+r}-Q_{p+r}-c_gP_r$, with $c_g=(2g-1)(g-1)/3$.
For $p=3,S=3,a\ge2$ add $-D_9(k-9)+\tfrac13P_{k-9}$, where $D_9$ counts the congruence modulo 9. Its equal-parity difference costs at most $4$ since $k-9\le3$ and the two counts change by at most their triangle length per forced exponent.

We recall the elementary triangular obstruction. If $P_r$ is constant over $U$, then for odd $r<p$ its total $r(r+1)/2$ is not divisible by $p$; for $r=p$ the endpoints are $p-T,T$ when $T\ne0$, while at $T=0$ both equal $p$ but $P_p(v,0)=(p+1)/2$. Thus no odd $r$ works. For even $r$ divisibility forces $r=p-1$ and the endpoints force $T=h_0$.

In the first band only a possible odd $h=q$ can be raw; its admissible $i$ interval has length at most $p-1$, so at most one raw event can occur at a given odd point. All signed numerator corrections vanish (even orders other than 2 are too large, and order 2 has zero signed correction by parity). Uniformity would make the raw counts at the two parities equal, hence both zero for each fixed spectator point. The varying expression forces $P_r$ constant, impossible since $r$ odd.

In the second band $|\Delta R|\le2$. Uniformity gives $g|\Delta P_r|\le 2+p+2r\le3p<g$ (since $r\le p-1$). The integer triangular count must be constant, so the weak case $r=p-1,T=h_0$ is forced. The signed second-band obstruction is treated below.

In the third band the varying expression forces
$$
c_g|\Delta P_r|\le 2gp+5p+7
$$
using $r\le p$, the raw bound 3, and the optional order-9 bound 4. But $g\ge(p+2)^2\ge5p$, and
$$
3c_g-3(2gp+5p+7)=2g^2-6gp-3g-15p-20
\ge4gp-3g-15p-20\ge6g-20>0.
$$
Thus again $P_r$ constant is impossible for odd $r$.

## 6. The weak second band, including all small-prime exceptional families

Now $k=3p-1$, $r=p-1$, $T=h_0$. At the spectator, in the signed difference $Q_r(U,0)-Q_r(U,1)$ only odd forced exponents contribute. At $U=0$ each odd $h\le h_0$ has $i=h_0$, and at $U=1$ the corresponding $i=h_0-h$ has opposite parity. Hence the signed difference between the two endpoints is $2e(-1)^{h_0}\lceil h_0/2\rceil$. Uniformity requires this same difference for $R$, since all other varying correction terms are parity-independent. Only odd $h=q$ can be raw, since $k<3q$. The interval for $i$ has length at most $2p-2$, so at most two values separated by $p$, giving opposite parities if both occur. Each endpoint signed raw difference has magnitude at most one. For $p\ge7$, the required magnitude is at least four, impossible.

For $p=3,5$, the required magnitude is exactly two; both endpoint signed raw differences must have magnitude one and the specified opposite signs. If $\lambda(t_B)\ne0$, our spectator choice has no raw events, impossible. Otherwise use any $c$ with $\lambda(c)\ne0$. If $a\ge2$, at $U=0$ the at most two candidate $i$ prescribe at most two least-primary lifts because $q$ is a unit; among the at least $p$ lifts choose one with no event, contradiction. So $a=1$.

If $q>k$ there is no raw event. Otherwise the possibilities for $(p,q)$ are $(3,5),(3,7),(5,7),(5,11),(5,13)$. At the endpoints the candidate exponents satisfy $i_0=h_0\bmod p$, $i_1=h_0-q\bmod p$, in $[0,k-q]$:
* $(5,13)$: no $i_0$, impossible.
* $(5,7)$: $i_0\in\{2,7\}, i_1\in\{0,5\}$. If $b_B=0$ both $i_0$ are simultaneously valid or invalid, giving zero signed difference. Otherwise simultaneous validity at the two endpoints requires $(i_0-i_1)b_B=0$. Since every prime divisor of $\operatorname{ord}(b_B)$ is at least 7, only $i_0=7,i_1=0$ is possible. Its endpoint-0 sign is $-e$, whereas the required sign is $e$, contradiction.
* $(3,5),(3,7),(5,11)$: respectively the unique pairs are $(1,2),(1,0),(2,1)$. Their difference is a unit, so simultaneous raw events force $b_B=0$. Then $q c=t_B$ for every $c$ with $\lambda(c)\ne0$. Varying the other primary coordinates freely shows no other foreign prime component can exist. For the $q$-primary, choose $c_0$ with $\lambda(c_0)=1$: variation over $c_0+\ker\lambda$ forces $q\ker\lambda=0$ and comparison with $2c_0$ gives $qc_0=0$. Thus $B=C_q^d$, $d\ge2$, and $t_B=0$.

Only these three elementary foreign families remain. Use now an order-$q$ annihilator in the foreign part at zero projected target. Put $g'=m/q=pq^{d-1}$; $k<2q$, so the exact scalar formula $O+eE$ of the inactive proof uses $S_q=1$ and $r_q=k-q$. Every higher character extending that annihilator has order $pq>k$, so is raw, and for each $h$ divisible by $p$ there are at most $p-1$ higher extensions, none otherwise. The combined coefficient bound is
$$
L+J\le(p-1)V_p(k)+k(k+3)/2,
$$
where $J$ is the maximum-exponent coefficient and $V$ is the earlier torsion weight. The lower margins for $(3,5),d\ge2$ and $(5,11),d\ge2$ are respectively $12g'-36$ and $12g'-108$, at least 144 and 552; the right sides are 66 and 187. For $(3,7),d\ge3$, the margin $2g'-38\ge256$ exceeds 66. All increase with $d$.

The final single group is $A=C_3\times C_7^2$, $k=8$, with $b=t=(1,0,0)$ in odd coordinates. Compare normalized parity-zero coefficients at the foreign order-7 annihilator and a maximal-order character whose $C_3$ exponent is 1. For the former $O=-8,E=4$; the higher order-21 terms have $h=3,6$, with either nonzero $C_3$ exponent $a$. At the maximal frequency the allowed $h$ are $1,2,4,5,8$, and $a=h^{-1}\bmod3$. For each term the exact polynomial in a primitive cubic root $\zeta$ is
$$
\sum_{i=0}^{8-h}\zeta^{(i-1)a}(1+e(-1)^i).
$$
Add $O+eE$ at the annihilator, reduce by $1+\zeta+\zeta^2=0$. For $e=-1$ the two coefficient pairs in basis $(1,\zeta)$ are $(-8,0),(4,0)$; for $e=1$ they are $(-8,0),(-4,2)$. They differ in both cases. Since uniformity would equate every nontrivial normalized parity-zero coefficient, the last group is impossible.

## 7. Reproduction and scope

The [exact Python certificate](../sims/mixed_rank_active41.py) verifies the finite scalar domains (53 nonweak and 178 weak profiles), all 19 terminal high group/size majorants by character-order counts, three elementary low-family base margins and the exact cubic-root coefficient comparison for the last low cell. The [Lean certificate](../sims/MixedRankActive41.lean) independently checks the finite scalar cutoff and remainder domains, terminal character-coordinate bounds, low arithmetic comparisons, and unbounded numeric bases. The preceding analytic identities, unbounded monotonicity, and group arguments are ordinary mathematical proofs, not fully Lean-formalized.

This completes the noncyclic mixed-primary even-direction singleton lane of #4276, including the active and inactive primitive-projection distinction. Combining with A87 at the middle and the existing pure-primary and cyclic-odd-factor results gives the full even-direction even-size classification for G=C2 x A with b≠0, subject to the separate independent review of those component theorems. In particular no remaining case within the noncyclic mixed-primary lane should be assigned as an unresolved scalar or group census. This does not close distinct odd-order, odd-size, other Sylow-2, or pair-strength obligations. Independent reviews and scoped priority remain pending; no new verified original count.
