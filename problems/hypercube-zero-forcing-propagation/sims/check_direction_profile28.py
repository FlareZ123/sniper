"""Exact integer diagnostics for the weighted signed-minor / forcing-direction theorem.
Run Python 3, no dependencies. The theorem is proved analytically in the manuscript;
this program tests its formula independently by integer Bareiss determinants.
"""
from itertools import combinations
from random import Random
from math import gcd

PRIMES = (2,3,5,7,11,13,17,19,23,29)

def det(a):
    n = len(a)
    if n == 0: return 1
    a = [r[:] for r in a]
    prev, sign = 1, 1
    for k in range(n-1):
        if a[k][k] == 0:
            j = next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None: return 0
            a[k],a[j] = a[j],a[k]
            sign = -sign
        p = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x = a[i][j]*p-a[i][k]*a[k][j]
                assert x % prev == 0
                a[i][j] = x//prev
            a[i][k] = 0
        prev = p
    return sign*a[-1][-1]

def section(d,j,S,ts=PRIMES,opposite=False):
    coords = [i for i in range(d) if i!=j]
    m = d-1; n=1<<m
    t = [ts[i] for i in coords]
    c = sum(x*x for x in t)
    l = next(k for k in range(1,100000) if k*k!=c and all(gcd(k*k-c,x)==1 for x in t))
    g = l*l-c
    def base(u):
        return sum(((u>>i)&1)<<k for k,i in enumerate(coords))
    X = {base(u) for u in S if bool(u>>j&1)==opposite}
    Y = {base(u) for u in S if bool(u>>j&1)!=opposite}
    def ent(u,v):
        if u==v: return -l
        z=u^v
        if z&(z-1): return 0
        k=z.bit_length()-1
        return t[k]*(-1 if (u>>(k+1)).bit_count()%2 else 1)
    D = det([[ent(u,v) for v in range(n) if v not in X] for u in sorted(Y)])
    if not D: return None
    D=abs(D)
    a=[0]*d
    for i in coords:
        while D%ts[i]==0:
            D//=ts[i]; a[i]+=1
    h=len(Y)-sum(a)
    if h<0 or h%2 or D!=abs(g)**(h//2): return None
    a[j]=n//2-sum(a)
    if a[j]<0 or a[j]<abs(len(Y)-n//2): return None
    return tuple(a)

def process(d,S,rng=None):
    B=set(S); R=set(); r=[0]*d; rounds=0
    V=set(range(1<<d))
    while B!=V:
        pairs=[]
        for u in B:
            whites=[(u^(1<<i),i) for i in range(d) if u^(1<<i) not in B]
            if len(whites)==1: pairs.append((u,*whites[0]))
        if not pairs: return None
        if rng is not None:
            pairs=[rng.choice(pairs)]
        new=set()
        for u,v,i in pairs:
            if v in new: continue
            assert u not in R
            R.add(u); new.add(v); r[i]+=1
        B |= new; rounds+=1
    return V-R,tuple(r),rounds

def check(d,S,rng):
    a=section(d,0,S)
    assert a is not None, (d,S)
    for j in range(d):
        assert section(d,j,S)==a and section(d,j,S,opposite=True)==a
    assert sum(a)==1<<(d-2)
    assert sum(abs(sum(u>>j&1 for u in S)-(1<<(d-2))) for j in range(d))<=sum(a)
    if max(a)==sum(a):
        j=a.index(max(a)); assert len({u>>j&1 for u in S})==1
    for rr in (None,rng):
        T,r,_=process(d,S,rr)
        b=section(d,0,T)
        assert b is not None and r==tuple(x+y for x,y in zip(a,b)),(d,S,a,b,r)
    return a

def main():
    rng=Random(28067)
    for d in (2,3,4):
        good=0; profiles={}; false_screen=[]
        for s in combinations(range(1<<d),1<<(d-1)):
            S=set(s)
            if process(d,S) is None:
                # Passing one integer evaluation is only a numerical screen, not proof.
                a=section(d,0,S)
                if a is not None and all(section(d,j,S)==a for j in range(d)):
                    false_screen.append((s,a))
                continue
            a=check(d,S,rng); good+=1; profiles[a]=profiles.get(a,0)+1
        print('d',d,'forcing',good,'profile histogram',sorted(profiles.items()),'nonforcing screen-pass',len(false_screen),'example',false_screen[:1])
    for d,start in [(5,(1<<16)-1),(6,0x56a676c017bdb149),(7,0x5a25a53397dee17c3bb4f48a071613d0)]:
        S={u for u in range(1<<d) if start>>u&1}; rng=Random(28000+d)
        ncheck=0; success=0
        # Keep the dimensions >=5 diagnostics small; this is not an exhaustive search.
        for i in range(800):
            if i%40==0:
                a=check(d,S,rng); ncheck+=1
            u=rng.choice(tuple(S)); v=rng.choice(tuple(set(range(1<<d))-S)); T=S-{u}|{v}
            if process(d,T) is not None: S=T; success+=1
        print('d',d,'sampled checks',ncheck,'accepted swaps',success,'last profile',a)
    print('PASS: exact profile and directional force counts')

if __name__=='__main__': main()
