#!/usr/bin/env python3
"""Exact polarized thread decision and cyclic lift-obstruction tests over F2."""
from one_nonsurjective47 import *
from itertools import product

def segment(Ps,Bs,ps,qs,ts,r,d,s,t):
    """Cuts at s,t (cyclic distance 1..k), including s=t+k."""
    k=len(qs);ids=[i%k for i in range(s,t)];dims=[ts[ids[0]]]+[qs[i] for i in ids[1:]]
    off,cm=block_masks(dims)
    rows=tuple((a<<off[j])^(b<<off[j+1]) for j,i in enumerate(ids[:-1]) for a,b in zip(Ps[i] if j==0 else Ps[i] and tuple(v&((1<<qs[i])-1) for v in Ps[i]),Bs[i]))
    H=nullspace(rows,off[-1]);start=ids[0];end=ids[-1];gmask=((1<<ts[start])-1)^((1<<qs[start])-1)
    if any(rank(tuple(x&m for x in H))<d for m in cm) or rank(tuple(x&gmask for x in H))<d:return False
    P=Ps[end] if len(ids)==1 else tuple(a&((1<<qs[end])-1) for a in Ps[end]);rho=tuple(matvec(P,x>>off[-2]) for x in H)
    imB=columns(Bs[end],qs[t%k]);s0=r-(ps[end]+qs[t%k]-rank(Bs[end]))
    return rank(imB+rho)-rank(imB)>=max(0,d-s0)

def poly_polarized(As,Bs,ps,qs,r,d):
    if not d:return True
    k=len(qs);K,_=signed_kernel(As,Bs,qs);_,cm=block_masks(qs)
    if min(rank(tuple(x&m for x in K)) for m in cm)>=d:return True
    Ps,ts=map(tuple,zip(*(augment(A,p,q) for A,p,q in zip(As,ps,qs))))
    cuts=[i for i in range(k) if ts[i]-qs[i]>=d]
    for s in cuts:
        targets=[i for i in range(s+1,s+k+1) if i%k in cuts];reached={s}
        for t in targets:
            if any(segment(Ps,Bs,ps,qs,ts,r,d,a,t) for a in reached):reached.add(t)
        if s+k in reached:return True
    return False

def literal_polarized(As,Bs,ps,qs,r,d):
    if not d:return True
    k=len(qs);Ps,ts=map(tuple,zip(*(augment(A,p,q) for A,p,q in zip(As,ps,qs))))
    states=[]
    for q,t in zip(qs,ts):
        ss=[]
        for cols in product(range(1,1<<t),repeat=d):
            if rank(cols)!=d:continue
            ext=rank(tuple(x>>q for x in cols))
            if ext in (0,d):ss.append((cols,ext))
        states.append(ss)
    def edge(i,x,y):
        X,ex=x;Y,ey=y;j=(i+1)%k
        PX=tuple(matvec(Ps[i],v) for v in X)
        if not ey:return PX==tuple(matvec(Bs[i],v) for v in Y)
        imB=columns(Bs[i],qs[j]);return ps[i]+qs[j]-rank(imB+PX)+d<=r
    for start in states[0]:
        cur=[start]
        for i in range(k-1):
            cur=[y for y in states[i+1] if any(edge(i,x,y) for x in cur)]
            if not cur:break
        if any(edge(k-1,x,start) for x in cur):return True
    return False

def lift_test(rng):
    """Independent linear cyclic-difference systems on arbitrary subspaces K_i,N_i."""
    k=rng.randrange(2,7);e=rng.randrange(1,5);f=rng.randrange(1,5)
    Ks=[basis(rng.randrange(1<<f) for _ in range(rng.randrange(f+1))) for i in range(k)]
    Ns=[basis(rng.randrange(1<<e) for _ in range(rng.randrange(e+1))) for i in range(k)]
    Ds=[tuple(rng.randrange(1<<f) for _ in range(e)) for i in range(k)]
    common=nullspace(tuple(v for K in Ks for v in nullspace(K,f)),f)
    N=basis(v for L in Ns for v in L);sumD=tuple(reduce(xor,(D[j] for D in Ds),0) for j in range(e))
    pred=all(contains(N,matvec(sumD,x)) for x in common)
    # Variables are all k matrices Z_i of size e*f. Solve all edge equations directly.
    eq=[];rhs=[]
    for i,(K,N,D) in enumerate(zip(Ks,Ns,Ds)):
        j=(i+1)%k
        for x in K:
            for y in nullspace(N,e):
                row=sum(x<<(a*f) for a in range(e) if y>>a&1)
                eq.append((row<<(i*e*f))^(row<<(j*e*f)))
                rhs.append((y&matvec(D,x)).bit_count()%2)
    act=rank(tuple(eq))==rank(tuple(a^(b<<(k*e*f)) for a,b in zip(eq,rhs)))
    assert pred==act,(Ks,Ns,Ds,pred,act)

def run():
    rng=Random(471252);n=ne=0
    for _ in range(16000):lift_test(rng);n+=1
    for _ in range(4200):
        k=rng.randrange(2,6);qs=[rng.randrange(1,3) for _ in range(k)];ps=[rng.randrange(1,3) for _ in range(k)]
        As=[tuple(rng.randrange(1<<q) for _ in range(p)) for p,q in zip(ps,qs)];Bs=[tuple(rng.randrange(1<<qs[(j+1)%k]) for _ in range(ps[j])) for j in range(k)]
        ts=[p+q-rank(A) for A,p,q in zip(As,ps,qs)];tau=max(max(ts),max(ps[i]+qs[(i+1)%k]-rank(Bs[i]) for i in range(k)))
        d=rng.randrange(1,min(min(ts),2)+1);r=tau+rng.randrange(2)
        a=poly_polarized(As,Bs,ps,qs,r,d);b=literal_polarized(As,Bs,ps,qs,r,d);assert a==b,(As,Bs,ps,qs,r,d,a,b)
        ne+=1
    # Mixed required: k=3, A0 zero scalar, two identity diagonals.
    As=[(0,),(1,2),(1,2)];Bs=[(2,),(1,2),(1,0)];ps=qs=[1,2,2]
    assert fan(As,Bs,ps,qs,2) and not poly_polarized(As,Bs,ps,qs,2,2)
    print(f'PASS {n} exact linear lift-obstruction systems; {ne} literal polarized thread comparisons; mixed-required counterexample')
if __name__=='__main__':run()
