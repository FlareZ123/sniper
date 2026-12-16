#!/usr/bin/env python3
"""Exact all-length certificates for mixed shift-zero hexagon stack.
Pure Python; no solver, floating-point arithmetic, or external dependencies.
Each local piece is (source, target, ring edges, incoming matching pair).
Source/target -1 denotes birth/closure. Pair IDs: 01,02,12 -> 0,1,2.
The 12-vector records 6 ring counts, 3 matching counts, 3 frontier-pair counts.
"""
from itertools import product
I=(0,1,3); O=(2,4,5); P=((0,1),(0,2),(1,2))

def arcs(a,b):
    for d in (-1,1):
        vs=[a]; rs=[]
        while vs[-1]!=b:
            v=vs[-1]; rs.append((v-1)%6 if d==-1 else v); vs.append((v+d)%6)
        yield tuple(vs),tuple(sorted(rs))

def piece(p,q,rs): return (p,q,tuple(sorted(rs)))

def vector(t):
    p,_,rs=t; v=[rs.count(i) for i in range(6)]+[0]*6
    if p>=0:
        for i in P[p]:v[6+i]+=1
        v[9+p]+=1
    return tuple(v)

def length(t):return len(t[2])+2*(t[0]>=0)

def total(path):return tuple(sum(vector(t)[i] for t in path) for i in range(12))

def local():
    B=[]; C=[]; T=[]
    for p,(i,j) in enumerate(P):
        B.extend(piece(-1,p,rs) for _,rs in arcs(O[i],O[j]))
        C.extend(piece(p,-1,rs) for _,rs in arcs(I[i],I[j]))
        for q,(k,l) in enumerate(P):
            for a,b in [(k,l),(l,k)]:
                for vs,rs in arcs(I[i],O[a]):
                    for vs2,rs2 in arcs(I[j],O[b]):
                        if not(set(vs)&set(vs2)):T.append(piece(p,q,rs+rs2))
    return B,C,T
B,C,T=local(); self_loop=piece(1,1,(2,5)); U=[t for t in T if t!=self_loop]
assert (len(B),len(C),len(T),len(U))==(6,6,13,12)

def prices(k,r):
    if r==0:return (k-3,k-3,2,k-2,k-3,2*k-7,1-k,4-k,2-k,0,0,0)
    if r==1:return (k-3,k-2,2,k-2,k-3,2*k-6,1-k,4-k,1-k,0,0,0)
    return (k-2,k-2,2,k-2,k-2,2*k-6,1-k,3-k,1-k,0,0,0)

def cost(path,k,r):return sum(x*y for x,y in zip(prices(k,r),total(path)))

def simple_paths(a,b,seen=None):
    if seen is None:seen={a}
    if a==b:yield ();return
    for t in U:
        if t[0]==a and t[1] not in seen:
            for tail in simple_paths(t[1],b,seen|{t[1]}):yield (t,)+tail

def affine(path,r):
    b=cost(path,0,r);return cost(path,1,r)-b,b

def ceil4(x):return (x+3)//4

# Symbolic dual: for any k>=5, all paths of length <=4k+r have cost>=0.
for r in range(4):
    cycles=0;skeletons=0;marked=0
    for t in U:
        for tail in simple_paths(t[1],t[0]):
            a,b=affine((t,)+tail,r);assert a>=0 and 5*a+b>=0;cycles+=1
    for birth,close in product(B,C):
        for path in simple_paths(birth[1],close[0]):
            seq=(birth,)+path+(close,);d=ceil4(sum(map(length,seq))-r);k0=max(5,d)
            a,b=affine(seq,r);assert a>=0 and a*k0+b>=0;skeletons+=1
        for x,y in product(simple_paths(birth[1],1),simple_paths(1,close[0])):
            seq=(birth,)+x+y+(close,);d=ceil4(sum(map(length,seq))-r);k0=max(5,d)
            a,b=affine(seq,r);assert a>=2 and (a-2)*k0+b+2*d>=0;marked+=1
    assert cost((self_loop,),5,r)==cost((self_loop,),6,r)==-2
    a=prices(5,r);assert all(x>=0 for x in a[:6]) and all(x<=0 for x in a[6:9])
    print('dual residue',r,cycles,skeletons,marked,'symbolic PASS')

# Three parametric long shapes and short shape, translated at every level.
def birth(p,rs):return piece(-1,p,rs)
def close(p,rs):return piece(p,-1,rs)
def move(p,q,rs):return piece(p,q,rs)
s=birth(2,(4,));f=close(0,(0,));u=move(2,0,(1,3));v=move(0,1,(1,5));z=move(1,2,(3,5))
g=move(2,1,(0,2,5));h=move(1,0,(2,4,5))
S=(s,u,f)
# Templates (fixed prefix, number k-offset of cheap loops, fixed suffix).
A=((birth(1,(2,3,4)),),2,(close(1,(0,1,2)),))
B0=((s,g),4,(h,f))
C0=((s,u,v),5,(z,u,f))
B1=((s,u,v),4,(h,f))
C1=((s,g),4,(z,u,f))
A2=((birth(0,(2,3)),v),3,(move(1,0,(0,1,3)),f))
C2=((s,move(2,1,(1,3,4))),3,(z,close(2,(1,2))))

def templates(r):return (A,B0,C0) if r==0 else (A,B1,C1) if r==1 else (A2,((s,g),3,(h,f)),C2)

def checkword(w):
    assert w[0] in B and w[-1] in C and all(t in T for t in w[1:-1])
    assert all(t[1]==u[0] for t,u in zip(w,w[1:]))

def counts(k,r):
    D=3*k-7+min(r,2); W=[S]
    for x,a,y in templates(r):W.append(x+(self_loop,)*(k-a)+y)
    for w in W:checkword(w);assert sum(map(length,w))<=4*k+r
    v=[(D-4)*x+sum(total(w)[i] for w in W[1:]) for i,x in enumerate(total(S))]
    assert v==[D]*6+[2*(D-1)]*3+[D-1]*3
    assert sum(prices(k,r)[:6])==2*(D-1) and sum(prices(k,r)[6:9])==-D
    return v
# All count and length identities are affine in k>=5, checked at two points.
for r in range(4):
    counts(5,r); counts(6,r)
    for k in range(7,101):counts(k,r)
    print('primal residue',r,'affine identities PASS')
