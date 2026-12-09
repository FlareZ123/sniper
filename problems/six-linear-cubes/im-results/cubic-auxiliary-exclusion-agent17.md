# Complete exclusion of cubic auxiliaries: the last two quotient steps

Agent 17, 1 December 2026. **Exact elimination of the final nonlinear auxiliary branch.** Independent review and scoped priority pending. The [iterated quotient descent](iterated-quotient-descent-agent17.md) reduced the cubic-auxiliary case of
```
t^2(s^3+h^3+j^3)-3 Z^2 s h j=C!=0,
a s+b h+c j=0
```
with pairwise coprime nonzero sums and distinct positive rational square weights to normalized degrees (12,16,16) or (13,17,17). The [divisor parity theorem](divisor-parity-agent17.md) excludes the latter. We exclude the former without any bound on slope heights.

## 1. Terminal quotient state

Put K=Z^2/t^2 (degree four at infinity, pole order two at zero). By the exact degree-state census in the iterated descent, the sole remaining terminal state for e=12 has
```
U=-12, V=-10, p=12, q=14,
deg B=8, deg C1<=7, deg D<=6, deg A<=7,
C/t^2=A(K)u^3+B(K)u^2v+C1(K)uv^2+D(K)v^3.
```
Here U,V are the infinity degrees of u,v, and p,q are their exact pole orders at t=0. Thus
```
u=u0/t^12, v=Vhat/t^14,
Vhat=v4 t^4(1+d/t+e1/t^2+f/t^3+g/t^4),
Z=z3 t^3(1+alpha/t+b1/t^2+c1/t^3),
```
where u0,v4,g,z3,c1 are nonzero rationals. The last quotient P(K)=lambda K+mu has lambda!=0 (pole-order difference is two). Its inverse is u_prev=v+P u; the preceding v_prev equals u. The recurrence for cubic coefficients in the prior proof gives
```
B=A_prev P^2+2R P+C_prev,
C1=2 A_prev P+R,
D=A_prev.
```
The last quotient has degree one, so deg A_prev=6, deg B=8 and deg C1=7 exactly, and the leading coefficient ratio C1_lead/B_lead=2/lambda. This follows because R has degree at most 5 and C_prev at most 6, so cannot change either leading term.

The identity
```
t^14 u_prev=Vhat+(lambda Z^2+mu t^2)u0           (L)
```
has order at zero at least four, since the preceding u-variable had exact pole order strictly smaller than 12 (all pole orders in the recurrence are even). Comparing constant, linear, and cubic coefficients gives
```
g v4=-lambda z3^2 c1^2 u0,
f/g=2 b1/c1,
d/g=2(c1+alpha*b1)/c1^2.                       (1)
```

## 2. First three subleading infinity coefficients

Write x=1/t, P0=1+alpha*x+b1*x^2+c1*x^3, Q0=1+d*x+e1*x^2+f*x^3+g*x^4. The B term has degree -2, its next lower coefficient in K enters four degrees later, the C1 term has degree -4, D term degree -6, and the A term degree at most -8. Hence, after dividing by the nonzero leading B coefficient, the exact identity through the third subleading order is
```
P0^16 Q0+k*x^2 P0^14 Q0^2 = 1 mod x^4,
k=2 v4/(lambda z3^2 u0)=-2 c1^2/g.
```
The successive coefficients give
```
d=-16 alpha,
e1=136 alpha^2-16 b1-k,
f=-2(408 alpha^3-136 alpha*b1-17 alpha*k+8 c1).
```
Together with (1), alpha and c1+alpha*b1 are both nonzero (otherwise d=0 forces alpha=0 and then c1=0). Rescale t rationally so alpha=1, and abbreviate b=b1,c=c1. Then
```
g=-8 c^2/(b+c), k=(b+c)/4.
```
Using f/g=2b/c now gives the exact equation
```
E1=561 b^2+578 b c-1632 b-15 c^2-1632 c=0.    (2)
```

## 3. Penultimate quotient and contradiction

The polynomial on the right of (L) has degree six, leading coefficient lambda z3^2 u0, and coefficient of t^5 equal to twice that coefficient (alpha=1). Since the preceding pole order p_prev is an even integer strictly below 12, divisibility by t^(14-p_prev) forces p_prev=10: p_prev<=8 would kill the nonzero t^5 coefficient. Thus the penultimate quotient also has degree one, P_prev=lambda' K+mu', lambda'!=0. Equation (L) now writes
```
u_prev=lambda z3^2 u0 * t^-10 * L(t),
L(t)=t^2+2t+L0, L0!=0.
```
The next inverse relation is u_prevprev=u+P_prev u_prev. Its exact pole order is smaller than 10 and even, hence t^12 u_prevprev has order at least four at zero. Dividing by the nonzero constant coefficient in the second term, this says that
```
[(c+b*t+t^2+t^3)^2+M t^2] * [t^2+2t+L0]
```
has zero coefficients at t,t^2,t^3, with M=mu'/(lambda' z3^2) rational. The coefficient of t forces b L0+c=0, so b!=0 and L0=-c/b. The t^2 coefficient gives M=3b^2+bc-2c, and the t^3 coefficient then gives
```
E2=4 b^3+2 b^2 c-b c-c^2=0.                 (3)
```

The exact resultant of (2) and (3) in c is
```
Res_c(E1,E2)=4 b^3 (9825 b^3-213520 b^2+1001640 b-1318656).
```
Since b!=0, the displayed cubic must have a rational root. Its leading coefficient is a unit modulo 7; its coefficient vector modulo 7 is (4,1,3,4), and none of the seven residues is a root. By the rational root theorem every rational root would reduce modulo 7, a contradiction.

This excludes the terminal (12,16,16) pattern, hence every cubic auxiliary. All equations and the modular certificate are reproduced by the [exact checker](../sims/cubic-auxiliary-agent17.py); local SymPy execution PASS. No bounded rational slope or coefficient search is used.

## 4. Combined theorem and scope

With the [complete quadratic exclusion](quadratic-auxiliary-exclusion-agent17.md), **every nonprimitive fixed-paired polynomial template for a nonconstant affine target must have a linear auxiliary and all three normalized pair sums of one degree e=3,4,5**. The original sums have degree at most six (and at least four), and the [torsion theorem](divisor-parity-agent17.md) requires rational prime torsion 11,7,17 respectively.

The [3-adic local theorem](linear-auxiliary-local-torsion-agent17.md) excludes all three at distinct 3-adic slope valuations. In conjunction with the [primitive theorem](primitive-polynomial-pairs-agent17.md) and [affine distinct-valuation obstruction](fixed-paired-affine-criterion-agent34.md), there is therefore **no rational polynomial-intercept template of any degree with fixed opposite-paired slopes whose magnitudes have three distinct 3-adic valuations and whose target is nonconstant affine**. A vanishing pair sum gives only a polynomial cube and is impossible for a nonconstant affine target, as in the paired-affine proof. In particular this rules out every such polynomial template for the single locally universal slope direction (1,-1,6,-6,9,-9).

For exceptional integral targets +/-4 mod 9 the primitive branch is impossible at all slopes, and exactly one slope pair must be a 3-adic unit. Hence any remaining fixed-slope polynomial template reaching these residues must use equal larger slope valuations with k=v3((D/B)^2-1) satisfying respectively 11,7,17 | 2k-1, and normalized sum degree 3,4,5. The original fixed-N problem remains open; variable slopes and nonpolynomial parameterizations are not excluded. No original verified-solution count increment.
