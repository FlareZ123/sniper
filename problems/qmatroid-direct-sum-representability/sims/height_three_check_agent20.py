#!/usr/bin/env python3
"""Exact diagnostics for the height-three construction using a pigeonhole count."""
from cubic_product_check_agent20 import Field, projective, check
from itertools import product

def construction(F,a):
    q=F.q; A,M,N=F.add,F.mul,F.neg
    if a==3:
        u,v=next((u,v) for u,v in product(range(q),repeat=2) if all(F.sum([M[M[x][x]][x],M[u][x],v]) for x in range(q)))
        f=[N[v],A[u][1],0,1]; g=[0,N[v],A[A[u][1]][1],0,1]; return f,g,None
    # rem X^d mod X^2-t X-u = r0 + r1 X
    data=[]
    for t,u in product(range(q),repeat=2):
        r0,r1=1,0
        for _ in range(a): r0,r1=M[r1][u],A[r0][M[r1][t]]
        data.append((t,u,r0,r1,A[M[t][t]][u],M[t][u]))
    for c3,c2 in product(range(q),repeat=2):
        buckets=[[] for _ in range(q)]
        for t,u,r0,r1,s,tu in data:
            h=F.sum([r1,M[c3][s],M[c2][t]])
            c=F.sum([r0,M[c3][tu],M[c2][u]])
            buckets[h].append(A[t][N[c]])
        for h,ds in enumerate(buckets):
            if len(ds)>=q: continue
            c1=N[A[h][1]]; c0=next(x for x in range(q) if x not in ds)
            poly=[0]*(a+1); poly[a]=1; poly[3]=c3; poly[2]=c2; poly[1]=c1; poly[0]=c0
            # f=-F-X, g=-X F
            f=[N[x] for x in poly]; f[1]=A[f[1]][N[1]]; g=[0]+[N[x] for x in poly]
            return f,g,(c3,c2,c1,c0,len(ds))
    raise AssertionError('counting lemma contradicted')

def check_pair(F,a,full=True):
    f,g,cert=construction(F,a); q=F.q
    f=f+[0]; B=[tuple(F.sum(F.mul[c][v[j]] for c,v in zip(co,[(1,)+(0,)*(a+1),f,g])) for j in range(a+2)) for co in projective(q,3)]
    # Independently compare all products when small.
    if full:
        seen=set()
        for u in projective(q,a):
            for v in B:
                z=F.pmul(u,v); w=tuple(F.mul[F.inv[z[-1]]][x] for x in z)
                assert w not in seen,(q,a,cert,u,v,w)
                seen.add(w)
        return cert,len(seen)
    # For larger heights, independently check every quadratic remainder and
    # every irreducible/high-degree gcd obstruction is handled analytically.
    for t,u in product(range(q),repeat=2):
        def rem(p):
            r0,r1=0,0
            for c in reversed(p): r0,r1=F.add[F.mul[r1][u]][c],F.add[r0][F.mul[r1][t]]
            return r0,r1
        assert rem(f)[1] or rem(g)[1]
    return cert,q*q

if __name__=='__main__':
    total,quad,fields=0,0,[]
    for p,h in [(p,None) for p in (2,3,5,7,11,13,17,19)]+[(2,[1,1,1]),(2,[1,1,0,1]),(3,[1,0,1]),(5,[2,0,1])]:
        F=Field(p,h); fields.append(F.q)
        for a in range(3,81):
            n=((F.q**a-1)//(F.q-1))*(F.q**2+F.q+1)
            full=n<=150000
            cert,c=check_pair(F,a,full)
            if full: total+=c
            else: quad+=c
        print('q',F.q,'heights 3..80: pass',flush=True)
    print('fields',fields,'projective products',total,'quadratic checks',quad)
