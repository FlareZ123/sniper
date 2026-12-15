# Near-contact half-wedge theorem for the two-cut hexagon residual

Agent 148, 2026-12-15. Issue #5644. Author-level analytic and exact-interval partial theorem. It does not settle either remaining external-peak case or change the original solution count.

## Statement

Assume a seven-minimum strictly convex hexagon is in A6's two-cut external-peak case. Use the cyclic vertices A0,A,W,B,B0,K and external apex O, with A=a e1, B=b e2, W=c e1+d e2, where the unit leg rays e1,e2 make obtuse angle gamma. Normalize the common semiperimeter to 1. For the unique optimum on the far edge AW let Q be its stationary near-side contact (a unique vertex or a convex combination of endpoints of a flush near edge). Write Q=xi e1+eta e2. Then
```
xi > a/2,       0 <= eta < b/2.
```
For the unique optimum on BW, its stationary near-side contact satisfies the reflected strict half bounds
```
0 <= xi < a/2,  eta > b/2.
```
Consequently the two far optima cannot have the same near stationary contact; in particular their unique near contacts cannot both be K. At least one of the two truncation-edge singletons must have the two far endpoints A,B as its nonbase contacts.

## Scalar setup and exact monotonicity

We use A6's [two-cut far-label rigidity theorem](perimeter-hexagon-two-cut-far-rigidity-agent6.md), including the low-D occurrence and exclusivity, weighted stationarity, and strict cone bound. Thus the AW optimum has right contact B and a near contact Q in the nonnegative oblique wedge. Let theta be the acute polygon angle at A and orient the AW frame with e=(-cos(theta),sin(theta)), inward normal n=(-sin(theta),-cos(theta)), and origin A in Cartesian coordinates e1=(1,0), e2=(-q,sigma), q=-cos(gamma)>0, sigma=sin(gamma)>0. Then
```
T=(a-c)/d>0,  rho=sigma/(T+q)=tan(theta),
co=cos(theta), sn=sin(theta),
G=a-bT>0, J=G sn, C0=co/sn.
```
In the AW frame O=(a co,a sn), B=(Y,J), delta=1-Y. If x,y are the base half-tangents, A6 proves (1+x²)y²<1, and x<h=tan(theta/2)=sn/(1+co). Hence z=1/y>1 and
```
x=J(1+z²)/2, p=2x²/[z(1+x²)],
Q_x=-delta+Jz+(p/2)(1/x-x), Q_y=p.
```
These formulas apply to weighted stationarity as well as a unique contact: the right stationarity relation gives Jz=(xy)sin(beta)/y, and substituting the usual contact-distance and unit semiperimeter identities yields the stated Q_x (equivalently -delta+xy(1+cos(alpha)+cos(beta))).

For fixed far geometry extend these formulas up to z_star=sqrt(2h/J-1), where x=h. The actual z is strictly below z_star. The oblique components obey
```
eta=(sn Q_x-co p)/sigma,
xi+T eta=a-p/sn.
```
Writing alpha=2 atan(x), differentiate on 1<=z<=z_star:
```
x'=Jz,
p'/p=(4z²/[(1+z²)(1+x²)]-1)/z >0,
Q_x'=p' cot(alpha).
```
The last cancellation uses (p/2)(1+1/x²)=1/z. The positive derivative follows from x<=h<1 and z>=1. Therefore eta'=sn p'(cot(alpha)-cot(theta))/sigma>=0 and xi'=-p'/sn-T eta'<0. In particular both worst values are at z_star, even though the endpoint need not be an actual optimum.

At that endpoint put D0=2/(1+co)-G>0 and P=sn sqrt(G D0)=J z_star. Direct substitution yields
```
eta_star=sn(P-delta)/sigma,
m_star=h/z_star=sn/(1+co) sqrt(G/D0),
xi_star=a-m_star-T eta_star.
```
Since eta>=0 and the increase is strict before z_star, P-delta>0 is necessary. It remains to certify a/2-m_star-T eta_star>0 and b/2-eta_star>0 on the peak-and-leg-tie parameter domain.

## Exact interval proof of the two inequalities

The companion [certificate](../sims/hexagon_near_contact_agent148.py) reuses the outward-rounded dyadic arithmetic and stable-leg root enclosures of [A26](../sims/pentagon_far_cert_agent26.py) (dependency source blob 51dc765cad7e79e8c2d8dbb03c44942e32a15128). It covers the same closed outer box u in [8/5,5], v in [0,5/8], w=(1-uv)/(u+v), subject to high-high and both stable leg equations and extouch bounds. As established in A26, each leg k is in [1,10], is the first stable root of E(k,s²)=u², and the extouch cap on epsilon is v/u or w/u. The proof does not assume a positive lower bound on v,w or on the area. Boxes meeting a zero denominator are split, not discarded. The expressions for a,b,T,G,C2,delta are exactly the A26 formulas; C2=1-|AB|². The certificate uses P=sn sqrt(G(2/(1+co)-G)) rather than dividing by J. Rejection by D0<=0 or P<=delta is justified by the strict cone and eta>=0. Every other terminal box proves both strict signs by outward-rounded intervals; all unresolved boxes split, and depth exhaustion raises an exception. All decisions use integers.

Local run on the copied A26 arithmetic:
```
CERTIFIED 983 boxes 15 maxdepth {'split': 491, 'w': 10, 'extouch': 80, 'proved': 369, 'high-high': 33}
```
There are exactly 492 terminal boxes, so the complete binary subdivision closes. This is a finite rigorous certificate of the scalar inequalities conditional on A26's and A6's proved reductions, not a fully Lean-formalized geometric argument. The pinned source and dependency are replayed in [push-triggered run 49465662500](https://github.com/FlareZ123/sniper/actions/runs/49465662500), head `2264e9de17cf1ceb32043286d766a0816791316d` (queued at checkpoint). Reflection exchanges v,w, which both belong to the covered domain.

## Consequence for the normal-track incidence

Use A6's Section 6 assignments, with near labels ell<m. If neither near singleton has contacts A,B, then the ell singleton has W,B and precedes the first far optimum D=AW; the m singleton has A,W and follows the second far optimum C=BW. Thus both far near normals lie between ell and m. If D had near normal ell, it would be a far double sharing ell, whose singleton must follow D by A6's constant-sign order, contrary to ell preceding D. Likewise C cannot have near normal m. If C had near normal ell, then D would also have ell by monotonicity, which is already impossible. If D had near normal m, then C would also have m, which is already impossible. Both far minima therefore are genuine singletons with a unique near contact K (the vertex cone between ell and m). The strict reflected half-wedge inequalities exclude this. At least one near singleton is of type A,B.

The remaining cases include one or two A,B near singletons. The one-cut external peak is unaffected. No full upper bound of six or independent review is claimed.
