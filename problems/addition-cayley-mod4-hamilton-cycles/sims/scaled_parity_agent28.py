"""Exact residue and one-switch construction replay, only Python stdlib."""
from collections import Counter
from itertools import permutations
from math import gcd,isqrt

def fold(n,x):return min(x%n,-x%n)
def dual(n,ds):
    E=Counter()
    for d in ds:
        seen=set()
        for i in range(n):
            j=(i+d)%n; e=tuple(sorted((i,j))); ei=tuple(sorted((-i%n,-j%n)))
            if e in seen:continue
            seen.update((e,ei));u,v=sorted((fold(n,i),fold(n,j)))
            if u!=v:E[u,v]+=1
    return E

def components(n,edges,forest=False):
    p=list(range(n));c=n
    def root(i):
        while i!=p[i]:p[i]=p[p[i]];i=p[i]
        return i
    for u,v in edges:
        a,b=root(u),root(v)
        if a==b:
            if forest:return None
        else:p[a]=b;c-=1
    return c

def compressed(n,r,s):
    D=r+s;m=n//2
    e=[(t,u) for t in range(D) if t<(u:=(2*m-t)%D)]
    for d in (r,s):e.extend((t,d-1-t) for t in range(d) if t<d-1-t)
    assert len(e)==D-2
    return components(D,e)

def scales(n,b):
    seen=set()
    for a in range(1,n//2+1):
        if gcd(a,n)>1:continue
        ds=tuple(sorted((a,fold(n,a*b),fold(n,a*(b-1)))))
        if ds not in seen:seen.add(ds);yield a,ds

def one_switch(n,ds):
    m=n//2;E=dual(n,ds)
    for t in range(m+1):
        col=[(i%2)^int(i>=t) for i in range(m+1)]
        if components(m+1,[(u,v) for (u,v),z in E.items() if col[u]==col[v] for _ in range(z)],True)==2:return t
    return None

def orbit(n,b):return sorted({(z-x)*pow((y-x)%n,-1,n)%n for x,y,z in permutations((0,1,b)) if gcd(y-x,n)==1})

if __name__=='__main__':
    checked=0
    for n in range(5,102,4):
        m=n//2
        for r in range(1,m,2):
            for s in range(r,m-r+1,2):
                E=dual(n,(r,s,r+s));edges=[(u,v) for (u,v),z in E.items() if (u-v)%2==0 for _ in range(z)]
                assert len(edges)==m-1 and components(m+1,edges)==compressed(n,r,s)
                checked+=1
    print('PASS compressed identities',checked)
    N=O=S=0
    for n in range(5,294,4):
        if any(n%p==0 for p in range(2,isqrt(n)+1)):continue
        N+=1
        for b in range(2,n):
            if orbit(n,b)[0]!=b:continue
            O+=1;ss=list(scales(n,b))
            if any(r+s==D and r%2==s%2==1 and compressed(n,r,s)==2 for a,(r,s,D) in ss):continue
            assert any(one_switch(n,ds) is not None for a,ds in ss);S+=1
    assert (N,O,S)==(29,697,21)
    print('PASS',N,'primes,',O,'orbits,',O-S,'compressed,',S,'one-switch')
