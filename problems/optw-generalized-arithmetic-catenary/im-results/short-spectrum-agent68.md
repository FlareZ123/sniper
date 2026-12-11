# Closed spectrum with at most a+2 integer values; witnesses with at most two layers

Agent 68, 2026-12-11. Supplement to [two-boundary formula](two-boundary-formula-agent68.md) (exact parent proof blob 16dce176951ed0a2cf22639ad936730ba1856291). This materially strengthens the answer to OPTW Problem 5.3: no stabilization bound or search over layers is needed even for the full spectrum.

Use the notation of the parent proof: S=<a,ah+d,...,ah+kd>, a,h,d positive, 1<=k<a, gcd(a,d)=1, and D(s,m) the exact compressed-state distance. The source's k counts all atoms, i.e. is our k+1. The source's cited Omidali paper (arXiv:1001.1646, section 3) explicitly defines the family with positive a,d,h,k. We use this conventional domain.

## The formula

If k=1, C(S)={0,ah+d}. If h=1 and k>=2, C(S)={0,2,ceil(a/k)+d}, the known arithmetic case.

For h>=2 and k>=2 define

    u = ceil(a/k),
    v = ceil((2a-1)/k)-a+1,
    mstar = one of floor(-d/h), ceil(-d/h) minimizing D(1,m),
    w = max(mstar,v).

Then the exact entire spectrum is

    C(S) = {0,h+1}
           union {2 if k>=3 and a>=k+2}
           union {max(h+1,D(1,m)): w<=m<=u, m integer}.

Here
    p(m) = max(0,-m,ceil((m-a)/(k-1)),ceil((a-km)/(k-1))),
    D(1,m) = p(m)+max(0,d+hm,m,-d-(h-1)m).

At most a distinct integer m occur, since v is the terminal value of the a-term sequence f(r)=ceil((r+a)/k)-r below. The entire computation requires O(a) elementary arithmetic operations (bit complexity aside). More explicitly, above mstar and at or above ceil(-d/h), D(1,m)=d+hm+max(0,ceil((a-km)/(k-1))) for m<=u. Thus the spectrum is a short truncated floor progression, possibly with an exceptional mstar term. No elementwise factorization or layer enumeration is needed.

## Proof

For n=qa+rd, 0<=r<a, recall the layer intervals [L_l,U_l], with L_l=ceil((r+al)/k), U_l=min(r+al,floor((q-dl)/h)). The feasible layers are 0,...,T. If T>=1, set t=q-Q_T(r), where Q_T=dT+hL_T. We have 0<=t<Q_(T+1)-Q_T, and L_(l+1)-L_l>=1 because a>k.

Recall the difference interval [A_l,B_l]=[L_(l+1)-U_l,U_(l+1)-L_l]. Since B_l>=L_(l+1)-L_l>=1 and mstar<=0, clamping the convex minimizer never hits the upper boundary: E_l=D(1,max(mstar,A_l)). The function D(1,m) is nondecreasing for integers m>=mstar, by the convexity proved in the parent. Therefore the largest E_l is attained at the largest A_l. The identity

    A_l=max(L_(l+1)-(r+al), L_(l+1)-floor((q-dl)/h))

expresses the first term as a nonincreasing function of l and the second as a nondecreasing function. Their extrema are respectively f(r)=L_1-r at l=0 and -floor((d+t)/h) at l=T-1. Thus the stronger exact elementwise formula is

    c(n)=max(h+1,D(1,M)),
    M=max(mstar, f(r), -floor((d+t)/h)),            (T>=1).

For h>=2, mstar is one of floor(-d/h),ceil(-d/h), as proved in the parent. Since t>=0, the third argument of M is at most -floor(d/h)=ceil(-d/h)<=mstar+1. It is also <=0. The sequence f(0),...,f(a-1) begins at u and ends at v, and successive differences are exactly 0 or -1. Thus M always belongs to [w,u]. This proves every crossing value belongs to the displayed spectrum. Conversely let w<=m<=u. Some r satisfies max(mstar,f(r))=m, by that same no-skips sequence. Choose T=1 and t=h-1. Then

    q=Q_1(r)+h-1,
    q<Q_2(r) because Q_2-Q_1=d+h(L_2-L_1)>=d+h,
    -floor((d+h-1)/h)=-ceil(d/h)<=mstar.

This realizes M=m in a fiber with exactly two feasible layers. In particular every cross-layer degree has a two-layer witness; no asymptotic assumption enters. Every such witness satisfies n= a(Q_1(r)+h-1)+rd with r<a.

For T=0, if two different y occur the catenary degree is h+1 by the parent. This value always occurs at r=2,q=2h: L_0=1,U_0=2, Q_1>=d+2h>q. With only one y state, the degree is 0 or 2, the latter precisely if k>=3,y>=2,y+2<=r<=ky-2. If a=k+1, r<=k forces L_0<=1 and no such unique state with y>=2; if k=2, no such state either. Otherwise take r=k+1 and q=2h. Now L_0=U_0=2, r>=4 and r<=2k-2 because k>=3, and Q_1>=d+3h>q. The degree is 2. Finally 0 occurs at the identity. These cases prove the full formula.

For h=1, the parent displacement cost D(1,m) has equal global minima d+ceil(a/k) at floor(a/k) and ceil(a/k). Every adjacent-layer difference interval includes at least one of these, namely L_(l+1)-L_l, so all multi-layer fibers have that degree. The single-layer and single-state formulas give 0 or 2, both attained. This independently recovers the known ordinary arithmetic spectrum.

## Consequences

* The exact eventual period dividing lcm(a,ah+kd) already holds whenever q>=Q_1(r) (rather than the larger sufficient onset in the parent): T>=1 and replacing T by T+P (P=k/gcd(a,k)) preserves t, r and M. If mstar=ceil(-d/h), then -floor((d+t)/h)<=mstar always and the formula depends only on r, giving period dividing a from that onset.
* Narayan arXiv:2610.02495 Conjecture 18.2 membership follows instantly: v<=1<=u and mstar<=0, so m=1 occurs. Its value is D(1,1)=h+d+ceil((a-k)/(k-1)), strictly exceeding h+1. This was already independently addressed by trureturing (https://www.trureturing.org/research/narayan-catenary-spectrum-membership/); it is not claimed or counted as a new original solution. We give all values, not just this one.
* [Code](../sims/simplify.py) compared the new spectrum with the earlier parameter-only representative formula on 325 deterministic random coprime parameter tuples and the new point formula with the proven two-boundary formula on 61,217 deterministic random parameter/element tuples, all passing. These are supplemental checks, not the proof.

The original complete answer remains the two-boundary proof. This supplement reduces the final description to an explicit short list of arithmetic values and supplies bounded witnesses. Independent full review and priority clearance remain pending. No new candidate record for this strengthening.
