#!/usr/bin/env python3
"""Exact rank-two pure-core extensions; no third-block projection search."""
from itertools import product
from collections import Counter

CORE2 = [(1,0),(0,1),(1,1),(1,2),(2,1)]

def rank(M,n):
    B={}
    for row in M:
        x=list(row)
        for i in range(n):
            if not x[i]:
                continue
            if i not in B:
                if x[i]==2:
                    x=[v*2%3 for v in x]
                B[i]=x
                break
            a=x[i]
            x=[(u-a*v)%3 for u,v in zip(x,B[i])]
        if len(B)==n:
            break
    return len(B)

def prepare(core,rank_h):
    O=[g for g in range(1,28) if g not in core]
    rows=[sum(1<<j for j,g in enumerate(O) if (a&g).bit_count()%2) for a in range(32)]
    out=[]
    for w in [0]+[1<<i for i in range(len(O))]:
        ds=[min((w^rows[b]).bit_count() for b in range(a,32,1<<rank_h)) for a in range(1<<rank_h)]
        out.append((w,ds,w.bit_count()%2))
    return out

def certificate(core,c,rank_h,profiles):
    r=len(c[0]);f=2*(5-r);support=set()
    Y=tuple(-sum(v[i] for v in c)%3 for i in range(r));G=0
    for g in core:
        G^=g
    for m in range(1<<len(core)):
        q=0;s=[0]*r
        for i,g in enumerate(core):
            if m>>i&1:
                q^=g;s=[(v-t)%3 for v,t in zip(s,c[i])]
        if m and q==0 and not any(s):
            return 'proper zero'
        support.add((q,tuple(s)))
    support=sorted(support);n=len(support)
    tab={}
    for a in range(1<<rank_h):
        for e in product(range(3),repeat=r):
            R=[]
            for q,s in support:
                v=1 if (a&q).bit_count()%2==0 else 2
                for x,t in zip(e,s):
                    v=v*(int(t==0),2*t%3,2)[x]%3
                R.append(v)
            tab.setdefault((a,sum(e)),[]).append(R)
    target=[[(int(q==0 and not any(s))+(1 if p==0 else 2)*int(q==G and s==Y))%3
             for q,s in support] for p in (0,1)]
    for w,ds,p in profiles:
        eq=[row for a,d in enumerate(ds) for k in range(max(0,d-f),2*r+1) for row in tab[a,k]]
        v=rank(eq,n)
        if v<n and rank(eq+[target[p]],n)>v:
            return w
    return None

def main():
    for r in (2,3):
        F=list(product(range(3),repeat=r))
        C=[[(1,0),(0,1),c] for c in CORE2] if r==2 else [[(1,0,0),(0,1,0),(0,0,1)]]
        for m in (1,2):
            core=[1,2,3,4]+([8] if m==2 else [])
            P=prepare(core,2+m);h=Counter();ret=[]
            for c in C:
                for vs in product(F[1:],repeat=m):
                    x=certificate(core,c+list(vs),2+m,P)
                    h[(c[-1],x is not None)]+=1
                    if x is None:
                        ret.append((c[-1],vs))
            print('rank',r,'extras',m,'results',sorted(h.items()),'survivors',len(ret),flush=True)
            assert len(ret)=={(2,1):12,(2,2):0,(3,1):20,(3,2):342}[r,m]
            if r==2 and m==1:
                assert set(ret)==set((c,(v,)) for c,vs in [
                    ((1,0),[(0,1),(1,1),(2,1)]),
                    ((0,1),[(1,0),(1,1),(1,2)]),
                    ((1,1),[(0,1),(1,0)]),
                    ((1,2),[(0,1),(1,2)]),
                    ((2,1),[(1,0),(2,1)])] for v in vs)
    print('PASS: all rank-two two-extra nonzero labels excluded; rank-three partial census')

if __name__=='__main__':
    main()
