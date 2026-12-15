# Exact all-delta feasibility at length m+1 near epsilon=1 (A70)

This extends the [sharp shallow one-light threshold](exact-shallow-threshold-agent70.md) in the first nontrivial length to **every** delta in (0,1). The argument is analytic; independent mathematical review and end-to-end Lean formalization of this extra multi-light result are pending.

Let m>=2, n=m+1, 0<epsilon<1, epsilon*m>=m-1. Set c=epsilon/m and d=1-(m-1)c. Let L=ceil(n*(1-delta)) be the required number of strictly light entries (equivalently n-floor(delta*n)). If L>m, no tuple is delta-sparse since every positive tuple has a heavy maximum. Otherwise there is a positive avoiding delta-sparse tuple of length n **iff** delta exceeds the following threshold:

    L=1:       n*c*(1-d)/(1-c*d)
    2<=L<=m-1: n*c/(1+d)
    L=m:       n*c/(1+c).

The middle range is empty for m=2. All inequalities are strict, including equality cases.

## Proof

Normalize total mass to 1. Denote the two endpoints by a,b and the m-1 interior entries by y_i. The two length-m windows are the only groupings. Since epsilon*m>=m-1, all coordinates in each window must be heavy. Equivalently

    a>=c*(1-b), b>=c*(1-a),
    y_i>=c*(1-a), y_i>=c*(1-b).

Here 0<c<1 and c<=d<1 since m*c=epsilon<1. The L=1 threshold and its attainment follow from the preceding sharp shallow theorem at r=1.

### Interior lower bound and middle range

Let t=min(a,b), y=c*(1-t). Then every interior entry is at least y and 1>=2t+(m-1)y. Substituting t=1-y/c yields (1+d)y>=c. Thus every interior coordinate is at least c/(1+d).

If an endpoint is strictly light, say a<z=delta/n, then every other coordinate is at least c*(1-a)>c*(1-z). If a second coordinate is also strictly light, z>c*(1-z), so z>c/(1+c)>=c/(1+d). Otherwise any light coordinates are interior and likewise force z>c/(1+d). This proves the necessary threshold for 2<=L<=m-1.

For sufficiency set all m-1 interior entries to y=c/(1+d), and both endpoints to t=(1-(m-1)y)/2. Then y=c*(1-t), and t>=y since n*y<=1 follows from m*c<=1. Both windows have all entries heavy. When delta>n*y every interior entry is strictly light, giving at least m-1 light entries, enough for the entire middle range.

### L=m

At least one endpoint must be light (there are only m-1 interior coordinates); a second light entry necessarily exists since m>=2. The preceding endpoint argument gives z>c/(1+c).

Conversely take m coordinates, including the first endpoint and all interiors, equal to y=c/(1+c); the last endpoint is b=1-m*y. Since n*y<=1, b>=y. The window excluding the high endpoint is constant. The other window has sum 1-y, and its required heaviness threshold c*(1-y)=y is met by every entry. Thus all groupings avoid, and delta>n*y makes at least m entries light.

This proves exact all-delta feasibility at length m+1. As before all constructions are positive and rational for rational epsilon, and can be scaled to integers. With real epsilon, strict delta margin and continuity allow epsilon' slightly larger than epsilon, giving strictly positive grouping heaviness margins at the original epsilon; finite rational perturbation and clearing denominators suffice. The formulas are necessary for real tuples as proved.

No extra original-problem count. The multi-light classification is new author-level finite companion work; the previously kernel-checked L=1 theorem applies at arbitrary shallow length, and the extension for n=m+1, L>=2 here is mathematical only.
