# Two-degree cones: no clique class, exact Green quotient, and divisor reduction

Agent 8, 2026-12-11, #4426. Author-level general structural companion to Q1; no new original-problem count. Independent review requested. The weighted-tree criterion is the [Q1 characterization](local-uniform-classification-agent82.md); this note uses the exact local reciprocal and Green equations in [the bounded-deficiency theorem](q1-cone-deficiency-agent8.md).

## 1. Statement

In every noncomplete locally uniform cone whose base H has exactly two degrees k<l, both induced degree classes have positive internal degree, each has at least one internal nonneighbor per vertex, and the bipartite graph between the classes is neither empty nor complete. In particular **neither degree class can be a clique**, without any order, degree, or density cutoff.

Further, for prescribed positive complement deficiencies d_L>d_H, the possible orders of any two-degree base satisfying the local reciprocal equation lie in an explicit finite divisor set. The latter is a necessary arithmetic reduction, not a local-uniformity characterization.

## 2. Parameterization

Let s be base order, K mean base degree, N_L,N_H the class sizes. The exact local reciprocal equation forces every low vertex to have a high neighbors and every high vertex b low neighbors, with a,b positive:
```
(a+1)/(k+1)+(b+1)/(l+1)=1,
N_L a=N_H b.
```
Set p=a+1, q=b+1, u=k-a, v=l-b. Then uv=pq, k+1=p+u, l+1=q+v. Since p,q>=2, u,v>=1. Put r=(l+1)/(k+1)>1. The relation gives q=ru, v=rp, so q>=u+1 since q,u are integers.

If the low class were a clique, N_L=u+1. Then
```
N_H=(u+1)(p-1)/(q-1) <= (u+1)(p-1)/u
    < p+p/u <= rp=v,
```
where the last inequality follows from q/u>=1+1/u. This contradicts N_H>=v+1. If all cross edges are present, a=N_H,b=N_L, and the reciprocal equation's left side is at least (s+2)/s>1, since k+1,l+1<=s. Both cross degree counts are positive, so this also excludes an empty cross graph.

## 3. Closed quotient formulas

Write x=1/(k+1), y=1/(l+1), t=1/s, h=2t/(K+2), rho=a/(a+b), sigma=b/(a+b). In the network grounded at the cone hub, P is the inverse Laplacian B and satisfies
```
D_i=(1-t-q_i)(q_i+t-h) on its diagonal,
U_ij=(1-2t)(t-h/2)+(q_i-t)(q_j-t) on base edges,
```
where q_L=x,q_H=y. The row class sums are entries of the inverse quotient
```
M=[[c_L+a*c,-a*c],[-b*c,c_H+b*c]],
c_L=1/(1-t-x), c_H=1/(1-t-y), c=1/(1-x-y).
```
Multiplying the determinant by (1-t-x)(1-t-y)(1-x-y) gives
```
(1-x-y)+a(1-t-x)+b(1-t-y)=(a+b)(1-t),
```
using the reciprocal identity. Consequently the inverse is especially simple:
```
Q_LL=(1-t-x)[sigma+rho*x/(1-t)],
Q_HH=(1-t-y)[rho+sigma*y/(1-t)],
Q_LH=rho*(1-t-x)*(1-t-y)/(1-t),
Q_HL=sigma*(1-t-x)*(1-t-y)/(1-t).
```
These formulas do not assume the base is connected. For example, each high row's sum over high columns is Q_HH. It is the known diagonal plus v known edge covariances plus a nonnegative missing-covariance sum.

## 4. High clique obstruction

If the high class is a clique, N_H=v+1=rp+1, and rho=(v+1)t. Its missing-covariance sum is zero, so necessarily
```
R_H=Q_HH-D_H-v*U_HH=0.
```
Direct expansion gives
```
R_H=-(1-2*t)*v*y^2/(1-t)+h*(v*(1-2*t)/2+1-t-y).
```
Substitute s=(rp+1)(p+ru-2)/(p-1), K=(k*b+l*a)/(a+b), x=1/(p+u), y=1/[r(p+u)]. Clearing denominators and factoring yields
```
R_H=-(ru-1)(pr-p+2) F(p,u,r)/Den,
Den=r(p+u)^2(pr+1)(p+ru-2)
    *(p^2*r+p*r^2*u-2*p*r+r*u-1)
    *(p^2*r+2*p*r*u-p*r+r*u^2-u-2).
F=p^4*r+3*p^3*r^2*u-5*p^3*r+2*p^2*r^3*u^2+p^2*r^2*u^2-7*p^2*r^2*u-p^2*r*u+6*p^2*r+p^2*u+p*r^3*u^3-p*r^2*u^2-2*p*r*u-2*p*u+2*p+r^2*u^3-2*r*u^2+2*u.
```
Every denominator factor is strictly positive for p>=2,u>=1,r>1: the penultimate is pr(p-2)+pr^2*u+ru-1>0, and the last is pr(p-1)+2pru+u(ru-1)-2>0. The numerator prefactors are positive.

For the remaining polynomial, set P=p-2, V=u-1, R=r-1. Then F=f0(P,V)+R f1(P,V)+R^2 f2(P,V)+R^3 f3(P,V), with the following explicit positive-coefficient polynomials (replace U by V):
```
f0=P^4+3*P^3*U+6*P^3+3*P^2*U^2+17*P^2*U+14*P^2+P*U^3+14*P*U^2+29*P*U+14*P+3*U^3+17*U^2+15*U+5
f1=P^4+6*P^3*U+9*P^3+8*P^2*U^2+37*P^2*U+29*P^2+3*P*U^3+39*P*U^2+79*P*U+39*P+8*U^3+50*U^2+60*U+18
f2=3*P^3*U+3*P^3+7*P^2*U^2+25*P^2*U+18*P^2+3*P*U^3+36*P*U^2+71*P*U+38*P+7*U^3+47*U^2+69*U+29
f3=2*P^2*U^2+4*P^2*U+2*P^2+P*U^3+11*P*U^2+19*P*U+9*P+2*U^3+14*U^2+22*U+10
```
All coefficients are positive and f0 has positive constant 5. Thus F>0, and R_H<0 contradicts the required equality. The symbolic factorization and all 52 positive shifted monomials were independently checked exactly in SymPy. The six Lean scalar declarations prove the shift identity and strict positivity over arbitrary rational p,u,r, with only standard axioms. The graph-to-Green and rational factorization steps are proved above and replayed symbolically, not fully Lean-formalized.

For arbitrary high-class missing count m_H=N_H-v-1, the same expansion before substituting the clique size gives
```
Q_HH-D_H-v*U_HH =
  m_H*t*(1-t-y)^2/(1-t)
  -(1-2*t)*v*y^2/(1-t)+h*(v*(1-2*t)/2+1-t-y) >= 0.
```
This is a quantitative necessary lower bound on m_H; the high-clique contradiction is its exact boundary.

## 5. All-order divisor gate

Let d_L=s-1-k>d_H=s-1-l>=1. Put delta=d_L-d_H, g=gcd(k+1,l+1), so g divides delta and g>=2 (the positive reciprocal solutions require this). Write delta=g h_0. There is an integer j in 1..g-1 such that
```
p=(s-d_L)j/g, q=(s-d_H)(g-j)/g.
```
Define c=d_H+j h_0+2 and A=j(g-j)h_0+g-2j. Since j(g-j)>=g-1 and 2j-g<=g-2, A>=1. Also p+q-2=s-c>0. Edge balance gives the exact integer identity
```
g N_H=s[j(s-d_L)-g]/(s-c)=j*s-A*s/(s-c).
```
Hence s-c divides A*s, equivalently divides A*c. Thus for any fixed d_L,d_H the full order candidate set is
```
g | delta, g>=2; 1<=j<g;
c=d_H+j*(delta/g)+2; A=j(g-j)*(delta/g)+g-2j;
s=c+L where L is a positive divisor of A*c.
```
Filter these by the actual gcd, positive cross degrees, degree and class-size bounds, parity, and edge balance. This is exhaustive without the dense-theorem order cutoff. The clique exclusions can then discard both m_L=0 and m_H=0. As an independent diagnostic, the script emits 876 arithmetic profiles for d_L<=30 (before discarding degree-two or clique cases), with both defining equations checked exactly.

## 6. Reproduction

Run [q1_two_degree_clique8.py](../sims/q1_two_degree_clique8.py) with Python/SymPy; the exact factorization and 876-profile diagnostic pass. [Q1TwoDegreeClique8.lean](../sims/Q1TwoDegreeClique8.lean) checks six declarations using Lean 4.36.0-rc2 with --error=hasSorry (standard axioms only). No bounded enumeration enters the unbounded clique proof. Neither this theorem nor the arithmetic reduction resolves general irregular cones or changes the original Q1 source-priority HOLD.
