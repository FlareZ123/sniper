#!/usr/bin/env python3
"""Exact local game solver for the all-target cup-stacking reduction.
No reliance on author's move rows. Enumerates all feasible groups using
subset-root merge recursion, then exact cover. All distances are full-metric
surrogates justified in accompanying proof.
"""
from collections import deque
from functools import lru_cache
from itertools import combinations

def metric(vertices, edges):
    g={v:set() for v in vertices}
    for x,y in edges:g[x].add(y);g[y].add(x)
    D={}
    for x in g:
        d={x:0};q=deque([x])
        while q:
            y=q.popleft()
            for z in g[y]-d.keys():d[z]=d[y]+1;q.append(z)
        assert len(d)==len(g)
        D[x]=d
    return D

def local(selected=False, overlap=0):
    V=['r','a','b','h','s']; E=[('r','a'),('a','b'),('b','h'),('h','s')]
    for j in range(3):
        w,p,u,v=[x+str(j) for x in 'wpuv'];V.extend((w,p,u,v))
        E.extend([('b',w),(w,p),('a',p),(p,u),(p,v),(u,v)])
    # The virtual node is used only for shortest distances, never as a cup.
    if selected:
        V.extend(('y','c','z')); E.extend([('a','y'),('a','z'),('c','y'),('c','z'),('h','c')])
        if overlap&1:E.append(('s','y'))
        if overlap&2:E.append(('s','z'))
    if not selected or overlap==0:
        E.extend([('a','V'),('s','V')]);D=metric(V+['V'],E)
    else:D=metric(V,E)
    return V,D

def solve(V,D,t):
    W=[v for v in V if v!=t]; n=len(W); cap=max(D[t][v] for v in W)
    @lru_cache(None)
    def pile(mask,i):
        if mask==1<<i:return ()
        rest=mask^(1<<i); sub=rest
        while sub:
            # Last merge transfers sub to i from a root j of sub.
            k=sub.bit_count();u=sub
            while u:
                bit=u&-u;j=bit.bit_length()-1;u-=bit
                if D[W[j]][W[i]]!=k:continue
                A=pile(mask^sub,i);B=pile(sub,j)
                if A is not None and B is not None:return A+B+((W[j],W[i]),)
            sub=(sub-1)&rest
        return None
    by=[[] for _ in W]
    for k in range(1,cap+1):
        for group in combinations(range(n),k):
            mask=sum(1<<i for i in group)
            for i in group:
                if D[W[i]][t]!=k:continue
                seq=pile(mask,i)
                if seq is not None:
                    seq=seq+((W[i],t),)
                    for j in group:by[j].append((mask,seq))
                    break
    @lru_cache(None)
    def cover(mask):
        if not mask:return ()
        # Minimum remaining legal group count, deterministic tie break.
        choices=[]
        for j in range(n):
            if mask>>j&1:
                C=[(g,seq) for g,seq in by[j] if g&mask==g]
                if not C:return None
                choices.append(C)
        for g,seq in min(choices,key=len):
            tail=cover(mask^g)
            if tail is not None:return seq+tail
        return None
    seq=cover((1<<n)-1)
    if seq is not None:
        cups={v:1 for v in V}
        for x,y in seq:
            assert cups[x]>0 and cups[y]>0 and D[x][y]==cups[x],(t,x,y,cups[x],D[x][y])
            cups[y]+=cups[x];cups[x]=0
        assert len(seq)==len(V)-1 and cups[t]==len(V)
    return seq

def main():
    V,D=local()
    for t in ('s','w0','p0','u0'):
        seq=solve(V,D,t);assert seq is not None
        print(t,'base', '; '.join(x+' '+y for x,y in seq))
    for overlap in range(4):
        V,D=local(True,overlap)
        for t in ('b','h'):
            seq=solve(V,D,t)
            print(t,'overlap',overlap,'NO' if seq is None else '; '.join(x+' '+y for x,y in seq))
            assert (seq is not None) == (t == "h" or overlap != 0)
    print('PASS 11 legal local plays; one exact impossibility (b, overlap 0).')
if __name__=='__main__':main()
