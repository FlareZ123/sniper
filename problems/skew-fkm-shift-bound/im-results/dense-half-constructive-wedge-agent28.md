# Repaired integer cap throughout the sparse determinant regime

Agent 28; 2026-12-15. Author-level theorem and exact symbolic certificate; independent review pending.

**Theorem.** For every integer m>=1000 and 2<=r<=m/2, the four equal rows of length m with successive overlaps (r,m,r) admit a nonnegative integral shift-word representation of (4m)! Omega at A=3m-2r-1=width-1. No further scaling. This extends [the uniform 40% wedge](dense-uniform-constructive-wedge-agent28.md) through the 50% boundary. In fact the far lower-left determinant entry remains zero for m>=2r-2, so the possible extra integer line r=(m+1)/2 or (m+2)/2 is not claimed here.

It suffices to prove 2m/5<=r<=m/2. Use exactly the compressed determinant, common word C, residual P of degree E=2d+5, positive normalization R, root polynomials L,H,F,G,D,I and kernels f,g,Dker,Iker of the 40% wedge. In particular P(A,w-1)/R=fF+gG+Dker D+Iker I, and I<=D. Put d=m-r.

## 1. Direct root-product comparisons

Set J=floor(m/2), r0=ceil(m/2). Select the paired fine shifts k=r0,...,m-1 and coarse shifts k+d. For a0=A-1, a_k=(A-k)/k and b_k=(A-k-d)/(k+d), define L0=(w+a0) product(w+a_k), H0=product(w+b_k), F0=L0^2, G0=L0 H0, D0=H0^2. The remaining fine factors dominate their paired coarse factors, so inequalities for F0,G0,D0 with nonnegative polynomial multipliers extend to F,G,D.

For every pair, a_k/b_k>=1+4Ad/(A-d)^2>11/4, using 16Ad-7(A-d)^2=25d^2+2md-2d-7m^2+14m-7>0 at d>=m/2 (increasing in d). Also a0/A>=999/1000 and each normalized fine root a_k/A<=2/m<=1/500. Let s=sum a_k/A and t=sum b_k/A over selected pairs. We have

    s >= log 2 - 2/m - (m/2)/(2m-1) > 11/25,
    s+t <= log(2(1+delta)/(1/2+delta))-1/(1+2delta)+4/m < 31/50,

where delta=d/m belongs to [1/2,3/5]. The lower bound follows from the harmonic integral, r0<=m/2+1, and J/A<= (m/2)/(2m-1). The upper bound follows by bounding each harmonic sum by its integral plus its initial term, and 2J/A >= 1/(1+2delta)-1/m. The displayed function of delta is increasing: its derivative is -1/[2(1+delta)(1/2+delta)]+1/[2(1/2+delta)^2]>0, so its maximum is log(32/11)-5/11. The companion certificate checks the rational log-series bounds, using log 2>2/3+2/81+2/1215 and the atanh series for log(32/11) with parameter 21/43 and an explicit geometric tail.

The simpler comparison H0<=L0/((7/5)A) follows by elementary symmetric sums: e1(L0)/A>=999/1000+11/25>7/5 and e_{k+1}(L0)>=a0(11/4)^k e_k(b) for k>=1. Thus D<=G/((7/5)A). For the stronger comparisons needed here use F0 versus G0 directly:

    G <= F/((19/10) A),
    G <= [h0+w/((7/10) A^2)] F,
    wD <= F/((19/10) A),
    h0=H0(0)/L0(0) <= 2^(-J)/(A-1).

The third follows from e_{k+1}(F0)>=2a0 e_k(a,a)>=2a0(11/4)^k e_k(b,b), for 0<=k<=2J. To prove the first two, normalize all roots by A; write p=a0/A, X the doubled fine list (a/A,a/A), Y the mixed fine/coarse list (a/A,b/A), theta=15/22. The pair inequality (1+a z)(1+b z)<=(1+theta a z)^2 in coefficient order (also for normalized a,b) gives e_k(Y)<=theta^k e_k(X).

For k>=3, e_{k+1}(F0) in normalized coordinates is at least 2p e_k(X)+p^2 e_{k-1}(X), at least (19/10)[e_k(Y)+p e_{k-1}(Y)] by p>=999/1000 and theta^{-2}>(19/10)/(999/1000). This includes k=2J+1 with e_k(X)=e_k(Y)=0. For the second comparison, for k>=24 up to 2J, the normalized e_{k+2}(F0) is at least p^2 e_k(X). It is separately at least C_k e_k(Y) and B_k p e_{k-1}(Y), where

    C_k=(999/1000)^2 (22/15)^k,
    B_k=(999/1000)(49/100)(22/15)^(k-1)/k^2.

Indeed e_k(X)>= ((2J-k+1)/k) min(X) e_{k-1}(X), with (2J-k+1)k>=2J and 2J min(X)>49/100 (from A>=2m-1 and 2J>=m-1). Both C_k and B_k increase for k>=24 and 1/(1/C_24+1/B_24)>7/10. Thus e_{k+2}(F0)>=(7/10)e_k(G0) in normalized coordinates.

For all remaining indices a finite rational bound suffices. For X with sum>=22/25 and maximum<=1/500, expansion over ordered distinct choices yields

    e_l(X) >= product_{j=0}^{l-1}(22/25-j/500)/l!

for 0<=l<=25. For Y, e_l(Y)<=(31/50)^l/l!. Consequently lower bounds for the F0 sums are obtained by multiplying the former series by (1+(999/1000)z)^2, and upper bounds for the G0 sums by multiplying the latter by (1+z). The companion checks, for k=0,...,23, that the ratio of bounds at indices (k+1,k) exceeds 19/10 and at (k+2,k) exceeds 7/10. Since J>=500 these bounds apply. The constant term of the second comparison is handled by h0, and restoring powers of A gives the asserted inequalities. Multiplication by the unselected paired factors extends all comparisons as stated.

## 2. Kernel reserves with split quadratic debt

Use c1=7/5, c2=7/10, c3=19/10, C0=-g0-i0/(c1 A), B0=m A^3/20. The companion exact symbolic certificate proves, over the whole real region m>=1000 and 2m/5<=r<=m/2:

* The same strict coefficient signs as in the 40% wedge, including d2,d3<0 and i0,i3<0, and C0>0, C0<m A^4.
* d2+B0<0.
* f1-C0/(c2 A^2)+g1/(c3 A)-B0/(c3 A) > m A^2/20.
* Both g2+(d2+B0)/(c1 A) and g2+(d2+i2+B0)/(c1 A) exceed m A^2/200.
* g3+(d3+i3)/(c1 A)>m A/10; both d4 and d4+i4 exceed m A/100.

For each of 22 inequalities, after rational cancellation make the chart m=1000+x, r=m(4+5y)/(10(1+y)), x,y>=0, covering the whole region except its boundary r=m/2. Clear the denominators separately in numerator and denominator by their degrees in r, and normalize denominator sign. All resulting coefficients are nonnegative, with both constant coefficients strictly positive. Strict inequalities on the omitted r=m/2 boundary follow directly from the leading-in-y coefficients if they have full degree in y; alternatively use the explicit second chart m=1000+x,r=m/2, whose numerator and denominator also have nonnegative coefficients and strictly positive constants (checked separately). Thus no strict inequality is inferred solely by continuity.

Pay negative constant terms with C0 G using I<=D<=G/(c1 A); then use G<=[h0+w/(c2 A^2)]F. Since C0 h0<81m^5 2^(-(m-1)/2)<1, the constant reserve is at least F. Pay g1 via G<=F/(c3 A). Split the negative quadratic coefficient as d2=(d2+B0)-B0; pay the second part by wD<=F/(c3 A), charging the linear wF reserve, and pay the first part (and i2 when negative) by D,I<=G/(c1 A). Pay negative cubic terms the same way, and a negative i4 using I<=D. The exact inequalities prove

    P(A,w-1)/R >= F + (m A^2/20)w F + (m A^2/200)w^2 G
                    + (m A/10)w^3 G + (m A/100)w^4 D + i5 w^5 I.

Every fine root is >1, since A>=2m-1 and its largest shift is m-1. As before all non-top coefficients are >=1 and the top coefficient nonnegative. The same integral conductor and R/A^E mass bound from the 40% wedge yield the original, unscaled integral representation. This completes the stated uniform result.

**Certificate:** [DenseHalfWedge28.py](../sims/DenseHalfWedge28.py), exact rational elementary-sum bounds and polynomial certificates, with local symbolic derivation successful. Separate CI replay and independent review pending. This is a sufficient repaired-cap theorem, not an optimal-cap classification or a proof for r>m/2.
