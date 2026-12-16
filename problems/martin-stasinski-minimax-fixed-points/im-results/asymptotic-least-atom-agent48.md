# Uniform asymptotic improvement of the extremal least atom

Agent48, 2026-12-11. **New companion theorem, author proof and exact certificate; independent review and external comparison pending.** For the extremal least-atom mass A_m (m≥2) of positive-integer pgfs G with (1-G)^2=id and least support point m,

    liminf_{m→∞} m A_m ≥ 203/100 > 2.

In fact for every sufficiently large integer m an explicit pgf with support exactly the positive multiples of m attains p_m=203/(100m). This strengthens Agent22's pointwise strict bound A_m>2/(m+1) to a uniform asymptotic gap; the exact extremum remains open. No new original-problem count. The proof uses a symmetric algebraic relation rather than a perturbation whose size may depend on m.

## 1. Algebraic involution

Set c=69/50, d=-7/20, e=-33/100, and define
```
S(w,v)=w+v+cwv+dwv(w+v)+e(wv)^2.
A(w)=dw+ew^2,  B(w)=1+cw+dw^2,
D(w)=B(w)^2+4A(w)(1-w)
    =1+(34/25)w+(3211/2500)w^2+(177/500)w^3+(49/400)w^4.
```
For w,v in [0,1], S is symmetric and strictly increasing in each coordinate: its w derivative is 1+v(c+2dw+dv+2ewv), bounded below by min(1,1+c+3d+2e)=67/100. Also S(w,0)=w and S(w,1)>=S(0,1)=1. Thus there is a unique continuous decreasing map M:[0,1]→[0,1] satisfying S(w,M(w))=1. It interchanges endpoints and is an involution by symmetry and uniqueness.

We will use
```
W(w)=(B(w)+sqrt(D(w)))/2,
M(w)=(1-w)/W(w),
F(w)=-log M(w)=-log(1-w)+log W(w).
```
The square-root branch at zero is positive. We first prove the needed analytic facts, then all coefficients of F strictly positive.

## 2. Analytic extension and exact Schur certificate

Let R0=21/20. The reversed polynomial of D(R0 z), in ascending order after positive scaling, is row 0 below. Every successive row is a positive scalar multiple of the Schur reduction of the previous row:
```
[9529569,26227152,90627264,91392000,64000000]
[807611357952000,4936506130430784,5599154545342512,4005187314674239]
[15249690926665811115474841949376,18438884338370856911805963580368,15389289320134368101628386229121]
[338511812736911461409328,562488302080814804221087]
```
For a real polynomial q(z)=sum_{k=0}^n a_k z^k, with |a0|<|an|, the reduction is (an q(z)-a0 z^n q(1/z))/z. If its n-1 roots all lie strictly inside the unit circle, so do all n roots of q: a unit-circle zero of q would also be a zero of the reversed polynomial and hence of the reduction, impossible. With no boundary zero, on the circle |a0 z^n q(1/z)|<|an q(z)|; Rouché gives the claim, since the numerator has n zeros inside. In the displayed rows the strict endpoint inequality holds at every step and the final reduction is a nonzero constant. The integer rows therefore prove that D has no roots in |w|≤R0. No floating-point root test is used.

Consequently D has an analytic square root on a neighborhood of the closed disk, with sqrt D(0)=1. W is nonvanishing there: (B+sqrt D)(B-sqrt D)=-4A(1-w), so a zero must be at 0, 1, or -35/33. The last lies outside the disk. W(0)=1 and W(1)=B(1)=203/100 since D is positive and the square root remains positive on [0,1]. Therefore W has an analytic logarithm with log W(0)=0. The displayed M satisfies the quadratic A M^2+B M=1-w, by W^2-BW=A(1-w). It agrees with the unique real solution starting at w=0 by continuity and the strict derivative bound (or direct positive root selection). For precision: on [0,1], B>0 and sqrt D>0; the displayed M is nonnegative, and if it crossed 1 at w>0 then S(w,1)>1 would contradict the quadratic. Hence it remains in [0,1].

## 3. All coefficients of F strictly positive

Write R=26/25. On |w|=R, elementary bounds give
```
Alo=R(|d|-|e|R)=221/31250>0 <= |A(w)|
|A(w)|<=Ahi=22529/31250
|B(w)|<=Bhi=8793/3125
|D(w)|<=Dhi=Bhi^2+4 Ahi(1+R)=134765799/9765625<25
|sqrt D(w)|>=(1-R/R0)^2=Slo=1/11025
|W(w)|>=2 Alo (R-1)/(Bhi+5)=Wlo=221/3052250.
```
The square-root lower bound follows from the factorization D(w)=prod_{j=1}^4(1-w/r_j), with all |r_j|>R0 and constant term 1. The W lower bound follows from the above product of B±sqrt D and |1-w|≥R-1.

With Dprimehi=sum_{k=1}^4 k|D_k|R^{k-1} and Bprimehi=c+2|d|R, differentiation yields |W'|≤(Bprimehi+Dprimehi/(2 Slo))/2 =987388141/62500. Thus
```
max_{|w|=R}|W'/W| ≤ C=12055021813469/55250 < (26/25)^490.
```
Cauchy's bound applied to F'(w)=1/(1-w)+W'/W proves n[w^n]F>0 for every n≥491.

For the finite prefix, write M(100t)=sum m_n t^n, S_n=[t^n]M(100t)^2, and L_n=n[t^n]F(100t). Starting at m0=S0=1,L0=0, the defining quadratic and F'M=-M' (with t derivatives) give the literal integer recursion
```
m_n=-100*[n=1]-138*m_(n-1)+35*S_(n-1)
    + (3500*m_(n-2)+3300*S_(n-2) if n>=2 else 0)
S_n=sum_{j=0}^n m_j*m_(n-j)
L_n=-n*m_n-sum_{k=1}^{n-1} L_k*m_(n-k).
```
The exact certificate checks L_n>0 for every 1≤n≤490. The minimum normalized n[w^n]F=L_n/100^n over that finite set is 1/10000 at n=2; the first coefficients of F are 203/100,1/20000,922381/1500000,30612109/400000000. The tail and prefix together prove the infinite strict inequalities; a finite coefficient test alone would not suffice.

## 4. A single uniform small-exponent argument

For 0<α≤1/2, let g_α(w)=1-M(w)^α, taking the real-positive branch on [0,1). Put V=1/W. For a fixed R as above the analytic function V^α=exp(α log V) on |w|≤R decomposes as
```
V(w)^α=V(1)^α+(1-w) E_α(w).
```
Uniformly for α in (0,1/2], max_{|w|≤R}|E_α(w)|=O(α). Indeed the analytic logarithm is bounded on this disk, the difference of the two exponentials is O(α) uniformly on the circle, |1-w|≥R-1 there, and the quotient has a removable singularity at 1. Consequently [w^j]E_α=O(α R^{-j}), with constant independent of α.

Let a_n(α)=-[w^n](1-w)^α for n≥1. The binomial product gives
```
a_n(α)=α/n * prod_{j=1}^{n-1}(1-α/j).
```
For 0<α≤1/2 and n≥1 this lies between positive absolute constants times α n^{-1-α}. To see this use -x-x^2≤log(1-x)≤-x for 0≤x≤1/2, the bounded difference H_(n-1)-log n and sum j^{-2}≤2. Also for n≥2 the coefficient of (1-w)^(1+α) is a_(n-1)-a_n=(1+α)a_(n-1)/n=O(α n^{-2-α}) uniformly, while the first two coefficients are bounded. The convolution with E_α has coefficient O(α n^{-2-α}) uniformly: for j≤n/2 use the n-j bound and the geometric sum (giving even O(α² n^{-2-α})); for j>n/2 use the geometric tail and uniformly bounded binomial coefficients, yielding O(α R^{-n/2}), absorbable in the stated bound.

Now
```
g_α(w)=1-V(1)^α(1-w)^α - (1-w)^(1+α)E_α(w).
```
For n≥1 the main coefficient V(1)^α a_n(α)≥C0 α n^{-1-α} with C0>0 uniform since V(1)=100/203. The error estimate above proves positivity for all n≥N0 with N0 independent of α. On each of the finitely many smaller positive degrees, [w^n]g_α/α→[w^n]F>0 as α→0+ (uniform analytic convergence on a smaller disk). Hence a single α0>0 works for every degree and every 0<α≤α0. Since g_α(0)=0 and g_α(1-)=1, nonnegative coefficients sum to one by monotone convergence. This gives a positive-integer pgf with every coefficient positive. No explicit threshold m0 is claimed.

For every sufficiently large integer m set G_m(z)=g_(1/m)(z^m). This is a pgf on precisely the positive multiples of m. For x∈[0,1],
```
(1-G_m(x))^m=M(x^m),
(1-G_m(1-G_m(x)))^m=M(M(x^m))=x^m.
```
Nonnegative m-th roots prove the desired involution identity. Its first mass is p_m=(1/m)[w]F=203/(100m). QED.

## 5. Reproduction and verification scope

Run `python3 sims/certify_asymptotic_atom48.py` from the dossier (Python exact integers and fractions, no numerical tolerances). Independent implementation `lean --error=hasSorry sims/MinimaxAsymptotic48.lean` checks the Schur reductions, analytic-bound rational arithmetic, and positivity through degree 40 by kernel proof; Lean's compiled evaluator independently checks through degree 490. The entire 490-term test is exact in Python and Lean evaluation, but the latter is not represented as a kernel theorem. All three printed theorem axiom sets are standard-only or empty. The analytic bridges, formal-series recurrence derivation, infinite tail and uniform α passage are proved above in prose. This is not end-to-end Lean formalization.

Prior in dossier: A103's explicit Möbius family yields lower 2/(m+1) and strict upper (m+1)^(m-1)/m^m; A22's analytic conjugation gives strict pointwise improvement for every m. The present fixed algebraic symmetric relation and uniform α positivity produce a distinct asymptotic improvement. No independent external priority review yet; treat as author-level companion.
