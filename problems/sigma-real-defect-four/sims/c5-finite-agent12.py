#!/usr/bin/env python3
"""Exact certificate for the 3-center C5 finite-exception theorem.
Requires Python 3, NumPy (int64 counts only), SymPy (rational polynomial gcd).
All acceptance checks are integer or exact rational arithmetic.
"""
from collections import Counter
from itertools import combinations, permutations, product
from math import comb
import numpy as np
import sympy as sp

n = 8
var = [(i,j) for i in range(n) for j in range(i+1,n) if j>=5]
vid = {e:i for i,e in enumerate(var)}
assert len(var)==18
cycle = {tuple(sorted((i,(i+1)%5))) for i in range(5)}
N = 1<<18
z = np.zeros((N,6),dtype=np.int64)
by_i=[[] for _ in range(n)]
for m in range(1,1<<n):
    edges=0
    for i,j in combinations([i for i in range(n) if m>>i&1],2):
        if j<5 and (i,j) not in cycle: break
        if j>=5: edges |= 1<<vid[i,j]
    else:
        for i in range(n):
            if m>>i&1: by_i[i].append((m,edges,m.bit_count()-1))
def rec(rem,mask=0,rank=0):
    if not rem:
        assert rank<=5
        z[mask,rank]+=1
        return
    i=(rem&-rem).bit_length()-1
    for m,e,r in by_i[i]:
        if m&rem==m: rec(rem^m,mask|e,rank+r)
rec((1<<n)-1)
# Sum counts by required-edge submask. Every count <= Bell(8)=4140.
for i in range(18):
    a=z.reshape((-1,2,1<<i,6)); a[:,1]+=a[:,0]
assert np.all(z[:,0]==1) and int(z.sum(axis=1).max())<=4140

maps=[]
for a in range(5):
    for b in (-1,1):
        for p in permutations(range(5,8)):
            m=[(a+b*i)%5 for i in range(5)]+list(p)
            maps.append([1<<vid[tuple(sorted((m[i],m[j])))] for i,j in var])
vis=bytearray(N); reps=[]
for v in range(N):
    if vis[v]: continue
    reps.append(v); bits=[i for i in range(18) if v>>i&1]
    for m in maps: vis[sum(m[i] for i in bits)]=1
assert len(reps)==5184 and all(vis)
sm={s:sum(1<<j for j,(u,v) in enumerate(var) if (u<5 or s>>(u-5)&1) and s>>(v-5)&1) for s in range(8)}
def qpoly(v,s):
    d=2+s.bit_count()
    return tuple(int(z[v&sm[s],k])*(-1)**k for k in range(d,-1,-1))
q=qpoly(0,0); assert q==(5,-5,1)
pairs=[(0,1),(0,2),(1,2)]
def poly(a):
    a=list(a)
    while len(a)>1 and a[-1]==0: a.pop()
    return tuple(a)
def add(a,b):
    return poly((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def scale(a,s): return poly(s*x for x in a)
def sub(a,b): return add(a,scale(b,-1))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return poly(c)
def prod(*args):
    p=(1,)
    for a in args: p=mul(p,a)
    return p
def positive_shift(a,n,d):
    # Coefficient i of a(n/d+x), multiplied by d^(deg(a)-i).
    return all(sum(a[j]*comb(j,i)*n**(j-i)*d**(len(a)-1-j) for j in range(i,len(a)))>=0 for i in range(len(a)))
def val(p,n,d):
    return sum(a*n**i*d**(len(p)-1-i) for i,a in enumerate(p))

corners=list(product((0,1),repeat=3))
def sign_certificate(A,P,W,nonedge,n,d,D):
    # common denominator for A_i/q, P_ij/q, W/q
    qv=val(q,n,d); assert qv!=0
    den=abs(qv)*d**3; sg=1 if qv>0 else -1
    aa=[sg*val(a,n,d)*d**2 for a in A]
    pp=[sg*val(p,n,d)*d for p in P]; ww=sg*val(W,n,d)
    if D*den<max(aa): return False
    for orient in product(*nonedge):
        for b in corners:
            g=den*D**3-sum(aa[i]*b[i]*D**2 for i in range(3))
            g+=sum(pp[k]*b[i]*b[j]*D for k,(i,j) in enumerate(pairs))-ww*b[0]*b[1]*b[2]
            for (i,j),l in zip(nonedge,orient):
                k=3-i-j; g+=b[l]*(aa[k]*b[k]*D-den*D**2)
            if g<=0: break
        else: return True
    return False

checks=0; special=0; corners_pass=0
for v in reps:
    A=[qpoly(v,1<<i) for i in range(3)]
    P=[qpoly(v,(1<<i)|(1<<j)) for i,j in pairs]
    W=qpoly(v,7)
    B=[sub(mul(A[i],A[j]),mul(P[k],q)) for k,(i,j) in enumerate(pairs)]
    C=prod(W,q,q)
    for k,(i,j) in enumerate(pairs): C=sub(C,prod(P[k],A[3-i-j],q))
    C=add(C,scale(prod(*A),2))
    Delta=sub(scale(prod(*B),4),mul(C,C))
    nonedge=[(i,j) for i,j in pairs if not v>>vid[(i+5,j+5)]&1]
    tests=B+[Delta]+[sub(scale(B[k],4),mul(q,q)) for k,(i,j) in enumerate(pairs) if (i,j) not in nonedge]
    for f in tests:
        assert positive_shift(f,29,8),(v,f)
        checks+=1
    attachments=[(i,j) for i,j in var if i<5 and v>>vid[i,j]&1]
    if len({j for i,j in attachments})<=1 or len({i for i,j in attachments})<=1:
        special+=1
        continue
    for n,d in [(3,2),(29,8)]:
        assert sign_certificate(A,P,W,nonedge,n,d,6),(v,n,d)
        corners_pass+=1
print('cores',len(reps),'half-line polynomial checks',checks,'gluing cases',special,'corner certificates',corners_pass)

# For both nonempty base neighborhoods, prove that a root of the Rayleigh
# difference in its positive half-line cannot also solve A/q = integer.
y=sp.Symbol('y')
def spoly(p): return sp.Poly.from_list(list(reversed(p)),y,domain=sp.QQ)
Q=spoly(q); F=sp.Poly(y*y-3*y+1,y,domain=sp.QQ)
assert sp.gcd(F,Q).degree()==0 and F.discriminant()==5
seen=set(); gcd_counts=Counter()
# all 2*32*32 labelled two-center cores (third center absent)
for i in range(32):
    for j in range(32):
        if not i or not j or i.bit_count()<j.bit_count(): continue
        for e in (0,1):
            v=sum(1<<vid[k,5] for k in range(5) if i>>k&1)
            v+=sum(1<<vid[k,6] for k in range(5) if j>>k&1)
            v+=e*(1<<vid[5,6])
            A,B,P=qpoly(v,1),qpoly(v,2),qpoly(v,3)
            D=sub(mul(A,B),mul(P,q))
            if (A,B,D) in seen: continue
            seen.add((A,B,D)); DD=spoly(D); AA=spoly(A)
            assert not DD.is_zero
            g=sp.gcd(DD,DD.diff()).monic()
            if g.degree()==0:
                gcd_counts['squarefree']+=1
            else:
                assert g==F and (AA-sp.Poly(y,y,domain=sp.QQ)*Q).rem(F).is_zero
                gcd_counts['irrational collision']+=1
assert gcd_counts=={'squarefree':122,'irrational collision':1}
print('two-center strictness',len(seen),dict(gcd_counts))
print('PASS: all exact certificates')
