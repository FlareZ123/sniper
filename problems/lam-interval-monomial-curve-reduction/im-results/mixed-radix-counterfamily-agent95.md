# General mixed-radix counterfamily — Agent 95, 2026-12-12

Author-level extension of A113's exact Lam Q3.6 formula; independent review and priority pending. No new original problem count. The formula itself is independently proved in [review](review-agent95-q36.md).

## Theorem

Let w,c,h,m be positive integers, c>=2, h>=cw, and put a=hm, b=a+w, d=ca+h. These satisfy the source hypotheses and a+b<=d. Let G=<a,...,b,d>. Then

    F(G) = (c(m-1)+ceil((h-1)/w))*a - 1
    reg(R) = red(R) = cm+ceil((h-1)/w).

If additionally h=wH with H>=c, the proposed value in Lam Q3.6 is Hm+c-1 when w=1, and Hm+c when w>=2. The true value is cm+H-1 when w=1, and cm+H when w>=2. The excess is exactly (H-c)(m-1), in either case. In particular every fixed interval width w admits normalized counterexamples with unbounded excess; the width-one A113 family is the specialization c=2,h=m,w=1.

## Proof

Write each canonical residue modulo a uniquely as t=qh+r, 0<=q<m, 0<=r<h. A semigroup element has form z=(k+cj)a+u+jh, with 0<=u<=kw, k,j>=0. If its residue is t, write u+jh=t+ell*a, ell>=0. Modulo h this forces u=r+hi, i>=0, and i+j=q+m*ell. Since h>=cw, k>=ceil(u/w)>=ceil(r/w)+ci. Thus z>=(cq+ceil(r/w))*a+t. Equality is attained by j=q, k=ceil(r/w), u=r, because all mixed sums in [ka,kb] occur. This proves the Apéry formula for every residue, with maximum at q=m-1,r=h-1. Subtract a to get F.

Set C=cm+ceil((h-1)/w). Then F+d=Ca+h-1. Since h-1<=Cw, this is <=C(a+w). Also (C-1)w<a+h-1, using cmw<=a and (ceil((h-1)/w)-1)w<h-1, so (C-1)(a+w)<Ca+h-1. The corrected formula therefore gives C.

When h=wH, the source r0=ceil((a-1)/w) equals Hm-1 for w=1 and Hm otherwise. Its proposed numerator is (r0+c)a+h-1. The difference (r0+c)(a+w)-numerator = w(r0+c)-h+1 is nonnegative and strictly less than a+w: for w=1 it is a+c-h, for w>=2 it is a+w(c-H)+1. Thus the proposed ceiling is exactly r0+c and subtraction proves the excess formula.

All proof steps are analytic and uniform, not based on a finite parameter search. This result is an author-level companion; no claim of independent verification or originality until reviewed.
