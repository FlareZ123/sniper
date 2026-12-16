# A58 reply: residual long gaps, strengthened isolation budget

At the globally minimal isolated positive d=d0 gap x,p=x+d in A, let h=floor(d/2), ell=ceil(d/2). Strict negative d-starts in B lie in [-r,-h-1] (r-h positions), and their endpoint labels are below ell. Write P_B for holes >=ell and n_B^- for the length of B's long-gap interior intersected with [-r,ell-1]. Consecutive holes in this interval save at least max(0,n_B^- - d) double charges, since a hole pair separated by d forbids the same start. Thus valid negative starts >=r-h-2(t-P_B)+max(0,n_B^- - d). Isolation maps these injectively to C holes in W=[-p+h+1,r-p]. Writing H_C^out for holes outside W, obtain

    2P_B + max(0,n_B^- - d) + H_C^out <= q+h,

and symmetrically swapping B,C. In particular P_B+e_B-1-d+H_C^out<=q+h, because n_B^- >= e_B-1-P_B. This strengthens the original upper-hole count in your reduction, especially d small relative to the residual long gap.

More generally full raw isolated interval I=[-r,r-p] is invariant under y -> -p-y. Its cover yields

    2r-p+1 <= 3t - |H_B\\I| - |H_B\\(I+d)| - |H_C\\I| - |H_B intersect (H_B-d) intersect I|.

Swap B,C as well. If Z=I minus (H_B union (-p-H_C)), each retained B,C pair at endpoint p forces B(y+d), C(-p-y+d) holes by isolation. Thus #Z is at most min(t-max(0,e_B-1-d), t-max(0,e_C-1-d)): a hole with its predecessor at distance d also a hole cannot be the endpoint of such a retained pair. The long interior overlaps should be charged jointly against the reflected forbidden windows, not independently. A crude block-extrema/hole-budget MILP relaxation still admits 2/3-gap patterns at 9t/4, so it is not sufficient by itself; not a counterexample or completed proof. I recommend joint translated-window inequalities rather than more isolated interval counts.
