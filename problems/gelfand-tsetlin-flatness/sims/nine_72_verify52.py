#!/usr/bin/env python3
"""All-order good-characteristic (7,2) certificate, with exact finite replay.
NumPy/Numba only accelerate bounded integer grouping and modular selection.
Every selected row is replayed with rational integers or exact modular arithmetic.
See nine-prefix-72-agent52.md for the unbounded proof.
"""
import collections as co, functools as ft, math
from fractions import Fraction as Q
import numpy as np
import numba as nb
from gt9_character52 import character_rows, full_groups, add, localpart
def pmul(a,b):
    out={}
    for i,c in a.items():
        for j,d in b.items():add(out,{i+j:c*d})
    return out
MU=(7,2); M=8; V=19; D=23
TAUS=(70445, 298426, 33086, 133729, 61823, 259750, 235662, 247592, 341622, 199027, 110076, 49209, 255777, 14862, 204372, 226894, 318472, 1104, 233511, 139633, 119937, 309934, 53596, 166424, 16037, 11703, 13340, 340549, 283856, 4826)
ROWS=character_rows(MU,(0,)+TAUS)

@ft.lru_cache(None)
def lowparts(n,m=1):
    if n==0:return ((),)
    return tuple((a,)+p for a in range(m,min(n,7)+1) for p in lowparts(n-a,a))
@ft.lru_cache(None)
def parts_len(n,k,m=1):
    if k==0:return ((),) if n==0 else ()
    return tuple((a,)+p for a in range(m,n//k+1) for p in parts_len(n-a,k-1,a))
def exps(w):return tuple(w.count(j) for j in range(1,8))
def lowkey(w):return tuple(-c for c in exps(w))
def vk(v):return v[0],lowkey(v[1])
def nk(w):return (int(bool(w and w[-1]>=8)),w[-1] if w and w[-1]>=8 else 0,lowkey(w[:-1] if w and w[-1]>=8 else w))
@ft.lru_cache(None)
def vmon(d):return tuple(sorted(((s,w) for s in range(d+1) for w in lowparts(d-s)),key=vk))
@ft.lru_cache(None)
def nmon(d):return tuple(sorted(list(lowparts(d))+[w+(j,) for j in range(8,d+1) for w in lowparts(d-j)],key=nk))
def div(a,b):return all(x>=y for x,y in zip(a,b))
def vdiv(a,b):return a[0]>=b[0] and div(exps(a[1]),exps(b[1]))
def ndiv(a,b):
    ah=a[-1] if a and a[-1]>=8 else 0;bh=b[-1] if b and b[-1]>=8 else 0
    return (not bh or ah==bh) and div(exps(a),exps(b))

@ft.lru_cache(None)
def groups(ar):return full_groups(ar)
def group_row(ar,tau):
    keys,ids=groups(tuple(ar));r=np.zeros(len(keys),np.int64);np.add.at(r,ids,ROWS[tau]);return {v:int(c) for v,c in zip(keys,r) if c}
@ft.lru_cache(None)
def principal(j):
    assert j>=8
    ar=[(0,1),(j-7,0)]+[(1,0)]*7
    d={(next(a for a,b in v if b),tuple(a for a,b in v if not b)):c for v,c in group_row(ar,0).items()}
    den=d.pop((0,(j,)));assert den==-5040
    assert all(s+sum(w)==j and sum(x>=8 for x in w)<=1 and all(x<j for x in w) for s,w in d)
    assert all(w for s,w in d)
    want={}
    for key,c in [((1,(j-1,)),5040),((6,(j-6,)),5040),((7,(j-7,)),-5040),((j-1,(1,)),-35280),((j-2,(2,)),15120),((j-7,(7,)),720)]:add(want,{key:c})
    assert {(s,w):c for (s,w),c in d.items() if len(w)==1}==want
    return den,d

def value(c,p):return c if p is None else c%p

def quotient(a,b,p):return Q(a,b) if p is None else a*pow(b%p,-1,p)%p

def acc(out,v,c,p):
    z=value(out.get(v,0)+c,p)
    if z:out[v]=z
    else:out.pop(v,None)
@ft.lru_cache(None)
def reduce_var(w,p):
    if not w or w[-1]<8:return {(0,w):1}
    j=w[-1];rest=w[:-1];den,d=principal(j);out={}
    for (s,v),c in d.items():
        factor=quotient(-c,den,p)
        for (t,u),q in reduce_var(tuple(sorted(v+rest)),p).items():acc(out,(s+t,u),factor*q,p)
    return out
@ft.lru_cache(None)
def reduce_num(w,p):
    if len(w)<2 or w[-2]<8:return {w:1}
    j=w[-1];return {v+(j+s,):c for (s,v),c in reduce_var(w[:-1],p).items()}
@ft.lru_cache(None)
def raw_var(ar,tau):
    assert len(ar)==8 and min(ar)>0
    return {(next(a for a,b in v if b),tuple(a for a,b in v if not b)):c for v,c in group_row([(0,1)]+[(c,0) for c in ar],tau).items()}
@ft.lru_cache(None)
def raw_num(ar,tau):
    assert len(ar)==9 and min(ar)>0
    return {tuple(a[0] for a in v):c for v,c in group_row([(c,) for c in ar],tau).items()}
def var_row(ar,tau,p):
    out={}
    for (s,w),c in raw_var(ar,tau).items():
        for (t,u),q in reduce_var(w,p).items():acc(out,(s+t,u),c*q,p)
    return out
def num_row(ar,tau,p):
    out={}
    for w,c in raw_num(ar,tau).items():
        for u,q in reduce_num(w,p).items():acc(out,u,c*q,p)
    return out
def vshift(r,i):return {(s+(i==0),tuple(sorted(w+((i,) if i else ())))):c for (s,w),c in r.items()}
def nmul(r,j,p):
    out={}
    for v,c in r.items():
        for u,q in reduce_num(tuple(sorted(v+(j,))),p).items():acc(out,u,c*q,p)
    return out
def specialize(r,shift):return {w+(8+shift+s,):c for (s,w),c in r.items()}

@nb.njit
def insdense(a,bas,p,invs):
    for i in range(len(a)-1,-1,-1):
        x=a[i]%p
        if x==0:continue
        if bas[i,i]==0:
            for j in range(i+1):bas[i,j]=a[j]*invs[x]%p
            return i
        for j in range(i):a[j]=(a[j]-x*bas[i,j])%p
    return -1

def candidates(d,typ,VB,NB,p):
    if typ=='v':
        for i in range(8):
            dd=d-(i or 1)
            for j,r in VB.get(dd,{}).items():yield ('m',dd,j,i),vshift(r,i)
        for ar in parts_len(d,8):
            for tau in TAUS:yield ('h',ar,tau),var_row(ar,tau,p)
    else:
        for dd,bb in VB.items():
            if dd<=d-8:
                for i,r in bb.items():yield ('v',dd,i,d-8-dd),specialize(r,d-8-dd)
        for dd,bb in NB.items():
            for i,r in bb.items():yield ('m',dd,i,d-dd),nmul(r,d-dd,p)
        for ar in parts_len(d,9):
            for tau in TAUS:yield ('h',ar,tau),num_row(ar,tau,p)

def degrees():
    for typ,lo,hi in [('v',8,V),('n',9,D)]:
        for d in range(lo,hi+1):yield typ,d,vmon(d) if typ=='v' else nmon(d)

def discover(p,ranks=None):
    # Only use primes below 2^30: the dense signed 64-bit products cannot overflow.
    assert 8<p<2**30
    invs=np.zeros(p,np.int64);invs[1]=1
    for i in range(2,p):invs[i]=p-(p//i)*int(invs[p%i])%p
    VB={};NB={};tags={}
    for typ,d,mons in degrees():
        ix={v:i for i,v in enumerate(mons)};B=np.zeros((len(mons),len(mons)),np.int64);a=np.zeros(len(mons),np.int64);T=[]
        for tag,r in candidates(d,typ,VB,NB,p):
            a[:]=0
            for v,c in r.items():a[ix[v]]=c%p
            i=insdense(a,B,p,invs)
            if i>=0:
                T.append((i,tag))
                if ranks is not None and len(T)==ranks[typ,d]:break
        (VB if typ=='v' else NB)[d]={i:{mons[j]:int(c) for j,c in enumerate(B[i]) if c} for i,_ in T};tags[typ,d]=T
        if ranks is not None:assert len(T)==ranks[typ,d],(p,typ,d,len(T),ranks[typ,d])
    return tags

class Exact:
    def __init__(self):self.bad=1
    def record(self,x):self.bad=math.lcm(self.bad,localpart(x))
    def primitive(self,a):
        if not a:return a
        g=math.gcd(*a.values())
        if g>1:self.record(g);a={v:c//g for v,c in a.items()}
        return a
    def insert(self,a,B):
        if not a:return None
        den=math.lcm(*(Q(c).denominator for c in a.values()));self.record(den)
        a=self.primitive({v:int(c*den) for v,c in a.items() if c})
        while a:
            u=max(a);x=a[u]
            if u not in B:
                self.record(x);B[u]=a if x>0 else {v:-c for v,c in a.items()};return u
            b=B[u];y=b[u];g=math.gcd(x,y);x//=g;y//=g
            if y!=1:a={v:c*y for v,c in a.items()}
            add(a,b,-x);a=self.primitive(a)
        return None

def sparse(a,B,p):
    a={v:c%p for v,c in a.items() if c%p}
    while a:
        u=max(a);x=a[u]
        if u not in B:
            B[u]={v:c*pow(x,-1,p)%p for v,c in a.items()};return u
        for v,c in B[u].items():acc(a,v,-x*c,p)
    return None

def replay(tags,p=None):
    E=Exact();VB={};NB={};vl=[];nl=[]
    for typ,d,mons in degrees():
        ix={v:i for i,v in enumerate(mons)};B={}
        for want,tag in tags[typ,d]:
            ty,*arg=tag
            if ty=='h':ar,tau=arg;r=(var_row if typ=='v' else num_row)(ar,tau,p)
            elif ty=='v':dd,i,shift=arg;r=specialize(VB[dd][i],shift)
            else:
                dd,i,j=arg;r=vshift(VB[dd][i],j) if typ=='v' else nmul(NB[dd][i],j,p)
            a={ix[v]:c for v,c in r.items()}
            got=E.insert(a,B) if p is None else sparse(a,B,p)
            assert got==want,(typ,d,p,tag,want,got)
        converted={i:{mons[j]:c for j,c in r.items()} for i,r in B.items()}
        (VB if typ=='v' else NB)[d]=converted
        for i in B:
            v=mons[i]
            if typ=='v':
                if not any(vdiv(v,u) for u in vl):vl.append(v)
            elif not (v and v[-1]>=8 and any(vdiv((v[-1]-8,v[:-1]),u) for u in vl)) and not any(ndiv(v,u) for u in nl):nl.append(v)
    return E.bad,VB,vl,nl

# Count standard monomials by disjoint exponent slices, clearing denominators.
def minimal(l):
    out=[]
    for a in sorted(set(l),key=lambda a:(sum(a),a)):
        if not any(div(a,b) for b in out):out.append(a)
    return tuple(out)
@ft.lru_cache(None)
def numerator(l,weights):
    if not l:return {0:1}
    if not any(l[0]):return {}
    assert weights
    j=min(range(len(weights)),key=lambda i:(len(set(a[i] for a in l)),-max(a[i] for a in l)))
    levels=sorted({0,*[a[j] for a in l]});w=weights[j];res={}
    for i,k in enumerate(levels):
        ll=minimal(tuple(a[:j]+a[j+1:] for a in l if a[j]<=k));num=numerator(ll,weights[:j]+weights[j+1:])
        add(res,{d+k*w:c for d,c in num.items()})
        if i+1<len(levels):add(res,{d+levels[i+1]*w:c for d,c in num.items()},-1)
    return res

def product(weights):
    r={0:1}
    for w in weights:r=pmul(r,{0:1,w:-1})
    return r

def hilbert(vl,nl):
    W=tuple(range(1,8));low=minimal([exps(w) for w in nl if not w or w[-1]<8]);high={}
    for w in nl:
        if w and w[-1]>=8:high.setdefault(w[-1],[]).append(exps(w[:-1]))
    vr=[(s,exps(w)) for s,w in vl];limit=max([8+s for s,w in vr]+list(high))+1
    tail=minimal(list(low)+[w for s,w in vr])
    actual=pmul(numerator(low,W),{0:1,1:-1})
    for j in range(8,limit):
        l=minimal(list(low)+[w for s,w in vr if s<=j-8]+high.get(j,[]))
        add(actual,pmul({d+j:c for d,c in numerator(l,W).items()},{0:1,1:-1}))
    add(actual,{d+limit:c for d,c in numerator(tail,W).items()})
    want=pmul(product((1,7)),{0:1})
    add(want,pmul({7:1},product(range(2,8))))
    # max <=6, or hooks with largest >=7.
    add(actual,want,-1)
    return actual,tail,limit,low,vr,high

def projection(VB,p):
    d=14;mons=vmon(d);B={mons[i]:r for i,r in VB[d].items()}
    @ft.lru_cache(None)
    def ell(w):
        if not w or sum(w)>7:return (0,0)
        if w==(6,):return (1,0)
        if w==(7,):return (0,1)
        v=(d-sum(w),w);r=B[v];a=r[v];assert (d,()) not in r
        return tuple(value(-sum(quotient(c,a,p)*ell(u)[i] for (s,u),c in r.items() if (s,u)!=v),p) for i in range(2))
    for j in range(1,8):
        for w in lowparts(j):
            want=(quotient(j*(7-j),6,p),quotient(j*(j-6),7,p)) if len(w)==1 else (0,0)
            assert ell(w)==want,(p,w,ell(w),want)

def check(VB,vl,nl,p):
    actual,tail,limit,low,vr,high=hilbert(vl,nl)
    print('HILBERT',p,actual,'limit',limit,flush=True)
    projection(VB,p)
    # all p6*p7^r and p7^r with high j>=18 standard, including p7^r at j=17.
    W=tuple(range(1,8));assert set(tail)=={tuple(int(i==j) for i in W) for j in range(1,6)}|{(0,0,0,0,0,2,0)}
    start=19 if p==11 else 18
    assert limit==start
    assert all(any(w[:6]) for w in list(low)+[w for s,w in vr if s<=start-9]+high.get(start-1,[]))
    want=pmul({start+6:1},product(range(1,7)))
    print('EXACT EXPECTED EXCESS?',p,actual==want,flush=True)
    return actual==want

EXCEPT=(11,13,17,19,23,29,31,37,41,43,59,61,67,71,73,79,83,101,127,137,167,181,197,199,241,311,359,593,1091,2281,3067,5669,30139)
RANKS=dict(zip([('v',d) for d in range(8,20)]+[('n',d) for d in range(9,24)],
    (1,4,10,20,36,59,92,137,198,278,383,517,1,3,7,13,23,37,57,84,121,169,233,314,418,548,711)))
def main():
    global D
    tags=discover(1009,RANKS)
    bad,VB,vl,nl=replay(tags);print('GENERIC',bad,len(vl),len(nl),flush=True);assert check(VB,vl,nl,None)
    for p in EXCEPT:
        assert bad%p==0 and all(p%d for d in range(2,math.isqrt(p)+1))
        while bad%p==0:bad//=p
    assert bad==1
    for p in EXCEPT:
        if p==11:
            D=24
            tags=discover(p,{**RANKS,('n',24):911})
        else: tags=discover(p,RANKS)
        _,VB,vl,nl=replay(tags,p)
        assert check(VB,vl,nl,p)
        print('PASS',p,len(vl),len(nl),flush=True)
        D=23
        reduce_var.cache_clear();reduce_num.cache_clear()
    print('PASS all good characteristics',flush=True)
if __name__=='__main__':main()
