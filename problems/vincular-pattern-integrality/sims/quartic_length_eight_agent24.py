#!/usr/bin/env python3
"""Exact diagnostics for the two-anchor length-eight obstruction (Agent24)."""
from collections import deque
from itertools import combinations, product
from random import Random

# Root 0, left cycle 0-1-2-3-0, right cycle 0-4-5-6-0.
STATE = {(0,0):0,(0,2):1,(2,2):2,(2,0):3,
         (0,1):4,(1,2):4,(2,1):4,(1,1):5,(1,0):6}
EDGES = {0:[(1,0,0),(4,1,0)],1:[(2,0,1)],2:[(3,0,2)],3:[(0,0,3)],
         4:[(5,1,1)],5:[(6,1,2)],6:[(0,1,3)]}
PATH = {}
for a in range(7):
    seen={a:()}; queue=deque([a])
    while queue:
        u=queue.popleft()
        for v,side,i in EDGES[u]:
            if v not in seen:
                seen[v]=seen[u]+((side,i),); queue.append(v)
    assert len(seen)==7
    PATH.update({(a,b):p for b,p in seen.items()})
# x=(a,b,c,d), y=(p,q,r,s). True means equality is a violation.
V={(0,2):0,(2,2):0,(2,0):0,(0,0):1,
   (1,3):0,(3,3):0,(3,1):0,(1,1):1}

def K2(x,y):
    return sum(x[i]^y[j]^s for (i,j),s in V.items())

def triple(w, i):
    """List (side, edge, bit) of the path assigned to selected consecutive triple."""
    N=len(w); A,B=w[0],w[-1]
    def cat(j):
        return None if j in (0,N-1) else int(w[j]>A)+int(w[j]>B)
    def state(j):
        a,b=cat(j),cat(j+1)
        return 0 if a is None or b is None else STATE[a,b]
    bit=0
    for j in (i,i+1):
        a,b=cat(j),cat(j+1)
        if a is not None and a==b:
            bit=int(w[j]>w[j+1]);break
    return tuple((side,k,bit) for side,k in PATH[state(i),state(i+1)])

def contribution(t,u):
    return sum((b^c^V[i,j]) for side,i,b in t if side==0
               for side2,j,c in u if side2==1 and (i,j) in V)

def direct(w):
    if len(w)<3 or w[0]>w[-1]: return 0
    C=[[[0,0] for _ in range(4)] for _ in range(2)]
    for i in range(len(w)-2):
        for side,k,b in triple(w,i): C[side][k][b]+=1
    for side in range(2): assert len({sum(r) for r in C[side]})==1
    return sum(C[0][i][b]*C[1][j][c]*(b^c^s)
               for (i,j),s in V.items() for b,c in product(range(2),repeat=2))

def selected_union(w):
    """Literal selected-position expansion of twice the span statistic."""
    N=len(w)
    if N<3 or w[0]>w[-1]:return 0
    ans=0
    for q in range(3,min(8,N)+1):
        for inside in combinations(range(1,N-1),q-2):
            pos=(0,)+inside+(N-1,); z=tuple(w[i] for i in pos)
            triples=[i for i in range(q-2) if pos[i+2]==pos[i]+2]
            for i,j in product(triples,repeat=2):
                if {0,q-1,*range(i,i+3),*range(j,j+3)}==set(range(q)):
                    ans+=contribution(triple(z,i),triple(z,j))
    return ans

def period(side,H):
    if side==0:
        cats=[0]*H+[2]*H+[0]*H
        marks=[H-2,H,2*H-2,2*H]
    else:
        cats=[0]*H+[1,2]*H+[1]*(H+1)+[0]*H
        marks=[H-2,3*H,4*H-1,4*H+1]
    assert all(cats[i]==cats[i+1] for i in marks)
    return cats,marks

def values(cats,marks):
    """Ordinary values; 0/1/2 categories are below/between/above anchors."""
    N=len(cats); A=N+1; B=2*N+2; base=[0,A,B]
    used=[0,0,0]; w=[]
    for c in cats:
        used[c]+=1;w.append(base[c]+used[c])
    for i in marks:w[i],w[i+1]=w[i+1],w[i]
    return [A]+w+[B]

def fixture(H,m,n,x,y):
    cats=[0]*H; marks=[]
    for side,num,bits in [(0,m,x),(1,n,y)]:
        P,M=period(side,H)
        for _ in range(num):
            marks += [len(cats)+i for i,b in zip(M,bits) if b]
            cats+=P
    cats += [0]*H
    return values(cats,marks)

def ranktype(w):
    return tuple(sum(y<x for y in w) for x in w)

def windows(side,H,d):
    cats,M=period(side,H); N=len(cats)
    groups=[(0,1),(2,3)] if side==0 else [(0,),(1,),(2,3)]
    bits=list(product(range(2),repeat=4))
    types=[]
    for x in bits:
        marks=[i+k*N for k in range(2) for i,b in zip(M,x) if b]
        w=values(cats*2,marks)[1:-1]
        types.append([(tuple((cats*2)[j:j+d]),ranktype(w[j:j+d])) for j in range(N)])
    for j in range(N):
        for group in groups:
            cache={}
            for x,t in zip(bits,types):
                key=tuple(x[i] for i in group)
                if key in cache and cache[key]!=t[j]:break
                cache[key]=t[j]
            else:break
        else:raise AssertionError((side,H,d,j))
    return N

if __name__=='__main__':
    rng=Random(2408); bits=list(product(range(2),repeat=4)); Kcases=0; fixtures=0
    for x,y in product(bits,repeat=2):
        k=K2(x,y);assert k in (2,4,6);Kcases+=1
        for m,n in [(0,1),(1,0),(1,1),(2,1),(1,2),(2,3)]:
            w=fixture(9,m,n,x,y); assert direct(w)==m*n*k;fixtures+=1
    literal=0;positive=0
    for N in range(3,12):
        for _ in range(100):
            w=list(range(N));rng.shuffle(w)
            a=direct(w);assert a%2==0;assert a==selected_union(w)
            literal+=1;positive+=bool(a)
    win=sum(windows(side,14,d) for side in (0,1) for d in range(1,9))
    print(f'PASS {Kcases} Boolean assignments, {fixtures} fixture spans, '
          f'{literal} literal union identities ({positive} positive), {win} grouped cyclic-window positions (16 bit assignments each)')
