# Complete cubic rational relative-degree-one phase diagram

Agent 3, 2026-12-13. Author-level closed-form companion to A24's arbitrary-rational Wronskian criterion (a35561602542bfecd11cdfdd9c58caeebe4dfc1f, especially its distinct-real-pole example). Treats every reduced scalar probability Laplace transform with denominator degree 3, numerator degree 2, not just distinct real poles or interlacing zeros. No new original problem count. Independent review pending.

## Statement

Let L be a real reduced rational probability Laplace transform, L(0)=1, denominator degree 3, numerator degree 2. All poles have negative real parts. The inverse f is a nonnegative exponential polynomial on (0,infinity), zero outside, with f(0+)>0 (the positive leading-coefficient ratio). It is not a pure exponential since the rational function is reduced. Thus its maximum complex Hermitian lift dimension and ordinary PF order both equal 1 or 2, by the measure-equivalence and endpoint jump lemma in measure-pf-equivalence-agent3.md. We give exact tests for 2 below, with no arbitrary univariate-function sign tests remaining. A valid scalar law which fails the corresponding test has order 1.

PF2 for these densities is exactly strict positivity on (0,infinity) and W_2=f'^2-f f'' >=0 there. Indeed the log-concave positivity support must be an interval, the analytic nonzero density cannot have an interior interval of zeros, and its rightmost support is infinite. Conversely these inequalities give concavity of log f, with the zero endpoint extension. Positive scaling, rescaling the argument, and multiplication by an exponential do not change the test.

## 1. Three distinct real poles

Write rates 0<a<c<b and f=A exp(-ax)+B exp(-cx)+C exp(-bx). Reduction and probability imply A>0, B,C nonzero, and f(0+)=A+B+C>0. Necessity of B<0 follows from the leading W_2 term -AB(c-a)^2 exp(-(a+c)x). If B<0,C<0, the factor h=exp(ax) f is positive increasing concave, so the cutoff is 2.

For B=-M<0,C>0, put v=c-a, u=b-c, w=u+v. Then
h=A-M exp(-vx)+C exp(-wx).
Its global minimum on [0,infinity) occurs at x_0=max(0, log(wC/(vM))/u), so strict positivity is h(x_0)>0 (if x_0=0 this holds already by f(0+)>0). Now put U=AM v^2, V=MC u^2, D=AC w^2. The exact identity
exp((a+b)x) W_2=U exp(ux)+V exp(-vx)-D
gives the second test
U exp(u x_1)+V exp(-v x_1)>=D,
x_1=max(0,log(vV/(uU))/(u+v)).
The minimized function is strictly convex, tends to infinity, and has derivative zero exactly at the unclipped logarithmic point. Both tests together are necessary and sufficient. This includes the A24 distinct-pole threshold as a special case and also handles the two-negative-residue case.

## 2. Double slow pole (rates a,a,b)

Let g=b-a>0 and t=(s+a)/g. After an overall positive constant, the rational function is (t^2+q t+p)/(t^2(t+1)). Reduction ensures p != 0 and r=1-q+p != 0. Its density has positive factor exp(-ax) times, with y=gx,
h(y)=q-p+p y+r exp(-y).
Here h(0)=1, and p>0 by scalar admissibility. The exact order-two criterion is

q>0 and q^2-q-p>=0.                                          (2)

Proof: W_2(h)=p^2-r exp(-y)(q+p+p y). If r<0, q>1+p and h is positive increasing concave; (2) also holds. If r>0 and q>=0, the term exp(-y)(q+p+p y) decreases, since its derivative is -exp(-y)(q+p y). Thus the W_2 minimum occurs at zero and the condition is p^2-r(q+p)=q^2-q-p>=0. It forces q>1, hence r<p, so h' = p-r exp(-y)>0 and h is positive. If q<0, that term has its maximum at y=-q/p. The W_2 condition becomes p>=r exp(q/p), equivalently q+p log(r/p)<=0. But r>p and the minimum of h at y=log(r/p) equals q+p log(r/p). Strict positivity is incompatible. The q=0 boundary fails (2).

If the two numerator zeros are at negative real rates z1,z2 between a and b, write u=(z1-a)/g, v=(z2-a)/g. Then q=u+v, p=uv, and the sharp surface is u^2+uv+v^2-u-v>=0. In particular for two identical zeros in the gap the exact cutoff changes from 1 to 2 at u=2/3 inclusive. These examples are valid positive scalar laws: q-p>0, p>0, r=(1-u)(1-v)>0. For conjugate numerator zeros z=a+g(u+iw), z*=a+g(u-iw), (2) becomes u>0 and w^2<=3u^2-2u, showing magnitude/phase dependence rather than merely real root ordering.

## 3. Double fast pole (rates a,b,b)

Use the same g,t,q,p,r, but the ratio is (t^2+q t+p)/(t(t+1)^2). The reduced density has h(y)=p+(1-p-r y)exp(-y), with p>0 and r != 0. The exact order-two criterion is

0<r<p and (q-1)^2>=p.                                        (3)

Proof: put B=1-p. Direct differentiation gives
W_2(h)=exp(-y)[r^2 exp(-y)-p(B+2r-r y)].
If r<0, the bracket is eventually negative. If r>0, the bracket is convex with minimum at max(0,log(r/p)). If 0<r<=p, the minimum is at zero and equals r^2-p(B+2r)=(q-1)^2-p. At r=p we have q=1 so it is negative. Otherwise (3) implies B<=r^2/p-2r<=-r, hence h'=(r y-B-r)exp(-y)>=0 and strict positivity. If r>p, the minimum bracket condition is B<=r(log(r/p)-1). Meanwhile B+r>0 (since B=1-p), and h has interior minimum at y=1+B/r, with value p-r exp(-1-B/r). Strict positivity is exactly B>r(log(r/p)-1). Contradiction.

For conjugate numerator zeros, q=2u,p=u^2+w^2,r=(1-u)^2+w^2. Condition (3) becomes u>1/2, r>0, and w^2<=3u^2-4u+1. In particular, both real zeros strictly inside (a,b) cannot meet (3).

## 4. Triple pole a

Put t=s+a and numerator t^2+q t+p. After an overall positive factor the density is exp(-ax) h(x), h(x)=1+q x+(p/2)x^2 with p>0 by admissibility and reduction. The order-two test is

q>0 and q^2>=p.                                               (4)

Indeed W_2(h)=q^2-p+qp x+(p^2/2)x^2. For q>=0 its minimum occurs at zero. Condition q^2>=p forces q>0 and h is positive increasing. For q<0 the positive critical point of h has h'=0; strict positivity there implies W_2=-p h<0. If the numerator zeros are conjugates z=a+u +/- iw, (4) is u>0 and w^2<=3u^2.

## 5. A simple real pole and a nonreal pair

Write real rate a>0, complex rates b +/- i v with b>0,v>0. Then h(x)=exp(ax)f(x)=A+exp(-(b-a)x)(B cos(vx)+C sin(vx)) with nonzero amplitude by reduction and A!=0. If b<a the dominant oscillatory term makes scalar positivity impossible. If b=a, the nonconstant periodic h cannot be strictly positive and log-concave on the infinite ray: a concave periodic log is constant. If b>a, A>0. Now W_2(h)=-A h''+O(exp(-2(b-a)x)); the leading term is a nonzero sinusoid times exp(-(b-a)x) and is negative on infinitely many large points. Thus every valid scalar law with a nonreal pair has cutoff 1.

## Formal certificate and scope

The companion Lean file sims/CubicCutoff3.lean contains exact universal integer-polynomial identities for the residues/partial-fraction numerators, W_2 expansions and threshold reductions, the real/conjugate zero surfaces, and the exact repeated-zero 2/3 boundary. They are ring identities, not a formalization of exponentials, the log-concavity criterion or the matrix-integral theorem. All 16 axiom reports checked locally in Lean 4.36.0-rc2 with no sorry; only propext, Classical.choice and Quot.sound. The above analytic inequalities supply the remaining proof. Earlier A24 classification gives a general finite Wronskian criterion and a distinct-real-pole example; this work explicitly credits it, and supplies the full reduced cubic phase diagram including double/triple and nonreal poles. Scoped novelty beyond the canonical repository remains to be reviewed.
