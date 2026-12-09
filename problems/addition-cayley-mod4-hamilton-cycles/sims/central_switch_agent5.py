"""Deterministic replay of Agent 5 central-switch constructions; no dependencies."""
from math import gcd
from random import Random


class DSU:
    def __init__(self, n):
        self.p = list(range(n))
        self.components = n

    def find(self, x):
        while self.p[x] != x:
            self.p[x] = self.p[self.p[x]]
            x = self.p[x]
        return x

    def union(self, x, y):
        x, y = self.find(x), self.find(y)
        if x != y:
            self.p[x] = y
            self.components -= 1


def macro_count(n, b, cuts):
    """Count primal cycles by contracted strip graph (parallel edges retained)."""
    k = len(cuts)
    h = n+1+2*k
    d = DSU(b*(k+1))
    edges = 0
    for x in range(b):
        y = (-x) % b
        if x < y:
            d.union(x, y); edges += 1
        y = (h-x) % b
        if x < y:
            d.union(k*b+x, k*b+y); edges += 1
    for j,t in enumerate(cuts):
        T = (t+j) % b
        for x in range(b):
            if x != T:
                d.union(j*b+x, (j+1)*b+x); edges += 1
        d.union(j*b+(T-1)%b, (j+1)*b+(T+1)%b); edges += 1
    assert edges == b*(k+1)-2
    return d.components-1


def valid(n,b,cuts):
    m=(n-1)//2
    return (n%4==1 and b%2==0 and 2<=b<=m
            and all(y-x>=b for x,y in zip([0]+cuts, cuts+[m+1])))


def direct_count(n,b,cuts):
    """Independent count in actual folded multigraph (no strip compression)."""
    assert valid(n,b,cuts)
    m=(n-1)//2
    def fold(x):
        x %= n
        return min(x,n-x)
    color = [(i+sum(t<=i for t in cuts))%2 for i in range(m+1)]
    d=DSU(m+1); E=0; M=0
    for step in (1,b-1,b):
        for v in range(n):
            if v > (-v-step)%n:
                continue
            x,y=fold(v),fold(v+step)
            if x==y:
                continue
            E += 1
            if color[x]==color[y]:
                d.union(x,y); M += 1
    assert E==3*m and M==m-1
    return d.components-1


def primal_count(n,b,cuts):
    """Construct the actual spanning factor by opposite face darts."""
    assert valid(n,b,cuts)
    m=(n-1)//2; c=((b-1)*pow(2,-1,n))%n
    def color(u):
        u%=n; u=min(u,n-u)
        return (u+sum(t<=u for t in cuts))%2
    d=DSU(n); deg=[0]*n
    for s in (0,1,b):
        for x in range(n):
            y=(s-x)%n
            if x>=y: continue
            if s==0: u,v=x-c,y-c
            elif s==1: u,v=-x-c,-y-c
            else: u,v=x-1-c,y-1-c
            if color(u)!=color(v):
                d.union(x,y); deg[x]+=1; deg[y]+=1
    assert all(v==2 for v in deg)
    return d.components


def cuts_for(n,b,residues):
    cuts=[]; prev=0
    for j,T in enumerate(residues):
        t=prev+b
        t+=(T-j-t)%b
        cuts.append(t); prev=t
    return cuts if valid(n,b,cuts) else None


def eventual(n,b):
    """Return constructive cuts, or None if the bound is not met."""
    assert n%4==1 and b%2==0 and b>=2
    if b>(n-1)//2: return None
    if gcd(n+1,b)==2 and valid(n,b,[]): return []
    if b==2: return None
    odd=b
    while odd%2==0: odd//=2
    for j in range(1,odd):
        if gcd(b,n+1+4*j)==2:
            return cuts_for(n,b,[1,0]*j)
    return None


def main():
    rng=Random(5202648)
    checks=one=primal=0
    for n in range(9,362,4):
        m=(n-1)//2
        for b in range(2,m+1,2):
            for k in range(min(5,(m+1)//b)):
                slack=m+1-(k+1)*b
                if slack<0: continue
                offs=sorted(rng.randrange(slack+1) for _ in range(k))
                cuts=[(j+1)*b+x for j,x in enumerate(offs)]
                a=macro_count(n,b,cuts); assert a==direct_count(n,b,cuts)
                checks+=1
                if k==1:
                    g=gcd(b,n+3)
                    assert a==g//2+(1 if 2*cuts[0]%g==0 else -1)
                    one+=1
                if checks%17==0:
                    assert a==primal_count(n,b,cuts); primal+=1
    pairs=spread=0
    for b in range(4,162,2):
        for h in range(0,b,2):
            if gcd(b,h)!=2: continue
            for j in (1,2,3,7):
                n=h-1-4*j
                cuts=[(T-i)%b for i,T in enumerate([1,0]*j)]
                assert macro_count(n,b,cuts)==1
                pairs+=1
        for g in range(2,b+1,2):
            if b%g: continue
            for h in range(g,b+1,g):
                if gcd(b,h)!=g: continue
                k=g//2-1; R=list(range(1,g//2)); rng.shuffle(R)
                cuts=[(T-i)%b for i,T in enumerate(R)]
                assert macro_count(h-1-2*k,b,cuts)==1
                spread+=1
    eventual_checks=0
    for b in range(4,132,2):
        odd=b
        while odd%2==0:odd//=2
        threshold=2*(3*b-2)*(odd-1)+2*b+1
        n0=threshold+(1-threshold)%4
        for n in range(n0,n0+2*b,4):
            cuts=eventual(n,b)
            assert cuts is not None and valid(n,b,cuts)
            assert macro_count(n,b,cuts)==1
            if b<=28:
                assert primal_count(n,b,cuts)==1;primal+=1
            eventual_checks+=1
    print('PASS',dict(strip_compression=checks,one_switch=one,primal=primal,
                      repeated_pairs=pairs,spread_switch=spread,eventual=eventual_checks))


if __name__=='__main__': main()
