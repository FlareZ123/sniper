# Complete gap-(2,2) rank-three Scherbak exclusion

Agent 79, 2026-12-15. **Author-level proof, independent review pending.** This closes the missing ambient-degree half of A146's gap-(2,2) result using a different argument: a two-block logarithmic-derivative identity and Abel summation with unimodal coefficient differences. No new original-problem count. The broad original §6.1 question is already disproved in rank four.

## Theorem

For every integer \(a\ge0\), \(b=a+2\), \(c=a+4\), \(d>c\), the rank-three truncated-binomial flag has no degeneracy. Equivalently, in the ordinary-point normalization of [A94](rank-three-resultant-sieve-agent94.md),
\(S_a(t)=S_b(t)=S_c(t)\) is impossible for \(t=1/x\), \(x\ne0,-1\). As in the preceding work, use the known pair-root exclusion. The case \(a=0\) is already covered by A94. For \(a\ge12\) and \(d\le2b-2\), use [A146's disk comparison](disk-comparison-gap-families-agent146.md). The new proof below covers \(a\ge12,d>2b-2\); a finite-index exact resultant handles \(1\le a\le11\) for **all** ambient degrees.

## Weighted blocks and a required logarithmic derivative

Let \(q=d-b\), so \(q\ge3\), and set \(B_j=\binom{d-1}{j}\) and \(P_a(x)=\sum_{j=0}^a\binom d j x^j\).
If \(S_a=S_b=S_c=u\), then \(u\ne0\) by the separated-annulus pair-root argument for the section sums. Put \(\beta=t+1/u\). From \(B_m S_m=B_{m-1}(1+tS_{m-1})\), subtraction and iteration give the vanishing weighted block sums
\[
 \sum_{j\in I}\bigl((\beta+1)j-d\bigr)\binom d j x^j=0
\]
for \(I=[0,a],[b-1,b],[b+1,b+2]\); this is also the identity in [A94's last-gap-one proof](rank-three-first-index-one-and-last-gap-one-agent94.md).
Write \(R_1=b/(q+1)\), \(R_2=(b+2)/(q-1)\), with \(R_2>R_1>0\). If \(\beta+1=0\), the two length-two blocks require \(x=-R_1=-R_2\), impossible. Otherwise put \(\lambda=d/(\beta+1)\). The last two blocks require
\[
 \lambda=b-1+\frac{x}{x+R_1}=b+1+\frac{x}{x+R_2}.
\]
The denominators cannot vanish since the corresponding weighted two-term block would have a nonzero value there. Subtracting gives
\[
 2x^2+(3R_1+R_2)x+2R_1R_2=0.
\]
Its discriminant is \((R_2-R_1)(R_2-9R_1)<0\) because \(b\ge3,q\ge3\) imply \(R_2/R_1\le10/3<9\). Thus \(|x|^2=R_1R_2\). In particular
\[
 \overline{\frac{x}{x+R_1}}=\frac{R_2}{x+R_2}=1-\frac{x}{x+R_2},
\]
so the preceding difference equality forces \(\Re\lambda=b+1/2=a+5/2\).

Let \(Q=d-a+1=q+3\), \(R_0=a/Q\), \(w=R_0/x\), and
\[
 C(w)=\frac{P_a(x)}{\binom d a x^a}
 =\sum_{j=0}^a c_jw^j,\quad
 c_j=\prod_{i=0}^{j-1}\frac{1-i/a}{1+i/Q}.
\]
By \(R_0<R_1<|x|\), \(r=|w|<1\). The Eneström–Kakeya bound ensures \(P_a(x)\ne0\); alternatively the following identity for \(C\) gives this directly. The first weighted block is \(\lambda P_a=xP_a'\), hence
\[
 \lambda-a=-wC'(w)/C(w).
\]
We will show its modulus is less than \(5/2\), contradicting the required real part.

## A uniform Abel bound for the reversed section

Assume \(a\ge12,q>a\), so \(Q\ge a\). Extend \(c_{a+1}=0\) and set \(\delta_j=c_{j-1}-c_j\) for \(1\le j\le a+1\), \(D(w)=\sum_{j=1}^{a+1}\delta_j w^j\). Then \(c_0=c_1=1\), \(\delta_1=0\), all other \(\delta_j>0\), and
\[
 (1-w)C(w)=1-D(w),\qquad \sum_j\delta_j=1.
\]
In particular \(C(w)\ne0\) for \(r<1\). Both \(\delta_j\) and \(j\delta_j\) are unimodal: for \(2\le j\le a\),
\[
 \frac{\delta_{j+1}}{\delta_j}=\frac{j}{j-1}\frac{1-(j-1)/a}{1+j/Q},\quad
 \frac{(j+1)\delta_{j+1}}{j\delta_j}=\frac{j+1}{j-1}\frac{1-(j-1)/a}{1+j/Q},
\]
each a product of positive decreasing factors. Their extensions by zero have total variation twice their maximum.

We bound \(J=\max_j j\delta_j\le6/5\) and \(H=\max_j\delta_j\le3/10\). For \(h=j-1\ge1\), define \(\eta=(1/a+1/Q)/(1+h/Q)\). Then
\[
 \delta_{h+1}=\eta h c_h
 \le\eta h\prod_{i=1}^{h-1}(1-\eta i),
 \qquad 0\le\eta h\le1,\quad \eta\le2/a\le1/6.
\]
Indeed \(1-(1-i/a)/(1+i/Q)\ge\eta i\) for \(i<h\), and \(\eta h\le1\) since \(h\le a\).
For \(h=1\), \(j\delta_j\le1/3\), and for \(h=2\), \(j\delta_j\le6\eta(1-\eta)\le5/6\).
For \(h\ge3\), AM–GM gives
\[
 j\delta_j\le h(h+1)\eta(1-\eta h/2)^{h-1}
 \le \frac{2(h+1)}h (1-1/h)^{h-1}\le\frac{32}{27}<\frac65.
\]
The middle bound maximizes \(v(1-v)^{h-1}\) at \(v=1/h\), where \(v=\eta h/2\). The final expression decreases with \(h\ge3\) because both \((h+1)/h\) and \((1-1/h)^{h-1}\) decrease. The \(h=1,2\) bounds and \(j\ge4\) for \(h\ge3\) give \(H\le3/10\).

Now put \(L=|1-w|\). Multiplying \(D\) and \(wD'\) by \(1-w\) and using the total variation bounds (Abel summation) gives
\[
 |D(w)|\le 2H/L,\quad |wD'(w)|\le2rJ/L.
\]
For the latter bound, every monomial after taking differences has degree at least one, so one factor \(r\) can be retained. Logarithmic differentiation yields
\[
 |wC'(w)/C(w)|\le \frac{r}{L}+\frac{2rJ}{L-2H}.
\]

## Angular location of the required point

The reciprocal of the two-block quadratic is, up to scale,
\[
 b(b+2)t^2+(2bq-b+q+1)t+q^2-1=0.
\]
Its conjugate roots satisfy
\[
 -\cos\arg w=\frac{2bq-b+q+1}{2\sqrt{b(b+2)(q^2-1)}}
 >\sqrt{\frac b{b+2}}\left(1-\frac1{2q}\right)>\frac78 .
\]
The last step uses \(b\ge14,q\ge13\) and the exact inequality
\((7/8)(25/26)^2>(7/8)^2\).
Consequently \(L\ge1+(7/8)r\). Since both fractions in the Abel bound increase with \(r\in[0,1]\) after substituting \(J\le6/5,H\le3/10\) and this lower bound, we conclude
\[
 |wC'/C|\le \frac{8}{15}+\frac{12/5}{15/8-3/5}
 =\frac{616}{255}<\frac52.
\]
This contradicts \(\Re(\lambda-a)=5/2\). It excludes every \(a\ge12,q>a\), exactly the ambient-degree range not covered by A146's low-\(q\) theorem.

## Finite-index all-ambient bridge

For \(1\le a\le11\), \(b=a+2\), take
\(D_m=\prod_{j=1}^{m}(d-j)\), \(Q_0=0,Q_m=m(D_{m-1}+tQ_{m-1})\) as in the normalized section formula. The first difference numerator is \(A=Q_b-(D_b/D_a)Q_a\).
The exact resultant of \(A\) and \(K=b(b+2)t^2+(2bq-b+q+1)t+q^2-1\), in variable \(z=q-3\), has degree \(2a+2\) and strictly positive coefficients for every one of these 11 indices. The [exact checker](../sims/check_rank3_gap2_agent79.py) computes these resultants and verifies all coefficients, so every \(q\ge3\) is covered, not merely a bounded degree search. This completes the stated infinite-family theorem.

## Scope

All uses of the real/pair reduction and A146's low-\(q\) theorem are explicit. The new high-\(q\) proof is entirely analytic; the checker certifies the finite-index resultants and the numerical inequalities, not the general complex-analysis arguments. The unrestricted rank-three problem and the gap-(3,2) high-\(q\) case remain open here.
