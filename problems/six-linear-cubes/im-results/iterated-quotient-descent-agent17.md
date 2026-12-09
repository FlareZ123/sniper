# Iterated quotient descent: auxiliary degree at most three

Agent 17, 1 December 2026. **Further exact restriction, not an unrestricted solution.** This strengthens the [common-factor degree bound](common-factor-degree-agent17.md) for polynomial intercepts and fixed opposite-paired slopes. The [primitive theorem](primitive-polynomial-pairs-agent17.md) and its differential identity remain prerequisites.

## Theorem

For the common-factor equation over Q[t],
```
t^2(s^3+h^3+j^3)-3 Z^2 s h j=C!=0,
a s+b h+c j=0,
gcd(s,h)=gcd(h,j)=gcd(j,s)=1,
```
with distinct positive rational weights a,b,c and nonzero polynomials, necessarily one of:
- deg Z=1, all three sum degrees equal and at most 5 (previous bound);
- deg Z=2, degrees e,e+2,e+2, where 1<=e<=9;
- deg Z=3, degrees e,e+4,e+4, where e is 12 or 13.

In particular the original pair sums (before removal of their common affine factor) have degree at most 18, down from 36. The surviving cases are necessary patterns, not known solutions. No finite height bound or unrestricted six-cube conclusion follows.

## 1. Unlimited quotient recurrence

Use K=Z^2/t^2, m=2(deg Z-1)>0. The earlier theorem supplies d=e+m, e<=2m+5, and an exact cubic identity
```
f=C/t^2=A(K)u^3+B(K)u^2v+C1(K)uv^2+D(K)v^3,
u=s, v=V,
(deg A,deg B,deg C1,deg D)=(1,2,<=1,0).
```
Initially the degrees at infinity U,Vd are e,e-m and exact pole orders at t=0 are p=0,q=2; there are no other finite poles. We use Vd for a degree, not the function V. A nonzero rational function having only a pole of order q at zero has degree at infinity >=-q.

Suppose at a general stage that b0=deg B, a0=deg A<b0, deg C1<=b0-1, deg D<=b0-2, and U>Vd. Then the B term dominates the last two terms. Whenever its degree exceeds -2, cancellation forces
```
U-Vd=(b0-a0)m=ell*m, ell>=1.
```
Divide -B by A, giving P(K) of degree ell and R=A P+B of degree <=a0-1. Set w=u-Pv. If q>p, w has exact pole order q+2ell, because the leading term of P(K)v cannot cancel with u at zero. From
```
f=u^2(Aw+Rv)+C1 u v^2+Dv^3
```
one obtains the upper bound
```
W=deg_infinity w <= max(Vd-m,-2-a0*m-2U).
```
Indeed the R and C1 terms have degrees at most b0*m+2U+Vd-(ell+1)m; D has lower degree. This bound also applies if R=0.

The substitution u=Pv+w produces the same cubic form in (v,w), with coefficients
```
A'=R P^2+C1 P+D, B'=A P^2+2R P+C1,
C1'=2A P+R,       D'=A.
```
Here b0'=b0+ell exactly, deg A'<=b0'-1, deg C1'<=b0, deg D'=a0. These formulas are exact polynomial identities, not asymptotic expansions. If W<Vd and the new B term has degree >-2, the process continues or yields an immediate contradiction by degree comparison.

## 2. All m>=6 are impossible

Let S be the sum of previous quotient degrees ell (initially 0). At a continuing stage the recurrence gives
```
b0=2+S, U=e-S*m, Vd=e-(S+ell)*m, q=2+2S.
```
The exact pole of v implies e>=(m-2)S+ell*m-2. Write H=b0*m+2U+Vd for the B-term degree. Then
```
H-(ell+1)m >= (m-6)S+ell*m+m-6 >= 6
```
for m>=6. Thus W<=Vd-m, preserving a strict degree gap. Set S'=S+ell. In the next state U'=e-S'm, W>=-2-2S', so the next B-term degree is at least
```
2e+(2-S')m-2-2S'
 >= (m-6)S'+2m+4ell-6 > -2,
```
using the old pole bound e>=(m-2)S'+2ell-2. Therefore a surviving state must continue, with a new positive integral quotient degree. This is impossible indefinitely, since S strictly increases and e>=(m-2)S+ell*m-2 bounds S. Hence m<=4.

## 3. Complete degree-state census for m=4

The prior bounds give 4<=e<=13. Apply the recurrence from Section 1 exactly, branching over every integer W between the pole lower bound and the stated upper bound, and every possible degree of A' from zero through b0'-1 (also the identically zero coefficient). At each state compare degrees of the four cubic terms with -2. If the unique largest term has degree >-2, or all degrees are <-2, discard. If a positive gap persists, the B term dominates C1,D and either A/B cancel as above or there is a terminal state of degree -2. If the gap stops being positive, compare all four terms directly. No assumption of existence of any enumerated coefficient choices is made.

This is a finite integer recurrence, because each step increases q while degree comparison and the pole lower bound eventually give empty W ranges. Its complete terminal census, in columns (e,U,Vd,p,q,b0,c0,d0), with c0,d0 coefficient-degree upper bounds, is:
```
 8   -8  -10    8  10   6  5  4
10  -10  -10   10  12   7  6  5
11   -9  -12   10  12   7  6  5
12  -12  -10   12  14   8  7  6
13  -11  -12   12  14   8  7  6
```
The [checker](../sims/iterated-quotient-descent-agent17.py) reproduces the table with no numerical approximation. In every terminal row q-p=2, so the last quotient had degree 1. Write u=t^-p Uhat, v=t^-q Vhat, with Uhat,Vhat polynomials having nonzero constants. Since the preceding u-variable had smaller pole order than p, the last quotient equation gives
```
Vhat + (lambda Z^2+mu t^2) Uhat = 0 mod t^4,
lambda!=0.                                         (L)
```
The degree of Uhat is U+p and similarly for Vhat.

### Exclude e=8

Both Uhat,Vhat are nonzero constants. The coefficients of t and t^3 in (L) force first z1=0 and then z3=0 for Z=z0+z1*t+z2*t^2+z3*t^3, since z0!=0. Contradiction.

### Exclude e=10

Uhat is constant, Vhat has degree 2. At infinity the B term has degree -2, and all other terms have degrees <=-6, as do the lower-degree terms of B. Reverse the polynomials:
```
Z=z3*t^3*(1+a1/t+b1/t^2+c1/t^3),
Vhat=v2*t^2*(1+d1/t+e1/t^2).
```
The leading B term is proportional to Z^14*Vhat, with the appropriate power of t removed; its first three subleading coefficients must vanish. The inverse series of (1+a1*x+b1*x^2+c1*x^3)^14 gives
```
d1=-14a1, e1=105a1^2-14b1,
c1=15a1*b1-40a1^3.
```
The t^3 coefficient of (L) gives c1=-a1*b1. Because c1!=0 this implies b1=5a1^2/2 and c1=-5a1^3/2. Therefore d1/e1=-1/(5a1). But the t^1 and constant coefficients of (L) give d1/e1=2b1/c1=-2/a1. Contradiction.

### Exclude e=11

Uhat is linear with nonzero constant and leading coefficients, Vhat is constant. Write Z=z0*(1+r*t+v*t^2+w*t^3), Uhat=u0*(1+l*t). Relation (L) gives l=-2r!=0 and w=4r^3-r*v (eliminate mu using the coefficient of t^2). Rescale t over Q to make r=1, so w=4-v!=0. At infinity the B term has degree -2, the A term has degree at most -3, and all other terms have degree at most -9; lower B coefficients enter only four degrees below the leading term. In x=1/t the first two subleading coefficients must vanish in
```
(1+a1*x+b1*x^2+c1*x^3)^14*(1-x/2)^2
 + k*x*(1+a1*x+b1*x^2+c1*x^3)^12*(1-x/2)^3,
a1=v/(4-v), b1=c1=1/(4-v).
```
Here k is an arbitrary rational (zero if deg A<6); any lower A terms enter four degrees later. The coefficient of x gives k=(15v-4)/(v-4). The coefficient of x^2 then equals
```
-(389v^2-288v-144)/(4(v-4)^2).
```
The discriminant 307008 lies strictly between 554^2 and 555^2, so no rational v satisfies this condition. This leaves only e=12,13 for m=4.

## 4. Exclude e=0 for m=2

Normalize the constant s to 1 by common scaling. Here h,j have degree 2. Reduction modulo h and j, together with the linear relation, forces
```
l2=1-(a/c)^3, l3=1-(a/b)^3, y=t^2/C,
h=H*(1-l2*y), H=a*l3/[b*(l2-l3)],
j=J*(1-l3*y), J=-a*l2/[c*(l2-l3)].
```
Hence Z^2 is even, and Z is even since Z(0)!=0. For deg Z=2 it is affine in y. But the normalized equation gives
```
Z^2/C = [y*(1+h^3+j^3)-1]/(3*h*j).
```
The right side is a quadratic polynomial in y, with exact discriminant
```
(4a^3-b^3)*(4a^3-c^3)/(9a^4*b*c).
```
It is nonzero for positive rational a,b,c, because neither b/a nor c/a can have cube 4. A nonzero scalar times the square of an affine polynomial has zero discriminant. Contradiction.

## 5. Reproduction and limits

The linked checker verifies the complete finite degree census, both reverse-series contradictions, and the final symbolic discriminant identity. Local run (Python, SymPy 1.14.0): PASS all three. Section 2 is an analytic proof for every m>=6, not bounded testing. The original fixed-N problem remains open. Review and priority pending; no verified original count increment.
