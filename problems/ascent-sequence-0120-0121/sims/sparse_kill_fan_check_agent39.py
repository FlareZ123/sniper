from fractions import Fraction as Q
from math import comb
from functools import lru_cache

rho, pi = Q(6,5), Q(24,5)
@lru_cache(None)
def cat(n): return comb(2*n,n)//(n+1)
@lru_cache(None)
def potential(st):
    p=Q(1)
    i=0
    while i<len(st):
        _, t=st[i]
        if t is None:
            p*=pi; i+=1
        else:
            j=i+1
            while j<len(st) and st[j][1]==t: j+=1
            assert j<len(st) and st[j][0]==t, st
            p*=rho**(j-i)*cat(j-i); i=j
    return p

def states(labels):
    if not labels:
        yield ();return
    for s in states(labels[1:]): yield ((labels[0],None),)+s
    for k in range(1,len(labels)):
        for s in states(labels[k:]): yield tuple((v,labels[k]) for v in labels[:k])+s

def step(st,x,y,fresh):
    killed=0; d={}
    for v,t in st:
        if x is not None and v<x:continue
        if v<y:
            if t is not None and t<y:
                killed+=1;continue
            d[v]=y
        else:d[v]=t
    if x in fresh:d[x]=y
    if y in fresh:d[y]=None
    return tuple(sorted(d.items())),killed

def ratios(st,fresh):
    old=[v for v,t in st]; choices=sorted(old+list(fresh));p=potential(st)
    ordinary=Q(0); total=Q(0)
    for i,y in enumerate(choices):
        if not fresh or fresh=={y}:
            s,k=step(st,None,y,fresh); total+=potential(s)/p
        for x in choices[:i]:
            if any(v>x and v!=y for v in fresh):continue
            s,k=step(st,x,y,fresh);a=potential(s)/p
            total+=a
            if k==0:ordinary+=a
    return ordinary,total

def run(nmax=7):
    count=0;mx=(Q(0),None);ma=(Q(0),None)
    for n in range(nmax+1):
        labels=tuple(3*i+2 for i in range(n));gaps=tuple(3*i+j for i in range(n+1) for j in (0,1))
        fs=[set(),*({v} for v in gaps),*({f,g} for f in gaps for g in gaps if f<g)]
        for st in states(labels):
            for fresh in fs:
                a,b=ratios(st,fresh);count+=1
                assert a<=Q(833,25),(a,st,fresh)
                assert b<=300,(b,st,fresh)
                if a>mx[0]:mx=(a,(st,fresh))
                if b>ma[0]:ma=(b,(st,fresh))
    print('configurations:',count,'max no-kill:',mx,'max all:',ma)
    for k in range(30):
        for r in range(1,30):
            b=lambda k,r:comb(2*k+r,k)
            assert b(k+1,r)==b(k,1)+sum(b(k,j) for j in range(1,r+2))
    print('capacity recurrence: PASS')
if __name__=='__main__':run()
