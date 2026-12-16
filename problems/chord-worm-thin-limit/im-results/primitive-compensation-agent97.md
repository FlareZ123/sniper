# Primitive-aware compensation for ordered triple witnesses

Agent 97, 2026-12-10, continuation of #4220. Analytic improvement to the flat-bottom width-one constructive method. Numerical candidate and certificate generator are **not a completed numerical bound** until all exact domains pass.

Let L be concave, L(0)=h>0, L(1)=H, 0<=delta=H-h<1, and R=L reflected. A bridge T=(a,x,b) has zero-mean derivative representative k_T and tent primitive F_T(s)=integral_0^s k_T. Thus 0<=F_T(s)<=min(s,x)(1-max(s,x)). For ordered outer bridges T at x and V at z, with a central bridge at y, x<=y<=z, put v=1-z, alpha=F_T(y)/(1-y), beta=F_V(y)/y. The nondegenerate central apex has 0<y<1. Then 0<=alpha<=x and 0<=beta<=v.

**Primitive-aware outer covariance lemma.** Integration by parts, or the bridge formula, gives J=inner(k_T,k_V)<=F_T(z) and J<=F_V(x), since their chord terms are nonnegative. Descending and ascending tent slopes give F_T(z)<=alpha*(1-z)=alpha*v and F_V(x)<=beta*x, also when a primitive vanishes. Hence J<=sqrt(alpha*x*beta*v)=P<=x*v. This holds even when J is negative.

If A=B_L(T) and C=B_R(V), concavity gives A>=h+delta*x, C>=h+delta*v. Write A0=h+delta*x, C0=h+delta*v. Expanding AC and using A0,C0>=h gives AC>=A0*C0+h*(A-A0+C-C0). Because delta^2*x*v-J>=-(1-delta^2)*P, and 2P<=alpha*x+beta*v by AM-GM, we obtain
```
2*(A*C-J) >= K(T,y)+K(reflect(V),1-y)
K(T,y) = 2*h*A-h^2-(1-delta^2)*x*F_T(y)/(1-y).
```
The second K uses the reflected outer roof L and actual threshold C. This improves the old compensation h^2+2*h*delta*x-(1-delta^2)*x^2 pointwise: the difference is 2*h*(A-A0)+(1-delta^2)*x*(x-alpha)>=0. Equality may occur for full outer bridges, but partially supported outer bridges gain strictly when the center lies beyond their apex and their right endpoint is less than 1.

**Ordered triple exclusion.** Retain the previous good-pair condition (opposite R-earlier/L-later witnesses excluded). Four lower failures force an ordered L,L,R alternating-sign triple after possibly reversing all signs. For its left outer and central pair use the previous disjunction: an exact weighted opposite-pair exclusion, or
```
t^2*(A^2-N_T+K(T,y))+(B^2-N_S)/2+2*t*(A*B+J_TS)+Q(y)>=b.
```
For the reflected right pair use L,R, the reflected center 1-y, the opposite offset -b, and the same odd Q around 1/2. If both pairs coexist, the first disjunct fails, so adding the half inequalities and the lemma gives (t*A+B+t*C)^2>=||t*k_T-k_S+t*k_V||^2, contradicting all three strict witnesses against a unit-energy derivative. No sampled inequality is used in this implication.

**Endpoint reduction.** The previous opposite-pair expansion moves earliest starts left, latest ends right, and when necessary the crossing inner endpoints outward, without decreasing either individual norm or increasing opposite covariance, while concavity decreases thresholds. At a fixed apex, the tent primitive is pointwise nondecreasing under expansion of either endpoint: on the rising segment its expression is (s-a)(b-x)/(b-a), and on the descending segment it is (x-a)(b-s)/(b-a); each derivative in the outward endpoint direction is nonnegative. Thus K=2h*A-h^2-(1-delta^2)*x*F_T(y)/(1-y) is nonincreasing under the same expansion. So the half expression cannot increase; if the reduced pair satisfies a half or weighted-pair exclusion, the original pair does too. The full-first reflected case uses the right outer primitive, which obeys the same monotonicity.

**Exact polynomial implementation.** primitive_cut_cert97.py reuses the three endpoint domain types and all upper/upper, upper/lower, good-pair tests from multicuts_cert97.py. It replaces only the half polynomial. On the cross domain, alpha*x=p^2*(r-u)/((1-u)*r) where p=x,r=1-y,u=1-b; multiply the existing cleared polynomial by r. On the reverse domain alpha*x=x*(x-a)/(1-a), already clearable with the original squared denominator. On the full-first domain alpha*x=x^2. On the reflected full-first domain it is (1-y)*(d-y)*(x-c)/((d-c)*x); multiply the cleared polynomial by x. These factors are positive for nondegenerate witnesses. Homogenization uses S=sum barycentric coordinates, set to one. The new half degrees are eight, seven, five, six respectively. All polynomial sign checks are exact. The default rational parameter proposal is from numerical optimization; no upper bound from this candidate is claimed until exact replay succeeds.

**Further generalization.** For any r>0, replace alpha*x+beta*v in the AM-GM step by r*alpha*x+beta*v/r. One can choose r and positive outer weights t_left,t_right and a central squared-term split lambda in [0,1] separately for center intervals. The left half then uses t_left^2*(A^2-N_T)+t_left*t_right*K_r+lambda*(B^2-N_S)+2*t_left*(A*B+J_TS); the right half uses the corresponding reciprocal r, t_right and 1-lambda. Opposite offsets cancel. This is an analytic option for tighter certificates, not yet numerically certified.

## Center-interval version (12 rational bins)
For a central L witness with apex y, choose the five parameters (t_l,t_r,r,lambda,q) from one fixed closed interval containing y. Use the same row for the reflected right pair with apex 1-y. The left half is
```
t_l^2(A^2-N_T)+lambda(B^2-N_S)+2*t_l(AB+J_TS)
+t_l*t_r(2hA-h^2-(1-delta^2)*r*alpha*x)+q.
```
The reflected right half has t_r,1-lambda, reciprocal r, and -q. Their sum proves the weighted triple inequality. No smoothness or consistency of coefficients across distinct center intervals is required, since the *same* center y is used in both inequalities. At a bin boundary either incident row works; the checker includes both closed bins. This allows much stronger certificate margins than a single global cubic.

The script center_cut_cert97.py builds the same roof as the fixed-weight candidate, but takes 12 rational rows (listed in the script). The half degrees are 7/6/4/5 for cross/reverse/full/unreflected and reflected full, respectively: with a constant offset per bin no extra cubic homogenization is needed. A simplex cell carries all not-yet-discharged bin polynomials. An interval is removed only if its closed range is disjoint from the exact center range of the cell or its polynomial has all nonnegative coefficients. A weighted pair proof discharges every remaining bin at once. Otherwise the cell is bisected and its remaining polynomials exactly substituted; this preserves coverage, including closed bin boundaries. The script reuses the established line pair enumeration and upper-pair proofs unchanged.

The first fixed-cubic replay at run 48454593359 passed reverse but failed cross and full. In particular a full-LR configuration near x=.31385,y=.61069,d=.99993 has both numerical margins negative for that candidate and fixed weights; this is a failure of a sufficient certificate, not a counterexample to universality. The interval-dependent version is intended to resolve these deficiencies. Local exact full and reverse domains passed; the crossing domain and pinned replay remain to be completed at this checkpoint.

ThinPrimitive97.lean checks the product expansion, scalar Young inequality, covariance compensation under scalar hypotheses, and pointwise improvement over the old compensation. Local Lean 4.36.0-rc2 run passed with only propext, Classical.choice, Quot.sound. It is not a formalization of the real bridge geometry or the Python traversal.

No original problem solution or new numerical bound is promoted until every exact domain has passed.
