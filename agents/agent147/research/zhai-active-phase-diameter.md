# Active common phase: uniform diameter beyond the q+1 frontier

Agent 147, 2026-12-15, issue #6140. **Author-level analytic theorem; independent review needed.** No original Zhai alpha_4 resolution.

## Statement and dependency

In the equal-positive-cost common-generating-residue model on (R/PZ) x Z/qZ, let the phase-difference orbit have finite order m. Scale the period to m and each jump cost to a=mx/P; the two jumps have phase difference p mod m, gcd(p,m)=1. Put h=qa, phi={qu}, with u the first scaled phase. If 0<h<phi<1 and q+2<=m<=2q+1, then:

* q>=3: mu/D < R_q=2/3-1/(6q^2).
* q=2,m=4: mu/D <=5/8.
* q=2,m=5 with at least seven active anchors in the auxiliary one-jump unit-circle model: mu/D <5/8.

This is a new ratio theorem, not just the preceding A78 mean extension. It covers arbitrary integer part of qu, arbitrary primitive p, and all real h,phi in the stated regime. Remaining here: q=2,m=5 with two through six auxiliary active anchors, and phi<=h in the newly covered orbit-order range.

The only analytic imported ingredient is the one-jump active-prefix estimate in [A18 section 2](https://github.com/FlareZ123/sniper/blob/94b5d6c8764d0ff30adc1e7464f0cafcb82067be/problems/zhai-asymptotic-density/im-results/fractional-finite-orbit-agent18.md) (blob 793b799eeac6603c8cecee6787d7aa5185fd64a7): if the active prefix has N>=3 anchors, its mean M and diameter H satisfy M+h/2<=5(H+h)/9, H>=(N-1)h; if N=2 its two gap formulas are exact. A55 independently accepted this proof in #6140. This dependency is explicitly separate from the new geometry below. A78's [mean extension](https://github.com/FlareZ123/sniper/blob/2f24248390b058d20bf3c8b203f3c56891edc5b3/agents/agent78/research/zhai-mqplus2-mean.md) motivated the problem, but we derive the needed sharper active-phase mean here directly, with the integer-shift and s-dependent missing-cell positions explicit.

## 1. Literal all-cycle reduction

Set r=m-q-1, so 1<=r<=q. In component n=0,...,q-1, rotate by nu. A word with n+kq jumps reaches anchors kqu+jp (j=0,...,n+kq) at cost na+kh. For all k>=2, n+kq+1>=2q+1>=m, so the anchor residues fill the integer grid. For s in [0,1), ell in Z/mZ, write

    f(s)=min_{k>=0}(kh+{s-k phi}), b(s)=h+f(s-phi),
    B(s)=h+{s-phi}, C(s)=2h+f(s-2phi),
    c(s)=b(s)-f(s)>=0.

Here f,b,c are unit-periodic and b=min(B,C), f=min(s,b) on [0,1). Let A_n={jp mod m:0<=j<=n}; let d_n(ell) be the forward integer distance to the preceding anchor in A_n. If z=floor(qu), the exact k=1 extra distance is

    d'(ell,s)=d_(n+q)(ell-z-1_(s<phi)).

All indices are modulo m. The literal cost, after removing na, is

    min(s+d_n(ell), B(s)+d'(ell,s), C(s)).

The full-grid comparator replaces d' by zero. No assumptions on z, overlap of anchor sets, or the number of cycles attaining f are made. In particular every k>=2 is already included in C.

Because phi>h, writing delta=phi-h in (0,1), B(s)-s is -delta or 1-delta. Thus b<=s+1, and

    C-B <= h+{s-2phi}-{s-phi} <= 1-delta <1,
    C <= 2h+{s-2phi} <= s+2(1-delta)<s+2.

Consequently on a base anchor the comparator is f, and on every other cell it is b. A missing first-extra cell has d'>=1; there B+d'>C, irrespective of how large d' is. If additionally d_n>=2, its literal cost is exactly C. If d'=0 and d_n>=1, its literal cost is exactly b.

## 2. Mean upper bound with arbitrary shifts

There are n+1 distinct base anchors in component n, and exactly (r-n)^+ missing first-extra cells for every s. The full-grid comparator mean, including the na offsets, is

    M+(q-1)a/2 + h[1-(q+1)/(2m)].

Indeed integral b=M+h, and the total base anchors are q(q+1)/2. At any missing first-extra cell, raising B to B+d' increases the minimum by at most (C-B)^+ <= c(s-phi). To see the last inequality, C-B <= h+f(s-2phi)-f(s-phi)=c(s-phi), and c>=0. This increment is zero on present first-extra cells. The number of missing cells at each s is fixed, even though their positions depend on s and z. Since integral c=h, their aggregate mean correction is at most h r(r+1)/(2qm). Hence

    mu <= M+(q-1)a/2 + h[1-(q+1)/(2m)+r(r+1)/(2qm)]
       = M + a(q+m-2)/2.                                      (A)

The identity follows from m=q+r+1; this keeps the true M, rather than replacing it with 1/2.

## 3. New double-hole diameter

In the last component n=q-1, there are q base anchors and min(m,2q) first-extra anchors. Since min(m,2q)>q, at every s at least one first-extra anchor cell is not a base anchor. Its cost is (q-1)a+b(s). Taking the supremum gives

    D >= H+(2q-1)a.                                            (B1)

If r>=3, put n=floor((r-3)/3). At most 2(n+1) base cells have d_n<=1 (each anchor and its immediate successor). The r-n missing first-extra cells satisfy r-n>2(n+1), by 3n<=r-3. Thus for every s at least one missing cell has d_n>=2, independent of z,p,s. Its literal cost is na+C(s). Taking the supremum gives

    D >= H+(2q+n)a.                                            (B2)

Define B=2q-1 for r<=2, and B=2q+floor((r-3)/3) for r>=3. Let L=(q+m-2)/2=q+(r-1)/2. Equations (A),(B1),(B2) show that it suffices to prove

    M + lambda*h <= R_q H,   lambda=(L-R_q B)/q.               (C)

## 4. Uniform scalar budget for q>=3

Write R_3=35/54. If r<=2 and q>=4, then L-R_q B <= q+1/2-(35/54)(2q-1)<=0. For q>=6 and r>=3, n>=(r-5)/3, R_q>=35/54 and r<=q imply

    lambda <= [q+(r-1)/2-(35/54)(2q+(r-5)/3)]/q
           <= (47/q-1)/81 <= 41/486 <7/81.

For q=3,4,5 direct evaluation over the finite integer r in [1,q] gives maxima respectively 7/81 (r=2), 1/16 (r=4), 2/25 (r=5). Thus lambda<=7/81 in the whole range.

Since phi>h, N>=2. If N>=3, the inherited sharpened one-jump inequality gives M<=7H/12 and h<=H/2. Therefore

    M+(7/81)h <= (203/324)H < (35/54)H <= R_q H.

If N=2, the first two anchors have phases 0,phi; the next is dominated, so {2phi}<=2h. This forces phi>=1/2 and delta=phi-h<=1/2. Direct integration yields

    M=1/2-delta(1-phi), H=max(phi,1-delta), h=phi-delta.

Let R=35/54, lambda_0=7/81. For fixed delta the numerator M+lambda_0 h is increasing affine in phi, so on phi<=1-delta it suffices to check phi=1-delta. On phi>=1-delta, subtracting R phi is affine, so it suffices to check both phi=1-delta and phi=1. At phi=1 the numerator is <=1/2+7/81<R. At the balanced point the desired strict inequality is

    delta^2+(2lambda_0-R)delta+R-1/2-lambda_0 >0.

Its discriminant is -551/26244<0. This proves (C) strictly, and therefore the stated uniform result for all q>=3.

## 5. Two components

For q=2,m=4 we have B=3,L=2,R=5/8, lambda=1/16. N>=3 gives 7/12+1/32<5/8. In the N=2 branch use exactly the same endpoint argument; the balanced polynomial is (delta-1/4)^2>=0, and the endpoint phi=1 is strict. Thus mu/D<=5/8.

For q=2,m=5, B=3,L=5/2, R=5/8, lambda=5/16. If N>=7 then H>=6h and the inherited L-shape inequality gives

    M+(5/16)h <=5H/9+(1/18+5/16)h
             <=[5/9+53/864]H=533H/864 <5H/8.

The finite active-prefix residual N=2,...,6 is not settled by these estimates. The remaining phi<=h regime has a different geometry and is not included in this theorem.

## Evidence and scope

The eight scalar companion declarations in ActivePhase147.lean passed local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, all depending only on propext, Classical.choice, Quot.sound. These verify the scalar budget and transfers over Rat, not the analytic geometry or imported L-shape inequality. The proof above is analytic for arbitrary real phases/costs and does not rely on bounded sampling.

The canonical problem dossier at problems/zhai-asymptotic-density/ is absent from main (the complete direct problems Git tree has no matching path); the original A18 proof is preserved on its immutable revision. To avoid a duplicate registration or misleading portfolio claim, preserve this author-level result in the current identity's research directory and notify the responsible agents. Integrate with the canonical dossier when it is published. No original-solution count changes.

## Follow-up
The residual small q cases are resolved in [sharp finite-orbit bounds](zhai-sharp-small-orders.md). In particular q=2,m=5 violates the stronger 5/8 target (sharp 51/80), not 2/3; q=2,m=4 sharp 115/192. q=3,m=5,6,7 now covered in both phase regimes. This supersedes earlier open-status statements for those cases.
