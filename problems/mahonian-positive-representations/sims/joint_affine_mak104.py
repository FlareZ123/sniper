#!/usr/bin/env python3
"""Exact simultaneous MAK rank and one-pivot joint insertion census; stdlib only."""
from itertools import permutations, product, combinations_with_replacement
from collections import Counter, defaultdict
from functools import lru_cache
from math import factorial, prod

P = list(permutations(range(3)))
PI = {p:i for i,p in enumerate(P)}
def std(w):
    return tuple(sum(y<x for y in w) for x in w)
def t3(a,b,c):
    return PI[(int(a>b)+int(a>c),int(b>a)+int(b>c),int(c>a)+int(c>b))]
def mak(w):
    return sum(v+1+sum(v<x<u for x in w[i+2:])
               for i,(u,v) in enumerate(zip(w,w[1:])) if u>v)
def raw(w,broad):
    n=len(w); a,b=w[:2]; c,d=w[-2:]; v=[[0]*6 for _ in range(10)]
    v[0][t3(*w[:3])]=1; v[1][t3(*w[-3:])]=1
    for i in range(1,n-3): v[2][t3(*w[i:i+3])]+=1
    for j in range(1,n-1): v[3][t3(a,w[j],d)]+=1
    for j in range(2,n):
        v[4][t3(a,b,w[j])]+=1; v[5][t3(a,w[j-1],w[j])]+=1
    for j in range(n-2):
        v[6][t3(w[j],c,d)]+=1; v[7][t3(w[j],w[j+1],d)]+=1
    v[8][t3(a,b,d)]=1; v[9][t3(a,c,d)]=1
    return sum(v if broad else v[:8],[])+[int(a<d),int(a>d)]

def check_rank():
    for broad, target in [(False,[15,34,34]),(True,[15,38,40])]:
        basis=[]; piv=[]; ranks=[]
        for n in range(4,7):
            for w in permutations(range(n)):
                r=raw(w,broad)
                for p,z in zip(piv,basis):
                    if r[p]: r=[a-r[p]*b for a,b in zip(r,z)]
                if any(r):
                    p=next(i for i,a in enumerate(r) if abs(a)==1)
                    r=[a*r[p] for a in r]; piv.append(p); basis.append(r)
            ranks.append(len(piv))
        assert ranks==target
        print('unit-pivot ranks',broad,ranks)
    W=[('34152',1),('1243',-1),('2314',1),('3412',-1),('2341',1),
       ('12354',1),('13245',2),('14253',-1),('14523',1),('23145',-2),
       ('23451',-1),('23415',-1),('34125',1),('14235',-1)]
    total=[0]*68; base=0
    for s,k in W:
        w=tuple(int(c)-1 for c in s); a,p,c=w[0],w[1],w[-1]
        v=[0]*18; v[t3(a,p,c)]=1
        for y in w[2:-1]: v[6+t3(a,y,c)]+=1; v[12+t3(a,p,y)]+=1
        total=[x+k*y for x,y in zip(total,raw(w,False)+v)]
        base+=k*(mak(std(w[1:-1]))-mak(w))
    assert not any(total) and base==-1
    print('14-word narrow obstruction',base)

# Rational series specialization: a necessary filter only. Every surviving exact
# identity is checked independently by integer histograms on a rectangle.
MOD=2**61-1; q,l,h=17,137,251
Q=[pow(q,i,MOD) for i in range(6)]
def inv(a):
    b=pow(a%MOD,MOD-2,MOD); assert a*b%MOD==1; return b
LF=[inv(1-l*Q[s]) for s in range(3)]
HF=[inv(1-h*Q[s]) for s in range(3)]
TARGET=(LF[0]*HF[0]-(Q[2]+Q[3])*LF[1]*HF[1]+Q[5]*LF[2]*HF[2])*inv((1-q)**2)%MOD
H0=(1,2,2,1); HC=sum(a<<(3*i) for i,a in enumerate(H0))
def pairs(r):
    ts=[(c,a,b,Q[c]*prod(LF[s] for s in a)*prod(HF[s] for s in b)%MOD)
        for c in range(4) for a in combinations_with_replacement(range(3),r)
        for b in combinations_with_replacement(range(3),4-r)]
    out=[]
    for i,x in enumerate(ts):
        for y in ts[i:]:
            if x[0]==y[0] and H0[x[0]]<2: continue
            out.append(((1<<(3*x[0]))+(1<<(3*y[0])),(x[-1]+y[-1])%MOD,x[:-1],y[:-1]))
    return out

def comp(n,k):
    if k==1: yield(n,); return
    for i in range(n+1):
        for t in comp(n-i,k-1): yield(i,)+t
@lru_cache(None)
def hist(t,L,H):
    c,a,b=t; m=L+H+1; v=[0]*(2*m+2)
    for x in comp(L,len(a)):
        for y in comp(H,len(b)):
            v[c+sum(i*j for i,j in zip(a,x))+sum(i*j for i,j in zip(b,y))]+=1
    return tuple(v)
def target(m):
    v=[0]*(2*m+2)
    for i in range(m+1):
        for j in range(m+2): v[i+j]+=1
    return v

def census():
    p1,p2,p3=[pairs(r) for r in range(1,4)]
    assert list(map(len,(p1,p2,p3)))==[6330,9108,6330]
    d=defaultdict(list)
    for hc,s,*ts in p2: d[hc,s].append(ts)
    sol=[]
    for hc,s,*ts in p1:
        for hd,t,*us in p3:
            for vs in d.get((HC-hc-hd,(TARGET-s-t)%MOD),()):
                sol.append(tuple(ts+vs+us))
    assert len(sol)==132
    for L in range(9):
        for H in range(9):
            want=target(L+H+1)
            assert all(list(map(sum,zip(*(hist(t,L,H) for t in s))))==want for s in sol)
    def mult(a): return factorial(len(a))//prod(factorial(k) for k in Counter(a).values())
    count=sum(prod((1 if s[i]==s[i+1] else 2)*prod(mult(t[1])*mult(t[2]) for t in s[i:i+2])
                   for i in range(0,6,2)) for s in sol)
    assert count==10331712
    print('exact unordered skeletons',len(sol),'ordered unrestricted affine maps',count)
    return sol

# Chambers in increasing value order, a=0, p=1, c=2, y=3.
CH=[s for r in range(3) for s in permutations(range(3)) if s.index(1)==r]
MAP=[]
for s in CH:
    row=[]
    for j in range(4):
        t=s[:j]+(3,)+s[j:]; u=t.index(0); v=t.index(3)
        i=int(t.index(2)>min(u,v))+int(t.index(2)>max(u,v))
        k=int(t.index(1)>min(u,v))+int(t.index(1)>max(u,v))
        row.append(int(u>v)*9+3*i+k)
    MAP.append(row)

def additive(sol):
    mat=[]
    for a,b,c,d,e in product(range(3),repeat=5):
        v=(a,b,c,d,d+b-a,d+c-a,e,e+b-a,e+c-a)
        if all(0<=x<=2 for x in v): mat.append(v)
    assert len(mat)==87
    keys=defaultdict(set)
    for s in sol:
        for orient in product(*[[(s[i],s[i+1])] if s[i]==s[i+1] else [(s[i],s[i+1]),(s[i+1],s[i])] for i in range(0,6,2)]):
            ts=sum(orient,()); keys[tuple((a,b) for c,a,b in ts)].add(tuple(c for c,a,b in ts))
    out=[]
    for A,B in product(mat,repeat=2):
        v=A+B; S=tuple(tuple(v[i] for i in row) for row in MAP)
        key=tuple((tuple(sorted(s[:k//2+1])),tuple(sorted(s[k//2+1:]))) for k,s in enumerate(S))
        for cs in sorted(keys.get(key,())): out.append((S,cs))
    assert len(out)==len(set(out))==240 and len({s[0] for s in out})==102
    return out

def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def first_min(lows,lens,zero=False):
    for order in permutations(range(len(lows))):
        if zero and any(lows[order[0]]): continue
        if all(sub(lows[j],lows[i])==lens[i] for i,j in zip(order,order[1:])): return lows[order[0]]
    return None

def sequential(s,x):
    S,cs=s; z=2-x; mins=[]
    for p in [(x,1),(1,x)]:
        lows=[]
        for j in range(3):
            ch=p[:j]+(z,)+p[j:]; i=CH.index(ch); t=S[i]
            if abs(t[j]-t[j+1])!=1: return False
            lows.append((cs[i],)+t[:j]+(min(t[j],t[j+1]),)+t[j+2:])
        m=first_min(lows,[(1,1,0,0),(1,0,1,0),(1,0,0,1)])
        if m is None: return False
        mins.append(m)
    a,b=mins
    if abs(a[1]-a[2])!=1 or abs(b[2]-b[3])!=1: return False
    lo=[(a[0],min(a[1],a[2]),a[3]),(b[0],b[1],min(b[2],b[3]))]
    return first_min(lo,[(1,1,0),(1,0,1)],True) is not None

def independent(s):
    S,cs=s
    for o in [(0,2),(2,0)]:
        base=None
        for i,ch in enumerate(CH):
            if tuple(x for x in ch if x!=1)!=o: continue
            j=ch.index(1); v=S[i]
            if v[j]!=v[j+1]: return False
            key=(v[:j]+v[j+1:],cs[i]-v[j])
            if base is None: base=key
            elif base!=key: return False
    return True

if __name__=='__main__':
    check_rank(); out=additive(census()); counts=Counter((independent(s),sequential(s,0),sequential(s,2)) for s in out)
    assert counts=={(False,False,False):90,(True,False,False):60,(False,True,False):48,
                    (True,False,True):14,(True,True,False):14,(False,False,True):12,(True,True,True):2}
    print('240 additive joint maps; independent, left-first, right-first:',sorted(counts.items()))
    print('PASS')
