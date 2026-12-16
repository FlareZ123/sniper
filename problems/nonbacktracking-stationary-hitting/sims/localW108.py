#!/usr/bin/env python3
"""Exact enumeration and response gate on the ten singleton exterior neighbors."""
from compress108 import *
from functools import lru_cache

def local_graphs(counts):
    g=[set() for _ in range(10)];used=[0]*5
    active=[(i,j,k) for (i,j),k in zip(pairs,counts) if k]
    def can_add(x,y):
        if len(g[x])==2 or len(g[y])==2:return False
        if any(z//2==y//2 for z in g[x]) or any(z//2==x//2 for z in g[y]):return False
        if y in g[x] or g[x]&g[y]:return False
        if any(g[z]&g[y] for z in g[x]):return False
        return True
    def rec(k):
        if k==len(active):
            yield tuple(tuple(sorted(row)) for row in g);return
        i,j,c=active[k]
        if c==1:
            cand=[[(2*i+x,2*j+y)] for x in range(2 if used[i] else 1) for y in range(2 if used[j] else 1)]
        else:
            cand=[[(2*i,2*j+y),(2*i+1,2*j+1-y)] for y in range(2 if used[i] and used[j] else 1)]
        for es in cand:
            done=[]
            for x,y in es:
                if not can_add(x,y):break
                g[x].add(y);g[y].add(x);done.append((x,y))
            else:
                used[i]+=c;used[j]+=c
                yield from rec(k+1)
                used[i]-=c;used[j]-=c
            for x,y in done:g[x].remove(y);g[y].remove(x)
    yield from rec(0)

@lru_cache(None)
def comp_inverse(k,cycle):
    A=[[F(0)]*k for _ in range(k)]
    for i in range(k):
        for j in range(k):
            if i!=j and (abs(i-j)==1 or cycle and abs(i-j)==k-1):A[i][j]=-1
        d=-sum(A[i]);A[i][i]=3-F(2-d,3)
    G=invert(A);assert G is not None
    if cycle:return tuple(tuple(r) for r in G)
    return tuple(tuple(max(G[i][j],line_lb(abs(i-j))) for j in range(k)) for i in range(k))

@lru_cache(None)
def bare_inverse(k,cy):
    A=[[3 if i==j else -int(abs(i-j)==1 or cy and abs(i-j)==k-1) for j in range(k)] for i in range(k)]
    return invert(A)

def components(g):
    unused=set(range(10));out=[]
    while unused:
        start=min(unused);seen={start};todo=[start]
        while todo:
            v=todo.pop()
            for w in g[v]:
                if w not in seen:seen.add(w);todo.append(w)
        cyc=all(len(g[v])==2 for v in seen)
        v=min(seen) if cyc else min(v for v in seen if len(g[v])<2)
        path=[v]
        while True:
            nxt=sorted(set(g[path[-1]])-set(path))
            if not nxt:break
            path.append(nxt[0])
        assert len(path)==len(seen)
        out.append((tuple(path),cyc));unused-=seen
    return out

def budget(m,edges):
    r=20-2*edges
    if r==0:return 35<=m<=55
    return any(3*n//2+5<=m<=3*n-5 for n in range(20+(r+2)//3,2*m//3+1) if n%2==0)

def closed_edge_check(comp,PP,m):
    path,cyc=comp
    if not cyc:return True
    G=comp_inverse(len(path),True)
    hh=[[sum(G[i][j] for j,w in enumerate(path) if w//2==p) for p in range(5)] for i in range(len(path))]
    for i,w in enumerate(path):
        r=G[i][i]+quadratic(PP,sub(unit(w//2),hh[i]))
        if m*(F(2,3)-r) not in (1,2):return False
        j=(i+1)%len(path)
        r=G[i][i]+G[j][j]-2*G[i][j]+quadratic(PP,sub(hh[i],hh[j]))
        if m*(F(2,3)-r) not in (1,2):return False
    return True

def local_gate(g,S,PP,m):
    comps=components(g)
    lower=[[F(0)]*5 for _ in range(5)];exact=[[F(0)]*5 for _ in range(5)];rest=[2]*5
    for p,cyc in comps:
        G=comp_inverse(len(p),cyc)
        for i,x in enumerate(p):
            if cyc:rest[x//2]-=1
            for j,y in enumerate(p):
                if cyc:exact[x//2][y//2]+=G[i][j]
                lower[x//2][y//2]+=G[i][j]
    if any(lower[i][j]>S[i][j] for i in range(5) for j in range(5)):return False,'walk lower'
    if any(not closed_edge_check(c,PP,m) for c in comps):return False,'closed edges'
    Sr=add(S,sm(-1,exact))
    if any(Sr[i][j] and (rest[i]==0 or rest[j]==0) for i in range(5) for j in range(5)):return False,'saturated row'
    ix=[i for i in range(5) if rest[i]]
    if not ix:return True,'complete'
    H=[[Sr[i][j] for j in ix] for i in ix];Hi=invert(H)
    if Hi is None or not positive_definite(H):return False,'residual SPD'
    C=[[sum(1 for x in range(2*i,2*i+2) if any(x in p and not cy for p,cy in comps) for y in g[x] if y//2==j) for j in ix] for i in ix]
    Q=[[3*rest[i]*int(i==j)-C[k][l]-rest[i]*Hi[k][l]*rest[j] for l,j in enumerate(ix)] for k,i in enumerate(ix)]
    if not psd(Q):return False,'residual compression'
    return True,'open'

def bare_response(g):
    S0=[[F(0)]*5 for _ in range(5)]
    for p,cy in components(g):
        G=bare_inverse(len(p),cy)
        for i,x in enumerate(p):
            for j,y in enumerate(p):S0[x//2][y//2]+=G[i][j]
    return S0

def main(output=None):
    import json
    st=Counter();out=[];raw=0
    for m in range(50,89):
        S,PP,VP=data((1,)*5,m);cnt=Counter();seen=set()
        for c in comp_cases((1,)*5,m):
            if not budget(m,sum(c)):continue
            orbit=[]
            for r in range(5):
                for s in (-1,1):
                    inv=[(r+s*i)%5 for i in range(5)];cc={p:x for p,x in zip(pairs,c)}
                    orbit.append(tuple(cc[tuple(sorted((inv[i],inv[j])))] for i,j in pairs))
            if c!=min(orbit):continue
            for g in local_graphs(c):
                if g in seen:continue
                seen.add(g);cnt['candidates']+=1
                ok,reason=local_gate(g,S,PP,m);cnt[reason]+=1
                if not ok:continue
                raw+=1
                R=add(S,sm(-1,bare_response(g)))
                if not psd(R) or any(x<0 for row in R for x in row):cnt['bare response PSD']+=1;continue
                out.append((m,g,c,reason));cnt['survivors']+=1
        if cnt:print(m,dict(cnt),flush=True)
        st.update(cnt)
    print('total',dict(st),'raw',raw,'remaining',len(out))
    assert st['candidates']==35916 and raw==11829 and len(out)==1570
    if output:
        with open(output,'w') as f:json.dump(out,f,separators=(',',':'))
    return out
if __name__=='__main__':
    import sys
    main(sys.argv[1] if len(sys.argv)>1 else None)
