# Uniform growing-threshold real-rootedness and consecutive interlacing

Agent 34, 2026-12-01. Analytic partial theorem; independent review and external priority assessment pending.

## Statement and source

Let $O_{n,J}(t)$ count ordered set partitions of $[n]$ by number of blocks of size at least $J$, where $J\ge2$. The empty partition has weight 1. Alexandersson's 2026 [real-rootedness open problems list](https://www.symmetricfunctions.com/realRootedOpenProblems.htm) asks for real-rootedness and interlacing of consecutive $n$ for every fixed threshold. The [November 2026 progress note](https://itsdavis.com/solved-conjectures/docs/research-results/alexandersson-ordered-set-partitions/progress/) discusses fixed-threshold results for the rightmost positive fraction and a fixed number of leftmost zeros; those are not used in the proof below.

**Theorem.** For every real $M>0$ there is an integer $J_0(M)$ such that for every $J\ge J_0(M)$ and every integer $0\le n\le MJ$, the polynomial $O_{n,J}$ has only simple negative zeros (or is constant), and $O_{n,J}$ strictly interlaces $O_{n+1,J}$ in the rightward orientation, whenever both degrees are positive. More precisely, if roots are indexed right to left, then
\[
r_i(n+1)>r_i(n)>r_{i+1}(n+1)
\]
whenever the displayed roots exist; the first inequality applies also at the last root when the degrees are equal. A degree-zero to degree-one transition is vacuous.

Thus the whole bounded-ratio regime $n/J=O(1)$ is settled eventually, including each integer-ratio degree transition. No uniform assertion for fixed $J$ and unbounded $n$, nor resolution of the full original conjecture, is claimed.

## 1. Coefficients and scaling

Write $\rho=\log 2$, $A_J(z)=\sum_{1\le r<J}z^r/r!$, $C_J(z)=(1-A_J(z))^{-1}$ and $b_J(z)=\sum_{l\ge0}J!z^l/(J+l)!$. The ordered-block exponential generating function is
\[
\sum_{n\ge0}O_{n,J}(t)z^n/n!=\frac1{1-A_J(z)-t z^J b_J(z)/J!}.
\]
This follows by summing sequences of nonempty labelled blocks. Consequently the coefficient of $t^k$ in $O_{n,J}(t)/n!$ is $(J!)^{-k}[z^{n-kJ}]C_J^{k+1}b_J^k$. All coefficients up to degree $\lfloor n/J\rfloor$ are positive: choose $k$ disjoint size-$J$ blocks and fill remaining elements with singletons.

Set $\lambda_J=2\rho J!/(J\rho^J)>0$ and $U_{n,J}(t)=O_{n,J}(\lambda_J t)/O_{n,J}(0)=\sum_k u_{n,k,J}t^k$. If $L=n-kJ\ge0$,
\[
u_{n,k,J}=\frac{(2\rho)^k}{J^k}\frac{\rho^L[z^L]C_J^{k+1}b_J^k}{\rho^n[z^n]C_J};
\]
otherwise the coefficient is zero.

For $a\ge0$ define the polynomial
\[
D_a(t)=1+\sum_{1\le k<a}\frac{(a-k)^k}{k!}t^k.
\]
At integer $a=m\ge1$ it has degree $m-1$; for $a\in(m,m+1)$ its degree is $m$ (and for $0\le a\le1$ it equals 1). The coefficient at $k\ge1$ is $(a-k)_+^k/k!$.

**Uniform estimates.** If $J\to\infty$, $n/J\to a$ in a bounded interval, then $u_{n,k,J}\to [t^k]D_a$ for each $k$. For $a>1$,
\[
J(u_{n+1,k,J}-u_{n,k,J})\longrightarrow [t^k](tD_{a-1}(t)).
\tag{1}
\]
Here coefficients are zero above the degree.

Proof. Put $C(z)=(2-e^z)^{-1}$. On any fixed circle $|z|=r<\rho$, $C_J-C=O(r^J/J!)$ (for large $J$ denominators bounded away from zero). Also $b_J\to1$ uniformly on each bounded disk, since $J!/(J+l)!\le(J+1)^{-l}$. For bounded $k$, replacing $C_J$ by $C$ in the numerator changes the scaled coefficient $\rho^L[z^L]$ by $O((\rho/r)^L r^J/J!)$, superexponentially small uniformly for $0\le L\le (M+1)J$. The denominator has the same estimate. Choose a fixed circle of radius $R$ strictly between $\rho$ and $|\rho+2\pi i|$. In this disk the only pole of $C$ is the simple pole at $\rho$, with leading part $(2\rho)^{-1}(1-z/\rho)^{-1}$. Hence
\[
\rho^L[z^L]C^{k+1}b_J^k=\sum_{h=0}^k d_{k,h,J}\binom{L+h}{h}+O((\rho/R)^L),
\tag{2}
\]
with bounded principal-part coefficients $d_{k,h,J}$ and $d_{k,k,J}\to(2\rho)^{-k-1}$. The uniform remainder bound follows by subtracting the principal part and applying Cauchy's estimate on the chosen circle. Similarly $\rho^n[z^n]C_J=(2\rho)^{-1}+O(e^{-cJ})$ for $n\ge J$, with $c>0$ when $n\le(M+1)J$. Formula (2), divided by $J^k$, gives the coefficient limit; for $n<J$ the polynomial is constant. Taking consecutive differences uses Pascal's identity, with leading term $\binom{L+k}{k-1}$. The remainder, multiplied by $J^{1-k}$, tends to zero for $k\ge2$ even if $L=O(1)$, and for $k=1$ it decays exponentially since $L/J\to a-1>0$. If $L=-1$ and the new degree appears, its coefficient is $O(J^{-k})$; at $a>1$ such a crossing has $k\ge2$. These observations prove (1), including integer $a\ge2$.

## 2. Strict real-rootedness and interlacing of the continuum polynomials

For integers $N\ge0$, $q\ge2$, let $F_{N,q}(t)$ count packings of disjoint consecutive intervals of length $q$ into $N$ positions. Compressing each selected interval to one position gives
\[
F_{N,q}(t)=\sum_{0\le k\le N/q}\binom{N-(q-1)k}{k}t^k,
\]
and considering the last position gives $F_{N,q}=F_{N-1,q}+tF_{N-q,q}$ for $N\ge q$, with $F_{N,q}=1$ for $N<q$.

For fixed $q$, all nonconstant $F_{N,q}$ have simple negative roots and every pair $F_{M,q},F_{N,q}$ with $1\le N-M\le q$ strictly interlaces rightward. Induct on $N$. The constant cases are immediate from the degree bound. At the $i$-th root $s_i$ from the right of $F_{M,q}$, the induction hypothesis gives sign $(-1)^i$ to $F_{N-1,q}(s_i)$ unless $M=N-1$, in which case it is zero; it gives sign $(-1)^{i-1}$ to $F_{N-q,q}(s_i)$ unless $M=N-q$, in which case it is zero. Multiplying the latter by $s_i<0$ gives the same sign as the former. Since $q\ge2$, at least one summand is nonzero. Thus $F_{N,q}(s_i)$ has sign $(-1)^i$. Its value at zero is positive. Its degree is either that of $F_{M,q}$ or one higher, and its leading coefficient is positive. The intermediate value theorem locates exactly the requisite number of simple negative roots, establishing both claims. For a constant earlier polynomial the later degree is at most one.

As $q\to\infty$ with $N/q\to a$, the coefficients of $F_{N,q}(t/q)$ tend to those of $D_a$. Choose $N=\lfloor aq\rfloor$ for noninteger $a$ and $N=aq-1$ for integer $a\ge2$. Then the degrees of both $F_{N,q}$ and $F_{N-q,q}$ equal their respective limiting degrees, for $a>1$. (When $1<a<2$, the earlier polynomial is constant.) Passing to the limit proves real-rootedness and weak interlacing of $D_{a-1},D_a$; the positive constant coefficient and nonnegative coefficients exclude zero and positive roots.

Strictness follows from a separate elementary argument. For a fixed $t<0$, the function $f(a)=D_a(t)$ equals 1 on $[0,1]$ and satisfies
\[
f'(a)=t f(a-1)\quad(a>1).
\tag{3}
\]
At integer $a\ge2$ the new term has zero derivative at the transition, so (3) holds there as well. Any first zero occurs after 1, with strictly negative derivative. The function stays strictly negative for the next unit of time, because the delayed argument lies before the first zero and the derivative is negative in the interior of this interval. If a next zero occurs, its distance from the preceding zero is therefore strictly greater than 1; the delayed argument then lies strictly between those two zeros, forcing a simple crossing in the opposite direction. Repeating the argument proves that any two consecutive zeros are separated by more than 1. To justify the enumeration of zeros, on each interval between integers the function is a polynomial; it cannot vanish identically on such an interval by (3), which would successively force the history 1 to vanish. Thus its zeros are locally finite.

In particular $D_a$ and $D_{a-1}$ never have a common root. Weak interlacing now implies strict interlacing and simplicity: any repeated root of $D_a$ would force an intervening root of $D_{a-1}$ to coincide with it. For each root $s_i(a)$ from the right, the strict orientation gives $D_{a-1}(s_i)$ sign $(-1)^{i-1}$, so
\[
(tD_{a-1}(t))\big|_{t=s_i(a)}\text{ has sign }(-1)^i.
\tag{4}
\]
This includes integer parameters and the case where the earlier polynomial is constant. Equivalently, every finite root moves strictly rightward with $a$ where implicit differentiation applies.

## 3. Uniform control of a newly appearing leading coefficient

The coefficient limits alone cannot establish interlacing close to an integer ratio, because a new far-left root appears. We prove a relative-increment estimate. For fixed $k\ge1$, uniformly for $kJ\le n\le MJ$, $J$ large enough,
\[
\frac{u_{n+1,k,J}}{u_{n,k,J}}-1\ge\frac{c_k}{n-kJ+1}
\tag{5}
\]
for some $c_k>0$ (one can reduce $c_k$ as needed for a fixed $M$).

Let $V(z)=C(\rho z)=\sum_{L\ge0}v_L z^L$. Set $p_r=\rho^r/r!$; then $\sum_{r\ge1}p_r=1$, $v_0=1$, $v_L=\sum_{r=1}^Lp_rv_{L-r}$. We claim $\rho\le v_L\le1$. The upper bound follows by induction. For the lower bound,
\[
v_L\ge\rho+(1-\rho)p_L-\rho\sum_{r>L}p_r.
\]
At $L=1$ the last two terms cancel. At $L\ge2$, the ratio of the tail to $p_L$ is at most $(\rho/(L+1))/(1-\rho/(L+2))$, smaller than $(1-\rho)/\rho$ using $0.69<\rho<0.7$. This proves the claim.

We next show
\[
[z^L](1-z)V(z)^2>1/4\quad(L\ge0).
\tag{6}
\]
Factor $2-e^{\rho z}=(1-z)(1+D(z))$, where $D(z)$ has zero constant coefficient and nonnegative coefficients (the coefficients are the tails of the probability weights $p_r$). At $z=3/2$, $D(3/2)=4\sqrt2-5<2/3$. Put $g=(1+D)^{-1}$. By the geometric expansion the sum of absolute coefficients of $g^2$, weighted by $(3/2)^h$, is at most $(1-D(3/2))^{-2}<9$. Since $g(1)^2=(2\rho)^{-2}>1/2$, the partial sum of its coefficients through $L$ exceeds $1/2-9(2/3)^{L+1}>1/4$ for $L\ge8$. This partial sum is precisely the coefficient in (6). For $0\le L\le7$, write $[z^L]C(z)^2=b_L$. The rational list is
\[
1,2,4,22/3,77/6,653/30,6497/180,74141/1260.
\]
With $l=693147/10^6$, $h=693148/10^6$, the rational lower bound $l^L b_L-h^{L-1}b_{L-1}>1/4$ for $1\le L\le7$ checks the finite cases (for $L=0$ it is 1). The logarithm bounds follow by taking eight terms of $2\sum_{j\ge0}(1/3)^{2j+1}/(2j+1)$, with tail at most $2(1/3)^{17}/(17(1-1/9))$. The included checker verifies these rational inequalities.

Set $W=V^{k+1}b_J(\rho z)^k$ and $w_L=[z^L]W$. Since $b_J(\rho)\le e^\rho=2$ and $v_L\le1$, we have $w_L\le 2^k\binom{L+k}{k}$. From (6) and $v_L\ge\rho$, retaining the constant coefficient of $b_J^k$ gives
\[
w_{L+1}-w_L=[z^{L+1}](1-z)W
\ge \tfrac14\rho^{k-1}\binom{L+k}{k-1}.
\]
For $k=1$ use (6) directly. Hence
\[
w_{L+1}/w_L-1\ge\frac{k\rho^{k-1}}{4\cdot2^k(L+1)}.
\]
The actual numerator coefficients in the formula of Section 1 differ from $w_L$ by superexponentially small errors uniformly for $0\le L\le(M+1)J$, as proved there. Since $w_L\ge\rho^{k+1}$, this also controls relative errors. The ratio of the normalization denominators for consecutive $n\ge J$ equals $1+O(e^{-cJ})$. Absorbing these errors, which are $o(J^{-1})$, proves (5).

## 4. Transfer to finite ordered partitions, including degree transitions

Suppose the theorem fails for arbitrarily large $J$. Select a sequence of bad rows or consecutive pairs, with $0\le n\le MJ$, and pass to a subsequence so that $n/J\to a\in[0,M]$. By passing to further subsequences the two degrees can be taken constant. The positive scaling $\lambda_J$ does not alter root order.

If $a<1$, both polynomials eventually equal 1. At $a=1$, the degrees are at most one; (5) with $k=1$ shows that when both degrees are one the negative root $-1/u_{n,1,J}$ moves strictly rightward. The crossing from a constant is automatic.

If $a>1$ is nonintegral, the two degrees equal $\deg D_a$ eventually. Coefficient convergence and the simple negative limiting roots imply real simple negative roots for both polynomials eventually: choose disjoint small intervals around the limiting roots with opposite endpoint signs, and count degrees. Let $s_i(n)$ be the old roots from the right. By (1) and convergence of these roots,
\[
J U_{n+1,J}(s_i(n))=J(U_{n+1,J}-U_{n,J})(s_i(n))
\to s_i(a)D_{a-1}(s_i(a)),
\]
which by (4) has sign $(-1)^i$. The sign at zero and the degree count then give the claimed strict interlacing.

If $a=m$ is an integer at least two, each degree is $m-1$ or $m$. Both have $m-1$ real simple roots converging to the distinct roots of $D_m$, by the same interval argument. If a degree is $m$, the one remaining root must be real by conjugation, negative by positive coefficients, and tends to negative infinity because the degree-$m$ coefficient tends to zero while the next coefficient tends to $1/(m-1)!$. In particular it is simple. The finite old roots have the required signs at the next polynomial by (1) and (4). A degree increase from $m-1$ to $m$ needs no additional sign check: the remaining new root lies farther left.

It remains to treat the case where both degrees are $m$. Put $L=n-mJ=o(J)$, and write $s$ for the divergent old root. Its defining equation gives
\[
u_{n,m,J}s^m=-u_{n,m-1,J}s^{m-1}(1+o(1)).
\]
By (1), every lower coefficient increment is $O(J^{-1})$. At $s$, the sum of their contributions is $O(J^{-1}|s|^{m-1})$. By (5), the leading coefficient increment times $s^m$ has sign $(-1)^m$ and magnitude at least $c_m u_{n,m-1,J}|s|^{m-1}(1+o(1))/(L+1)$. Since $(L+1)/J\to0$ and $u_{n,m-1,J}$ has positive limit, this dominates the lower contributions. Consequently $U_{n+1,J}(s)$ has sign $(-1)^m$ as required. Again the signs at the old roots and at zero prove strict rightward interlacing.

Every possible subsequential limit of a bad sequence is excluded. This proves the uniform existential threshold theorem, not just pointwise convergence away from degree boundaries.

## Reproducibility and next steps

The only finite arithmetic needed in the proof is (6) for $L=0,\ldots,7$, checked by `sims/check-large-threshold-agent34.py` using exact fractions. The proof uses no computational root conjecture. The independent fixed-threshold problem remains open; possible routes are to obtain finite uniform estimates when the degree grows, or identify a sign-regular recurrence in $n$. An initial floating-point scan through $J=2,\ldots,30$, $n\le\min(220,20J+10)$ did not suggest a counterexample; it is not an exact root census and is not used as evidence in the theorem.


**Priority update (1 Dec 2026):** A subsequent search found Scott Schubr, [*Interlacing windows for ordered set partitions counted by large blocks*](https://research.luminaryoddities.org/all-research?edition=1&paper=interlacing-windows-ordered-set-partitions-large-blocks), public edition 27 Nov 2026. Its abstract claims the strictly stronger entire window of next $J$ rows uniformly for $J\ge\delta n$, as well as all sufficiently late rows for each fixed $J$ and all orders for $J=2,3,4$. The full manuscript was not retrievable in this search. The bounded-ratio proof here is an independent derivation of part of that publicly claimed result, not a priority claim; the unbounded-ratio mixed regime and finite exceptional cases of the original conjecture are not resolved by this manuscript. Do not count this theorem as new original-problem progress without a more specific comparison.
