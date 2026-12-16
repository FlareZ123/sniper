#!/usr/bin/env python3
"""Independent forward signed-column certificate for FK Q6.5, e=5,7,9,11,13.
All GF(2) path multiplicities are computed exactly; no external inputs.
"""
from collections import defaultdict
from itertools import product
import sys
E=int(sys.argv[1]) if len(sys.argv)>1 else 13
WIDTH=5
OFF=8
LOW=sum(1<<(WIDTH*i) for i in range(E))
MASK=(1<<(WIDTH*E))-1

def require(b,msg):
    if not b: raise AssertionError(msg)

def encode(x):
    require(len(x)==E and all(-8<=a<=7 for a in x),('encode',x))
    return sum((a+OFF)<<(WIDTH*i) for i,a in enumerate(x))

def rotate(x):
    return ((x<<WIDTH)&MASK)|(x>>(WIDTH*(E-1)))

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def mul(f,g):
    out=set()
    for a,b in product(f,g):
        c=add(a,b)
        if c in out: out.remove(c)
        else: out.add(c)
    return out

def unit(i): return tuple(int(i==j) for j in range(E))
def scale(a,s): return tuple(x*s for x in a)
def shift(a,j): return a[-j:]+a[:-j] if j else a

def poly():
    # Construct P from x=L(z), P=z+(x^2+zx) z^(q^2-2q)
    # +(x+z)(x+z+z^q) z^(q^3-2q^2).
    # Laurent exponent vectors represent the actual nonnegative exponent.
    u=list(map(unit,range(E)))
    L={u[j] for j in range(1,E-1,2)}
    a=add(u[2],scale(u[1],-2)); b=add(u[3],scale(u[2],-2))
    return {u[0]} ^ mul(mul(L,L^{u[0]}),{a}) ^ mul(mul(L^{u[0]},L^{u[0],u[1]}),{b})

P=poly()

def support(j,trace):
    a,b=j
    require(0<=a<b<E-1 or 0<=b<a<E-1, ("mask",j))
    s=mul({shift(v,a) for v in P},{shift(v,b) for v in P})
    if trace: s=mul(s,{unit(i) for i in range(E)})
    require(all(sum(v)==2+trace and min(v)>=-4 and max(v)<=7 for v in s),'support bound')
    return s

class Transition:
    def __init__(self,j,trace):
        self.s=support(j,trace)
        self.groups=defaultdict(list)
        for m in self.s:
            x=encode(m); self.groups[x&LOW].append(x)
        self.cache={}
    def targets(self,c):
        if c not in self.cache:
            self.cache[c]=tuple((c+m)>>1 for m in self.groups.get(c&LOW,()))
        return self.cache[c]
    def step(self,D):
        R={}
        for c,tag in D.items():
            for d in self.targets(c): R[d]=R.get(d,0)^tag
        return {c:t for c,t in R.items() if t}
    def image(self,S):
        return {d for c in S for d in self.targets(c)}

def boundary(T,trace,prune):
    lo=[min(v[j] for v in T.s) for j in range(E)]
    hi=[max(v[j] for v in T.s) for j in range(E)]
    a=[sum(lo[j:]) for j in range(E+1)]
    b=[sum(hi[j:]) for j in range(E+1)]
    def rec(j,w,c):
        if j==E:
            if w==0: yield c
            return
        for x in range(max(lo[j],w-b[j+1]),min(hi[j],w-a[j+1])+1):
            yield from rec(j+1,w-x,c|((x+OFF)<<(WIDTH*j)))
    S=set(rec(0,2+trace,0)); print('box',trace,len(S),flush=True)
    for _ in range(prune):
        S=T.image(S)
    return sorted(S)

BOUNDARY=[((10,11),(4,5),(6,8),(6,8),(7,11))]
TAIL=[((10,11),(4,5),(6,8),(6,8),(7,10)),((4,5),(6,8),(6,8),(7,11),(10,11))]
P0=0x39e2e989eba0
P1=0x5d39dde4fd500c1fd00

def make(trace,prefixes,prune):
    maps={j:Transition(j,trace) for j in {(0,1)}|{j for seq in prefixes for j in seq}}
    T=maps[(0,1)]
    V=boundary(T,trace,prune)
    D0={rotate(c):1<<i for i,c in enumerate(V)}
    D={}
    for seq in prefixes:
        F=D0
        for j in seq: F=maps[j].step(F)
        for c,t in F.items(): D[c]=D.get(c,0)^t
    D={c:t for c,t in D.items() if t}
    print('boundary/prefix',trace,len(V),len(D),flush=True)
    return T,V,D

def value(D,V):
    return sum((D.get(c,0)>>j)&1 for j,c in enumerate(V))&1

def rem(a,b):
    while a.bit_length()>=b.bit_length(): a^=b<<(a.bit_length()-b.bit_length())
    return a

def cert(prefixes,prune,start,count,polys=None):
    require(start>=prune+5,"safe pruning")
    vals=[]
    for trace in (0,1):
        T,V,D=make(trace,prefixes,prune)
        for i in range(start):
            D=T.step(D)
            if i%5==4: print('step',trace,i+1,len(D),flush=True)
        val=[]; R={}; p=polys[trace] if polys else 0
        for j in range(max(count,p.bit_length())):
            if j<count: val.append(value(D,V))
            if p>>j&1:
                for c,t in D.items(): R[c]=R.get(c,0)^t
            if j%10==0: print('vector',trace,j,len(D),flush=True)
            D=T.step(D)
        if p:
            nonzero=sum(bool(x) for x in R.values());print('forward annihilator residual',trace,nonzero,flush=True)
            require(not nonzero,('forward recurrence failed',trace,nonzero))
        vals.append(val)
    both=[a^b for a,b in zip(*vals)];print('combined',both,flush=True);return both

def masks(s): return tuple(tuple(map(int,x)) for x in s.split())

P5=[masks(s) for s in "01 02;01 03;01 12;01 13;01 23;02 01;02 02;02 13;02 23;03 01;03 12;03 23;13 02;13 12".split(';')]
P7=[masks('02 23')]
P9=[masks('47 46')]
P11=[masks(s) for s in "89 57 49 47;46 59 78 57;46 56 89 78;49 48 78 67;67 45 48 59;45 67 78 69;58 48 69 45;46 89 56 67;79 56 49 89;68 47 79 59;59 45 79 57;56 49 49 68;46 49 57 79;67 48 59 89;45 69 58 68".split(';')]

if __name__=='__main__':
    if E==5 or E==7:
        prefixes,p0,p1=(P5,0x7fbc7a5928c800,0xd2cafa4ab0a53d80000) if E==5 else (P7,0xdeb726e1eb6520000,0xa22579e051cb7ea841f3e0000000)
        require(rem(p1,p0)==0 and rem(p1,3)==0,'common recurrence')
        require(all(cert(prefixes,0,5,p1.bit_length()-1,(p0,p1))),'uniform tail')
    elif E==9:
        p0,p1=0x1cf174c4f5d,0x5d39dde4fd500c1fd
        require(rem(p1,p0)==0 and rem(p1,9)==0,'common recurrence')
        require(cert(P9,2,7,1)==[1],'k=9')
        v=cert(P9,6,11,p1.bit_length()-1,(p0,p1))
        require(v==[[1,0,1][(i+13)%3] for i in range(len(v))],'period3')
    elif E==11:
        p0,p1=0x39e2e989eba0,0x5d39dde4fd500c1fd00
        require(rem(p1,p0)==0 and rem(p1,3)==0,'constant recurrence')
        require(cert(P11,2,7,1)==[1],'k=11')
        v=cert(P11,6,11,p1.bit_length()-1,(p0,p1))
        require(all(v),'constant tail')
    elif E==13:
        require(rem(P1,P0)==0 and rem(P1,3)==0,'common recurrence')
        require(cert(BOUNDARY,3,8,1)==[1],'boundary witness')
        require(all(cert(TAIL,5,10,74,(P0,P1))),'uniform tail from k=15')
    else: raise ValueError(E)
    print('PASS degree',E,flush=True)
