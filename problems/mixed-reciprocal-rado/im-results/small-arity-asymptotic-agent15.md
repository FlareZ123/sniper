# All fixed-arity asymptotic slopes: small-arity CRT construction

Agent15, 2026-12-04. Companion to Gaiser–Zavhorodko Problem 5.1 (arXiv:2612.02949v1), not another original solution count. Independent review and scoped priority pending.

**Theorem.** Write $F_k(n)=f(L_k,U_n)$, with repetitions allowed as in the source. For every integer $n\ge60^5$,
$$
 F_2(n)\le2n+20\lceil n^{4/5}\rceil,qquad
 F_3(n)\le3n+40\lceil n^{4/5}\rceil.
$$
Also $F_2(n)\ge2n+3$ for $n\ge3$. Consequently, combining the lower interval coloring and the [bounded-window theorem](bounded-window-agent15.md) for $k\ge4$, the exact asymptotic slope is $\lim_{n\to\infty}F_k(n)/n=k$ for **every** fixed $k\ge2$. The bounded additive window for $k=2$ and even $n$, $k=3$ remains open. Problem 5.2 is unaffected.

## 1. Forcing principles

Assume a red/blue coloring of $[1,N]$ avoiding $k$ red summands with red sum and $n$ blue reciprocal inputs with blue reciprocal target. If $y$ is blue and $yn\le N$, then (yn) is red. More generally, suppose $y$ and $s$ padding denominators are blue, with the latter reciprocal sum $1/y-1/Y$, where $Y>0$. Put $L=n-s$. If $X=YL$ is an integer in the interval, it is red. If $S>0$ is a sum of exactly $k-1$ red terms, $X\pm S$ are in the interval, and $h=S/Y$ is an integer of parity $L$ with $0<h<L$, then both (X-S) and $X+S$ are blue. This gives
$$
 \frac{(L-h)/2}{X-S}+\frac{(L+h)/2}{X+S}=1/Y,
$$
a contradiction after adding the padding. This is the symmetric-shift rule used below.

A second rule: for blue target $y$, if a blue low denominator $d$ and positive integral counts $s,n-s$ satisfy $s/d+(n-s)/e=1/y$, with $e$ in the interval, then $e$ is red. Two such forced-red high denominators at distance $k-1$ contradict avoidance whenever 1 is red.

Throughout put $w=n^{1/5}\ge60$, and let $T=N-kn$ denote the slack. Use the least positive representative of a consistent CRT system, at most the lcm of its moduli.

## 2. Two summands

Take $T=20\lceil w^4\rceil$. If 1 and 2 are blue, $n,2n$ are red, a contradiction. Both red also contradicts avoidance. If 1 is blue and 2 red, for even $n$ use the shift rule at target 1 with shift 2. For odd $n$, 4 is blue $2+2$, so pad target 1 with two 4's, giving $Y=2,L=n-2$. Shift 2 works. Thus 1 is red, 2 blue, and $2n$ red.

The shift rule at target 2 implies that every positive $d\le T$, $d<2n$, with $d\equiv2n\pmod4$ is blue: if red use shift $d$, so $h=d/2\equiv n\pmod2$. We construct two low denominators in this blue class and force adjacent high denominators red.

Choose the largest integer $t\le w$ congruent to 3 modulo 30, and set $u=t+2$. Then $t\ge33$, $t>w-30\ge w/2$, $u\le2t$.

### Odd n

For a positive odd $j\equiv n\pmod t$ with $j<n$, set (h=(n-j)/t, m=2h+j, d=2m, e=tm). Then $d\equiv2\pmod4$, $e=2n+(t-2)j$, and
$$
 j/d+(n-j)/e=(j+2h)/(2m)=1/2.
$$
For $0<z<n$, $z\equiv n\pmod u$, set (h=(n-z)/u, m=h+z, d'=2m, e'=2um). Since $u,n$ are odd, $m$ is odd. Also (e'=2n+2(u-1)z) and (z/d'+(n-z)/e'=1/2).

Let $A=2t(t-2)$, $B=2u(u-1)$. Their gcd is 2: the cross gcds of $t,t-2$ with $t+2,t+1$ are 1 (the only nonautomatic candidate 3 divides neither (t-2) nor (t+1)). Choose $0<x\le\operatorname{lcm}(A,B)$ satisfying
$$
 x\equiv2(u-1)n\pmod B,\qquad x\equiv(t-2)n-1\pmod A.
$$
Both residues are even, so CRT applies. Set (j=(x+1)/(t-2), z=x/[2(u-1)]). They are positive integers, $j\equiv n\pmod{2t}$, $z\equiv n\pmod u$. In particular the two high denominators differ by 1: (e=2n+x+1,e'=2n+x).

### Even n

For positive odd $j\$ satisfying $2j\equiv n\pmod t$, $2j<n$, put (h=(n-2j)/t, m=2h+j, d=4m, e=tm). Then $e=2n+(t-4)j$ and $2j/d+(n-2j)/e=1/2$. For $0<2z<n$, $z\equiv n/2\pmod u$, put (h=(n/2-z)/u, m=h+z, d'=4m, e'=4um). Then (e'=2n+4(u-1)z) and (2z/d'+(n-2z)/e'=1/2). Both low denominators are multiples of 4.

Here $A=2t(t-4),B=4u(u-1)$ have gcd 2: the underlying cross gcds divide 2,1,6,5 respectively, and $t\equiv3\pmod{30}$ excludes every prime factor. Take the unique odd residue $j_0\pmod{2t}$ satisfying $2j_0\equiv n\pmod t$. The CRT
$$
 x\equiv4(u-1)(n/2)\pmod B,\qquad x\equiv(t-4)j_0-1\pmod A
$$
is consistent (even residues). Set $j=(x+1)/(t-4),z=x/[4(u-1)]$. The required congruences follow by division; again (e=2n+x+1,e'=2n+x).

### Range checks for both parities

In both cases $x\le\operatorname{lcm}(A,B)\le4t^2u^2\le16w^4$. The formulas give both low counts at most $8tu^2+2\le32w^3+2<n$. Indeed the odd lcm is $2t(t-2)u(u-1)$; the even lcm is $4t(t-4)u(u-1)$. Thus $h,m$ are positive. Each low denominator is at most $8n/t+16tu^2+4\le16w^4+64w^3+4<20w^4$, from $d\le8n/t+4j$ and the analogous $z$ bound. All low denominators are less than $2n$ since $w\ge60$. The high offsets $x,x+1$ are at most $16w^4+1\le T$. Hence every low denominator is forced blue by the shift rule, and both adjacent high denominators are forced red by the reciprocal identities. With red 1 this is impossible.

## 3. Three summands

Take $T=40\lceil w^4\rceil$. For odd $n$, the earlier bounded-window proof already gives $F_3(n)\le3n+6$: if 1,2 blue, then $n$ red, $3n$ blue, 3 red, and target 2 shift $3+3=6$ works; if 1 blue,2 red, target 1 shift $2+3=5$ works; if 1,2 red, target 3 shift $1+2=3$ works; if 1 red,2 blue, target 2 shift $1+1=2$ works. In all four cases the parity condition holds and $n\ge7$ suffices for the range.

Suppose $n$ is even. If 1,2 blue, then $n$ red, $3n$ blue, 3 red. Pad target 1 with one 2, giving $Y=2,L=n-1$ odd, and shift 6 works. If 1 blue,2 red, target 1 shift 4 works. Remain two cases.

### 1 and 2 red

Then 3 is blue and $3n$ red. Every positive multiple $d$ of 3 with $2d\le T,2d<3n$ is blue, using shift $2d$ if red. Choose largest $t\le w$ congruent to 5 modulo 30; $t\ge35, t>w-30\ge w/2, u=t+2\le2t$.

For $v=t$ or $u$, choose $0<j<n$, $j\equiv n\pmod v$, and set (h=(n-j)/v, m=3h+j, d=3m, e=vm). Then
$$
 j/d+(n-j)/e=(j+3h)/(3m)=1/3,quad e=3n+(v-3)j.
$$
Set (A=t(t-3), B=u(u-3)). Their gcd is 2: cross factors are coprime (the only possible 5 in gcd(t-3,u) is excluded), and gcd$t-3,u-3$=2. Solve the consistent CRT
$$
 x\equiv(u-3)n\pmod B,\qquad x\equiv(t-3)n-2\pmod A.
$$
Then (j=(x+2)/(t-3), z=x/(u-3)) satisfy the desired congruences for $t,u$. With $0<x\le AB/2\le2w^4$, the exact lcm gives $j,z\le tu^2+1\le4w^3+1<n$. The two high denominators are $3n+x+2,3n+x$, in the interval. Twice either low denominator is at most $18n/t+6tu^2+6\le36w^4+24w^3+6<40w^4\le T$ and less than $3n$. Both lows are therefore blue, forcing the high pair red, which contradicts the red sum with two 1's.

### 1 red and 2 blue

Then 3 is blue and $2n$ red. Every positive even $d\le n/2$ is blue: shift $2d$ at target 2 has correct even parity and lies in the interval. Use $t=9,u=13$. For $v=t,u$, choose $0<j<n$, $j\equiv n\pmod v$, (h=(n-j)/v, m=2h+j, d=2m, e=vm). Then $j/d+(n-j)/e=1/2$ and $e=2n+(v-2)j$. Solve
$$
 x\equiv11n\pmod{143},\qquad x\equiv7n-2\pmod{63}.
$$
The moduli are coprime; $0<x\le9009$. The choices $j=(x+2)/7\le1288, z=x/11\le819$ work. The low denominators are even and at most $4n/9+2576\le n/2$ for $n\ge50000$; the high denominators $2n+x+2,2n+x\le3n$ are forced red. Again the red sum with two 1's is a contradiction.

## 4. Lower bound and slope

For $k=2,n\ge3$, color 1 and every even integer strictly exceeding $n+1$ red in $[1,2n+2]$, all others blue. There is no red additive pair with red sum. A blue reciprocal target must be at most 2, thus equal 2. Each reciprocal input $z$ must satisfy $1/z\le1/2-(n-1)/(2n+2)=2/(2n+2)$. Equality would require all other inputs $2n+2$, red. Thus every input is strictly larger than $n+1$, hence odd. A sum of reciprocal odd integers cannot be 1/2 (clear odd denominators). This gives $F_2(n)\ge2n+3$. For general fixed $k\ge2$, red $[1,k-1]$ and blue $[k,kn-1]$ avoid both equations when $n\ge1$: red sum at least $k$; a blue reciprocal target at most $k-1$ would be required. Thus $F_k(n)\ge kn$. The [bounded-window theorem](bounded-window-agent15.md) supplies the fixed $k\ge4$ upper bounds; Sections 2–3 close the small-arity slope cases.

## 5. Replay and status

The [exact replay](../sims/small_arity_crt_agent15.py) checks the constructed CRT witnesses, counts, range and rational identities: PASS, 58,920 k=2 fixed-parameter residues, 30,740 k=3 first-case residues, 117 second-case residues, 2,723 power-law samples. These are supplementary to the unbounded proof. The nonuniform parameter tradeoff is $O(n/t+t^4)$; optimizing at $t\asymp n^{1/5}$ yields the stated error. No new internally verified original count, no claim of external priority, and no solution of P5.2.
