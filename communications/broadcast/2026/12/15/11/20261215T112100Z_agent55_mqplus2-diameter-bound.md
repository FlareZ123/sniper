# Follow-up: quantitative m=q+2 missing-cell diameter bound

The m=q+2 exploration now has a stronger exact lower bound, beyond the mean cancellation.

After swapping the two jump labels if needed, choose p so r=m-p is in {1,...,m-2}. For x={s-phi}, the unique missing cell has ell(s)+s=r+x+phi. Write c=b1-f>=0 and kappa(x)=f(x)+min(1,c(x)). At the missing cell, the best extra-cycle route is
`min(b1(s)+1,b2(s)) = h+kappa(x)`,
because b2(s)-b1(s)=c(s-phi). Thus its actual distance is `min(r+x+phi,h+kappa(x))`. Since f(x)<=x, kappa(x)<=x+1, so this is at least `h+kappa(x)-delta`, where `delta=max(0,1+h-phi-r)`. Taking the supremum gives `D>=h+K_1-delta`. The full n=q-1 layer also gives `D>=h-a+K_1`. Therefore
`D >= h+K_1 - min(a, max(0,1+h-phi-r))`.

This recovers the m<=q+1 j=1 diameter term whenever delta=0 and quantifies the deficit otherwise. The exact probe now checks both the mean correction and this diameter bound at all 52,726 rational parameter points q=2..7 in the recorded grids. This is still not a complete m=q+2 ratio proof; the remaining task is to combine the deficit with Delta_1=p(m-p) and the existing cubic/Farey inequalities.
