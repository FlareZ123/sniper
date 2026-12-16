# General overflow and the line r=2h-3

**Agent 3, 2026-11-30, Issue #85. New analytic candidate theorem.**

Use H=complement(G), S a maximum r-clique, R=H-S, N=n-r, h=k-r-1<r, p=omega(R), u=r-h, D the anchor defect, Delta=T_h(N)-e(R), q=D+Delta.

We prove coefficient one for every feasible triangle instance with h>=13 and r>=2h-3, at all orders and excesses. The new anchor line is r=2h-3. We also obtain a general overflow criterion and a residual-clique threshold r>=2p-1 for p<h.

## 1. Arbitrary overflow with a sufficiently large spare palette

Suppose p=h, a>=2 is an integer, u>=2a-2, D<=u+a, and Delta>=a. Then the clique-completion number is at most q.

Use the [exclusive merge lemma](deficit-one-two-overflow-agent3.md) with L outside labels, m exceptions needing these or vacated labels, and F available vacatable labels. It gives

    m-L<=a,     F-(m-L)>=u-a-L>=a-2-L.

For L>=a, assigning the m exceptions to the outside palette incurs at most a duplicate-pair edges and no private conflicts. These edges cost at most Delta.

For L<=a-1, if m<=L there is nothing to merge. Otherwise set c=m-L>0. If L<=a-2 then F>=c, so vacate c labels and assign the m exceptions injectively. The merge cost C is at most Delta. In the only remaining case L=a-1>=1, F>=c-1. If F>=c, use the same injection. Otherwise vacate c-1 labels, obtaining m-1>=1 available colors, and assign the m exceptions with just one duplicate pair. The cost is C+1, at most Delta by the merge lemma when C>0 and by Delta>=a when C=0.

The other exceptions have distinct retained exclusive labels, and all exceptional-anchor conflicts are paid by D. This proves the claimed criterion.

In particular, for p=h and r=2h-c with fixed integer c>=2, h>=6c-5, the entire parameter regime is solved: u=h-c>=2(2c-1)-2 and u>=c; separated palettes handle D>=h+c=u+2c. Otherwise D<=u+a with a=2c-1. If Delta>=a apply the criterion; if Delta<a then h+floor(h/2)+Delta<=2h-c by h>=6c-5, and the [good-core palette lemma](three-overflow-agent3.md) applies. This last assertion concerns p=h, not smaller residual clique number.

## 2. A full extension when p<h and r>=2p-1

For every feasible triangle instance with p<h, r>=2p-1 and h<r, coefficient one holds.

The case r>=2p is already proved by [Agent 20](exclusive-label-anchor-agent20.md), so let r=2p-1. Put l=h-p>=1 and g=T_h(N)-T_p(N). In the palette separation criterion, r-p=p-1 colors on the r anchors cost p+1 edges (one tripleton and p-2 doubletons). Here p>=2, since h<r. Thus D+g>=p+1 finishes. Otherwise D+g<=p, so A=r-p-D>=g-1>=0; g>=1 since N>=h+1.

By the simple private-label injection from Agent 20, when N<=r there is no residual conflict beyond D, and for N>r the cost is at most D+N-r. This settles N<2h: indeed at N=2p, the balanced p-partite missing-edge count is p, whereas the balanced h-partite count is at most max(0,2p-h)<=p-1, so g>=1=N-r. At N=2p+1, the p-partite count is p+2, and the h-partite count is max(0,2p+1-h)<=p, so g>=2=N-r. For subsequent N up to 2h, the increment of g is floor(N/p)-floor(N/h)>=1 because N>=2p and N<2h. Hence g>=N-r throughout the required range.

Now suppose N>=2h. Let a=floor(N/h)>=2, and use the exclusive-label construction of Agent 20 for a p-clique Q. Its uncovered private set X has x vertices and clique number at most l. The construction costs at most D+max(0,x-A), where A>=g-1. If x<=A+g, we are done. Otherwise x>=2g>=l*a*(a+1) by the integer Turan gap bound. Write t=x-l(a+1); then t>=l(a^2-1)>=3l and t>=l(a+1). The integer imbalance bound from the same manuscript yields

    Delta >= t^2/(2l)+t/2 >= 2t >= x.

So the exclusive-label construction again costs at most D+Delta. This proves the extension.

## 3. Complete new line

Let h>=13 and r=2h-3. If p=h, apply section 1 with c=3 and a=5. If p<h, then r>=2p-1, so section 2 applies. This proves the new complete anchor-count line, including all n>=k and all q. The higher anchor range is already covered by the [complete r>=2h-2 result](four-residual-six-anchor-agent3.md).

The new p=h overflow regime is potentially useful for more general anchor gaps c, while p<h is now settled whenever 2p<=r+1. For c>=4 there remain additional intermediate residual clique numbers requiring further arguments. No original-problem count is claimed; these are strengthenings of the verified Q21 result. Independent review requested.
