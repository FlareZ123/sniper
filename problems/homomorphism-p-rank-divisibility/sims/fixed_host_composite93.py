#!/usr/bin/env python3
"""Exact rank criterion, one-height formula, tame formula and rank frontier.
Uses A35's fixed-host spectrum as mathematical input; no group enumeration.
All residues, Gaussian coefficients and row reductions are exact.
"""
from itertools import product, combinations
from math import gcd, lcm, prod
from functools import lru_cache
import random


def factor(n):
    out={};d=2
    while d*d<=n:
        while n%d==0:out[d]=out.get(d,0)+1;n//=d
        d+=1
    if n>1:out[n]=1
    return out


def val(n,l):
    assert n!=0
    v=0
    while n%l==0:v+=1;n//=l
    return v


@lru_cache(None)
def order(p,M):
    assert gcd(p,M)==1 and M>=2
    n=1;x=p%M
    while x!=1:n+=1;x=x*p%M
    return n


@lru_cache(None)
def costs(p,l,e):
    c=[0];j=0;v=0
    while True:
        j+=1;v+=val(p**j-1,l)
        if v>=e:return tuple(c)
        c.append(v)


def eligible(q,a):
    supp=[i+1 for i,v in enumerate(q) if v]
    return bool(supp and sum(q)>=2 and a[supp[-1]-1] and supp[0]>=a[supp[-1]-1])


def threshold_patterns(t):
    yield (0,)*t
    for r in range(1,t+1):
        def go(a,cur):
            if len(cur)==t:
                yield tuple(cur);return
            for b in range(1,a+1):yield from go(b,cur+[b])
        for a in range(1,r+1):yield from go(a,[0]*(r-1)+[a])


def rank(rows,l,n=None):
    piv={}
    for row in rows:
        v=[x%l for x in row]
        if n is not None:assert len(v)==n
        for i in range(len(v)):
            x=v[i]
            if x:
                if i in piv:
                    w=piv[i];v=[(a-x*b)%l for a,b in zip(v,w)]
                else:
                    s=pow(x,-1,l);piv[i]=[a*s%l for a in v];break
    return len(piv)


@lru_cache(None)
def gaussian(n,j,p,l):
    """Ordinary nonnegative Gaussian coefficient, reduced modulo l."""
    if n<j:return 0
    if j==0 or n==j:return 1
    return (gaussian(n-1,j-1,p,l)+pow(p,j,l)*gaussian(n-1,j,p,l))%l


def active(p,l,e,a,h):
    c=costs(p,l,e);J=[];v=[]
    for q in product(range(len(c)),repeat=len(a)):
        if sum(q)==1:
            if q.index(1) not in h:continue
        elif not eligible(q,a):continue
        cost=sum(c[j] for j in q)
        if cost<e:J.append(q);v.append(cost)
    return J,v


def criterion(p,M,a,h,tests,details=False):
    """h is the set of nonclosed (0-based) heights. a is threshold vector."""
    t=len(a);h=set(h);C=[i for i in range(t) if i not in h]
    local={};m=1
    for l,e in factor(M).items():
        ml=order(p,l**e);m=lcm(m,ml)
        J,v=active(p,l,e,a,h)
        W=[[prod(gaussian(n%ml,j,p,l) for n,j in zip(x,q))%l for q in J] for x in tests]
        rk=rank(W,l,len(J));T=[i for i,row in enumerate(W) if not any(w for w,c in zip(row,v) if c==0)]
        if rk!=len(J):return (False,('free',l,rk,len(J))) if details else False
        local[l]=(e,ml,J,W,T)
    if not C:return (True,()) if details else True
    for r,a0 in factor(m).items():
        carriers=[l for l,(e,ml,*_) in local.items() if val(ml,r)==a0]
        aux=[];nx=0
        if r in carriers:
            e,ml,J,W,T=local[r]
            g=pow(p,m//r,r**e)
            if r==2 and e>=3 and g%4==3:
                hs=sorted(h);nx=len(hs)
                aux=[[tests[k][i]%r for i in hs] for k in T]
            else:
                assert (g-1)%r**(e-1)==0 and g!=1
                nx=len(J);aux=[W[k] for k in T]
        mat=[];am=[]
        for l in carriers:
            e,ml,J,W,T=local[l]
            for k,idx in enumerate(T):
                row=aux[k] if l==r else [0]*nx
                am.append(row);mat.append(row+[tests[idx][i]%r for i in C])
        inc=rank(mat,r,nx+len(C))-rank(am,r,nx)
        if inc!=len(C):return (False,('closed',r,inc,len(C))) if details else False
    return (True,()) if details else True


def actual_parameters(p,M,a,h):
    """Independent direct CRT-free parameter enumerator, for small cases."""
    m=order(p,M);C=[i for i in range(len(a)) if i not in h]
    qs=[];oo=[]
    # q j>=m is identically zero. Compute D_j via modular products.
    D=[1]
    for j in range(1,m):D.append(prod((pow(p,j,M)-pow(p,i,M))%M for i in range(j))%M)
    for q in product(range(m),repeat=len(a)):
        if sum(q)==1:
            if q.index(1) not in h:continue
        elif not eligible(q,a):continue
        o=M//gcd(M,prod(D[j] for j in q))
        if o>1:qs.append(q);oo.append(o)
    return m,C,qs,oo


def brute_distinguishes(p,M,a,h,tests,limit=25000):
    m,C,qs,oo=actual_parameters(p,M,a,h)
    total=m**len(C)*prod(oo)
    if total>limit:return None
    # Direct Newton values, no socle reduction.
    data=[]
    for x in tests:
        T=[pow(p,n%m,M) for n in x]
        V=[prod(prod((z-pow(p,v,M))%M for v in range(j))%M for z,j in zip(T,q))%M for q in qs]
        data.append((x,V))
    seen=set()
    for u in product(range(m),repeat=len(C)):
        ds=[pow(p,sum(ui*x[i] for ui,i in zip(u,C))%m,M) for x,V in data]
        for cs in product(*(range(o) for o in oo)):
            y=tuple(d*(1+sum(c*w for c,w in zip(cs,V)))%M for d,(x,V) in zip(ds,data))
            if y in seen:return False
            seen.add(y)
    assert len(seen)==total
    return True


def unary_min(p,M,kind):
    """kind=0 commuting, 1 noncommuting closed, 2 nonclosed."""
    m=order(p,M)
    if m==1:return 0,[]
    if kind==0:return 1,[(1,)]
    loc={l:(e,order(p,l**e),len(costs(p,l,e))-1) for l,e in factor(M).items()}
    if kind==2:
        J=max(j for e,ml,j in loc.values())
        return J,[(n,) for n in range(1,J+1)]
    K=max(max(0,j-1) for e,ml,j in loc.values())
    if K==0:return 1,[(1,)]
    ok=True
    for r,a0 in factor(m).items():
        good=any(val(ml,r)==a0 and (max(0,j-1)<K or (l!=r and ml%l==0)) for l,(e,ml,j) in loc.items())
        if not good:ok=False
    k=K if ok else K+1
    return k,[(n,) for n in range(-1,-k-1,-1)]


def tame_free(w,a,h):
    if w==1:return []
    out=[];t=len(a)
    for b,ab in enumerate(a):
        if not ab:continue
        for tail in product(range(w),repeat=b-ab+2):
            if tail[-1]==0:continue
            x=(0,)*(ab-1)+tuple(-i for i in tail)+(0,)*(t-1-b)
            if b not in h and tail[-1]==w-1 and not any(tail[:-1]):continue
            out.append(x)
    return out


def tame_min_full_tail(p,M,a,h):
    m=order(p,M);t=len(a)
    if m==1:return 0,[]
    loc={l:order(p,l**e) for l,e in factor(M).items()}
    assert all(ml%l for l,ml in loc.items()) and a[-1]==1
    W=max(loc.values());S=tame_free(W,a,h);c=t-len(h)
    need=any(all(w==W for w in loc.values() if val(w,r)==e) for r,e in factor(m).items())
    if need:S+= [tuple(int(i==j) for i in range(t)) for j in range(t) if j not in h]
    assert len(S)==len(tame_free(W,a,h))+(c if need else 0)
    return len(S),S


def rank2(rows):
    piv={}
    for x in rows:
        while x:
            j=x.bit_length()-1
            if j in piv:x^=piv[j]
            else:piv[j]=x;break
    return len(piv)


def binary_features(a,h,e):
    t=len(a)
    return [s for s in range(1,1<<t) if (s.bit_count()==1 and s.bit_length()-1 in h) or (2<=s.bit_count()<e and eligible(tuple(s>>i&1 for i in range(t)),a))]


def binary_frontier(a,h,e,R):
    """Construct an optimal bounded-rank family, via mandatory rows."""
    t=len(a);J=binary_features(a,h,e);D=len(J)
    if R<max([1]+[x.bit_count() for x in J]):return None,[]
    mandatory=[x for x in J if x.bit_count()==R]
    H=len(mandatory);r=rank2(mandatory);L=D-H
    target=H+max(L,t-r)
    phi=lambda x:sum(1<<i for i,s in enumerate(J) if x&s==s)
    S=mandatory[:];core=(1<<t)-(1<<(a[-1]-1)) if a[-1] else 0
    d=core.bit_count();out=[1<<i for i in range(t) if not (core>>i&1)]
    # Find simultaneous independent additional core rows until either core rank or low feature rank is filled.
    need=min(d-r,L)
    for x in range(1,1<<t):
        if need==0:break
        if x&~core or x.bit_count()>R-int(H>0):continue
        if rank2(S+[x])>rank2(S) and rank2([phi(y) for y in S+[x]])>len(S):
            S.append(x);need-=1
    # Generic greedy may choose bad core rows; the explicit theorem construction
    # below is used if this happens (e.g. low odd rows after star pairs).
    if need:
        S=mandatory[:];need=min(d-r,L)
        star=[(1<<i)|(1<<(t-1)) for i in range(max(0,a[-1]-1),t-1)] if a[-1] else []
        candidates=star+[x for x in range(1,1<<t) if x.bit_count()==1]+[x for x in range(1,1<<t) if x.bit_count()==3]
        for x in candidates:
            if need==0:break
            if x&~core or x.bit_count()>R-int(H>0):continue
            if rank2(S+[x])>rank2(S) and rank2([phi(y) for y in S+[x]])>len(S):S.append(x);need-=1
    assert need==0,(a,h,e,R,J,S,mandatory)
    # The remaining feature basis rows have core weight < R and can carry an outside coordinate.
    for x in J:
        if len(S)==D:break
        if x.bit_count()>=R:continue
        if rank2([phi(y) for y in S+[x]])==len(S):continue
        # First try using a free outside coordinate (independent modulo previous rows).
        for o in out:
            if rank2(S+[x|o])>rank2(S):x|=o;break
        S.append(x)
    assert rank2([phi(y) for y in S])==D
    for i in range(t):
        x=1<<i
        if rank2(S+[x])>rank2(S):S.append(x)
    assert len(S)==target,(a,h,e,R,J,S,mandatory,target)
    assert max(x.bit_count() for x in S)<=R and rank2(S)==t
    return target,S


def run():
    rng=random.Random(9312)
    direct=0;collisions=0;success=0
    # Include prime powers, composite tame and wild, and binary exceptions.
    for p,M in [(2,3),(2,5),(2,7),(2,9),(2,15),(2,21),(2,27),(2,35),(3,4),(3,5),(3,8),(3,10),(3,13),(3,16),(3,20),(3,40),(5,8),(5,12),(5,16),(5,21),(7,8),(7,12),(7,24),(7,40),(11,8),(11,9),(11,12)]:
        m=order(p,M)
        for t in (1,2):
            for a in threshold_patterns(t):
                aa=[i for i,x in enumerate(a) if x]
                for bits in range(1<<len(aa)):
                    h={i for j,i in enumerate(aa) if bits>>j&1}
                    mm,C,qs,oo=actual_parameters(p,M,a,h)
                    if mm**len(C)*prod(oo)>20000:continue
                    diag=[tuple(int(i==j) for i in range(t)) for j in range(t)]+[q for q in qs if sum(q)>=2]
                    domain=list(product(range(m),repeat=t))
                    trials=[diag,[]]
                    for k in range(10):trials.append(rng.sample(domain,min(len(domain),rng.randrange(1,len(diag)+2))))
                    for tests in trials:
                        got=brute_distinguishes(p,M,a,h,tests)
                        assert got is not None
                        pred=criterion(p,M,a,h,tests)
                        assert pred==got,(p,M,a,h,tests,pred,got,criterion(p,M,a,h,tests,True))
                        direct+=1;collisions+=not pred;success+=pred
    print('direct full-profile comparisons:',direct,'collisions',collisions,'distinguishing',success,flush=True)
    uni=0;unibrute=0
    for p in (2,3,5,7,11,13,17,19):
        for M in range(2,201):
            if gcd(p,M)!=1:continue
            for kind in (0,1,2):
                a=(int(kind>0),);h={0} if kind==2 else set()
                k,S=unary_min(p,M,kind)
                assert len(S)==k and criterion(p,M,a,h,S), (p,M,kind,k,S,criterion(p,M,a,h,S,True))
                uni+=1
                m=order(p,M)
                if kind==1 and k>0 and m<=12:
                    assert not any(criterion(p,M,a,h,[(x,) for x in s]) for s in combinations(range(m),k-1)),(p,M,k)
                    unibrute+=1
    print('unary optimal constructions:',uni,'exhaustive smaller-set exclusions:',unibrute,flush=True)
    tame=0
    for p in (2,3,5,7,11):
        for M in range(2,101):
            if gcd(p,M)!=1:continue
            loc={l:order(p,l**e) for l,e in factor(M).items()}
            if any(ml%l==0 for l,ml in loc.items()):continue
            W=max(loc.values())
            for t in (1,2,3):
                if W**t>65:continue
                for a in threshold_patterns(t):
                    if a[-1]!=1:continue
                    active_heights=[i for i,x in enumerate(a) if x]
                    for h in (set(),set(active_heights),set(active_heights[::2])):
                        k,S=tame_min_full_tail(p,M,a,h)
                        assert criterion(p,M,a,h,S),(p,M,a,h,k,S,criterion(p,M,a,h,S,True))
                        tame+=1
    print('tame full-tail optimal constructions:',tame,flush=True)
    frontier=0;fbrute=0
    for t in range(1,8):
        for a in threshold_patterns(t):
            aa=[i for i,x in enumerate(a) if x]
            for h in (set(),set(aa),set(aa[::2])):
                for e in (3,4,5):
                    J=binary_features(a,h,e);K=max([1]+[x.bit_count() for x in J])
                    for R in range(K,min(t,K+1)+1):
                        k,S=binary_frontier(a,h,e,R)
                        frontier+=1
                        if t<=3:
                            phi=lambda x:sum(1<<i for i,j in enumerate(J) if x&j==j)
                            E=[x for x in range(1,1<<t) if x.bit_count()<=R]
                            assert not any(rank2(B)==t and rank2([phi(x) for x in B])==len(J) for B in combinations(E,k-1)),(a,h,e,R,k)
                            fbrute+=1
    print('binary bounded-rank optimal constructions:',frontier,'exhaustive smaller-set exclusions:',fbrute,flush=True)
    print('PASS')


if __name__=='__main__':run()
