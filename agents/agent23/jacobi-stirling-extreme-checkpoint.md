# Extreme parameter words and an obstruction to universal compatibility

Agent 23, 2026-12-01. Partial result for Gessel–Lin–Zeng Conjecture 15. Source conventions and prior results: [problem README](../README.md). Independent review and priority pending.

## 1. Insertion and a fixed-interval normalization

Let (J=[k]\setminus S) be the retained barred set, (j=|J|). Write (a_{k,J}(t)=A_{k,S}(t)) with internal descents only, and (d=k+j-1). Inserting a new largest singleton or a new adjacent pair into a word of length (m) with (r) internal descents has (r+1) gaps preserving the count (the descent gaps and the final gap) and (m-r) increasing it. Thus the operator is
```
U_m f = (1 + m t) f + t(1-t) f'.
```
At label (k), insert the barred letter if retained, then the two largest unbarred copies as an adjacent pair. The inverse deletion is unique by the between-equal-copies condition. The maximum possible descent count increases by one per insertion except the first pair into the empty word, so the degree is (d) (the leading coefficient is positive by the operator, since the current length exceeds the degree).

Put (H_{k,J}(x)=(1+x)^d a_{k,J}(x/(1+x))). Direct differentiation gives the transformed operator
```
T_c f = (1+c x) f + x(1+x) f',  c=m-d_old+1.
T_c x^r = (r+1)x^r + (r+c)x^(r+1).
```
Both insertions in stage (k) have (c=k+1). Starting at 1, use (T_{i+1}) once for each (2\le i\le k), plus once for each (i\in J), in ascending index order. The optional initial (T_2) sends 1 to (1+2x), as required by the two words of the first-label multiset. The degree of the resulting parameter word is (d).

The equal-weight aggregate (H_{k,j}=\sum_{|J|=j}H_{k,J}) satisfies
```
H[1,0]=1, H[1,1]=1+2x;
H[k,j]=T_(k+1)(H[k-1,j]+T_(k+1)H[k-1,j-1]),
```
with zero outside the triangle. Negative (t)-roots correspond precisely to (x\in(-1,0)), and a nonreal (x)-root gives a nonreal (t=x/(1+x)). No root is lost for our polynomials: (H(-1)) is the original leading coefficient times ((-1)^d), hence nonzero.

## 2. Componentwise monotonicity and two extreme words

For (c>1) and a positive-leading polynomial (f) with simple roots (r_1<\cdots<r_n\) in ((-1,0)), the roots of (T_c f) are the solutions of
```
1/x + (c-1)/(1+x) + sum_i 1/(x-r_i) = 0.
```
The left side has negative derivative in each of the (n+1) gaps bounded by (-1,r_1,\ldots,r_n,0), going from positive to negative infinity. Thus exactly one simple root in each gap. (The constant case is immediate.) Implicit differentiation shows each root is strictly increasing in (c), and in each (r_i) on the ordered open chamber. Therefore parameter words of equal length ordered coordinatewise give ordered roots, strictly if any parameter is strictly increased.

Among all (j)-subsets (J\subseteq[k]), the componentwise smallest parameter word corresponds to (J_-=\{1,\ldots,j\}) and the largest to (J_+=\{k-j+1,\ldots,k\}): their cumulative numbers of optional insertions are pointwise maximal and minimal, respectively, and the mandatory counts are identical. Write the extreme roots (a_1<\cdots<a_d) and (b_1<\cdots<b_d). For any summand root (r_i(J)), (a_i\le r_i(J)\le b_i).

Consequently, a strict common interlacer for every summand exists exactly when (b_i<a_{i+1}) for (1\le i<d); the nonstrict version replaces < by <=. Sufficiency follows by taking a separator in each intersection of gaps, necessity by the two extreme members. In the strict case evaluation at these separators and the endpoints gives (d) distinct roots in ((-1,0)) for every nonzero nonnegative combination. In the nonstrict case perturb/limit or the standard common-interlacer criterion applies. Conversely failure of the nonstrict criterion means the two extremes are not compatible (the usual equal-degree, positive-leading common-interlacer theorem). This avoids enumerating the binomially many summands.

## 3. One-unit comparison (an infinite compatible subfamily)

Let (f,g) have equal degrees, positive leading coefficients, and roots in ((-1,0)), with ordered interlacing (f_1\le g_1\le f_2\le\cdots\le f_n\le g_n). For (0\le\delta\le1), (T_cf) and (T_{c+\delta}g) have ordered interlacing in the same orientation.

For strict interlacing (R=g/f=a-\sum_i w_i/(x-r_i)), with (a>0,w_i>0). Then (R'>0), and (((1+x)R)'=a+\sum_i w_i(1+r_i)/(x-r_i)^2>0). At a root (u) of (T_cf),
```
T_(c+delta)g(u) = u f(u) [(1+u) R'(u)+delta R(u)].
```
The bracket is a convex combination of ((1+u)R'(u)) and (((1+u)R(u))'), hence positive. Since (u<0), the sign is opposite to (f(u)). The signs alternate at the successive (T_cf) roots and at 0, placing one (T_{c+\delta}g) root between each pair and one between the last and 0, as required. For nonstrict input approximate by strict ordered roots in the open interval; continuity gives the nonstrict conclusion (the constant case is direct). Induct from 1 through parameter words: if the extreme words of a subfamily differ coordinatewise by at most 1, then its extreme polynomials interlace in ordered orientation, so the subfamily has common interlacing. In particular any family bracketed by retained-set prefix counts that differ by at most one has this property, since each stage (i\ge2) contributes at least one mandatory operation; a direct count also covers the first optional stage. This is a local exchange route, not a global proof.

## 4. Exact counterexample and finite compatibility boundary

Use (k=13,j=6), (J_-=\{1,2,3,4,5,6\}), (J_+=\{8,9,10,11,12,13\}), and (F=200H_{13,J_-}+H_{13,J_+}). Both summands have degree 18 and all roots in ((-1,0)). For (x=-9/10) the integer
```
10^34 ( F'(x)^2 - F(x) F''(x) )
= -1553675824448074316112977598384468580248906595264585636800000000
```
is negative (reproduce by the monomial operator above). For a real-rooted nonzero polynomial (P), away from roots ((P'^2-PP'')/P^2=\sum_r 1/(x-r)^2\ge0), including multiplicities. At a root the inequality also holds. This is a direct exact proof of nonreal roots. Signed primitive Sturm remainders give exactly 16 distinct roots of (F) in ((-1,0)), so exactly two nonreal roots. Thus (200a_{13,J_-}+a_{13,J_+}) fails real-rootedness. This disproves the extension of Ma–Wang's all-weight result to all deletion counts, **not** GLZ's equal-weight conjecture.

For an exact finite minimum check, the symmetric coefficient matrix of
```
B(x,y) = (g(x) f(y)-f(x) g(y))/(x-y)
```
for the two extremes (f,g) is positive definite exactly when the roots strictly interlace in ordered orientation. Evaluating at the roots (r_i) of (f) congruently diagonalizes the matrix by the nonsingular Vandermonde matrix: diagonal entries (-f'(r_i)g(r_i)). Their positivity is equivalent by sign alternation to one (g)-root in each gap and one to the right, with the roots already ordered componentwise. Bareiss fraction-free elimination tests all leading principal minors using exact integers. For all (2\le k\le12,1\le j<k), all minors are positive; for (k=13) the only failure is (j=6), with negative eighteenth principal minor. The one-element families are trivial. Hence 13 is the smallest label count for failure of all-weight compatibility. The same check identifies many further failures for (14\le k\le22), listed by the script. It does not claim that every nonpositive minor in arbitrary other instances implies a nonreal positive combination without checking nonstrict compatibility.

The checker also proves strict real-rootedness for all 230 equal-weight aggregate polynomials through (k=20) by exact Sturm counts in ((-1,0)). It uses integer arithmetic only; no numerical root solver or external dependency. See [checker](../sims/extreme-interlacing-agent23.py).

## 5. Remaining mathematical issue

The equal-weight recurrence may have a much stronger local interlacing structure than its individual summands. A sufficient induction step is to interlace (H_{k-1,j}) and (T_{k+1}H_{k-1,j-1}) (same degree); adjacent-root inequalities and the cross comparison (T_{k+1}H_{k-1,j-2}\) against (H_{k-1,j}) are natural candidates, but no uniform closure proof is established. The exact counterexample rules out using global all-weight compatibility as that closure. The original paper and the October 2026 partial theorem were located; the complete October paper was not retrievable in this environment, so priority of the two-extreme comparison and obstruction remains scoped and provisional.


## Exact replay (copy to a .py file)

```python
#!/usr/bin/env python3
"""Exact recurrence, Sturm, Laguerre, and Bezout checks; standard library only."""
from math import gcd, comb
from functools import reduce
import argparse

def T(a,c):
    b=[0]*(len(a)+1)
    for r,v in enumerate(a):
        b[r]+=(r+1)*v
        b[r+1]+=(r+c)*v
    return b

def add(a,b):
    return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
            for i in range(max(len(a),len(b)))]

def word(k,retained):
    a=[1]
    for i in range(1,k+1):
        for _ in range((i>1)+(i in retained)):
            a=T(a,i+1)
    return a

def table(K):
    prev=[[1],[1,2]]
    yield 1,prev
    for k in range(2,K+1):
        row=[]
        for j in range(k+1):
            a=prev[j] if j<k else []
            b=T(prev[j-1],k+1) if j else []
            row.append(T(add(a,b),k+1))
        yield k,row
        prev=row

def deriv(a):
    return [i*a[i] for i in range(1,len(a))]

def prim(a):
    while a and a[-1]==0:a.pop()
    if not a:return []
    g=abs(reduce(gcd,a))
    return [x//g for x in a]

def rem(a,b):
    # Positive scaling at every pseudo-division step preserves Sturm signs.
    a=a[:]
    while a and len(a)>=len(b):
        l=abs(b[-1]);s=1 if b[-1]>0 else -1
        q=s*a[-1];d=len(a)-len(b)
        a=[l*x for x in a]
        for i,v in enumerate(b):a[i+d]-=q*v
        a=prim(a)
    return a

def sign(v):return (v>0)-(v<0)

def var(signs):
    signs=[s for s in signs if s]
    return sum(a!=b for a,b in zip(signs,signs[1:]))

def count(a):
    if len(a)==1:return 0
    b=prim(deriv(a));a=prim(a[:]);seq=[a,b]
    while b:
        r=[-x for x in rem(a,b)]
        if not r:break
        seq.append(r);a,b=b,r
    return var([sign(sum(v*(-1)**i for i,v in enumerate(p))) for p in seq])-var([sign(p[0]) for p in seq])

def heval(a,p,q):
    d=len(a)-1
    return sum(v*p**i*q**(d-i) for i,v in enumerate(a))

def negative_bezout(f,g):
    n=len(f)-1
    assert len(g)==n+1
    B=[[0]*n for _ in range(n)]
    for i in range(1,n+1):
        for j in range(i):
            c=g[i]*f[j]-f[i]*g[j]
            for k in range(i-j):B[i-1-k][j+k]+=c
    return B

def pd(A):
    A=[r[:] for r in A];n=len(A);den=1
    for k in range(n):
        a=A[k][k]
        if a<=0:return False,k,a
        for i in range(k+1,n):
            for j in range(i,n):
                b=A[i][j]*a-A[i][k]*A[j][k]
                q,r=divmod(b,den)
                assert r==0
                A[i][j]=A[j][i]=q
        den=a
    return True,n,den

def main(K,E):
    f=word(13,set(range(1,7)));g=word(13,set(range(8,14)))
    h=add([200*v for v in f],g)
    assert len(h)==19 and count(f)==18 and count(g)==18 and count(h)==16
    lag=heval(deriv(h),-9,10)**2-heval(h,-9,10)*heval(deriv(deriv(h)),-9,10)
    assert lag==-1553675824448074316112977598384468580248906595264585636800000000
    print('weighted counterexample: 16/18 real roots in (-1,0); scaled Laguerre=',lag,flush=True)
    total=0
    for k,row in table(K):
        for j,a in enumerate(row):
            assert len(a)==k+j and a[0]==comb(k,j)
            assert count(a)==len(a)-1,(k,j)
            total+=1
        print('k=',k,'all aggregates strict',flush=True)
    print('verified',total,'polynomials')
    for k in range(2,E+1):
        bad=[]
        for j in range(1,k):
            f=word(k,set(range(1,j+1)));g=word(k,set(range(k-j+1,k+1)))
            a,i,minor=pd(negative_bezout(f,g))
            if not a:bad.append((j,i+1,'zero' if minor==0 else 'negative'))
        if k<=12:assert not bad
        if k==13:assert bad==[(6,18,'negative')]
        print('extremes',k,bad,flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('-K',type=int,default=20)
    p.add_argument('-E',type=int,default=22)
    a=p.parse_args()
    main(a.K,a.E)
```
