#!/usr/bin/env python3
"""Literal graph diagnostics for the reservoir palette theorem (stdlib)."""
from collections import Counter
from math import gcd
from random import Random

AB = [(0,2),(0,1),(1,2),(1,1),(2,0),(2,1),(3,0),(1,3)]
U = [(0,0,0),(0,0,0),(0,0,1),(0,1,0),(1,0,0),(0,0,0),(0,0,1),(0,1,1)]
S = [(0,2,1),(1,0,2),(1,0,2),(2,2,0),(2,0,0),(1,0,2),(0,2,0),(1,2,1)]
L = [1,0,0,0,0,1,0,1]

def check_local():
    n = 0
    for i,(a,b) in enumerate(AB):
        for j,(aa,bb) in enumerate(AB):
            if i != j:
                for d in range(-60,61):
                    if d%2 == (i//4-j//4)%2:
                        assert gcd(a-aa,b-bb,d)==1
                        n+=1
        for T in (0,1,3,5,17,101):
            for d in range(3+i//4,128):
                if d%2 != i//4: continue
                for c in range(3):
                    if T==0 and (c==0 and not a or c==1 and not b): continue
                    z=(S if T else U)[i][c]
                    assert gcd(T+a-(c==0)-(z==0),T+b-(c==1)-(z==1),d-2)==1
                    n+=1
                if T or i<4:
                    c=L[i] if T else 2
                    assert gcd(T+a-(c==0),T+b-(c==1),d-1)==1
                    n+=1
    return n

def trial(r,k,n,shifted):
    bg=k-1
    codes=[(r.randrange(8),r.randrange(1<<(k-3))) for _ in range(n)]
    core=[(u,v) for u in range(n) for v in range(u+1,n)
          if codes[u]!=codes[v] and r.random()<.48]
    leaves=[r.randrange(8) if shifted or codes[v][0]<4 else 0 for v in range(n)]
    T=(max(leaves)|1) if shifted else 0
    paths=[]; ports=[[] for _ in range(n)]; deg=[0]*n
    for u,v in core: deg[u]+=1; deg[v]+=1
    for v,l in enumerate(leaves): deg[v]+=l
    def path(u,v,length):
        p=len(paths);paths.append((u,v,length)); ports[u].append((p,0));deg[u]+=1
        if v is not None: ports[v].append((p,1));deg[v]+=1
    for _ in range(2*n):
        path(r.randrange(n),r.randrange(n),r.randrange(6,15))
    for v in range(n):
        i,bits=codes[v]
        target=2*T+k+i//4-leaves[v] if shifted else k+i//4
        while len(ports[v])<target: path(v,None,r.randrange(2,10))
        if deg[v]%2!=i//4: path(v,None,r.randrange(2,10))
    endpoints={}; wanted=[]; direct=[]; nextv=n
    for v,(i,bits) in enumerate(codes):
        a,b=AB[i]; counts=[T+a,T+b]+[(bits>>j)&1 for j in range(k-3)]
        wanted.append(tuple(counts+[deg[v]-sum(counts)]))
        lc=L[i] if shifted else bg
        for _ in range(leaves[v]):
            direct.append((v,nextv,lc)); nextv+=1
        if lc!=bg: counts[lc]-=leaves[v]
        assert min(counts)>=0
        cols=[c for c,num in enumerate(counts) for _ in range(num)]
        assert len(cols)<=len(ports[v])
        cols += [bg]*(len(ports[v])-len(cols)); r.shuffle(cols)
        for port,c in zip(ports[v],cols):
            z=(S if shifted else U)[i][c if c<2 else 2]
            endpoints[port]=(c,z if z<2 else bg)
    edges=[(u,v,bg) for u,v in core]+direct
    for p,(u,v,length) in enumerate(paths):
        w=[None]*length;w[:2]=endpoints[p,0]
        if v is not None: w[-2:]=endpoints[p,1][::-1]
        for start in range(2):
            for t in range(start+2,length,2):
                if w[t] is None:
                    avoid={w[t-2]}
                    if t+2<length and w[t+2] is not None: avoid.add(w[t+2])
                    w[t]=next(c for c in (0,1,bg) if c not in avoid)
        assert all(w[t]!=w[t+2] for t in range(length-2))
        old=u
        for t,c in enumerate(w):
            if t==length-1 and v is not None: new=v
            else: new=nextv;nextv+=1
            edges.append((old,new,c));old=new
    seen=set(); profiles=[[0]*k for _ in range(nextv)]
    for u,v,c in edges:
        e=tuple(sorted((u,v)));assert u!=v and e not in seen;seen.add(e)
        profiles[u][c]+=1;profiles[v][c]+=1
    assert [tuple(p) for p in profiles[:n]]==wanted
    assert all(gcd(*(a-b for a,b in zip(profiles[u],profiles[v])))==1 for u,v,c in edges)
    return len(edges)

if __name__=='__main__':
    local=check_local(); r=Random(32061); m=0; cases=0
    for k in range(3,9):
        for shifted in (False,True):
            for _ in range(100):
                m+=trial(r,k,r.randrange(1,17),shifted);cases+=1
    print(f'PASS {local} local checks; {cases} literal networks; {m} verified edges')
