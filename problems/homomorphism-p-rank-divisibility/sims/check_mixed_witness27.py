"""Exact bivariate mixed-label coefficient; no floating point or target enumeration."""
from itertools import product
from collections import Counter
from math import comb
V=list(product(range(3),repeat=3))
O=(0,0,0)
e=[(1,0,0),(0,1,0),(0,0,1)]
def add(a,b): return tuple((x+y)%3 for x,y in zip(a,b))
def mul(k,a): return tuple(k*x%3 for x in a)
def det(a,b,c):
    return (a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]))%3
lines=[x for x in V if x!=O and next(i for i in x if i)==1]
def wt(x):
    return (0,1) if x==O else (2,0) if x in e[:2] else (3,0) if x==e[2] else (1,0)
def expadd(a,b): return tuple(x+y for x,y in zip(a,b))
S={u:Counter(wt(mul(z,u)) for z in range(3)) for u in lines}
T={w:Counter(expadd(wt(add(x,mul(z,w))),wt(x)) for x in V for z in range(3)) for w in lines}
C=Counter()
bases=0
for u,v,w in product(lines,repeat=3):
    if det(u,v,w):
        bases+=1
        for (i,s),(j,t),(k,h) in product(S[u].items(),S[v].items(),T[w].items()):
            C[expadd(expadd(i,j),k)]+=8*s*t*h
assert len(lines)==13 and bases==1404
assert len(C)==24
shift=Counter()
for (i,j),c in C.items():
    for k,l in product(range(i+1),range(j+1)):
        if k+l<5: shift[k,l]+=c*comb(i,k)*comb(j,l)*3**(k+l)
assert {ij:c%243 for ij,c in shift.items() if c%243}=={(4,0):162}
value=sum(c*7**i for (i,j),c in C.items())
assert value==2522879097120 and value%243==162
assert 1+27+3*25==103 and 26+3*24+4==102
print("PASS",len(lines),bases,len(C),value, "Taylor residue", {(4,0):162})
print("Polynomial coefficients:",sorted(C.items()))
