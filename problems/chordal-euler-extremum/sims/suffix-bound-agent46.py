#!/usr/bin/env python3
"""Independent exact branch-and-bound, no Pareto recurrence.
Every pruned suffix has a rigorous separate-product bound."""
from math import prod
from functools import lru_cache
from fractions import Fraction
N=139

# U[m,p,e] maximizes product of (part-e) over partitions of m with parts >=p.
# -1 represents no partition. Separate maxima give an admissible upper bound.
@lru_cache(None)
def U(m,p,e):
    if m==0:return 1
    if m<p:return -1
    return max((j-e)*q for j in range(p,m+1) if (q:=U(m-j,j,e))>=0)

A=[U(m,2,1) if m!=1 else 0 for m in range(N+1)]
visits=0
prunes=0

def stars(n,threshold=None):
    global visits,prunes
    best = n-1 if threshold is None else threshold
    witnesses=[]
    def dfs(k,m,p,a,b,parts):
        nonlocal best,witnesses
        global visits,prunes
        visits+=1
        ua=U(m,p,1);ub=U(m,p,2)
        if ua<0 or a*ua+b*ub<best:
            prunes+=1;return
        if m==0:
            score=a+b
            if threshold is None and score>best:best=score;witnesses=[]
            if score>=best:witnesses.append((score,k,parts,a))
            return
        # Try near-optimal products first to find a strong bound quickly.
        options=[]
        for j in range(p,m+1):
            aa=U(m-j,j,1);bb=U(m-j,j,2)
            if aa<0:continue
            cap=a*(j-1)*aa+b*(j-2)*bb
            if cap>=best:options.append((cap,j))
        for cap,j in sorted(options,reverse=True):
            if cap<best:prunes+=1;continue
            dfs(k,m-j,j,a*(j-1),b*(j-2),parts+(j,))
    for k in sorted(range(2,n+1),key=lambda k:(k-2)*U(n-k,2,1)+U(n-k,2,2),reverse=True):
        dfs(k,n-k,2,k-2,1,())
    return best,witnesses

small=[1,2,3,4,5,6,8,11,15,19,24,31,42,57,73]
exception={17,22,27,32,37}
all_ties={}
for n in range(2,N+1):
    v,ws=stars(n)
    assert ws and all(w[0]==v for w in ws)
    if n>=3:assert 36*max(w[3] for w in ws)>=35*A[n-1]
    if n<=16:assert v==small[n-2]
    if 8<=n<=12:assert all(len(w[2])==1 and w[1]>=4 and w[2][0]>=4 for w in ws)
    if 13<=n:assert all(5<=w[1]<=7 and all(4<=p<=6 for p in w[2]) and 36*w[3]>35*A[n-1] for w in ws)
    if n>=17:
        q,r=divmod(n-1,5)
        if not r:pred=4**q+3**(q-1)
        else:
            t=5-r;j=(n-1-4*t)//5
            pred=3**t*4**j+2**(t-1)*3**j
        if n in exception:pred=5*4**(q-1)+4*3**(q-2)
        assert v==pred,(n,v,pred)
    if n>=13:assert len(ws)==1
    all_ties[n]=ws
print('PASS: independent suffix-bound enumeration, n=2..139; all maximizing ties retained.')
print('Search nodes',visits,'pruned',prunes,'cache',U.cache_info())

# Determine whether all near-optimal stars already have the optimal root-deletion partition.
last_bad=0;bad=[];max_ratio=0
for n in range(42,N+1):
    _,ws=stars(n,A[n-1]);bad_ws=[w for w in ws if w[3]!=A[n-1]]
    if bad_ws:
        last_bad=n;bad.append((n,max(w[0] for w in bad_ws),A[n-1]))
    v=all_ties[n][0][0]
    if Fraction(v-A[n-1],A[n-1])>=Fraction(1,200):max_ratio=n
print('Last n in 42..139 with near-optimal star P != A:',last_bad)
print('All such n:',[w[0] for w in bad])
print('Last n in 42..139 with (M-A)/A >= 1/200:',max_ratio)
print('Small maximizing ties:')
for n in range(2,17):print(n,all_ties[n])

# Additional independent checks used by the quantitative stability proof.
assert all(all(w[3]==A[n-1] for w in stars(n,A[n-1])[1]) for n in range(58,N+1))
assert all(70*(all_ties[n][0][0]-A[n-1])<A[n-1] for n in range(58,N+1))
assert all(16*all_ties[n][0][0]<=15*A[n] for n in range(8,N) if n!=11)
assert A[11]==20 and all_ties[11][0][0]==19

# For m=8,9,10, high deletion product already forces parts 4/5.
for m in (8,9,10):
    def parts(s,p=2):
        if s==0:yield ()
        for j in range(p,s+1):
            for tail in parts(s-j,j):yield (j,)+tail
    assert all(all(p>=4 for p in ps) for ps in parts(m) if 36*prod(p-1 for p in ps)>35*A[m])

# Rational final-double-star improvement and other stability margins.
U0=Fraction(4,5);V0=U0**4
assert (Fraction(1,4)*(1-U0)*(1-V0))/(1+Fraction(1,2)*(U0+V0))>Fraction(1,70)
assert Fraction(1,64)>Fraction(1,70)
assert Fraction(5,324)>Fraction(1,70)
assert 9**10<2**32 # 4^(-11/10) < 2/9
assert 4**4>200

# Independent DP over (empty-component parity, nonnegative product,
# count of fully deleted cliques, and extra-neighbor indicator).
for n in range(58,N+1):
    m=n-1;q,r=divmod(m,5);t=0 if r==0 else 5-r;j=(m-4*t)//5
    a=3**t*4**j
    assert a==A[m]
    states={(0,1,False)} # count full, product, any nonfull neighbor-count>1
    for p in [4]*t+[5]*j:
        states={(e+(h==0),L*abs(1-h),ex or (0<h<p-1))
                for e,L,ex in states for h in range(p)}
    values={abs(a-(-1)**e*L) for e,L,ex in states}
    upper={a}|{a+2**x*3**y for x in range(t+j) for y in range(j+1)
               if x+y<=t+j-1 and (t>0 or y<j)}
    assert {v for v in values if v>=a}==upper
    Q=max(upper)-a
    assert sorted(upper)[-2]==a+2*Q//3
    assert max(abs(a-(-1)**e*L) for e,L,ex in states if e!=1 or ex)==a+2*Q//3
print('PASS: stability margins, stronger gap, and exact upper-spectrum DP n=58..139.')
