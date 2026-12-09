#!/usr/bin/env python3
"""Exact lower-r slice certificates for the q-SGS polynomial central K.
No external libraries.  Signed Kronecker packing, truncated above a proven
coefficient window; finite replay is supplemental to the analytic proof.
"""
import argparse
import itertools
import math
import random


def k_entries(n, q, B, mod=None):
    def red(x):
        return x if mod is None else x % mod
    def pw(k):
        return pow(q, k) if mod is None else pow(q, k, mod)
    Q = [[1]]
    for u in range(1, n+1):
        Q.append([1] + [red(Q[u-1][j-1] + pw(j)*Q[u-1][j]) for j in range(1,u)] + [1])
    g=[1]
    for h in range(1,n+1):
        g.append(red(g[-1]*pw(h-1)*(pw(h)-1)))
    bp=[1]
    for l in range(n):bp.append(red(bp[-1]*B))
    G={(u,u):1 for u in range(n+1)}
    for u in range(n+1):
        for l in range(u-1,-1,-1):
            G[u,l]=red(G[u,l+1]*(1+B*(pw(l)-1)))
    K=[[0]*(n+1) for _ in range(n+1)]
    for u in range(n+1):
        for l in range(u+1):
            f=red(Q[u][l]*bp[l]*G[u,l]*pw(l*(l-1)//2))
            for h in range(min(l,u-l)+1):
                f2=red(f*Q[l][h]*Q[u-l][h]*g[h])
                for t in range(l+1):
                    v=u-h+t
                    if v>n:break
                    K[u][v]=red(K[u][v]+f2*Q[l][t]*pw((u-h)*(l-t)))
    return K


def det_int(A):
    m=len(A)
    if m==0:return 1
    A=[list(row) for row in A]
    prev=1; sign=1
    for k in range(m-1):
        if A[k][k]==0:
            j=next((j for j in range(k+1,m) if A[j][k]),None)
            if j is None:return 0
            A[k],A[j]=A[j],A[k];sign=-sign
        p=A[k][k]
        for i in range(k+1,m):
            for j in range(k+1,m):
                a=A[i][j]*p-A[i][k]*A[k][j]
                assert a%prev==0
                A[i][j]=a//prev
            A[i][k]=0
        prev=p
    return sign*A[-1][-1]


def det_mod(K,U,V,mod):
    m=len(U); dp={0:1}
    for u in U:
        out={}
        for mask,a in dp.items():
            for j,v in enumerate(V):
                if mask>>j&1 or K[u][v]==0:continue
                sign=-1 if (mask>>(j+1)).bit_count()%2 else 1
                nm=mask|1<<j
                out[nm]=(out.get(nm,0)+sign*a*K[u][v])%mod
        dp=out
    return dp.get((1<<m)-1,0)


def elem(v):
    out=[1]+[0]*len(v)
    for x in v:
        for i in range(len(v),0,-1):out[i]+=x*out[i-1]
    return out


def formula(U,V):
    if any(max(u,v)>2*min(u,v) for u,v in zip(U,V)):return None
    dl=sum(max(u-v,0) for u,v in zip(U,V)); du=sum(max(v-u,0) for u,v in zip(U,V))
    delta=dl+du; cap=sum(min(u,v) for u,v in zip(U,V))
    # Split at every common zero cut.  A singleton equal pair is harmless.
    blocks=[]; iu=iv=0; start=0
    for t in range(min(U[0],V[0]),max(U[-1],V[-1])+1):
        iu+=t in U;iv+=t in V
        if iu==iv and iu>start:
            a,b=U[start:iu],V[start:iv]
            if a[0]>b[0]:a,b=b,a
            assert all(x<=y for x,y in zip(a,b))
            blocks.append((a,b));start=iu
    assert start==len(U)
    D=1
    for a,b in blocks:
        P=[[math.comb(x,y-x) if x<=y<=2*x else 0 for y in b] for x in a]
        d=det_int(P);assert d>0,(a,b,P,d)
        D*=d
    H=1; h=[]
    for u,v in zip(U,V):
        if u>v:
            H*=math.factorial(u)//math.factorial(v);h.extend(range(v,u))
    assert len(h)==dl and all(x>0 for x in h)
    ee=elem(h)
    return {b:(dl+max(0,b-cap),H*D*(math.comb(cap-delta,b-delta) if b<=cap else ee[b-cap])) for b in range(delta,sum(U)+1)},cap


def digits(x, width, count):
    base=1<<width; mask=base-1; half=base>>1
    for _ in range(count):
        c=x&mask
        if c>=half:c-=base
        yield c
        x=(x-c)>>width


def main():
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=8);p.add_argument('--order',type=int,default=4);p.add_argument('--sample',type=int,default=100);p.add_argument('--seed',type=int,default=181303);args=p.parse_args()
    n,mmax=args.n,args.order; rng=random.Random(args.seed)
    M=max(max(row) for row in k_entries(n,2,1))
    width=(math.factorial(mmax)*M**mmax).bit_length()+2
    stride=mmax*n+1; rmax=2*mmax*n+1
    mod=1<<(width*stride*(rmax+1)); B=1<<width; r=1<<(width*stride)
    K=k_entries(n,1+r,B,mod)
    cases=slices=high=zero=0
    for m in range(1,mmax+1):
        lists=list(itertools.combinations(range(n+1),m))
        pairs=itertools.product(lists,repeat=2) if m<=2 else ((rng.choice(lists),rng.choice(lists)) for _ in range(args.sample))
        for U,V in pairs:
            cases+=1; f=formula(U,V); x=det_mod(K,U,V,mod)
            if f is None:
                assert x==0,(U,V,'infeasible nonzero');zero+=1;continue
            target,cap=f
            # Digit recovery of the complete truncated window; no floating point.
            upto=max(d for d,_ in target.values())+2
            seen={}; nextc={}; next2={}
            for i,c in enumerate(digits(x,width,stride*(upto+1))):
                d,b=divmod(i,stride)
                if b not in target:
                    assert c==0,(U,V,b,d,c,'outside B support')
                else:
                    d0,a=target[b]
                    if d<d0:assert c==0,(U,V,b,d,c,'below leading')
                    if d==d0:assert c==a,(U,V,b,d,c,a,'leading');seen[b]=1
                    if d==d0+1:
                        assert c>=0,(U,V,b,d,c,'first excess');nextc[b]=1
                    if d==d0+2:
                        assert c>=0,(U,V,b,d,c,'second excess');next2[b]=1
            assert len(seen)==len(target)==len(nextc)==len(next2)
            slices+=len(seen);high+=len(nextc)
    print(f'PASS {cases} minors, {zero} infeasible, {slices} exact lowest-r slices, {high} all-B first- and second-excess coefficients each; width={width}, stride={stride}, seed={args.seed}')

if __name__=='__main__':main()
