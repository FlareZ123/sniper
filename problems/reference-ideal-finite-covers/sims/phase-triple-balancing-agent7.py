#!/usr/bin/env python3
"""Exact replay of triple phase balancing; analytic proof does not depend on tests."""
from itertools import product,combinations_with_replacement
from ordinary_band_balancing_agent7 import add,sub,mul,mon,geom,scale,divide_t,prefix,H

def Q(N,marks):
    A=sorted(a for a in marks if a); c=sum(N-a for a in A); Q=mon(c)
    for a in A:
        Q=sub(Q,mon(c+a));c+=2*a-N;Q=add(Q,mon(c))
    return Q

def K(N,a,b):
    a,b=sorted((a,b));return mul(mon(N+b-a),mul(geom(a),geom(N-b)))

def check():
    count=0
    for N in range(2,20):
        for a,b,c in combinations_with_replacement(range(1,N),3):
            q1,q2,q3=[Q(N,[x]) for x in [a,b,c]]
            lhs=divide_t(divide_t(sub(mul(mul(q1,q2),q3),Q(N,[a,b,c]))))
            rhs=add(mul(K(N,a,b),q3),mul(K(N,b,c),q1),mul(K(N,a,c),mon(N)))
            assert lhs==rhs,(N,a,b,c,lhs,rhs)
            count+=1
    print('triple identities',count)

def take(p,d):return p[d] if 0<=d<len(p) else 0
def Rp(N,c):return add(mul(mon(c),geom(N-c)),mul(mon(N-c),geom(c)))
def F(N,a,b,c):
    p,q,r=sorted((a,b,c))
    return mul(K(N,p,r),Rp(N,q))
def trunc_series(p,D):return [take(p,d) for d in range(D)]
def cum(p,D):
    l=prefix(p);return [take(l,d) if d<len(l) else sum(p) for d in range(D)]

def verify_kernel(N):
    D=4*N+3
    h=H(N,1);Hcum=cum(h,D)
    W={}; G={}
    for r in range(1,N):
        for s in range(r,N):
            W[r,s]=add(scale(mul(K(N,r,s),Hcum),2),scale(add(*(F(N,r,s,c)for c in range(1,N))),-1))
    for r in range(1,N):
        for s in range(r,N):
            g=add(W[r,s],scale(W.get((r-1,s),[0]),-1),scale(W.get((r,s+1),[0]),-1),W.get((r-1,s+1),[0]))
            Ar=add(*(mul(mon(r-c),geom(c))for c in range(1,r)))
            Bs=add(*(mul(mon(c-s),geom(N-c))for c in range(s+1,N)))
            core=add(scale(Hcum,2),scale(add(*(Rp(N,c)for c in range(r,s+1))),-1),mul(Ar,sub(mon(r-1),mon(N-r))),mul(Bs,sub(mon(N-s-1),mon(s))))
            expected=mul(mon(N+s-r),core)
            assert trunc_series(g,D)==trunc_series(expected,D),(N,r,s)
            assert all(take(core,d)>=2 for d in range(D))
            G[r,s]=g
    for a in range(1,N):
        for b in range(a,N):
            assert trunc_series(W[a,b],D)==trunc_series(add(*(G[r,s] for r in range(1,a+1)for s in range(b,N))),D)
    return G,D

def verify_maps(N,G,D,maps,pre):
    C=[];ellmin=N
    for (r,s),g in G.items():
        ell=s-r+1;counts=[sum((m>>(a-1))&1 for a in range(r,s+1))for m in maps]
        c=counts[0]*counts[1]*counts[2]+(ell-counts[0])*(ell-counts[1])*(ell-counts[2])
        assert c%ell==0
        if c:ellmin=min(ellmin,ell);C.append(scale(g,c//ell))
    model=[0]
    for a,b,c in product(range(N),repeat=3):
        color=[(m>>(x-1))&1 if x else 0 for m,x in zip(maps,(a,b,c))]
        model=add(model,pre[a,b,c,tuple(color)])
    bal=mul(H(N,1),H(N,2))
    diff=divide_t(divide_t(sub(bal,model)))
    direct=cum(diff,D)
    factor=trunc_series(add(*C),D)
    assert direct==factor,(N,maps)
    if ellmin==N:assert all(x==0 for x in direct)
    else:
        start=N+ellmin-1;assert direct[:start]==[0]*start and min(direct[start:])>=direct[start]>0

def main2():
    import random
    random.seed(7);total=0;intervals=0
    for N in range(2,31):
        G,D=verify_kernel(N);intervals+=len(G)
        if N>10:continue
        pre={}
        for a,b,c in product(range(N),repeat=3):
            for colors in product((0,1),repeat=3):
                pre[a,b,c,colors]=mul(Q(N,[p for p,v in zip((a,b,c),colors)if v==0]),Q(N,[p for p,v in zip((a,b,c),colors)if v==1]))
        maskrange=range(1<<(N-1))
        maps=product(maskrange,repeat=3) if N<=5 else ([random.choice(maskrange)for _ in range(3)] for j in range(80))
        for mm in maps:
            verify_maps(N,G,D,mm,pre);total+=1
        print('N',N,'map checks',total,flush=True)
    print(f'PASS: {intervals} interval Mobius identities; {total} direct map comparisons and exact rigidity')
if __name__=='__main__':check();main2()
