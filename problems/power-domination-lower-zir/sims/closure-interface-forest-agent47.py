"""Literal constructive checker for the subcubic forest exchange/routing proof.
Run: python closure-interface-forest-agent47.py 4000
Optional --exhaustive (requires networkx) checks all nonisomorphic subcubic
trees of order <=10 and all their maximal ZIr sets.
"""
from collections import deque
from random import Random
import sys

def close(g, seeds, allowed=None, chronology=False):
    n=len(g); blue=set(seeds); fs=[]
    q=deque(range(n)); pending=set(q)
    while q:
        v=q.popleft();pending.remove(v)
        if v not in blue or (allowed is not None and v not in allowed):continue
        white=g[v]-blue
        if len(white)!=1:continue
        w=next(iter(white));blue.add(w);fs.append((v,w))
        for u in g[w]|{w}:
            if u not in pending:pending.add(u);q.append(u)
    return (blue,fs) if chronology else blue

def N(g,S):
    return set(S).union(*(g[v] for v in S))

def components(g,V):
    rem=set(V);out=[]
    while rem:
        s=rem.pop();q=[s];K={s}
        for v in q:
            for w in g[v]&rem:rem.remove(w);q.append(w);K.add(w)
        out.append(K)
    return out

def path(g,a,b):
    par={a:None};q=[a]
    for v in q:
        if v==b:break
        for w in g[v]:
            if w not in par:par[w]=v;q.append(w)
    assert b in par
    out=[]
    while b is not None:out.append(b);b=par[b]
    return out[::-1]

def zir(g,S):
    return all(s not in close(g,S-{s}) for s in S)

def maximal(g,S):
    return zir(g,S) and all(not zir(g,S|{x}) for x in set(range(len(g)))-S)

def greedy(g,rng):
    S=set();order=list(range(len(g)));rng.shuffle(order)
    for x in order:
        if zir(g,S|{x}):S.add(x)
    return S

def solve(g,S):
    n=len(g);V=set(range(n));k=len(S)
    assert zir(g,S)
    C,forces=close(g,S,chronology=True);B=V-C;W=N(g,C)-C;U=B-W
    D={d for d in W if len(g[d]&U)>=2};R=W-D
    T=C-{a for a,b in forces}
    assert len(T)==k
    BD={t for t in C if g[t]&B};Q=T-{next(iter(g[d]&C)) for d in D}
    assert BD<=T
    P={};traces={};good={};counts={'d':len(D),'flips':0,'unresolved':0,'swaps':0,'interior_swaps':0}
    CC=components(g,C);RC=components(g,R)
    cid={v:i for i,K in enumerate(CC) for v in K};rid={v:i for i,A in enumerate(RC) for v in A}
    for d in D:
        p,=g[d]&C;w,=g[p]&R
        assert p not in P and len(g[p]&B)==2
        P[p]=d
        for s in S:
            C0=close(g,S-{s})
            C1,fs=close(g,C0|{d},chronology=True)
            if s not in C1:continue
            t=next(b for a,b in fs if b in C-C0)
            assert cid[t]==cid[s]
            L=path(g,d,t)
            assert L[:3]==[d,p,w]
            for i,v in enumerate(L[1:-1],1):
                if v in C0:assert len(g[v]&B)==2 and L[i-1] in B and L[i+1] in B
            K=CC[cid[s]];newS=(S&K)-{s}|{t}
            assert (t not in S or t==s) and close(g,newS,K-BD)&K==K, (g,S,d,s,t,L)
            traces[p]=(L,s,t);good[t]=s
            break
        else:raise AssertionError(('not maximal',g,S,d))
    assert len(P)==len(D)
    boundaryQ=Q&BD;interiorQ=Q-BD
    flips={}
    def base():
        Y=D|(boundaryQ-set(flips))|set(flips.values())
        X=close(g,N(g,Y),R|U)
        assert BD<=X
        return Y,X
    while True:
        Y,X=base();change=False;ports={}
        for A_i,A in enumerate(RC):
            for w in A-X:
                assert len(g[w]&R)<=1
                if len(g[w]&R)==1: assert not (g[w]&U)
                for t in g[w]&C:
                    assert t in traces
                    L,s,target=traces[t];j=L.index(t);assert L[j+1]==w
                    h=j+1
                    while h+1<len(L) and L[h+1] in A:h+=1
                    r=L[h];q=L[h+1]
                    assert q in C
                    if r in X:
                        assert q in boundaryQ-set(flips) and len(g[q]&B)==2 and len(g[r]&B)==2 and g[r]&C=={q}
                        assert h+2<len(L) and L[h+2] in R and rid[L[h+2]]!=A_i
                        flips[q]=r;traces[q]=(L,s,target);counts['flips']+=1;change=True;break
                    else:
                        assert q==target and q!=t and q in traces
                        ports.setdefault(A_i,set()).add(q)
                if change:break
            if change:break
        if not change:break
    inactive={i for i,A in enumerate(RC) if A-X};counts['unresolved']=len(inactive)
    for i in inactive:assert len(ports[i])>=2
    blocked={t:rid[w] for w in R-X for t in g[w]&C}
    processed=set();chosen=set()
    while inactive:
        degrees={i:[] for i in range(len(CC))}
        for t,Ai in blocked.items():
            if Ai in inactive:degrees[cid[t]].append(t)
        t=next((ts[0] for i,ts in degrees.items() if len(ts)==1 and ts[0] in ports[blocked[ts[0]]]),None)
        assert t is not None, (g,S,inactive,ports,blocked,degrees)
        i=cid[t];K=CC[i];assert i not in processed
        s=good[t];newS=(S&K)-{s}|{t}
        local,fs=close(g,newS,K-BD,True);assert K<=local
        TT=K-{a for a,b in fs};assert t in TT and BD&K<=TT
        assert len(TT-BD)==len(interiorQ&K)
        chosen|=TT-BD;counts['swaps']+=1;counts['interior_swaps']+=bool((TT-BD)!=(interiorQ&K))
        processed.add(i);inactive.remove(blocked[t])
    for i,K in enumerate(CC):
        if i not in processed:chosen|=interiorQ&K
    Y|=chosen
    assert len(Y)<=k and close(g,N(g,Y))==V, (g,S,Y,close(g,N(g,Y)),counts)
    return counts

def tree(rng,n):
    g=[set() for _ in range(n)];avail=[0]
    for v in range(1,n):
        u=rng.choice(avail);g[u].add(v);g[v].add(u)
        if len(g[u])==3:avail.remove(u)
        avail.append(v)
    perm=list(range(n));rng.shuffle(perm);h=[set() for _ in g]
    for u in range(n):h[perm[u]]={perm[v] for v in g[u]}
    return h

def special():
    edges=[(1,0),(1,2),(1,4),(0,5),(0,8),(2,3),(5,6),(5,7),
           (6,10),(9,10),(6,11),(11,12),(11,13),(9,14),(14,15),(14,16)]
    g=[set() for _ in range(17)]
    for u,v in edges:g[u].add(v);g[v].add(u)
    S={3,7,8,9};assert maximal(g,S)
    print('explicit 17-vertex case PASS',solve(g,S))

def exhaustive():
    import networkx as nx
    tot={};ct=0
    for n in range(1,11):
        for G in nx.nonisomorphic_trees(n) if n>=2 else [nx.empty_graph(1)]:
            g=[set(G[v]) for v in range(n)]
            if max(map(len,g))>3:continue
            cls=[sum(1<<i for i in close(g,{j for j in range(n) if m>>j&1})) for m in range(1<<n)]
            irr=[all(not(cls[m^(1<<i)]>>i&1) for i in range(n) if m>>i&1) for m in range(1<<n)]
            for m in range(1<<n):
                if not irr[m] or any(irr[m|(1<<i)] for i in range(n) if not m>>i&1):continue
                S={i for i in range(n) if m>>i&1};c=solve(g,S);ct+=1
                for key,val in c.items():tot[key]=tot.get(key,0)+val
    print('exhaustive PASS',ct,tot)

if __name__=='__main__':
    rng=Random(471834);totals={};num=int(sys.argv[1]) if len(sys.argv)>1 and sys.argv[1].isdigit() else 4000
    for i in range(num):
        g=tree(rng,rng.randrange(5,55));S=greedy(g,rng);c=solve(g,S)
        for key,val in c.items():totals[key]=totals.get(key,0)+val
    print('random PASS',num,totals)
    special()
    if '--exhaustive' in sys.argv:exhaustive()
