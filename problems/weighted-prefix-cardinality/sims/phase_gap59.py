"""Finite diagnostics for the phase pressure and bounded-rank reserve lemma."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from itertools import product
from math import comb
import random
from boundary59 import ud

def realization_pairs(C,m,u):
    positive=[w for w in C if 'a' in w]
    L=[(w,w.lstrip('b'),len(w)-len(w.lstrip('b'))) for w in positive]
    R=[(w,w.rstrip('b'),len(w)-len(w.rstrip('b'))) for w in positive]
    pairs=[]
    for w,l,i in L:
        core=l.rstrip('b');j=len(l)-len(core)
        if core==u:pairs.append((i,j))
        if not u.startswith(l) or 'a' not in u[len(l):]:continue
        @lru_cache(None)
        def finish(pos):
            out=[]
            while pos<len(u):
                for v,r,j in R:
                    if u[pos:]==r:out.append(j)
                    if u.startswith(v,pos) and 'a' in u[pos+len(v):]:
                        out.extend(finish(pos+len(v)))
                if u[pos:pos+m]!='b'*m:break
                pos+=m
            return tuple(out)
        pairs.extend((i,j) for j in finish(len(l)))
    return pairs

def first_deficit(C):
    Q=Counter({0:1})
    for w in C:
        a,b=w.count('a'),w.count('b')
        for j in range(b+1):Q[a+j]-=(-1)**j*comb(b,j)
    nz=sorted(k for k,v in Q.items() if v)
    if not nz:return None
    return nz[0],Q[nz[0]]

def cores(e,bmax):
    if e==1:
        yield 'a';return
    def go(k,left,gaps):
        if k==0:
            yield 'a'+''.join('b'*x+'a' for x in gaps);return
        for x in range(left+1):yield from go(k-1,left-x,gaps+[x])
    yield from go(e-1,bmax,[])

def phase_checks(C,m,d,rng):
    f=first_deficit(C)
    if f is None:return 0,0
    e,h=f;assert e>=1 and h>0
    p,q=Fraction(2,3),Fraction(1,3)
    lam=q**(2*d+1);alpha=m*p*q**(m-1)/(1-q**m)
    c0=lam*q**(2*d-m)/(m*p)
    c=lam*alpha*alpha*c0/64
    F=sum(p**w.count('a')*q**w.count('b') for w in C)
    assert 1-F>=c*h*p**e
    nc=0
    if e<=6:
        missing=0
        for u in cores(e,2*d-m):
            n=len(realization_pairs(C,m,u));assert n<=m
            missing+=m-n;nc+=1
        assert missing==h,(C,e,h,missing)
    us=['a'+'b'*rng.randrange(3)+'a' if rng.randrange(2) else 'a' for _ in range(3)]
    qs=[realization_pairs(C,m,u) for u in us]
    nsum=0;T=2*d+1
    for r,s in product(range(m),repeat=2):
        g=T+(r-T)%m;z=T+(s-T)%m
        expected=sum((v[1]+w[0])%m==r and (w[1]+x[0])%m==s
                     for v,w,x in product(*qs))
        actual=len(realization_pairs(C,m,us[0]+'b'*g+us[1]+'b'*z+us[2]))
        assert expected==actual<=m,(C,us,r,s,expected,actual)
        nsum+=actual
    assert nsum==len(qs[0])*len(qs[1])*len(qs[2])
    return nc,m*m

def expand(f):
    g=[0]*(len(f)+1)
    for i,c in enumerate(f):g[i]+=c;g[i+1]+=c
    return g

def remove(g,w):
    for i in range(len(g)-1,-1,-1):
        x=min(g[i],w//(1<<i));g[i]-=x;w-=x*(1<<i)
    return w==0

def minmax(g):
    ix=[i for i,n in enumerate(g) if n]
    if not ix:return None
    assert ix==list(range(ix[0],ix[-1]+1)),g
    return ix[0],ix[-1]

def reserve(C,d,m):
    W=Counter()
    for w in C:W[len(w)]+=1<<w.count('a')
    K=max(W);R=[1]
    for k in range(1,K+1):R.append(3*R[-1]-W[k])
    assert min(R)>0
    D=max(0,max(k-(r.bit_length()-1) for k,r in enumerate(R)))
    E=max(d,D+1)
    f=[1];h=0;started=m==0 and d==1
    for k in range(1,K+1):
        g=expand(f);t,H=minmax(g)
        if not started:
            if not remove(g,W[k]):return False
            t,H=minmax(g)
            if k>=m and k-t>=d-1:
                assert k-H<=d
                h=H;started=True
            f=g;continue
        assert W[k]%(1<<t)==0
        h=min(h+1,(R[k]+1).bit_length()-2)
        assert h<=H
        protected=list(range(t+1,h+1))
        for i in protected:
            assert g[i]>=1;g[i]-=1
        assert remove(g,W[k]),(C,k,t,h)
        for i in protected:g[i]+=1
        lo,hi=minmax(g);assert hi>=h and lo<=t+1 and h>=k-E
        f=g
    assert K-minmax(f)[1]<=E
    return True

def main():
    rng=random.Random(591208)
    N=nc=np=nr=0
    for d in (1,2,3,4):
      pool=[''.join(w) for k in range(1,9) for w in product('ab',repeat=k) if w.count('b')<=d and 'a' in w]
      for _ in range(300):
        m=rng.randint(1,d);C={'b'*m}
        if rng.randrange(2)==0:
            C={'a','b'}
            for k in range(rng.randint(1,10)):
                cand=[w for w in C if w.count('b')<d and len(w)<8]
                if cand:
                    w=rng.choice(cand);C.remove(w);C|={w+'a',w+'b'}
            C={w for w in C if rng.random()<0.8}
            if not any(w and set(w)=={'b'} for w in C):C.add('b'*m)
            if not ud(C):continue
            m=next(len(w) for w in C if set(w)=={'b'})
        for w in rng.sample(pool,rng.randint(2,min(len(pool),30))):
            if ud(C|{w}):C.add(w)
        x,y=phase_checks(C,m,d,rng);nc+=x;np+=y;N+=1
        if all('b' in w for w in C):nr+=reserve(C,d,m)
    print('PASS:',N,'UD samples;',nc,'first-core counts;',np,'phase combinations;',nr,'bounded-rank reserve tests')
if __name__=='__main__':main()
