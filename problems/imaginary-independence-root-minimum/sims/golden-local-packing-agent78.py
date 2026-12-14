"""Standalone exact singletonization proof for a six-vertex independent cover.
All arithmetic and certificate checks use the Python standard library only.
"""
from itertools import product, combinations
from functools import lru_cache
from math import comb, gcd
import json,sys

CASES={0:(2,3,3,9),1:(3,2,2,10),2:(4,1,1,11),4:(4,1,2,10),9:(5,1,1,10)}
ZERO=(0,0,0,0)
def C(n,k):return comb(n,k) if 0<=k<=n else 0
def xm(a):return (-a[3],a[0],a[1]-3*a[3],a[2])
def xi(a):return (a[1],a[2]-3*a[0],a[3],-a[0])
def add(a,b):return tuple(x+y for x,y in zip(a,b))
@lru_cache(None)
def ypow(j):
    if j==0:return (1,0,0,0)
    a=ypow(j-1);return add(a,xm(a))
@lru_cache(None)
def residue(N,r,z):
    a=add(ypow(sum(z)),add(xm(ypow(z[2]+z[3])),xm(ypow(z[1]+z[3]))))
    p=6-r-(N//2+2)
    for _ in range(abs(p)):a=(xi if p<0 else xm)(a)
    return a

def states(n,k0=ZERO):
    N=sum(n);assert len(n)==len(k0)==4 and all(0<=a<=b for a,b in zip(k0,n))
    ret=[];groups=[]
    for r in range(7):
        if r==0:zs=[k0]
        elif r==6:zs=[n]
        else:zs=[z for z in product(*(range(a,b+1) for a,b in zip(k0,n))) if sum(z)<=N-7+r and max(z[1],z[2])+z[3]<=N-8+r]
        groups.append(tuple(range(len(ret),len(ret)+len(zs))));ret.extend((r,z) for z in zs)
    return tuple(ret),tuple(groups)

def parts(t,r,lo=0):
    if r==1:
        if t>=lo:yield (t,)
    else:
        for a in range(lo,t//r+1):
            for tail in parts(t-a,r-1,a):yield (a,)+tail

@lru_cache(None)
def allocation_tails(r,s,t):
    """For each h=0..t, max number of s-subsets with allocated sum >= h.
    Enumerate every allocation up to permutation, which does not affect counts.
    """
    S=list(combinations(range(r),s));mx=[0]*(t+1)
    for a in parts(t,r):
        cnt=[0]*(t+1)
        for D in S:cnt[sum(a[i] for i in D)]+=1
        for h in range(t-1,-1,-1):cnt[h]+=cnt[h+1]
        for h,v in enumerate(cnt):mx[h]=max(mx[h],v)
    return tuple(mx)

def U(r,s,t,h):
    if h<=0:return C(r,s)
    if h>t:return 0
    return allocation_tails(r,s,t)[h]

def j_sum(z,J):return sum(z[j] for j in range(4) if J>>j&1)

def normalize(row,b):
    row=tuple((i,int(v)) for i,v in row if v);g=abs(b)
    for i,v in row:
        g=gcd(g,abs(v))
        if g==1:break
    if g>1:row=tuple((i,v//g) for i,v in row);b//=g
    return row,b

def row_for(n,k0,st,groups,desc):
    N=sum(n);kind,*p=desc
    if kind=='R':
        j,sign=p;assert 0<=j<4 and sign in (-1,1)
        return normalize(((i,sign*residue(N,r,z)[j]) for i,(r,z) in enumerate(st)),0)
    if kind=='M':
        r,J,h=p;assert 0<=r<6 and 1<=J<16 and 1<=h<=j_sum(n,J)
        a=[(i,C(6,r+1)) for i in groups[r] if j_sum(st[i][1],J)>=h]
        a += [(i,-C(6,r)) for i in groups[r+1] if j_sum(st[i][1],J)>=h]
        return normalize(a,0)
    if kind=='P':
        r,s,J,h=p;assert 1<=s<r<=6 and 1<=J<16 and 1<=h<=j_sum(n,J)
        e=j_sum(k0,J)
        a=[(i,C(6-s,r-s)) for i in groups[s] if j_sum(st[i][1],J)>=h]
        a += [(i,-U(r,s,j_sum(st[i][1],J)-e,h-e)) for i in groups[r]]
        return normalize(a,0)
    if kind=='I':
        assert not p
        return normalize(((i,N-sum(st[i][1])) for i in groups[5]),86-2*n[0]-n[1]-n[2])
    if kind=='D':
        s,J,h=p;assert k0==ZERO and 1<=s<=3 and 1<=J<16 and j_sum(n,J)//2<h<=j_sum(n,J)
        return normalize(((i,1) for i in groups[s] if j_sum(st[i][1],J)>=h),{1:1,2:5,3:10}[s])
    raise ValueError(desc)

def descriptors(n,k0=ZERO,incidence=True,disjoint=True):
    for j in range(4):
        for sign in (1,-1):yield ('R',j,sign)
    if incidence:yield ('I',)
    for J in range(1,16):
        cap=j_sum(n,J)
        for h in range(1,cap+1):
            for r in range(1,6):yield ('M',r,J,h)
        for r in range(2,7):
            for s in range(1,r):
                for h in range(1,cap+1):yield ('P',r,s,J,h)
        if disjoint and k0==ZERO:
            for h in range(cap//2+1,cap+1):
                for s in (1,2,3):yield ('D',s,J,h)

def certificate(n,k0,weights,expected=None):
    st,g=states(n,k0);assert all(g), 'Empty rank must be dealt with explicitly'
    v=[0]*len(st);lhs=0;seen=set()
    for desc,z in weights:
        assert type(z) is int and z<0
        desc=tuple(desc);assert desc not in seen;seen.add(desc)
        a,b=row_for(n,k0,st,g,desc);assert a
        lhs+=z*b
        for i,k in a:v[i]+=z*k
    rankmax=[max(v[i] for i in group) for group in g]
    rhs=sum(C(6,r)*w for r,w in enumerate(rankmax))
    margin=lhs-rhs
    assert margin>0,(n,k0,margin)
    if expected is not None:assert margin==expected,(margin,expected)
    return {'n':n,'terminal':k0,'states':len(st),'rows':len(weights),'rankmax':rankmax,'lhs':lhs,'margin':margin}

def replay(filename):
    data=json.load(open(filename));out=[]
    for p in data:
        n=tuple(p['n']);k0=tuple(p['terminal']);info=certificate(n,k0,p['weights'],p['margin']);out.append(info)
        print('PASS',info,flush=True)
    return out
if __name__=='__main__':
    for f in sys.argv[1:]:replay(f)
