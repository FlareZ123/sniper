#!/usr/bin/env python3
"""Exact diagnostics for the parity-coboundary length-seven obstruction.
The proof is analytic. All span arithmetic is doubled integer arithmetic.
"""
from itertools import product, permutations, combinations
from collections import Counter
from functools import lru_cache
import random

# An ordered pair is L iff both letters ordinary and it is 12,21 or descending 11.
def cat(v,A,B):
    if v in (A,B): return -1
    return 0 if v<A else 1 if v<B else 2

def state(a,b,A,B):
    x,y=cat(a,A,B),cat(b,A,B)
    return (x,y) in ((1,2),(2,1)) or (x==y==1 and a>b)

def q(a,b,A,B):
    x,y=cat(a,A,B),cat(b,A,B)
    return (x==y==0 and a>b) or (x==y==2 and a<b)

def event(e,A,B):
    a,b,c=e
    return state(a,b,A,B)!=state(b,c,A,B)

# For 012,021,120,210, exactly one ordinary letter from each category.
# For 221 or 122 with ascending cat-2 pair, use the open threshold interval.
def phi(e,v,A,B):
    a,b,c=e; cs=tuple(cat(t,A,B) for t in e)
    if cs in ((0,1,2),(0,2,1),(1,2,0),(2,1,0)):
        u=e[cs.index(0)]; h=e[cs.index(2)]
        return (v<A and v<u) or (v>B and v<h)
    if cs==(2,2,1) and a<b: return a<v<b
    if cs==(1,2,2) and b<c: return b<v<c
    return False

def W(e,p,A,B):
    a,b=p
    return int(q(a,b,A,B)^phi(e,a,A,B)^phi(e,b,A,B))

def direct(w):
    if len(w)<2 or w[0]>w[-1]:return 0
    A,B=w[0],w[-1]
    E=[tuple(w[i:i+3])for i in range(len(w)-2)if event(w[i:i+3],A,B)]
    P=[tuple(w[i:i+2])for i in range(len(w)-1)]
    assert len(E)%2==0
    Q=sum(q(*p,A,B)for p in P)%2
    out=0
    for e in E:
        s=sum(W(e,p,A,B)for p in P)
        assert s%2==Q
        out+=s
    assert out%2==0
    return out

# Literal expression on selected unions of endpoints, a consecutive triple and pair.
CONFIG={}
for k in range(2,8):
    CONFIG[k]=[]
    for i,j in product(range(k-2),range(k-1)):
        if {0,k-1,*range(i,i+3),*range(j,j+2)}==set(range(k)):
            CONFIG[k].append((i,j,{i,i+1,j}))

def order_type(w):
    ranks={v:i for i,v in enumerate(sorted(w))}
    return tuple(ranks[v]for v in w)

@lru_cache(None)
def twice_coeff(p,i,j):
    A,B=p[0],p[-1]; e=p[i:i+3]; pair=p[j:j+2]
    return W(e,pair,A,B) if A<B and event(e,A,B)else 0

def literal(w):
    if len(w)<2:return 0
    n=len(w);out=0
    for k in range(2,min(7,n)+1):
        for mid in combinations(range(1,n-1),k-2):
            inds=(0,*mid,n-1)
            actual={i for i in range(k-1)if inds[i]+1==inds[i+1]}
            p=order_type([w[i]for i in inds])
            for i,j,req in CONFIG[k]:
                if req<=actual:out+=twice_coeff(p,i,j)
    return out

# Fine band integer centers, then distinct values (center, -position).
# The right bands in cats 0,2 are -6,-2,12,16,20. A=0,B=10.
# Left thresholds: -4 in cat0; 14,18 in cat2. No left letter in a right band.
# Padding: -8 (cat0), 5 (cat1),22 (cat2); 7,3 distinguish descending 11.
E={0:(-8,7,3),2:(-4,5,18),3:(-4,14,5),1:(14,18,5)}
D={0:(7,3,-8),2:(5,18,-4),3:(14,5,-4),1:(5,14,18)}

def left_period(H,x,z):
    # All connectors and padding are fixed or depend on only one label.
    a=E[x];b=D[z]
    padR=[-8,22]*H;padL=[5,22]*H
    pre=[-8]if a[0]>10 else [] # R pad ends in cat2
    postE=[22]if 0<a[-1]<10 else [] # L pad starts in cat1
    preD=[5]if b[0]>10 else [] # L pad ends in cat2
    postD=[22]if b[-1]<0 else [] # R pad starts in cat0
    return padR+pre+list(a)+postE+padL+preD+list(b)+postD+padR

def right_period(H,y):
    # Group 0: {-2,20}; group1:{-6,12}; group2:{16}.
    # Long decreasing runs in each cat2 band. End at 20 to close cycle.
    a,b,c=y
    return [20]*H+[-2]+([-6]if a else [])+[12]*H+([-6]if not b else [])+[16]*H+([-2]if not c else [])+[20]*H

def assemble(parts):
    bands=sum((list(p)for p in parts),[])
    return bands,[(t,-i)for i,t in enumerate(bands)]

def fixture(H,x,z,y,m,n):
    pad=[-8,22]*H;L=left_period(H,x,z);R=right_period(H,y)
    bands,vals=assemble([pad]+[L]*m+[R]*n+[pad]);A=(0,0);B=(10,0)
    return [A]+vals+[B],len(pad),len(L),len(R)

def feat(j,x):
    a,b=divmod(x,2);return (a,b,a^b)[j]

def twice_k(x,z,y):return sum(feat(j,u)!=y[j]for u in (x,z)for j in range(3))

def check_locality(H,dmax):
    # Independent reference: split start counts into fixed guard vs zone
    # tables via mixed differences for every local type, including variable lengths.
    count=0
    for make,domains in ((lambda x:left_period(H,*x),(range(4),range(4))),
                         (lambda y:right_period(H,y),(range(2),)*3)):
        choices=list(product(*domains))
        for d in range(1,dmax+1):
            C={}
            for a in choices:
                P=make(a);bands,vals=assemble([P,P,P]);N=len(P)
                C[a]=Counter((tuple(bands[i:i+d]),order_type(vals[i:i+d]))for i in range(N,2*N))
            # Exact additive separation. Nonnegativity via guard-start proof;
            # check it independently via subtracting each variable's minimum.
            types=set().union(*(set(c)for c in C.values()));base=choices[0]
            for t in types:
                h=C[base][t]
                ds=[]
                for j,dom in enumerate(domains):
                    row=[]
                    for v in dom:
                        a=list(base);a[j]=v;row.append(C[tuple(a)][t]-h)
                    ds.append(row)
                assert h+sum(min(row)for row in ds)>=0
                for a in choices:assert C[a][t]==h+sum(ds[j][v]for j,v in enumerate(a))
                count+=1
    return count

def main():
    H=8;assign=fixtures=deletions=events=right_pair_checks=0
    for x,z,*ys in product(range(4),range(4),range(2),range(2),range(2)):
        y=tuple(ys);K=twice_k(x,z,y);assert K%2==0;assign+=1
        # All events and exact right-pair totals for one or two periods.
        for m,n in ((0,0),(1,0),(0,1),(1,1),(2,1),(1,2),(2,2)):
            w,p,L,R=fixture(H,x,z,y,m,n);A,B=w[0],w[-1]
            lstart=1+p;lstop=lstart+m*L;rstop=lstop+n*R
            Ev=[w[i:i+3]for i in range(len(w)-2)if event(w[i:i+3],A,B)]
            assert len(Ev)==2*m;events+=len(Ev)
            assert [tuple(t[0]for t in e)for e in Ev]==[E[x],D[z]]*m
            for i,e in enumerate(Ev):
                u=x if i%2==0 else z
                s=sum(W(e,w[j:j+2],A,B)for j in range(lstop,rstop-1))
                assert s==n*sum(feat(j,u)!=y[j]for j in range(3)),(x,z,y,m,n,i,s)
                right_pair_checks+=1
            # Exact internal-side pair preservation and mixed difference error:
            # each of 2m events changes at most four seam pair terms. In fact
            # all left events remain; right-only spans vanish.
            d=direct(w);dl=direct(fixture(H,x,z,y,m,0)[0]);dr=direct(fixture(H,x,z,y,0,n)[0])
            assert dr==0
            assert abs(d-dl-m*n*K)<=4*m
            fixtures+=1
            if m and n:
                onlyL=w[:lstop]+w[rstop:];onlyR=w[:lstart]+w[lstop:]
                assert order_type(onlyL)==order_type(fixture(H,x,z,y,m,0)[0])
                assert order_type(onlyR)==order_type(fixture(H,x,z,y,0,n)[0]);deletions+=2
    rng=random.Random(4107);checks=positive=0
    for n in range(2,7):
        for w in permutations(range(n)):
            a=direct(w);assert a==literal(w);checks+=1;positive+=a>0
    for n in range(7,15):
        for _ in range(60):
            w=list(range(n));rng.shuffle(w);a=direct(w);assert a==literal(w);checks+=1;positive+=a>0
    # Explicit disjoint 4-block tuple: anchors 0,10; E0=(-8,7,3), q=1 cat2 ascending.
    p=order_type([0,-8,7,3,12,16,10]);assert twice_coeff(p,1,4)==1
    print('PASS',assign,'Boolean assignments;',fixtures,'fixture spans;',events,'literal events;',right_pair_checks,'right-pair sums;',deletions,'deletions;')
    print(checks,'literal span comparisons (',positive,'positive );',check_locality(H,6),'additive nonnegative local types;')
    print(sum(map(len,CONFIG.values())),'union configurations; explicit positive length-seven four-block coefficient')
if __name__=='__main__':main()
