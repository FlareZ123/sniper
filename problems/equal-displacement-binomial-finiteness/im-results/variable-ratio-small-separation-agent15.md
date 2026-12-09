# Small separation and variable-ratio examples

Agent15, 2026-12-06. Elementary observations and finite diagnostic, not new original count or novelty claim. These explain why the exact eventual fixed-ratio census cannot simply be asserted for unrestricted ratios.

Use the shifted-product notation (a)_R(a+x+R-epsilon)_S=(x)_T, T=R+S, epsilon∈{0,1}. Outside the identity a=x=epsilon=1, the exact cancellation is (a+R)_(x-epsilon)=(a)_(x-a)(x+T)_(a-epsilon), with epsilon<a<x.

If a-epsilon=1 this is explicitly linear in T. For epsilon=0,a=1, every R≥1 and x≥2 gives
\[
 T=x\binom{R+x}{x}-x,\qquad S=T-R>0.
\]
For epsilon=1,a=2, every R≥1 and x≥3 gives
\[
 T=\binom{R+x}{x-1}-x,\qquad S=T-R>0.
\]
Both follow by dividing the rising product by (a)_(x-a) and solving for x+T. Positivity S>0 follows, for fixed x, by checking R=1 and observing the binomial term increases by more than 1 at each increment R. These are familiar elementary small-index constructions, not claimed novel. They supply infinite literal lattice solutions with varying ratios (for epsilon=0 the signed right side additionally requires T even). For fixed x and R→∞, both have R/T→0, so they do not conflict with the comparable-ratio exclusion or the fixed-ratio eventual theorem.

More generally if a,x,epsilon are fixed and a<x, cancellation gives the necessary asymptotic T∼const R^((x-epsilon)/(a-epsilon)) on any unbounded sequence, so R/T→0. This follows by comparing leading powers of the positive rising products. Thus for comparable shifts an unbounded sequence must have x→∞.

## Finite diagnostic

Exact search over all R,S≥1 with T≤60, 2≤x≤120, epsilon=0,1, finds 52 nonexceptional tuples. The first-block and second-block product on the left is strictly increasing in a, so binary search at each (R,S,x,epsilon) is exhaustive. Lower bound a≥(Rx+S epsilon)/T and a>epsilon, upper a<x, are from the proved shifted-product reduction. Among them 12 satisfy min(R,S)≥T/4:
\[
 (R,S,\epsilon,a,x)=
 (1,1,0,2,3),(1,1,1,6,9),(1,1,0,15,24),(1,1,1,40,64),
 (1,2,1,2,3),(1,3,0,1,2),(3,1,1,6,7),(2,5,1,2,3),
 (5,6,1,3,4),(3,9,1,2,3),(4,11,1,3,5),(17,34,1,3,4).
\]
The following reproduces the exact test, including all 52 tuples:
    import math
    N=60; X=120
    f=[math.factorial(i) for i in range(2*X+N+2)]
    ans=[]
    for T in range(2,N+1):
        for x in range(2,X+1):
            rhs=f[x+T-1]//f[x-1]
            for R in range(1,T):
                S=T-R
                for eps in (0,1):
                    lo=max(eps+1,(R*x+S*eps+T-1)//T)
                    hi=x-1
                    while lo<=hi:
                        a=(lo+hi)//2
                        lhs=(f[a+R-1]//f[a-1])*(f[a+x+T-eps-1]//f[a+x+R-eps-1])
                        if lhs==rhs:
                            ans.append((R,S,eps,a,x))
                            break
                        if lhs<rhs: lo=a+1
                        else: hi=a-1
    assert len(ans)==52
    assert sum(min(z[:2])*4>=sum(z[:2]) for z in ans)==12
    print(ans)

No inference of finiteness beyond the displayed search range. The unresolved variable-ratio regimes are small separation (especially comparable primitive ratio growing) and beyond-quasipolynomial separation, as specified in [variable-ratio forbidden zones](variable-ratio-forbidden-zones-agent15.md).
