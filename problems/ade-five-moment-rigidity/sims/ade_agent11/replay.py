#!/usr/bin/env python3
"""Exact ADE eighth-moment tail certificate replay. Python stdlib only.
Usage: python replay.py fixed-small.json.xz.b64
"""
from fractions import Fraction as F
from math import comb,factorial,lcm
from collections import Counter
from functools import lru_cache
import base64,lzma,json,sys,hashlib
N,J,K=319,9,325
@lru_cache(None)
def af(r):
    return [F(comb(r+1,2*k)*factorial(2*k),factorial(k)) if r+1>=2*k else F(0) for k in range(J)]
def df(r):
    a=af(r-1)
    return [sum(a[k]*2**k*comb(k,j-k) for k in range((j+1)//2,j+1)) for j in range(J)]
def integ(a,m):return [F(1)]+[m*a[j-1]/j for j in range(1,J)]
e6=integ(af(5),72);e7=integ(df(6),126);e8=integ(e7,240)
def raw(r,f):
    c=[]
    for i in range(1,J):c.append(i*f[i]-sum(c[k-1]*f[i-k] for k in range(1,i)))
    return [F(r)]+c
# Solve exact row-vector transform from raw A columns to binomial columns.
M=[raw(r,af(r))+[F(comb(r,j)) for j in range(1,J+1)] for r in range(1,J+1)]
for j in range(J):
    i=next(i for i in range(j,J) if M[i][j]);M[i],M[j]=M[j],M[i]
    v=M[j][j];M[j]=[x/v for x in M[j]]
    for i in range(J):
        if i!=j:
            v=M[i][j];M[i]=[x-v*y for x,y in zip(M[i],M[j])]
assert all(M[i][j]==(i==j) for i in range(J) for j in range(J))
B=[row[J:] for row in M]
def acol(r,f):
    v=raw(r,f)
    return tuple(sum(v[i]*B[i][j] for i in range(J)) for j in range(J))
cols=[]
for fam,rr in [('A',range(1,N+1)),('D',range(4,N+1)),('E',range(6,9))]:
    for r in rr:
        f=af(r) if fam=='A' else df(r) if fam=='D' else [e6,e7,e8][r-6]
        a=acol(r,f)
        if fam=='A':assert a==tuple(comb(r,j) for j in range(1,J+1))
        eff=r if fam=='A' else 2*r-3 if fam=='D' else [11,17,29][r-6]
        cols.append((eff,fam,r,a))
cols.sort()
assert len(cols)==638 and len({c[:3] for c in cols})==638
# Exact shifted-Chebyshev polynomial in binomial coordinates, j=1..8.
P=[]
for x in range(10):
    Q=[1,2*x-K]
    for j in range(2,9):Q.append(2*(2*x-K)*Q[-1]-K*K*Q[-2])
    P.append([x*Q[j] for j in range(1,9)])
coeff=[[sum((-1)**(j-i)*comb(j,i)*P[i][k] for i in range(j+1)) for j in range(1,10)] for k in range(8)]
C0=[[sum(x*y for x,y in zip(c[3],a))/K**(j+1) for j,a in enumerate(coeff)] for c in cols]
L=lcm(*(x.denominator for row in C0 for x in row));C=[[int(L*x) for x in row] for row in C0]
assert all(F(x,L)==y for row,rawrow in zip(C,C0) for x,y in zip(row,rawrow))
W=[(r*int(f!='A'),r*int(f=='E' or (f=='A' and r not in (1,3))),int(f!='A'),int(f=='A' and r>=29)) for _,f,r,_ in cols]
R=[c[2] for c in cols];FAM=[c[1] for c in cols]
def state(H):
    p=N-sum(R[i]*a for i,a in H if a>0);q=N+sum(R[i]*a for i,a in H if a<0)
    dc=337-sum(R[i]*abs(a) for i,a in H if FAM[i]=='D')
    ac=432-sum(R[i]*abs(a) for i,a in H if FAM[i]=='A')
    h=[206,301,7,1]
    for i,a in H:
        for j in range(4):h[j]-=W[i][j]*(abs(a) if j<2 else 1)
    return p,q,dc,ac,[max(x,0) for x in h]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
@lru_cache(None)
def values(z):
    assert len(z)==12 and all(type(x)==int for x in z) and min(z[8:])>=0
    v=[dot(row,z[:8]) for row in C];w=[L*dot(row,z[8:]) for row in W]
    return v,w
def is_cut(k,H,z):
    p,q,dc,ac,h=state(H)
    assert min(p,q,dc,ac)>=0
    v,w=values(z);t=-sum(a*v[i] for i,a in H)+L*dot(z[8:],h)
    u=None;b=None
    for i in range(k):
        r=R[i];f=FAM[i]
        if (f=='A' and r>ac) or (f=='D' and r>dc):continue
        if r<=p and (u is None or (v[i]+w[i])*u[1]>u[0]*r):u=(v[i]+w[i],r)
        if r<=q and (b is None or (-v[i]+w[i])*b[1]>b[0]*r):b=(-v[i]+w[i],r)
    u=u or (0,1);b=b or (0,1)
    spread=u[0]*b[1]+b[0]*u[1]
    return t*u[1]*b[1]>p*u[0]*b[1]+q*b[0]*u[1]+max(0,-min(p,q)*spread)
rawcert=base64.b64decode(open(sys.argv[1],'rb').read())
print('decoded xz sha256',hashlib.sha256(rawcert).hexdigest())
cert=json.loads(lzma.decompress(rawcert));lo,hi=cert['range'];assert lo>=30 and hi<=325
D=cert['dirs'];S=cert['stream'];idx=0;counts=Counter();seen=set()
def visit(k,H):
    global idx
    assert idx<len(S);s=S[idx];idx+=1
    p,q,dc,ac,h=state(H)
    if s==-1:
        assert min(dc,ac)<0;counts['family']+=1;return
    if s==-2:
        assert k==0 and any(sum(a*cols[i][3][j] for i,a in H)!=0 for j in range(J));counts['nonzero']+=1;return
    if s==-3:
        assert min(p,q)<0;counts['budget']+=1;return
    assert isinstance(s,list) and len(s)==2
    gap,d=s;assert 0<=gap<=k and 0<=d<len(D)
    l=k-gap;assert is_cut(l,H,tuple(D[d])),(k,H,l,d)
    seen.add(d);counts['cuts']+=1
    if not gap:return
    counts['branches']+=1
    for j in range(l,k):
        r=R[j]
        for a in range(-(q//r),p//r+1):
            if a:visit(j,H+((j,a),))
for i,c in enumerate(cols):
    if lo<=c[0]<=hi:
        assert c[1] in ('A','D')
        for a in range(1,N//c[2]+1):
            counts['roots']+=1;visit(i,((i,a),))
assert idx==len(S) and seen==set(range(len(D)))
print('range',lo,hi,'directions',len(D),'stream',idx,'counts',dict(counts),'PASS')
