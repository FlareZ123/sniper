#!/usr/bin/env python3
"""Exact certificates for fences with three minority edges (Agent 37)."""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product, zip_longest
from math import comb, isqrt
import random

@lru_cache(maxsize=30000)
def multinomial(x):
    n = sum(x); r = 1
    for a in x:
        r *= comb(n, a); n -= a
    return r

def groups(a, cuts):
    cuts = (0,) + tuple(cuts) + (len(a),)
    return tuple((sum(a[i:j]), j-i) for i, j in zip(cuts, cuts[1:]))

def mult(a, cuts):
    return multinomial(tuple(m+k for m,k in groups(a,cuts)))

def ratioB(a, ref, coarse):
    assert set(coarse) <= set(ref)
    return multinomial(tuple(m for m,k in groups(a,ref))) // multinomial(tuple(m for m,k in groups(a,coarse)))

def rise(m): return tuple(range(1,m+1))
def uword(a,cuts): return tuple(sorted(sum((rise(m) for m,k in groups(a,cuts)), ())))
def cd(a,b): return (a+b-1)//b
def add(a,b): return [x+y for x,y in zip_longest(a,b,fillvalue=0)]
def mul1(c,s): return [s*c[i]+(c[i-1] if i else 0) for i in range(len(c))]+[c[-1]]
def polynomial(w):
    c=[1]
    for a in w: c=mul1(c,a)
    return c

def rank_step(g,sgn):
    if sgn=='-': g=g[::-1]
    pref=[0]*len(g[0]); h=[[0]*(len(g[0])+1)]
    for i,gi in enumerate(g):
        pref=add(pref,gi)
        h.append(add([0]+pref,[(i+1)*x for x in gi]))
    return h[::-1] if sgn=='-' else h

def rankpoly(w):
    g=[[1]]
    for s in w: g=rank_step(g,s)
    return [sum(c) for c in zip(*g)]

def word(a): return '-'.join('+'*i for i in a)
def nruns(w): return 1+sum(x!=y for x,y in zip(w,w[1:])) if w else 0

def expand(cert,d,A=None):
    c=[0]*(d+1)
    for w,m in cert.items():
        assert len(w)==d and m>=0 and min(w,default=0)>=0
        if A is not None: assert max(w,default=0)<=A
        for i,x in enumerate(polynomial(w)): c[i]+=m*x
    return c

def append_cert(dst,src,shifts=(),count=1):
    assert count>=0
    for w,m in src.items():
        if m and count: dst[tuple(sorted(w+tuple(shifts)))]+=count*m

def merge_diff(a,ref,coarse):
    """B(ref,coarse) U_ref - U_coarse, for one added cut."""
    assert set(coarse)<set(ref) and len(ref)==len(coarse)+1
    cut=next(iter(set(ref)-set(coarse)))
    L=max((0,)+tuple(x for x in coarse if x<cut)); R=min((len(a),)+tuple(x for x in coarse if x>cut))
    m,n=sum(a[L:cut]),sum(a[cut:R])
    other=sum((rise(sum(a[i:j])) for i,j in zip((0,)+tuple(coarse),tuple(coarse)+(len(a),)) if (i,j)!=(L,R)),())
    out=defaultdict(int)
    for i in range(1,n+1):
        k=comb(m+i-1,i)
        if k:
            w=other+(0,)+rise(m)+rise(i-1)+tuple(range(m+i+1,m+n+1))
            out[tuple(sorted(w))]+=k
    return out

def pairs(m,p):
    """Compressed products of two shifts whose constant sum is m."""
    assert m>=0 and p>=1
    q,r=divmod(m,p*p); out=[]
    if q: out.append((q,p,p))
    if r:
        a=isqrt(r-1)+1; b,c=divmod(r,a)
        assert 1<=a<=p and 0<=b<=p
        if b: out.append((1,a,b))
        if c: out.append((1,c,1))
    return out

def cost(m,p):
    ps=pairs(m,p)
    return sum(k*(a+b) for k,a,b in ps),sum(k for k,a,b in ps)

X=((1,),(2,),(3,));Y=((2,3),(1,3),(1,2));Z=(1,2,3)
H=(2,1,2);K0=(8,6,8);S=(6,5,6);D=(3,2,3)

def budget(a):
    p=sum(a)
    if p<4:return None
    M=[mult(a,c) for c in X]; B=[ratioB(a,c,()) for c in X]
    r=[H[i]*M[i]-K0[i]*B[i] for i in range(3)]
    assert min(r)>=0
    C,Q=map(list,zip(*(cost(m,p) for m in r)))
    K=[D[i]*M[i]+C[i]+S[i]*B[i] for i in range(3)]
    YY=[mult(a,c) for c in Y];ZZ=mult(a,Z)
    bb=[[ratioB(a,y,x) if set(x)<=set(y) else 0 for x in X] for y in Y]
    bz=[ratioB(a,Z,y) for y in Y]
    for bits in product((0,1),repeat=3):
        kk=[[0]*3 for _ in range(3)]
        for i in range(3):
            js=[j for j in range(3) if j!=i]
            kk[js[0]][i]=(K[i]+bits[i])//2
            kk[js[1]][i]=K[i]-kk[js[0]][i]
        rem=[YY[j]-sum(kk[j][i]*bb[j][i] for i in range(3)) for j in range(3)]
        if min(rem)<0:continue
        L=[cd(rem[j],p)+sum(cd(kk[j][i],p)*bb[j][i] for i in range(3)) for j in range(3)]
        left=ZZ-sum((YY[j]+L[j])*bz[j] for j in range(3))
        if left<0:continue
        leftX=[M[i]-Q[i]-B[i] for i in range(3)]
        need=cd(sum(S),p)-1
        if min(leftX)<0 or sum(x//b for x,b in zip(leftX,B))<need:continue
        return M,B,YY,ZZ,r,C,Q,K,kk,rem,L,left,leftX,need
    return None

def cert_budget(a,par=None):
    p=sum(a)
    if par is None:par=budget(a)
    assert par is not None
    M,B,YY,ZZ,r,C,Q,K,kk,rem,L,left,leftX,need=par
    Ux=[uword(a,x) for x in X]; Uy=[uword(a,y) for y in Y]; Uz=uword(a,Z); W=rise(p)
    out=defaultdict(int); out[tuple(sorted(W+(1,2,3)))]+=1
    Dx=[merge_diff(a,x,()) for x in X]
    for i in range(3):
        for k,b,c in pairs(r[i],p):append_cert(out,{Ux[i]:1},(0,b,c),k)
        append_cert(out,Dx[i],(0,2,4 if i!=1 else 3))
    def lift2(src,m):
        q,r=divmod(m,p)
        append_cert(out,src,(0,0,p),q)
        if r:append_cert(out,src,(0,0,r),1)
    for j in range(3):
        lift2({Uy[j]:1},rem[j])
        for i in range(3):
            if kk[j][i]:lift2(merge_diff(a,Y[j],X[i]),kk[j][i])
    lift2({W:1},sum(S))
    append_cert(out,{Uz:1},(0,0,0),left)
    for j in range(3):append_cert(out,merge_diff(a,Z,Y[j]),(0,0,0),YY[j]+L[j])
    leftX=[leftX[i]+sum(cd(kk[j][i],p) for j in range(3)) for i in range(3)]
    for i in range(3):
        c=min(need,leftX[i]//B[i]);need-=c;leftX[i]-=c*B[i]
        append_cert(out,Dx[i],(0,0,0),c)
        append_cert(out,{Ux[i]:1},(0,0,0),leftX[i])
    assert need==0
    return dict(out)

def carry(f,A):
    """Agent 104's exact integer normal form on shifts 0,1,A."""
    d=len(f)-1; r=f.copy(); C=defaultdict(int)
    for a in range(d+1):
        m=r[a];C[a,d-a]=m
        for k in range(d-a+1):r[a+k]-=comb(d-a,k)*m
    assert not any(r)
    for b in range(d,0,-1):
        for a in range(d-b+1):
            q,r=divmod(C[a,b],A);C[a,b]=r
            C[a+1,b-1]+=(A-1)*q;C[a,b-1]+=q
    if any(x<0 for x in C.values()):return None
    cert={(0,)*a+(1,)*b+(A,)*(d-a-b):m for (a,b),m in C.items() if m}
    assert expand(cert,d,A)==f
    return cert

def div1(f,s):
    g=[0]*(len(f)-1);g[-1]=f[-1]
    for i in range(len(f)-2,0,-1):g[i-1]=f[i]-s*g[i]
    assert f[0]==s*g[0]
    return g

def finite_cert(a):
    p=sum(a); f=rankpoly(word(a)); c=carry(f,p)
    if c is not None:return c,'carry'
    L=max(a);g=f
    for s in range(1,L+1):g=div1(g,s)
    c=carry(g,p)
    assert c is not None, a
    c={tuple(sorted(w+rise(L))):m for w,m in c.items()}
    assert expand(c,p+3,p)==f
    return c,'factored-carry'

def check_finite(limit=63,verbose=False,start=3):
    stats=Counter(); samples=0
    for p in range(start,limit+1):
        per=Counter()
        for a in range(p+1):
            for b in range(p-a+1):
                for c in range(p-a-b+1):
                    ar=(a,b,c,p-a-b-c);w=word(ar)
                    if nruns(w)<=3:per['previous-run']+=1;continue
                    par=budget(ar)
                    if par is None:
                        cert,kind=finite_cert(ar)
                        assert expand(cert,p+3,p)==rankpoly(w)
                        per[kind]+=1
                    else:
                        per['budget']+=1
                        if p<=12 or (a==0 and b==1 and c==1):
                            assert expand(cert_budget(ar,par),p+3,p)==rankpoly(w)
                            samples+=1
        stats.update(per)
        if verbose:print(p,dict(per),flush=True)
    return stats,samples

if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser();ap.add_argument('--limit',type=int,default=63);ap.add_argument('--start',type=int,default=3);ap.add_argument('--verbose',action='store_true');ap.add_argument('--samples',type=int,default=20);args=ap.parse_args()
    stats,samples=check_finite(args.limit,args.verbose,args.start)
    print('finite',dict(stats),'full budget certificates expanded',samples,flush=True)
    rng=random.Random(37); checked=0
    for _ in range(args.samples):
        p=rng.randint(64,100);cuts=sorted([rng.randint(0,p) for _ in range(3)]);a=tuple(y-x for x,y in zip([0]+cuts,cuts+[p]))
        if nruns(word(a))<=3:continue
        par=budget(a);assert par is not None,a
        assert expand(cert_budget(a,par),p+3,p)==rankpoly(word(a));checked+=1
    print('analytic-range full budget certificates expanded',checked,flush=True)
