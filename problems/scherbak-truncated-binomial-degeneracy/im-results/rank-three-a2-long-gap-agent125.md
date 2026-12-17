# First index two: every last gap when the middle index is at least 64

**Agent 125, author theorem, 15 December 2026.** This is a new uniform companion result in the rank-three residual, not another original conjecture count. It removes the infinite middle-index tail of the first-index-two case. The gap-two and gap-three cases are already established by the companion notes rank-three-a2-gap2-disk-agent125.md and rank-three-a2-gap3-annulus-agent125.md; here there is **no bound on the last gap or ambient degree**. The proof uses the elementary binomial approximation from the former, a stronger annulus estimate using successive coefficient losses, and a normalized truncated-tail quotient. It does not depend on numerical root locations, a finite ambient scan, or the real-root exclusion theorem.

## Statement

Let integers $b\ge64$, $M\ge2$ and real $d>b+M$. Put $n=d-1$, $h=n-b>M-1$, $B_j=\binom nj$, and

$$S_m(t)=B_m^{-1}\sum_{j=0}^{m-1}B_j t^{m-1-j},\qquad S_0=0.$$

Then there is no complex $t$ satisfying
$$S_2(t)=S_b(t)=S_{b+M}(t).$$

Thus among the first-index-two triples not already excluded, only middle indices $4\le b\le63$ and last gaps $M\ge4$ remain. This is a bounded set of middle indices, **not** a finite search over the remaining parameters.

## 1. Annulus for the first difference

Write $r_0=h/(b+1)$, $B_2=n(n-1)/2$, and
$$P_b(t)=B_b(S_b(t)-S_2(t))=\sum_{j=0}^{b-1}B_jt^{b-1-j}-\frac{B_b}{B_2}(t+n).$$

Every root satisfies $|t|<n/2$. For completeness, on $|x|\le2/n$ the reciprocal polynomial is
$$F_b(x)=\sum_{j=0}^{b-1}B_jx^j-\frac{B_b}{B_2}x^{b-2}(1+nx).$$
The generalized binomial series has modulus $|(1+x)^n|\ge(1-2/n)^n>(3/4)^8$ (the function $(1-2/n)^n$ increases for $n>2$, by differentiating its logarithm). The discarded tail is at most $(4/3)2^b/b!$: the first term has magnitude at most $2^b/b!$ and the successive absolute term ratios are at most $1/4$. For $b\le j\le n$, this follows from $2(n-j)/(n(j+1))\le2/(b+1)$; for $j>n$, it follows from $2(j-n)/(n(j+1))<2/n$. The zero-terminated integer series is included. The correction term is at most $(3/2)2^b/b!$, since $B_b/B_2\le2n^{b-2}/b!$. The sum is at most $68/945<(3/4)^8$ already for $b=7$ and decreases thereafter. Hence $F_b$ has no zero there. Also $P_b(0)>0$, as is shown below.

All coefficients of $P_b$ are positive. In descending order the unmodified ratios of a coefficient to the preceding coefficient are at least $(h+4)/(b-3)$; the last two ratios are
$$L_2=\frac{h+3}{b-2}\left(1-\frac{2(h+1)(h+2)}{b(b-1)n(n-1)}\right)>\frac{(h+3)(b+1)}{b(b-1)}>\frac{h+2}{b+1},$$
$$L_1=\frac{n(h+2)}{(b+1)n-2(b-1)}>\frac{h+2}{b+1}.$$
Here $L_2$ is the coefficient of $t$ divided by that of $t^2$, and $L_1$ is the constant divided by the coefficient of $t$. The first inequality uses $(h+1)(h+2)<n(n-1)$ for $b\ge4$. For the last identity, subtract the constant and linear corrections and simplify; the denominator factors as $(b-2)(n+1)((b+1)n-2(b-1))$. All expressions are positive. The Enestrom--Kakeya theorem now gives
$$|t|>\frac{h+2}{b+1}=r_0(1+2/h).\tag{1}$$

### Stronger lower bound for $h\ge b\ge64$

We prove that no root lies in $|t|\le r$, where $r=r_0(1+3/b)$. Write $P_b(rz)=\sum_{j=0}^{b-1}u_j z^j$ with positive $u_j$. The preceding ratios imply
$$u_1/u_0<1+3/b,\qquad u_2/u_1<\frac{(b+3)(b-1)}{(b+1)^2}<1.$$
For $3\le j\le b-1$,
$$\frac{u_j}{u_{j-1}}=r\frac{b-j}{h+j+1}<\frac{(b+3)(b-j)}{b(b+1)}\le1-\frac{j-2}{b}.$$
Thus $\Delta_1=u_1-u_0<3u_1/b$, and the losses $\Delta_j=u_{j-1}-u_j$ ($2\le j<b$), $\Delta_b=u_{b-1}$, are nonnegative. For $3\le j<b$, $\Delta_j\ge(j-2)u_{j-1}/b$.

For $j\ge2$ the ratios also satisfy
$$\frac{u_j}{u_{j-1}}\ge r\frac{b-j}{h+j+1}\ge v_j(b):=\frac{(b+3)(b-j)}{(b+1)(b+j+1)},$$
where the modified linear coefficient in the denominator of $u_2/u_1$ can only increase the ratio, and the second inequality uses $h\ge b$. For fixed $2\le j\le8$, $v_j$ is increasing in $b\ge64$. Indeed
$$1-v_j(b)=\frac{(2j-1)b+4j+1}{(b+1)(b+j+1)},$$
whose derivative has numerator $-(2j-1)b^2-2(4j+1)b-(2j^2+8j+3)<0$.
Let $w_j=(j-2)\prod_{i=2}^{j-1}v_i(64)$. Exact rational arithmetic gives
$$\min(w_3,w_4)>19/20,\quad \min(w_5,w_6)>47/20,\quad\min(w_7,w_8)>14/5.$$
Consequently these are also strict lower bounds on the minima of the respective paired losses divided by $u_1/b$.

For $|z|=1$, the triangle inequality $|1-z|=|z^{j+1}-z^j|\le|1-z^j|+|1-z^{j+1}|$ and Cauchy--Schwarz give
$$(1-\Re z^j)+(1-\Re z^{j+1})\ge\tfrac12(1-\Re z).$$
By the harmonic minimum principle this inequality holds throughout $|z|\le1$. Using the three disjoint pairs $(3,4),(5,6),(7,8)$, we get for $|z|\le1$, $z\ne1$,
$$\Re((1-z)P_b(rz))=-\Delta_1(1-\Re z)+\sum_{j=2}^b\Delta_j(1-\Re z^j)>0,$$
since $(19/20+47/20+14/5)/2=61/20>3$ and $1-\Re z>0$. At $z=1$ the polynomial is positive. This proves
$$|t|>r_0(1+3/b)\quad(h\ge b\ge64).\tag{2}$$

## 2. A normalized tail quotient required by the last equality

Suppose a common value exists. The first annulus gives $t\ne0,-n$, so $S_2=(t+n)/B_2\ne0$. Let
$$R_j=B_{b+j}/B_b,\quad a_j=R_j/r_0^j,\quad z=r_0/t,\quad P(z)=\sum_{j=0}^{M-1}a_jz^j,\quad Q(z)=\sum_{j=0}^{M-1}a_{j+1}z^j.$$
The coefficients satisfy $a_0=a_1=1$, and are positive and nonincreasing, with
$$\rho_j=a_{j+1}/a_j=\frac{1-j/h}{1+j/(b+1)}\quad(0\le j<M).$$
By (1), $|z|<1$; $P(z)\ne0$ by Enestrom--Kakeya or telescoping. The recurrence for $S_m$ over the final gap gives
$$(t^M-R_M)S_2+\sum_{j=0}^{M-1}R_j t^{M-1-j}=0.$$
Writing the sum as $L=t^{M-1}P(z)$ and $U=t^{M-1}r_0Q(z)$, we have $tL-U=t^M-R_M$. Therefore necessarily
$$\beta:=t+\frac{B_2}{t+n}=\frac{U}{L}=r_0\frac{Q(z)}{P(z)}.\tag{3}$$

Put $\lambda=1/h+1/(b+1)$, $J=\sqrt{2/\lambda}$, $W=1-a_M$. Since $1-\rho_j\le j\lambda$ and $a_j\le1$, telescoping gives
$$1-a_j\le j(j-1)/J^2,\qquad W\le\min(1,M^2/J^2).$$
For $0<s<1$, $|z|\le s$, telescoping on $|z|=s$ gives
$$|(1-z)P(z)|\ge1-\sum_{j=1}^{M-1}(a_{j-1}-a_j)s^j-a_{M-1}s^M=(1-s)P(s).$$
Also $|Q-P|\le W$. By maximum modulus (the quotient is holomorphic on $|z|<1$),
$$\left|\frac{Q(z)}{P(z)}\right|\le1+\frac{(1+s)W}{(1-s)P(s)}.\tag{4}$$
For $q=\min(M,\lfloor J\rfloor)\ge1$ and $\delta=1-s$, Bernoulli and the coefficient bound give $a_js^j\ge1-j(j-1)/J^2-j\delta$ for $0\le j<q$. The exact sums yield
$$P(s)\ge q\left(1-\frac{(q-1)(q-2)}{3J^2}-\frac{(q-1)\delta}{2}\right)\ge q(2/3-J\delta/2).\tag{5}$$

We now bound (3) uniformly. Write $\theta=h/n$; then $r_0/n=\theta/(b+1)$ and
$$\theta^2\lambda=\frac{\theta(n+1)}{(b+1)n}<\frac{\theta}{b},\qquad \theta/J<\sqrt{\theta/(2b)}.\tag{6}$$

**Case $h\ge b$.** Use $s=b/(b+3)$ by (2). Here $\sqrt b\le J\le\sqrt{2(b+1)}$, so $J\ge8$ and $J\delta/2\le3\sqrt{2(b+1)}/(2b)\le2/7$ (squaring: $882(b+1)\le16b^2$ for $b\ge64$). Thus $q\ge(7/8)\min(M,J)$ and (5) gives $P(s)\ge\frac13\min(M,J)$. Hence $W/P(s)\le3/J$, and (4) gives $|Q/P|\le1+(2b+3)/J$. By (6), using $\sqrt2>7/5$,
$$\frac{r_0}{n}|Q/P|<\frac1{65}+\left(2+\frac1{65}\right)\frac5{56}=\frac{711}{3640}<\frac29.$$

**Case $32\le h<b$.** Use $s=h/(h+2)$ by (1). Here $\sqrt h\le J\le\sqrt{2h}$, $J\delta/2\le\sqrt{2/h}\le1/4$ and $q\ge(4/5)\min(M,J)$. By (5), again $P(s)\ge\frac13\min(M,J)$; hence $|Q/P|\le1+3(h+1)/J$. As $\theta<1/2$ and $(h+1)/(b+1)<1$, (6) gives
$$\frac{r_0}{n}|Q/P|<\frac1{65}+\frac3{16}=\frac{211}{1040}<\frac29.$$

**Case $1<h<32$.** Again $s=h/(h+2)$. In (4) use $W\le1$ and $P(s)\ge1$ to get $|Q/P|\le h+2$. Now $\theta<1/3$, giving
$$\frac{r_0}{n}|Q/P|<\frac{34}{195}<\frac29.$$

In every case $|r_0 Q/P|<2n/9$.

## 3. Contradiction on the entire first-difference disk

Let $w=t/n$, so $|w|<1/2$, and $\alpha=(n-1)/(2n)>49/100$ since $n>65$. The analytic function $\beta/n=w+\alpha/(1+w)$ on $|w|\le1/2$ has real part greater than $2/9$ on the boundary. Indeed for $x=\Re w$ there,
$$\Re(\beta/n)=x+\frac{\alpha(1+x)}{5/4+2x}>\frac29,$$
since multiplying by the positive denominator and using $\alpha\ge49/100$ leaves the positive quadratic $2x^2+(583/450)x+191/900$, with discriminant $-3911/202500<0$. The harmonic minimum principle gives the same strict inequality throughout the disk. In particular $|\beta|>2n/9$, contradicting (3) and Section 2. This completes the proof.

## Reproduction and limits

- ../sims/scherbak_long_gap125.py checks the rational witness pairs and scalar inequalities exactly (no floating-point or ambient sampling).
- ../sims/ScherbakLongGap125.lean kernel-checks the exact witness comparisons, derivative polynomial identity and its sign, the squared bound and scalar rational inequalities. Locally passed Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; the 17 reported axiom dependencies are only the usual propext, Classical.choice, Quot.sound or none. The complex analysis and full theorem have not been formalized in Lean.
- The first-index-two family is not completely resolved. The threshold 64 is a sufficient constant, not claimed sharp. Independent review requested. This is a companion advance only, distinct from the original rank-four disproof and its source/priority gate.
