#!/usr/bin/env python3
"""Independent exact certificates for Paseman Q2 and the sharp two-generator bound."""
from itertools import permutations
from collections import deque

def mul(p,q):
    return tuple(p[i] for i in q)

def power(p,k):
    out=tuple(range(len(p)))
    while k:
        if k&1: out=mul(p,out)
        p=mul(p,p); k//=2
    return out

def inv(p): return tuple(p.index(i) for i in range(len(p)))
def rot(n,d): return tuple((i+d)%n for i in range(n))
def add(p):
    n=len(p); t=n//2
    return sorted(p)==list(range(n)) and sorted(i+x-t for i,x in enumerate(p))==list(range(n))
def local(n,d,p):
    out=list(range(n)); out[d:d+len(p)]=[d+x for x in p]; return tuple(out)
def comm(p,q): return mul(p,mul(q,mul(inv(p),inv(q))))
def word(gs,w):
    out=tuple(range(len(next(iter(gs.values())))))
    for c in w: out=mul(gs[c],out)
    return out

def closure(ps,n):
    I=tuple(range(n)); seen={I}; Q=deque([I])
    while Q:
        x=Q.popleft()
        for p in ps:
            y=mul(p,x)
            if y not in seen: seen.add(y); Q.append(y)
    return seen

# Independent exhaustive reconstruction of A72's original small groups.
expected={1:{(0,)},3:{(1,2,0),(2,0,1)},5:{(2,3,4,0,1),(2,4,1,3,0),(3,1,4,2,0),(3,4,0,1,2),(4,1,3,0,2),(4,2,0,3,1)}}
for n in (1,3,5):
    ps={p for p in permutations(range(n)) if add(p)}
    assert ps==expected[n]
    actual=closure(ps,n)
    target={rot(n,d) for d in range(n)} if n!=5 else {tuple((a*i+b)%5 for i in range(5)) for a in range(1,5) for b in range(5)}
    assert actual==target
    print('original small',n,len(ps),len(actual))
A72_7=[(3,5,2,6,4,0,1),(5,3,1,6,4,2,0),(3,6,4,1,5,0,2),(5,6,1,3,0,4,2)]
assert all(map(add,A72_7))
assert word(dict(zip('abcd',A72_7)),'abcd')==(1,0,2,3,4,5,6)
for p in [(4,5,6,8,1,7,3,0,2),(5,6,4,7,9,10,8,1,3,0,2),(6,7,5,8,10,11,12,2,9,1,3,4,0)]:
    assert add(p)
    assert sum(x>y for i,x in enumerate(p) for y in p[i+1:])%2==1
p=(2,3,4,0,1);q=(2,4,1,3,0)
assert mul(q,inv(p))==(3,0,2,4,1)
sigma=local(15,0,inv(mul(q,inv(p))));tau=local(15,4,inv(mul(q,inv(p))))
assert comm(sigma,tau)==local(15,3,(2,0,1))

# New A55 construction: finite tail certificates plus uniform algebra.
R=[(2,3,4,0,1),(2,3,5,0,4,1),(2,3,1,6,4,5,0),(2,7,1,3,0,5,6,4),(2,7,1,3,0,5,8,6,4)]
for s,r in enumerate(R):
    assert sorted(r)==list(range(5+s))
    assert sorted([i+x-2 for i,x in enumerate(r)]+[2*i+3 for i in range(s)])==list(range(5+2*s))
    assert power(r,35)==tuple(range(len(r)))
assert add(p) and add(q) and power(p,35)==tuple(range(5))
assert power(q,35*3)==q

def pair(n):
    t=n//2;L,s=5*((t-2)//5),(t-2)%5;d=L+s
    assert n==2*L+5+2*s and L>=5
    F=list(range(n))
    for j in range(L//5):
        u=q if j==0 else p
        F[5*j:5*j+5]=[5*j+x for x in u]
        e=L+5+s+5*j
        F[e:e+5]=[e+x for x in p]
    F[L:L+5+s]=[L+x for x in R[s]]
    return rot(n,t),mul(rot(n,d),tuple(F))

for n in range(15,1002,2):
    a,b=pair(n);t=n//2;L,s=5*((t-2)//5),(t-2)%5;d=L+s
    assert add(a) and add(b)
    C=power(power(a,2),n-1);assert C==rot(n,1)
    Q=power(mul(rot(n,-d),b),105);assert Q==local(n,0,q)
    A=comm(Q,local(n,4,q)); assert A==local(n,0,(6,1,2,3,0,5,4))
    B=mul(rot(n,2),mul(inv(A),rot(n,-2)))
    D=comm(A,B)
    T=mul(rot(n,-4),mul(D,rot(n,4)))
    assert mul(T,Q)==local(n,1,(1,0))
print('large companion 494 odd orders 15..1001: all PASS')

p7=(3,6,2,5,1,4,0);q7=(3,4,6,1,5,2,0)
assert add(p7) and add(q7)
gs={'a':p7,'b':q7,'A':power(p7,5),'B':power(q7,6)}
assert gs['A']==inv(p7) and gs['B']==inv(q7)
assert word(gs,'BAbbaB')==rot(7,1) and word(gs,'aababbabab')==local(7,1,(1,0))
for n,p,o,w in [(9,(4,5,6,8,1,7,3,0,2),20,'cpppCPccpcc'),(11,(5,6,4,9,10,3,7,8,1,2,0),28,'pppCPcPcpppCCP'),(13,(6,7,10,11,3,4,12,8,9,2,0,5,1),36,'PcpCPCPPCCpCPc')]:
    assert add(p) and add(rot(n,n//2)) and power(p,o-1)==inv(p)
    assert word({'c':rot(n,1),'C':rot(n,-1),'p':p,'P':power(p,o-1)},w)==local(n,1,(1,0))
print('all small companion certificates PASS')
