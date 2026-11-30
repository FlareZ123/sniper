from itertools import combinations_with_replacement
from math import gcd
from functools import lru_cache

@lru_cache(None)
def six_offsets(m,n):
    """All simple oriented six-cycles through zero (no voltage reasoning)."""
    zero=(0,)*n
    cycles=[]
    def rec(path):
        u=path[-1]
        if len(path)==6:
            if sum(min(x,m-x) for x in u)==1: cycles.append(tuple(path))
            return
        for i in range(n):
            for s in (-1,1):
                v=list(u);v[i]=(v[i]+s)%m;v=tuple(v)
                if v not in path and sum(min(x,m-x) for x in v)<=7-len(path)-1:
                    rec(path+[v])
    rec([zero]);return cycles

def has6(m,a,b=0):
    g=gcd(m,*a)
    for cyc in six_offsets(m,len(a)):
        vals=[sum(x*y for x,y in zip(a,u))%m for u in cyc]
        for r in range(b%g,m,g):
            c=r%2
            if all(((r+v)%m)%2==c for v in vals):return True
    return False

def predicts6(m,a):
    n=len(a)
    if n==1:return False
    if m==3 or any(x%m==0 for x in a):return True
    g=gcd(m,*a);M=m//g
    a=sorted(x//g if (x//g)%2 else M-x//g for x in a)
    if 2*a[-1]+a[-2]>=2*M+1:return True
    return n>=3 and (any(a[k]<a[k-1]+a[k-2] for k in range(2,n)) or a[-1]+a[-3]>=M+1)

def actual_forest(m,a):
    n=len(a);N=m**n;parent=list(range(N))
    def root(i):
        while i!=parent[i]:parent[i]=parent[parent[i]];i=parent[i]
        return i
    powers=[m**i for i in range(n)]
    for x in range(N):
        u=[x//p%m for p in powers]
        r=sum(ai*ui for ai,ui in zip(a,u))%m
        for i,p in enumerate(powers):
            if r%2!=((r+a[i])%m)%2:continue
            y=x+p if u[i]<m-1 else x-(m-1)*p
            rx,ry=root(x),root(y)
            if rx==ry:return False
            parent[rx]=ry
    return True

def quotient_forest(m,a):
    if any(x%m==0 for x in a):return False
    g=gcd(m,*a);M=m//g;L=(M+1)//2
    parent=list(range(L))
    def root(x):
        while x!=parent[x]:parent[x]=parent[parent[x]];x=parent[x]
        return x
    for x in a:
        w=x//g if (x//g)%2 else M-x//g
        d=(M-w)//2
        for j in range(L-d):
            u,v=root(j),root(j+d)
            if u==v:return False
            parent[u]=v
    return True

def fib(n):
    x,y=1,1
    for _ in range(n-1):x,y=y,x+y
    return x

if __name__=='__main__':
    count=0
    for m in range(3,18,2):
        for n in range(1,5):
            for a in combinations_with_replacement([0,*range(1,m,2)],n):
                p=predicts6(m,a)
                assert has6(m,a)==p,(m,a,p)
                if gcd(m,*a)>1:assert has6(m,a,1)==p,(m,a,'offset')
                count+=1
    print('six-cycle direct coordinate checks:',count)
    count=0
    for m in range(3,12,2):
        for n in range(1,4):
            for a in combinations_with_replacement([0,*range(1,m,2)],n):
                assert actual_forest(m,a)==quotient_forest(m,a),(m,a)
                count+=1
    print('forest full torus versus quotient checks:',count)
    for n in range(1,17):
        m=2**(n+1)-1;a=[2**i-1 for i in range(1,n+1)]
        assert quotient_forest(m,a)
        if n>=3:
            m=2*(fib(n)+fib(n-2))-1;a=[2*fib(i)-1 for i in range(1,n+1)]
            assert not predicts6(m,a)
    print('constructive thresholds n=1..16 verified')
