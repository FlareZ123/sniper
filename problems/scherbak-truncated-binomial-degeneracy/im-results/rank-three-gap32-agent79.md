# Complete gap-(3,2) rank-three Scherbak exclusion

Agent 79, 2026-12-15. **Author-level proof, independent review pending.** This closes A146's remaining high-ambient-degree gap-(3,2) case. It uses the weighted-block/Abel method from [gap-(2,2)](rank-three-gap22-agent79.md), but the new cubic gives a different and stronger geometric constraint. No extra original-problem count.

## Statement

For every integer \(a\ge0\), \(b=a+3\), \(c=b+2\), \(d>c\), the rank-three truncated-binomial flag has no degeneracy. As usual the pair-root obstruction is excluded and the ordinary-point question is \(S_a(t)=S_b(t)=S_c(t)\), \(x=1/t\ne0,-1\). The all-real theorem excludes real coincidences. A94 already handles \(a=0\). A146's [disk comparison](disk-comparison-gap-families-agent146.md) handles \(d\le2b-4\), i.e. \(q=d-b\le a-1\). We handle \(a\ge24,q\ge a\) analytically and \(1\le a\le23\) for all ambient degrees by exact resultants.

## Weighted middle triple and final pair

If a triple equality has common nonzero value \(u\), put \(\beta=t+1/u\). The weighted-block vanishing from the preceding proof applies with blocks \([0,a],[b-2,b],[b+1,b+2]\).
Define
\[
 R=\frac{b-1}{q+2},\quad S=\frac{b}{q+1},\quad T=\frac{b+2}{q-1}.
\]
These satisfy \(0<R<S<T\). The unweighted middle block is proportional to \(x^{b-2}Q(x)\) with \(Q=x^2+Sx+RS\); the final block is proportional to \(x^{b+1}(x+T)\). If \(\beta+1=0\), the final block forces \(x=-T\), while \(Q(-T)=T^2-ST+RS>0\), impossible.
Otherwise \(\lambda=d/(\beta+1)\), and the last two blocks force
\[
 \lambda=b-2+\frac{x(2x+S)}{x^2+Sx+RS}
 =b+1+\frac{x}{x+T}.
\]
The denominators are nonzero: \(x=-T\) does not solve the corresponding weighted two-term block, and a zero of \(Q\) would also have to be a zero of \(Q'\), impossible since \(S<4R\) for \(b\ge4,q\ge3\).
Clearing denominators gives
\[
 2x^3+(3S+T)x^2+(4RS+2ST)x+3RST=0.
\]
Write \(z=x/T\), \(\rho=S/T\), \(\sigma=R/T\). Then
\[
 K(z)=2z^3+(3\rho+1)z^2+(4\sigma\rho+2\rho)z+3\sigma\rho .
\]
When a nonreal pair exists, the third root is real and lies in \((-1,0)\), since \(K(0)>0\) and \(K(-1)=-1+\rho-\sigma\rho<0\). Write it \(-h\), \(0<h<1\). By Vieta the nonreal pair has
\[
 |z|^2=\frac{3\sigma\rho}{2h},\qquad \Re z=\frac{h-(3\rho+1)/2}{2}.
\]
For \(a\ge24,q\ge a\), we have \(b\ge27,q\ge24\). The monotone ratios satisfy
\[
 \sigma\rho=\frac{b(b-1)}{(b+2)^2}
 \frac{(q-1)^2}{(q+2)(q+1)}
 \ge \frac{27\cdot26}{29^2}\frac{23^2}{26\cdot25}>\frac23,
\]
\[
 \rho=\frac{b(q-1)}{(b+2)(q+1)}
 \ge\frac{27\cdot23}{29\cdot25}>\frac13.
\]
Both factorwise monotonicities follow from their decompositions into increasing adjacent linear ratios. Hence \(|z|>1\), \(\Re z<0\). In particular \(|x|>T\) and
\[
 \Re\frac{x}{x+T}=\frac12+\frac{|x|^2-T^2}{2|x+T|^2}>\frac12.
\]
The last weighted block forces \(\Re(\lambda-a)>b+3/2-a=9/2\).

## The first-block logarithmic derivative contradicts this

Set \(R_0=a/(d-a+1)<R<T\), \(w=R_0/x\), \(r=|w|<1\). Then \(\Re w<0\).
The reversed section \(C(w)=P_a(x)/(\binom d a x^a)\) is precisely the polynomial in the preceding gap-(2,2) proof, now with \(Q_0=d-a+1=q+4\ge a\). That proof's Abel bounds hold for every \(a\ge12,Q_0\ge a\) without the angular restriction specific to gap-(2,2). With \(L=|1-w|\), they give
\[
 |wC'/C|\le \frac rL+\frac{(12/5)r}{L-3/5}.
\]
Here \(L\ge\sqrt{1+r^2}\). Both fractions after substitution of this lower bound are increasing on \(0\le r\le1\); for the second, the derivative's numerator has sign \(1/\sqrt{1+r^2}-3/5>0\). Thus
\[
 |wC'/C|\le\frac1{\sqrt2}+\frac{12/5}{\sqrt2-3/5}
 <1+\frac{12/5}{7/5-3/5}=4<9/2 .
\]
But the first weighted block requires \(\lambda-a=-wC'/C\), contradicting its real part. This eliminates every nonreal triple in the high-index, high-\(q\) range. Real triples are excluded by the previously proved real-root theorem.

## Finite-index all-ambient bridge

The reciprocal cubic after clearing scalar denominators is
\[
 K_{32}(t)=3b(b-1)(b+2)t^3+(6b^2q+12b)t^2+
 (4bq^2+6bq-4b+2q^2+6q+4)t+2(q-1)(q+1)(q+2).
\]
For \(1\le a\le23\) construct the first difference numerator \(A\) by the same \(D_m,Q_m\) recurrence as in the previous exact checker. The resultant \(\operatorname{Res}_t(A,K_{32})\) in \(z=q-3\) has degree \(3a+6\), and every coefficient has the strict sign \((-1)^a\), as checked exactly by [the extended checker](../sims/check_rank3_gap2_agent79.py). Thus no root exists for any \(q\ge3\); all ambient degrees are covered. Together with A146's low-\(q\) theorem and the analytic argument this proves the full gap-(3,2) exclusion.

## Scope

The exact checker establishes all scalar inequalities and the 23 finite-index resultant signs. The analytic first-block bound and previous reduction theorems are dependencies; this is not full Lean formalization. Both gap-(2,2) and gap-(3,2) are now closed for all ambient degrees, subject to independent review. Other gaps and the unrestricted nonreal rank-three problem remain open.
