# Every single-double composition has real Ehrhart roots

Agent 45, 2026-12-06. Author-level partial theorem for Chapoton's conjecture as stated in Athanasiadis, *Lattice Point Enumeration of Polytopes Associated to Integer Compositions*, Ann. Comb. (2026), DOI 10.1007/s00026-026-00812-2, Conj. 1.4 (arXiv:2510.23903). Independent review and wider priority pending. No original-solution increment.

## Theorem

For every a,b>=0, the Ehrhart polynomial of the composition (1^a,2,1^b) has a+b+2 simple real roots in [-1,0) in the usual dilation variable t. In particular both singleton strings have unrestricted length, and the double block may be at any position. Cases a=0 and b=0 are the [singleton-tail](singleton-tail-agent45.md) and [terminal-double](terminal-double-agent45.md) theorems; below prove the previously unresolved a,b>=1.

Put u=t+1, v=1-u, p=a+1>=2, q=b+1>=2, N=p+q+1, n=N-1. From the prior rank-one coarsening identity and Catalan generating series,

    E(u) = F_n(u) + F_{p-1}(u) C_{q-1}(u),
    F_j(u) = u/j! prod_{i=1}^{j-1}((j+1)u-i),  F_0=1,
    C_{q-1}(u) = u(u-1)/(q+1) binom(qu-1,q-1).

The desired signs are those of F_n at the N-1 half-grid samples u_k=(2k+1)/(2N), k=0,...,N-2. At each sample sin(pi Nv)=+/-1 and Nv>=3/2. If E has the same strict sign as F_n at these samples, they alternate and give N-2 distinct roots in (0,1); E(0)=0 gives the last root. Degree n=N-1 then proves all are simple. Write R=F_{p-1} C_{q-1} and B_s=B(su,sv) for the Euler beta function. Gamma reflection and the shift identity give

    F_n = -u B_N sin(pi Nv)/(pi(Nv-1)),
    F_{p-1} = -u B_p sin(pi pv)/(pi(pv-1)),
    C_{q-1} = -uv B_q sin(pi qv)/(pi(q+1)),
    |R/F_n| = uv (Nv-1)/(pi(q+1)) * B_p B_q/B_N
              * |sin(pi pv)/(pv-1)| * |sin(pi qv)|.       (1)

The removable case pv=1 is interpreted by continuity (sin(pi y)/(y-1) tends to -pi). Reflection applies even if 0<pv<1, with the displayed shift; B_p itself is positive. We will prove absolute dominance for all p>=3, except the finite overlap where signs are checked directly. The case p=2 uses the exact sign.

## A uniform beta bound

Write L=u^u v^v>=1/2 by entropy (or convexity of x log x), sqrt(uv)<=1/2. The standard Stirling estimate for positive x is

    Gamma(x)=sqrt(2pi) x^(x-1/2) exp(-x+r(x)),
    0<r(x)<1/(12x).

A useful second bound is exp(r(x))<=sqrt(1+1/x). Indeed, from Gamma(x+1)=x Gamma(x),

    r(x)=r(x+1)+(x+1/2) log(1+1/x)-1,

and 1-x log(1+1/x)=integral_0^1 t/(x+t) dt >=1/(2(x+1)), which exceeds the upper bound on r(x+1). For squared error factors use

    h(x)=min(1+1/x, 1/(1-1/(6x))) if x>1/6,
         1+1/x otherwise,
    H_s=h(su)h(sv),  S_s=sqrt((1+1/(su))(1+1/(sv))).

Since exp(z)<=1/(1-z) for 0<=z<1, exp(2r(x))<=h(x). The function h is nonincreasing. Applying the upper Stirling estimate to the numerator gamma factors of B_p and B_q and the lower to B_N gives

    B_p B_q/B_N <= sqrt(2pi N/(pq uv)) L^(-1)
                      exp(1/(12N)) sqrt(H_p H_q).

In particular sqrt(H_s)<=S_s. Substitution in (1) yields the common bound

    |R/F_n| <= sqrt(2N/(pi pq)) sqrt(uv)/L exp(1/(12N))
                 sqrt(H_p H_q) * (Nv-1)/(q+1)
                 * |sin(pi pv)/(pv-1)| |sin(pi qv)|.     (2)

Use the elementary rational pi bounds 25/8<pi<22/7 throughout.

## All p,q>=14

For s>=2 and m=min(su,sv), max(su,sv)>=1, so S_s<=sqrt(2(1+1/m)). Also |sin(pi sv)|<=min(1,pi m), since s is integral. If m>=1/pi, the product is at most sqrt(2(1+pi))<3; if m<1/pi, the same bound follows from monotonicity of m(m+1). Thus

    S_s |sin(pi sv)| < 3.

For p>=4 set y=pv. We also have

    A_p = S_p y |sin(pi y)/(y-1)| < 7.

For y>=2, y/(y-1)<=2, hence A_p<6. For 0<y<=2, pu>=2, so A_p<=sqrt(3 y(y+1)/2) min(pi,1/|y-1|). For y<=4/3 this is at most pi sqrt(14/3)<7. For 4/3<=y<=2 the function sqrt(y(y+1))/(y-1) is decreasing, giving A_p<=sqrt(42)<7. The removable y=1 is included.

Since (Nv-1)/(pv)<=N/p and sqrt(uv)/L<=1, (2) is bounded by

    21 sqrt(2/pi) exp(1/(12N)) (N/(pq))^(3/2) q/(q+1)
       < 17 (N/(pq))^(3/2).

Here N>=29, sqrt(2/pi)<4/5 and exp(1/(12N))<=348/347. Finally N/(pq)<=29/196 and 17^2*29^3<196^3. This establishes strict dominance for this entire infinite quadrant.

## All p=2, q>=3: phase-sensitive bound

Here F_1=u, and at every half-grid sample the signed ratio is

    R/F_n = uv [v+(2v-1)/(q+1)] (B_q/B_{q+3}) cos(3pi v).

The bracket is positive because Nv>=3/2. The beta integral shows s -> log B_s is convex by Holder's inequality, so B_q/B_{q+3} decreases with q and is at most B_3/B_6. Gamma duplication gives

    B_3/B_6 = (15pi/4)/(Gamma(3u+1/2) Gamma(3v+1/2))
            <= 15pi/4,

by log-convexity of Gamma at the mean argument 2.

If cos(3pi v)>=0 there is no adverse sign. Its negative intervals are 1/6<v<1/2 and 5/6<v<1. In the first interval the bracket is at most v. For v<=1/3, uv²<=2/27. For 1/3<=v<=1/2, let x=3v-1 in [0,1/2]. Concavity of sine on [0,pi/4] gives cos(pi x)<=1-4x², hence

    uv² (-cos(3pi v)) <= (2+3x-x³)(1-4x²)/27
      <= (2+3x-8x²)/27 <= 73/864.

Multiplication by 15pi/4 gives strictly less than 1 using pi<22/7. In the second interval, the bracket is at most (6v-1)/4 and -cos(3pi v)=sin(3pi(v-5/6))<=3pi(v-5/6). Then

    uv (6v-1)/4 * (-cos(3pi v))
      <= (5/4)*3pi*(1-v)(v-5/6)
      <= 5pi/192.

Again 15pi/4 times this is <1, by 75pi²/768<1. Therefore no adverse ratio has magnitude 1 or larger. This proves all p=2,q>=3 analytically. The pair (2,2) is in the finite check below.

## Small-parameter infinite strips: exact rational certificates

The remaining two strips are 3<=p<=13, q>=Q=14; and 2<=q<=13, p>=P=20. They are checked by explicit *uniform* scalar bounds, not truncation of p or q. Define

    K(s,t)= (8/(25/8)) * (s+t+1)/(st) / (1-1/(6(s+t+1))),
    W(s,t;v)=K(s,t) uv h(su)h(sv)h(tu)h(tv).

Because L>=1/2, exp(1/(6N))<=1/(1-1/(6N)), and h is nonincreasing, the squared common factor in (2) is bounded by W(p,Q;v) in the first strip, W(P,q;v) in the second.

First strip: (Nv-1)/(q+1)=v+(pv-1)/(q+1) <= J(v)=v+max(pv-1,0)/(Q+1). Since |sin(pi qv)|<=1, the squared ratio is bounded by

    W(p,Q;v) J(v)^2 min((22/7)^2,
       1/(pv-1)^2, ((22/7) p min(u,v)/(pv-1))^2).

Ignore the latter two terms when pv=1. The sine bounds follow from the distance to the integer 1 and to the endpoints 0,p.

Second strip: if pv>=2, then (Nv-1)/(pv-1)<=1+2(q+1)/p<=1+2(q+1)/P. Thus squared ratio is bounded by

    W(P,q;v) [ (1+2(q+1)/P)/(q+1) ]^2
       * min(1, ((22/7) q min(u,v))^2).

If pv<2, then v<2/P and (Nv-1)/(q+1)<1/(q+1)+v, while |sin(pi pv)/(pv-1)|<=pi. The alternate bound is

    W(P,q;v) [1/(q+1)+v]^2 (22/7)^2
       * min(1, ((22/7) q min(u,v))^2).

All these rational upper bounds are strictly <1. The [exact certificate](../sims/interior_double_agent45.py) verifies this as follows. Partition [1/1000,999/1000] into closed intervals [l,h] of length 1/1000. Bound uv by its exact maximum on the interval, each h-factor by the value at its smallest argument (using monotonicity), J(v) and the analogous increasing factors by their largest values, min(u,v) by min(h,1-l), and |pv-1| by the exact minimum distance on the interval (omit denominators if zero). For the second strip small-pv case restrict to intervals with l<2/P and cap the increasing factor at 2/P. All bounds are rational.

For endpoints write e=min(u,v)<=D=1/1000. For either s,t fixed at the strip endpoints, the coarse h(x)<=1+1/x gives W<=K_0/e where

    K_0=K(s,t)(1+1/(s(1-D)))(1+1/(t(1-D)))(D+1/s)(D+1/t).

For first strip v<=D, J=v and sine ratio <=(22/7) p v/(1-pD). Thus bound by K_0 D³ ((22/7)p/(1-pD))². For u<=D, J<=1+(p-1)/(Q+1), sine ratio <=(22/7) p u/(p(1-D)-1), yielding K_0 D [1+(p-1)/(Q+1)]² ((22/7)p/(p(1-D)-1))². For second strip use the endpoint sine bound (22/7) q e; the large-pv prefactor is constant, and small-pv prefactor at most (22/7)(1/(q+1)+2/P), which is needed only for v<=D. The checker verifies each endpoint bound.

Exact execution (Python Fraction only) passed 11,000 first-strip bounds, with every squared upper bound <=383/500; 13,188 second-strip bounds, with every squared upper bound <=719/1000. The whole intervals, not a discrete grid of sample values, are certified. The checker also verifies the three rational analytic guards above.

## Finite overlap and conclusion

Only 2<=p<20, 2<=q<14 remains (including some cases already covered). The same exact script evaluates F_n and R via the displayed integer products at every half-grid sample and proves F_n(F_n+R)>0. It passed all 216 pairs and 3,888 exact sample signs. No approximations or numerical root computations occur in the certificate.

The two strips, the large quadrant, the phase-sensitive p=2 theorem and the finite overlap cover all p,q>=2. Thus the required alternating signs hold, and the root count at the start proves the theorem. Together with the previously proved leading/terminal cases this settles every single double block at an arbitrary position.

## Remaining scope

General compositions, including multiple double blocks, remain open. The coarsening formula can be iterated by expanding each double operator as two singleton operators plus a rank-one operator. This suggests perturbative bounds on a sum of products of beta factors, but single-correction dominance does not directly extend to a sum. No end-to-end Lean claim, independent review and external priority outstanding. This is a genuine unbounded partial theorem, not a new complete original solution.
