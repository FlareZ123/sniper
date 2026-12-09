from fractions import Fraction as Q
from itertools import combinations
from collections import defaultdict

DUAL=list(combinations(range(5),2))[:-1]
PRIMAL=[(0,3),(2,5),(0,2),(3,5),(1,4),(0,1),(3,4),(1,2),(4,5)]

def partitions(n):
    def rec(a):
        if len(a)==n: yield tuple(a); return
        for i in range(max(a)+2): yield from rec(a+[i])
    return rec([0])

def rank(n,edges,s):
    p=list(range(n));k=n
    def root(x):
        while p[x]!=x:x=p[x]
        return x
    for i,(u,v) in enumerate(edges):
        if s>>i&1:
            a,b=root(u),root(v)
            if a!=b:p[a]=b;k-=1
    return s.bit_count()-n+k

def dual_terms(weights):
    R=defaultdict(int)
    for a in partitions(5):
        r=max(a)+1;cut=sum(w for w,(i,j) in zip(weights,DUAL) if a[i]!=a[j]);p=[1]
        for j in range(r-1):
            v=[0]*(len(p)+1)
            for i,c in enumerate(p):v[i]+=c;v[i+1]+=j*c
            p=v
        for j,c in enumerate(p):
            if c:R[cut-r+1+j]+=(-1)**(r+1)*c
    return {i:a for i,a in R.items() if a}

def value(R,M,z):
    a=[(i,Q(v)*z**i) for i,v in R.items()]
    r=sum(v for i,v in a);d=sum(i*v for i,v in a);d2=sum(i*i*v for i,v in a)
    assert r>0
    return z*z*(-M+Q(3)/(1-z)**2+(d2+d)/r-(d/r)**2)

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(a,b):return (a[0]*b[0],a[1]*b[0]+a[0]*b[1],a[2]*b[0]+2*a[1]*b[1]+a[0]*b[2])
def power(y,k):return (y**k,k*y**(k-1) if k else Q(0),k*(k-1)*y**(k-2) if k not in (0,1) else Q(0))
def terminal(L,y):
    S=(Q(0),)*3
    for s in range(512):
        c=rank(6,PRIMAL,s);a=tuple((-1)**c*x for x in power(y,c-3))
        for i,l in enumerate(L):
            if not (s>>i&1):
                u=power(1+y,l);a=mul(a,(u[0]-1,u[1],u[2]))
        S=add(S,a)
    f,d,e=S;assert f>0
    return e/f-(d/f)**2

def check(W,lower,bip):
    assert sum(W)==59 and len(W)==9 and min(W)>=1
    deg=[sum(w for w,(i,j) in zip(W,DUAL) if v in (i,j)) for v in range(5)]
    assert all(x%2==0 for x in deg)==bip
    R=dual_terms(W);v=value(R,sum(W),Q(5,6));assert v==terminal(W,Q(1,5)) and v>lower
    print('order',sum(W)-3,'dual weights',W,'degrees',deg,'L2',float(v),'exact lower bound',lower,'terms',len(R))

if __name__=='__main__':
    check([5,5,7,7,5,8,7,7,8],Q(8,100),False)
    check([5,5,7,7,5,7,7,8,8],Q(8,100),True)
