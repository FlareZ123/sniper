# Simplified one-peak projection inequality

**Status:** independent derivation of the endpoint inequality used in the two-peak disjoint-arc exclusion. This is a lemma-level check, not an independent verification of the complete hexagon upper bound.

## Setup

Use the one-peak notation from the peak-contact barrier. Let
`p = tan(t/2)`, `q = tan((b-t)/2)`, and `U = cot(b/2)`. Then
`U(p+q)+pq=1`, equivalently `U=(1-pq)/(p+q)`.

Set
`h=Up sin(t)`, `l=Up cos(t)-pq`,
`A=Up sin(b)`, and `Y=Uq cos(t)-pq cos(b)`.
The relevant free-contact normal is `n_r=(cos(r),sin(r))`; put
`rho=sqrt(h^2+l^2)` and `w=atan(h/l)`.

From `U^2>5/2` and `p+q<1/U`, we have `p,q<sqrt(2/5)`, so `cos(t)=(1-p^2)/(1+p^2)>3/7`. Hence `U*cos(t)>sqrt(5/2)*3/7>sqrt(2/5)>q`, giving `l=p*(U*cos(t)-q)>0`. Also `U>p` and `cos(t)>cos(b)>0`, giving `Y=q*(U*cos(t)-p*cos(b))>0`. Finally `h-A=Up*(sin(t)-sin(b))<0`. Moreover

`l*sin(b)-h*cos(b) = 2*U*p*q*(1/(1+q^2)-1/(1+U^2)) > 0`,

so `0<w<b`. The projection `n_r dot F`, where `F=(h-A,Y)`, is increasing on `[0,w]` because its derivative is `-(h-A)*sin(r)+Y*cos(r)>0`; hence it suffices to prove `n_w dot F < A`.

## High-high bound

The two high-high hypotheses are
`(1+U^2)(1+p^2)>4` and `(1+U^2)(1+q^2)>4`.
They imply `U^2>5/2`.

Indeed, write `T=U^2`. If `T<=1`, both inequalities force `p,q>1), contradicting `U(p+q)+pq=1). If `1<T<=5/2), put `r^2=(3-T)/(1+T)). Both inequalities give `p,q>r), so
`1=U(p+q)+pq > 2Ur+r^2`.
But on `[1,5/2]`, both `T(3-T)/(1+T)` and `(3-T)/(1+T)` are decreasing. Consequently
`Ur >= sqrt(5/14)` and `r^2 >= 1/7`, whence
`2Ur+r^2 >= 2sqrt(5/14)+1/7 > 1`, a contradiction.

Thus `p+q=(1-pq)/U < 1/U < sqrt(2/5)`.

By reflection across the angle bisector, assume `p>=q). Then
`q < (p+q)/2 < sqrt(2/5)/2` and
`pq < (p+q)^2/4 < 1/10).

## Exact endpoint estimate

Direct substitution of
`sin(t)=2p/(1+p^2)`,
`cos(t)=(1-p^2)/(1+p^2)`,
`sin(b)=2U/(1+U^2)`, and
`cos(b)=(U^2-1)/(U^2+1)`,
together with `U=(1-pq)/(p+q)), gives

`2*A*l - h*(l+Y) = 2*p^2*(1-p*q)^2 / ((p+q)*(1+p^2)^2*(1+q^2)) * (1-p^2-2*p*q-3*q^2-3*p^2*q^2)`.

The final factor can be rewritten as
`1 - ((p+q)^2 + 2*q^2 + 3*(p*q)^2)`.
The bounds above give
`(p+q)^2 + 2*q^2 + 3*(p*q)^2 < 2/5 + 1/5 + 3/100 = 63/100`.
Hence the final factor is greater than `37/100), and therefore
`2*A*l > h*(l+Y)`.

Since `rho=sqrt(h^2+l^2)>l),
`h*(l+Y) < 2*A*l < A*(l+rho)`.
But
`n_w dot F = (l*(h-A)+h*Y)/rho`,
so the last inequality is exactly `n_w dot F < A).

This proves the required endpoint bound. Combined with the established monotonicity of `n_r dot F` on `[0,w]`, it yields `n_r dot F < A` throughout that interval.

## Scope and dependencies

The derivation depends on the high-high hypotheses, the relation `U(p+q)+pq=1`, the established positivity of `l,Y`, and the one-peak monotonicity geometry. It does not independently establish the full peak-contact theorem, the two-peak dichotomy, or the hexagon upper bound. The exact displayed identity should be checked independently before promotion.
