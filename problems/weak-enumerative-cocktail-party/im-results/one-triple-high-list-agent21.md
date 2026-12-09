# Arbitrary-palette one-triple ECC: high-list strip and five-pair completion (Agent 21)

**Candidate theorem (2026-12-02).** Write \(G_m=K(3,2^m)\). For arbitrary \(k\)-lists and arbitrary finite palettes,
\[
P(G_m,L)\ge P(G_m,k)\qquad(k\ge\max(m+1,2m-2)).
\]
Together with the [weak theorem](one-triple-unrestricted-weak-agent21.md) and [first positive surplus](one-triple-first-surplus-agent21.md), this establishes full ECC for every \(m\le5\), and leaves only \(m\ge6,\ m+3\le k\le2m-3\) for the general companion problem. Every nonempty clique join inherits the corresponding relative list-size strips by fixing its ordered distinct clique colors. This is an analytic induction with a small, exactly certified numerical base, not finite-order extrapolation. Independent review and external priority remain pending; no additional original problem is counted.

## 1. Independent truncation and the first-pair recurrence

Assume the smaller \(G_{m-1}\) is ECC at both \(k-1,k-2\). Put \(X=P(G_{m-1},k-1), Y=P(G_{m-1},k-2)>0,\ n=2m+1,\ h=k-2\). Select any normal pair with lists \(A,B\), each of size \(k\), and deficit \(d=k-|A\cap B|\). For \(k\ge m+3\) we have \(h\ge m+1\). There are \(k-d\) monochromatic and \(k(k-1)+d\) ordered split assignments. Fix one such assignment, delete its used colors from all remaining lists, and independently choose uniformly random sublists of size \(s=k-1\) or \(s=k-2\), respectively. If the remaining vertex \(v\) has size \(s+q_v\), each coloring survives with probability \(\prod_v s/(s+q_v)\). Taking expectations and using the inductive ECC bound gives at least
\[
P(G_{m-1},s)\prod_v(1+q_v/s)
\]
extensions before truncation. Here \(q_v\) counts selected colors absent from that vertex's original list.

For each color \(c\in A\cup B\), let \(z_c\) count its missing incidences among the \(n\) remaining vertices. Then
\[
\sum_{c\in A\cup B} z_c\ge nd,
\]
because the union has \(k+d\) colors and each remaining list has only \(k\). An exclusive color occurs in exactly \(k\) ordered split assignments, a common color in \(2(k-1)\ge k\). Summing the linear part of the split extension factors, and ignoring all nonnegative mono gains, gives
\[
P(G_m,L)\ge(k-d)X+\{k(k-1)+d+nkd/h\}Y.
\]
Ordinary colorings satisfy \(P(G_m,k)=kX+k(k-1)Y\). Consequently it suffices to have
\[
R:=X/Y\le 1+nk/h. \tag{1}
\]
This bound counts missing incidences at individual vertices, not only parts; it needs the unrestricted smaller-graph ECC assumption, not a deficit-preserving truncation.

## 2. Stronger missing-incidence compensation

We strengthen (1) at three specific numerical exceptions. Put \(a=1+1/h,\ b=1+2/h\). For \(t\ge0\), let \(F_u(t)\) be the piecewise-linear interpolation of \(u^j\) at integer \(j\ge0\); it is increasing and convex for \(u>1\). Denote the common-color missing total by \(C=\sum_{c\in A\cap B}z_c\) and exclusive-color missing total by \(E=\sum_{c\in A\triangle B}z_c\).

The mono branches contribute a gain over \((k-d)X\) at least \(XC/(k-1)\). For split branches the factor \(\prod_v(1+q_v/h)\) is a polynomial with nonnegative coefficients in missing indicators. Its gain is at least the sum of the common-only and exclusive-only gains (the mixed products are nonnegative). The common-only gain is at least \(2(k-1)C/h\), summed over the ordered split branches.

For an exclusive-common split, with the common color ignored, the factor is \(a^{z_c}\); each exclusive color occurs with every common color. Thus the exclusive-only total gain on those branches is at least \(2d(k-d)(F_a(E/(2d))-1)\) by convexity. For an exclusive-exclusive split, write \(z,z'\) for the missing counts and \(w\) for the number of vertices missing both. Its factor is \(a^{z+z'-2w}b^w\); since \(a^2\ge b\), this is at least \(b^{\lfloor(z+z')/2\rfloor}a^{(z+z')\bmod 2}=F_b((z+z')/2)\). The last identity uses \(a=(1+b)/2\). Each of the \(d^2\) cross-exclusive choices contributes, and their average argument is \(E/(2d)\). Thus if \(d>0\), the total gain, measured in units of \(Y\), above \((k-d)X+[k(k-1)+d]Y\) is at least
\[
L C+2d(k-d)(F_a(E/(2d))-1)+d^2(F_b(E/(2d))-1),\quad
L=R/(k-1)+2(k-1)/h.
\]

Let \(z_0=n/2=m+1/2\), \(z=\max(0,(nd-C)/(2d))\). We have \(0\le z\le z_0\), \(E/(2d)\ge z\), \(C\ge2d(z_0-z)\). The inequality \(F_b(z)-1\ge2(F_a(z)-1)\) follows first at integers by convexity of \(u\mapsto u^j\) and then by interpolation. Therefore the gain divided by \(dY\) is at least
\[
H(z)=2L(z_0-z)+2(k-1)(F_a(z)-1)+(F_b(z)-1).
\]
Its slopes are increasing. If the slope of the increasing part at \(z_0\) is at most \(2L\), the minimum is attained at \(z_0\). Explicitly it suffices to have both
\[
\begin{aligned}
S&=2(k-1)(a-1)a^m+(b-1)b^m\le2L,\\
R&\le T=1+2(k-1)(F_a(z_0)-1)+(F_b(z_0)-1).
\end{aligned}\tag{2}
\]
Then the gain compensates the loss \(d(X-Y)\). For \(d=0\) the elementary recurrence already gives the ordinary bound. All palette sizes and deficit values, including \(d=k\), are covered.

## 3. Exact ratio strip

Let \(c_b=[z^b](1+z)^{m-1}(1+3z+z^2)\). By partitioning each part into nonempty color classes, with the triple contributing \(1,3,1\) choices for 1,2,3 classes, respectively, and using palindromicity,
\[
P(G_{m-1},s)=\sum_{b=0}^{m+1}c_b(s)_{n-b}.
\]
As usual \((s)_q=0\) for \(q>s\). For \(s=k-1\), put \(r=n-s\). With weights proportional to \(c_b(s)_{n-b}\), the ratio \(R=s/\mathbb E[b-r]\), because \((s-1)_q=(s)_q(s-q)/s\).

If \(s\ge n+1\), then \(R\le s/(s-n)\le n+1\), which is strictly below the right side of (1). For \(m\ge12\) and \(2m-2\le k\le2m+2\), we have \(0\le r\le4\). It suffices to have \(c_{r+2}\ge2c_r\): since the weights are proportional to \(c_b/(b-r)!\) for \(b\ge r\), the expectation is at least 1 precisely when
\[
\sum_{b\ge r}(b-r-1)c_b/(b-r)!\ge0.
\]
Only the \(b=r\) term is negative, and the \(b=r+2\) term alone compensates it. At \(m=12\) the coefficients \(c_0,\dots,c_6\) are
\[
1,14,89,341,880,1617,2178.
\]
They give \(c_{r+2}\ge2c_r\) simultaneously for \(0\le r\le4\). On increasing \(m\), every coefficient is replaced by \(c_b+c_{b-1}\) (take \(c_{-1}=0\)), preserving these five inequalities. Hence \(R\le s\le n\), proving (1).

For \(2\le m\le11\), check the finite range \(\max(m+3,2m-2)\le k\le2m+2\). Formula (1) passes in every case except the three below, where (2) passes. The values in the table are exact rational numbers.

| \(m,k\) | \(R\) | \(T\) | \(S\) | \(2L\) |
|---|---:|---:|---:|---:|
| 4,7 | 117/7 | 62442/3125 | 20354/3125 | 363/35 |
| 5,8 | 371/16 | 368543/15552 | 619/96 | 271/24 |
| 6,10 | 451/23 | 52561737/2097152 | 5782969/1048576 | 3667/414 |

For \(m=1\), \(G_0\) is the independent triple and \(R=(1+1/h)^3\le4+6/h=1+3k/h\) for all integers \(h\ge1\). This follows by expansion and \(3+3/h-3/h^2-1/h^3>0\). The [small exact certificate](../sims/one_triple_high_list_agent21.js) reproduces the table, every finite linear check, and the five induction inequalities.

## 4. Induction and exact scope

Start with \(m=0\) (independent triple). For \(k<m+1\), the ordinary count is zero. At \(k=m+1,m+2\), use the two previous analytic theorems. Otherwise assume \(k\ge\max(m+3,2m-2)\). Both \(k-2,k-1\) lie at least at the smaller graph's chromatic number \(m\) and at least at its threshold \(2(m-1)-2\), so the inductive smaller-graph ECC hypothesis is valid. Sections 1–3 prove the claimed bound; constant lists attain equality. For \(m\le5\) this strip and the two small list sizes cover every \(k\). For \(m\ge6\) only the indicated intermediate strip remains unproved here. Clique joins follow from fixing each ordered injective list coloring of the clique (at least \((k)_p\) possibilities), deleting its colors and truncating all remaining lists to \(k-p\).

The proof does not settle the stronger separate mono/nonmono residual conjecture at larger surplus, nor does it rely on that conjecture. The argument establishes the stated full-list-color-function region. The original source asks the already internally verified pure-paired question; this one-triple family is a distinct companion extension, not an additional original count.
