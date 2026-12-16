#!/usr/bin/env python3
"""Exact small host test of the new mixed-degree sparse-tag comparison.
Counts all rooted injective embeddings (not just transversal maps). Tests the
one-tag and signed two-tag polynomials against independent literal embedding
censuses; the asymptotic proof is not inferred from these finite cases.
"""
from itertools import product, combinations
from collections import Counter
from random import Random
from math import prod

def neighbors(k,edges):
    a=[set() for _ in range(k)]
    for i,j in edges:a[i].add(j);a[j].add(i)
    return a

def falling(n,k):
    return 0 if n<k else prod(range(n-k+1,n+1))

def check(F,R,codes,i,roots):
    k,m=len(F),len(R); q=len(codes[i][0]); u,v=roots
    B=[(0,j,t) for j in range(m) for t in range(len(codes[j]))]
    T=[(1,j,g,h) for j in range(m) for g in range(q) for h in range(3)]
    H=B+T; Hidx={a:s for s,a in enumerate(H)}; A=[set() for _ in H]
    for s,a in enumerate(H):
        for t,b in enumerate(H[:s]):
            if b[1] not in R[a[1]]:continue
            if a[0]==b[0]==0 or (a[0]==1 and b[0]==0 and codes[b[1]][b[2]][a[2]]==a[3]):
                A[s].add(t);A[t].add(s)
    rootids=[Hidx[0,i,u],Hidx[0,i,v]]
    diffs={g for g in range(q) if codes[i][u][g]!=codes[i][v][g]}
    def enum(side):
        ans=Counter();root=rootids[side];other=rootids[1-side]
        for x in range(k):
            order=[x]
            while len(order)<k:
                order.append(max(set(range(k))-set(order),key=lambda j:(len(F[j]&set(order)),len(F[j]),-j)))
            f={x:root};used={root,other}
            def dfs(p):
                if p==k:
                    phi=tuple(H[f[z]][1] for z in range(k));J=tuple(z for z in range(k) if H[f[z]][0])
                    gs=tuple(H[f[z]][2] for z in J)
                    ans[x,phi,J,gs]+=1
                    return
                z=order[p];nbs=F[z]&f.keys();cand=set.intersection(*(A[f[t]] for t in nbs)) if nbs else set(range(len(H)))
                for t in cand-used:
                    f[z]=t;used.add(t);dfs(p+1);used.remove(t);del f[z]
            dfs(1)
        return ans
    actual=[enum(s) for s in (0,1)]
    def fpoly(x,phi,J,C,g,side):
        # C is the set of bulk source positions required to have root digit.
        root=(u,v)[side];a=Counter(phi[z] for z in C)
        b=Counter(phi[z] for z in range(k) if z!=x and z not in J and z not in C)
        h=codes[i][root][g]
        return prod(falling(sum(z[g]==h for z in codes[p])-(p==i),a[p])*
                    falling(len(codes[p])-2*(p==i)-a[p],b[p]) for p in range(m))
    ep=Counter();cp=Counter();dp=Counter();queries=0
    for phi in product(range(m),repeat=k):
        if any(phi[z] not in R[phi[x]] for x in range(k) for z in F[x]):continue
        for x in range(k):
            if phi[x]!=i:continue
            for y in F[x]:
                if len(F[y])>=2:
                    for g in diffs:
                        key=(x,phi,(y,),(g,))
                        for s in (0,1):
                            want=fpoly(x,phi,{y},F[y]-{x},g,s)
                            assert actual[s][key]==want,('one',key,s,actual[s][key],want)
                            ep[s]+=want;queries+=1
                        for z in range(k):
                            if z in (x,y) or len(F[z])!=1 or z in F[y]:continue
                            for h in range(q):
                                if h==g:continue
                                J=tuple(sorted((y,z)));gs=tuple(g if t==y else h for t in J)
                                key=(x,phi,J,gs)
                                for s in (0,1):
                                    want=fpoly(x,phi,set(J),F[y]-{x},g,s)
                                    assert actual[s][key]==want,('cross-stage leaf',key,s,actual[s][key],want)
                                    dp[s]+=want;queries+=1
                else:
                    for z in range(k):
                        if z in (x,y) or z in F[x] or phi[y]!=phi[z]:continue
                        for g in diffs:
                            J=tuple(sorted((y,z)));gs=(g,g);key=(x,phi,J,gs)
                            vals=[fpoly(x,phi,set(J),F[z],g,s) for s in (0,1)]
                            assert actual[1][key]-actual[0][key]==-(vals[1]-vals[0]),('collision',key,actual[0][key],actual[1][key],vals)
                            for s in (0,1):cp[s]+=vals[s]
                            queries+=1
    # Verify that the above exhausts every signed Type-II two-tag difference,
    # and every one-tag difference, including cases with no changed tag.
    a,b=actual;one=two=0
    for key in a.keys()|b.keys():
        x,phi,J,gs=key
        if len(J)==1:one+=b[key]-a[key]
        if len(J)==2 and not any(y in F[x] and len(F[y])>=2 and g in diffs for y,g in zip(J,gs)):
            two+=b[key]-a[key]
    assert one==ep[1]-ep[0]
    assert two==-(cp[1]-cp[0])
    return sum(a.values())+sum(b.values()),queries,sum(ep.values()),sum(cp.values()),sum(dp.values())

def main():
    rng=Random(8477)
    patterns=[(4,[(0,1),(1,2),(2,3)]),(5,[(0,1),(1,2),(2,3),(3,4)]),
              (5,[(0,1),(0,2),(0,3),(3,4)]),(5,[(0,1),(1,2),(2,0),(0,3),(3,4)]),
              (6,[(0,1),(1,2),(2,3),(3,0),(0,4),(2,5)])]
    templates=[neighbors(3,[(0,1),(1,2)]),neighbors(3,[(0,1),(1,2),(2,0)])]
    totals=[0]*5;cases=0
    for k,E in patterns:
        F=neighbors(k,E)
        for R in templates:
            for rep in range(2):
                codes=[[tuple(rng.randrange(3) for _ in range(2)) for _ in range(4)] for j in R]
                i=rng.randrange(3);codes[i][0]=(0,0);codes[i][1]=(1,rep)
                vals=check(F,R,codes,i,(0,1));totals=[x+y for x,y in zip(totals,vals)];cases+=1
    print('PASS',cases,'host/root cases;',totals[0],'rooted embeddings;',totals[1],'exact configuration identities;',totals[2],'one-tag embeddings;',totals[3],'excluded collision assignments;',totals[4],'different-stage leaf embeddings')
if __name__=='__main__':main()
