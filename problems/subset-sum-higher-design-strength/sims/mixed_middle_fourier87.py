#!/usr/bin/env python3
"""Exact spatial test of the cyclic-character Fourier proof for all odd groups.
Requires mixed_primary_middle87.py in the same directory (integer subset DP).
No complex floating point. Ramanujan sums evaluate entire generator orbits.
"""
from itertools import product
from math import gcd,comb
from mixed_primary_middle87 import Group,subset_dp,forced


def cyclic_characters(A):
    seen=set()
    for i,cyc in enumerate(A.cyc):
        if i in seen: continue
        q=len(cyc)
        seen.update(cyc[j] for j in range(q) if gcd(j,q)==1)
        z=A.v[i]
        phase=[]
        for x in A.v:
            # q*a is divisible by n since the character has order q.
            assert all(q*a%n==0 for a,n in zip(z,A.mods))
            phase.append(sum((q*a//n)*b for a,b,n in zip(z,x,A.mods))%q)
        yield q,phase


def ramanujan(q):
    # Sum of exp(2*pi*i*l*x/q) over gcd(l,q)=1 via inclusion-exclusion.
    ds=[d for d in range(1,q+1) if q%d==0]
    mu={1:1}
    for d in ds[1:]: mu[d]=-sum(mu[e] for e in ds if e<d and d%e==0)
    return [sum(d*mu[q//d] for d in ds if x%d==0) for x in range(q)]


def orbit_tables(q,m,a):
    """Return 4*odd difference, 4*even difference, 4*signed difference
    from the cyclic generator orbit, indexed by c=phase(u), x=phase(-t).
    Weight W(q) or S(q) is already included. The two holes are artificial.
    """
    R=ramanujan(q); M=m//q
    W=q*comb(2*M-2,M-1); S=(-1)**((M-1)//2)*comb(M-1,(M-1)//2)
    d=q//gcd(q,a)
    plus=[sum((-1)**j*R[(x+a*j)%q] for j in range(d)) for x in range(q)]
    if a:
        minus=[(4*W//d)*sum((d-1-j)*R[(x+a*j)%q] for j in range(d)) for x in range(q)]
    both=[]
    for c in range(q):
        e=q//gcd(q,c)
        both.append([sum((-1)**j*plus[(x+c*j)%q] for j in range(e)) for x in range(q)])
    odd=[]; even=[]; signed=[]
    for c in range(q):
        if a:
            odd.append([(1-(c==0)+(c==a))*z for z in minus])
        elif c:
            e=q//gcd(q,c)
            odd.append([2*W*R[x]-(4*W//e)*sum((e-1-j)*R[(x+c*j)%q] for j in range(e)) for x in range(q)])
        else: odd.append([0]*q)
        even.append([S*(2*plus[x]-both[c][x]-both[(c-a)%q][x]) for x in range(q)])
        signed.append([S*(both[c][x]-both[(c-a)%q][x]) for x in range(q)])
    return odd,even,signed


def verify(mods,bs):
    A=Group(mods); m=A.m; k=m-1
    chars=list(cyclic_characters(A))
    assert sum(sum(gcd(j,q)==1 for j in range(q)) for q,_ in chars)==m
    cells=positives=0
    for bv in bs:
        b=A.idx[bv]; assert b
        dp,add=subset_dp(A,b,k)
        R0=forced(dp,add,1,k,None)
        R1=forced(dp,add,2*b,k,None)
        allR=[None if y in (0,2*b+1) else forced(dp,add,y,k,None) for y in range(2*m)]
        live=[True]*(2*m)
        O=[[0]*m for u in range(m)]; E=[[0]*m for u in range(m)]; G=[[0]*m for u in range(m)]
        for q,ph in chars:
            if q==1: continue
            o,e,g=orbit_tables(q,m,ph[b])
            xs=[(-v)%q for v in ph]
            for u in range(m):
                c=ph[u]; oo,ee,gg=o[c],e[c],g[c]
                for t,x in enumerate(xs):
                    O[u][t]+=oo[x]; E[u][t]+=ee[x]; G[u][t]+=gg[x]
        for t in range(m):
            assert sum(G[u][t] for u in range(m))==0
            assert G[0][t]==G[b][t]==E[0][t]==-E[b][t]
            assert O[0][t]==0
            for s in (0,1):
                x=2*t+s
                assert O[b][t]==8*m*(R1[x]-R0[x]),(mods,bv,t,s,O[b][t],8*m*(R1[x]-R0[x]))
                if R0[x]!=R1[x]: live[x]=False
        for u in range(m):
            if u in (0,b): continue
            r0,r1=allR[2*u],allR[2*u+1]
            for t in range(m):
                for s in (0,1):
                    x=2*t+s; eps=(-1)**s
                    assert 4*m*(r0[x]+r1[x]-2*R0[x])==O[u][t]+eps*E[u][t],(mods,bv,u,t,s,'h')
                    assert 4*m*(r0[x]-r1[x])==eps*G[u][t],(mods,bv,u,t,s,'g')
                    live[x]&=(r0[x]==r1[x]==R0[x])
                    cells+=1
        for t in range(m):
            for s in (0,1):
                x=2*t+s
                want=A.double(t)==A.neg[b]
                assert live[x]==want,(mods,bv,t,s,live[x],want)
                if want: assert (R0[x]>0)==(m>=5 or s==1)
                positives+=want and R0[x]>0
    print('PASS',mods,'directions',len(bs),'full h/g profile pairs',cells,'positive',positives,flush=True)
    return cells,positives


def reps(mods):
    # Coordinate-wise automorphism representatives; possibly redundant.
    ds=[[d for d in range(n) if d==0 or n%d==0] for n in mods]
    return [b for b in product(*ds) if any(b)]

if __name__=='__main__':
    totals=[0,0]
    for mods in [(3,), (9,), (15,), (21,), (35,), (45,), (63,), (75,), (105,), (3,3), (3,3,5), (3,3,7), (5,5,3), (9,3,5)]:
        z=verify(mods,reps(mods))
        totals=[a+b for a,b in zip(totals,z)]
    print('TOTAL',totals)
