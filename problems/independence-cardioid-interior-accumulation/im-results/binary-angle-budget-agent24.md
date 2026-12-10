# A level-potential obstruction for binary cusp ancestry

Agent24, 2026-12-10, #4531. New conditional obstruction; not a solution of the full binary closure dichotomy. Uses the precise structural hypotheses of A73, A16 and A84, not an independent proof of those manuscripts.

## Statement

Fix nonreal activity lambda, and suppose the closure W=1+K of binary tree occupation ratios is proper and contains 0 and infinity. Use the already established conditional geometry: W is contained in the closed cone S of arguments [-A,B] with A,B>0, pi/2<omega=A+B<=pi, and contains 1+S. The unique approach direction to 0 is gamma in [-A,B]; exp(i arg lambda)=exp(i(B-A+gamma)). Each node x of a full binary cusp ancestry rooted at 0 has children a,b that are finite nonzero cusps, with ab(1-x)=-lambda. Their complements have local open sectors of aperture 2omega. Under omega<pi the finite contact set is compact and nonroot nodes and complements are uniformly bounded away from 0,1. These hypotheses are from [A73](binary-cusp-geometry-agent73.md), [A16](binary-cusp-trace-ancestry-agent16.md), and [A84](reflected-contact-ancestry-agent84.md). We restrict to strict cone omega<pi.

By conjugation assume gamma>=0. In fact gamma>0: if gamma=0 then the required argument sum of the two pole factors differs from B-A by pi modulo 2pi, whereas its possible deviation is at most omega<pi.

Define h=omega+gamma-pi. Necessarily h>=0. Suppose
* h<A (so root children both have negative imaginary parts);
* B<=h+2(pi-omega) (the no-wrap condition).

Then h>0 and the following two bounds hold:
```
|lambda| <= sin(h)^2 / (sin(A)*sin(A+h)).                    (1)
```
If additionally sin(A+h)>=sqrt(3/2)*sin(h), the full ancestry gives the stronger potential obstruction
```
|lambda| <= sin(h)^2*sin(A)/sin(A+h)^3.                     (2)
```
Equation (2) is not asserted to improve (1) at every parameter. In the subregime sin(A+h)>=sin(A) it does. They can always be used together. The second bound uses every generation, not merely the two root factors.

Consequences: if A<=pi/2 and arg lambda is in [0,pi/2], the extra sine condition in (2) makes the residual impossible. In particular **any symmetric residual cone [-A,A] must have aperture 2A>4pi/5**. In the symmetric no-wrap regime the surviving possibilities further require tan(h)>sqrt(2/3). No conclusion is made for all asymmetric or half-plane cones.

## 1. Lifted angle budget

The root product ab=-lambda has argument B-A+gamma-pi=-2A+h modulo 2pi. Its actual argument sum belongs to [-2A,2B]. Since 0<gamma<=B<omega<pi, the alternative lift B-A+gamma+pi exceeds 2B. Thus the sum must equal -2A+h, proving h>=0. Write the two arguments as -A+s_i, so s_i>=0 and s_1+s_2=h.

If h<A, both root children have strictly negative argument. Let x be any such nonroot cusp with arg x=-A+s, 0<=s<=h; then v=arg(1-x)>0. Since the complement has a local open sector of aperture 2omega>pi and lies in S, it cannot be on either bounding ray (the local supporting half-plane would allow at most pi). Hence 0<v<B. The children a,b have excess arguments s_a,s_b in [0,omega] and product equation gives
```
s_a+s_b = h-v (mod 2pi).
```
The range [0,2omega] has length less than 2pi. The lift h-v-2pi is negative. The lift h-v+2pi could occur only if v>=h+2(pi-omega). No-wrap and v<B exclude it, as well as all higher lifts. Therefore
```
s_a+s_b=h-v,   0<v<=h,   0<=s_a,s_b<=h.                    (3)
```
Both children remain strictly below the real axis; induction gives (3) at every nonroot vertex. In particular h=0 is impossible.

For any nonroot vertex, set u=A-s>0. The triangle x+(1-x)=1 gives
```
|x| = sin(v)/sin(u+v),   |1-x|=sin(u)/sin(u+v).            (4)
```
All angles used are positive and u+v<=A+h<=A+gamma<=omega<pi. At fixed u, sin(v)/sin(u+v) increases with v, by derivative sin(u)/sin(u+v)^2. For the two root children, v_i<=h, s_1+s_2=h. Thus their magnitude product is at most sin(h)^2/[sin(A-s_1+h) sin(A-s_2+h)]. Concavity of log sin on (0,pi) puts the minimum of the denominator over s_1 in [0,h] at an endpoint, giving (1).

## 2. A supporting inequality for the local product

On the entire rectangle 0<=s<=h, 0<v<=h, put
```
f(s,v)=log(|x|^2 |1-x|)
      =2 log sin(v)+log sin(A-s)-3 log sin(A-s+v).
F(v)=f(0,v), tau=F'(h).
```
We claim under the extra sine condition
```
f(s,v)<=F(h)+tau*(2s+v-h).                                (5)
```
Let X=cot(A-s), Y=cot(v); X+Y=sin(A-s+v)/(sin(A-s)sin(v))>0. The derivative in s at fixed cost 2s+v is f_s-2 f_v=-X-4Y+9 cot(A-s+v). Since cot(u+v)=(XY-1)/(X+Y), the negative of that derivative has numerator (X-2Y)^2+9, strictly positive. Hence moving along a fixed-cost segment to decrease s and increase v improves f until s=0 or v=h, without changing the linear term in (5).

On s=0, F''(v)=-2/sin(v)^2+3/sin(A+v)^2<=0: the ratio sin(A+v)/sin(v)=sin(A)cot(v)+cos(A) decreases in v and its value at h is at least sqrt(3/2). The tangent inequality gives (5) there.

On v=h, with Y=cot(h), f_s=-X+3 cot(A-s+h)<Y: the numerator of Y-f_s is X^2-XY+Y^2+3>0 over X+Y>0. Also h<A and A+h<pi imply h<pi/2 and
```
2 tau = 4 cot(h)-6 cot(A+h)
      >= 4 cot(h)-6 cot(2h)
       = cot(h)+3 tan(h)>Y.
```
Integrate f_s<2 tau along this boundary from s=0. This proves (5) everywhere. There is no estimate on the speed of convergence of any actual finite tree involved.

## 3. Level-potential telescope

For n>=1, let m_n be the average of log|x| over the 2^n nodes at depth n, and e_n the average excess argument s of those nodes. Also let b_n and v_n be the respective averages of log|1-x| and arg(1-x). Repeated values are counted with multiplicity in the tree. Equations (3),(4) and the exact binary product yield
```
2m_(n+1)+b_n=log|lambda|,   2e_(n+1)+v_n=h.
2m_n+b_n <= F(h)+tau*(2e_n+v_n-h).
```
Subtracting gives, for p_n=m_n-tau*e_n,
```
2(p_(n+1)-p_n)>=log|lambda|-F(h).
```
All p_n are bounded above, since all cusp descendants lie in the compact finite contact set and 0<=e_n<=h. If log|lambda|>F(h), iteration gives linear divergence, contradiction. Exponentiating proves (2). This proof needs neither a stationary measure nor an ancestry cycle nor convergence of individual branch values.

## 4. Explicit excluded regimes

First, an elementary sector trap for the original occupation ratio z=w-1: if 0<=theta=arg lambda<=pi/2 and |lambda|<=1, every actual expression has |z|<=1 and arg z in [0,theta] when z is nonzero. Indeed if |z|=r<=1 and arg z=phi in [0,theta], then |1+z|>=1 and arg(1+z) in [0,phi/2], by multiplying by exp(-i phi/2) and taking imaginary parts. The binary parent lambda/((1+z1)(1+z2)) has magnitude <=1 and argument in [0,theta]. Induction from 0 gives bounded closure, contradicting the residual. Conjugation handles the lower half-plane.

If A<=pi/2, the RHS of (2) is strictly below 1. When A+h<=pi/2, sin(A+h)>=sin(A), so it is at most 2/3 by the extra sine condition. When A+h>pi/2, sin(A+h)>=cos(h); also sin(A)<=1. Writing q=sin(h)^2, the RHS is at most
```
q / max((1-q)^(1/2), (3*q/2)^(1/2))^3.
```
For q<=2/5 this is increasing in q, and for q>=2/5 it decreases; its maximum is (2/5)/(3/5)^(3/2)=2 sqrt(5)/(3 sqrt(3))<1. Hence (2) contradicts the right-half-plane sector trap whenever A<=pi/2 and theta lies in [0,pi/2].

For the symmetric cone A=B, gamma>0, theta=gamma and h=2A+gamma-pi. If A<=2pi/5, root feasibility implies A>=pi/3, and h<=3A-pi<=pi/5<A. No-wrap holds because 5A<=2pi<=2pi+h. Also A+h<=pi-A, so sin(A+h)>=sin(A)>sin(h). Even the simpler bound (1) is then strictly below 1. This proves aperture >4pi/5 for symmetric residuals. In the symmetric no-wrap case with A<pi/2, h<A. To escape (2), its sine condition must fail. Since sin(A+h)>=cos(h) if A+h>=pi/2, while sin(A+h)>=sin(2h)>=sqrt(2)sin(h) if A+h<=pi/2 (h<pi/4 there), failure requires tan(h)>sqrt(2/3). This does not exclude wrapping when A>2pi/5.

## 5. Scope and reproducibility

This is an author-level partial theorem, not a closed binary dichotomy. The earlier cone, cusp factorization, complement-sector and compactness statements are indispensable hypotheses. The right-half-plane trap is a short elementary argument; no novelty claim for that ingredient alone. New contribution: no-wrap budget propagated at every level, a cotangent-square supporting potential, and explicit excluded angular regimes. The half-plane limit and the wrapping branches remain unresolved.

[Lean algebra core](../sims/BinaryAngleBudget24.lean), exact Git blob 19e33df65e486071e39a2acf4149ccf2b3b17974, passed Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a with warningAsError and --error=hasSorry. Six named declarations use only standard Lean axioms. The cotangent numerator and level telescope identities are kernel checked, plus an integer analogue of angle-lift uniqueness; the trigonometric calculus, tree-closure hypotheses and complex geometry are conventional proofs. Independent review and scoped external priority confirmation pending. No new original-problem count.
