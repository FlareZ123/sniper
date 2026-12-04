#!/usr/bin/env python3
"""Exact small-order diagnostic for the 2-factor ambiguity theorem.
Enumerate every labeled one-edge extension of every target card (not just
shared-endpoint transfers); derive each good card by unique regular completion.
No bound on its multiplicity or allowed orbit type is used to prune rivals.
Run: python3 twofactor_check_agent10.py [ordinary_max=14] [bipartite_part_max=8]
"""
from collections import Counter
from itertools import combinations
import sys

def partitions(n, minimum=3, step=1):
    if n == 0:
        yield ()
    for a in range(minimum,n+1,step):
        for p in partitions(n-a,a,step):
            yield (a,)+p

def edge(u,v):
    return (u,v) if u<v else (v,u)

def graph_cycles(parts):
    E=set(); a=0
    for k in parts:
        E.update(edge(a+i,a+(i+1)%k) for i in range(k)); a+=k
    return E

def adjacency(n,E):
    A=[set() for _ in range(n)]
    for u,v in E:
        A[u].add(v); A[v].add(u)
    return A

def components(A):
    unseen=set(range(len(A))); out=[]
    while unseen:
        r=min(unseen); unseen.remove(r); S={r}; Q=[r]
        for u in Q:
            for v in A[u]&unseen:
                unseen.remove(v); S.add(v); Q.append(v)
        out.append(S)
    return out

def bipartition(A):
    color={0:0}; Q=[0]
    for u in Q:
        for v in A[u]:
            if v not in color:
                color[v]=1-color[u]; Q.append(v)
            elif color[u]==color[v]:
                return None
    if len(color)!=len(A): return None
    return color

def factor_signature(n, E, mode, deleted):
    """Return exact isomorphism invariant of a regular completion and orbit.
    (None means it is not in this family.) For bipartite mode n>=10 the
    completion must be connected and have equal part sizes; no assumed coloring.
    """
    if mode=='direct': F=E
    elif mode=='complement': F=set(combinations(range(n),2))-E
    else:
        color=bipartition(adjacency(n,E))
        if color is None or sum(color.values())*2 != n: return None
        F={edge(u,v) for u in range(n) for v in range(u+1,n)
           if color[u]!=color[v]}-E
    A=adjacency(n,F)
    if any(len(x)!=2 for x in A): return None
    C=components(A); p=tuple(sorted(map(len,C))); u,v=deleted
    U=next(S for S in C if u in S); V=next(S for S in C if v in S)
    if mode=='direct':
        if U!=V: raise AssertionError('edge endpoints on different cycles')
        return p,('cycle',len(U))
    if U!=V: return p,('cross',*sorted((len(U),len(V))))
    Q=[u]; dist={u:0}
    for x in Q:
        for y in A[x]:
            if y not in dist: dist[y]=dist[x]+1;Q.append(y)
    return p,('chord',len(U),dist[v])

def check(parts,mode):
    n=sum(parts); F=graph_cycles(parts); allE=set(combinations(range(n),2))
    if mode=='direct': G=F
    elif mode=='complement': G=allE-F
    else:
        # Every constructed cycle is even and occupies a consecutive interval
        # starting at an even index, hence parity is a valid bipartition.
        G={(u,v) for u,v in allE if (u-v)%2}-F
    if not G or G==allE: return None
    r=2*len(G)//n
    cap=Counter()
    for e in G:
        s=factor_signature(n,G,mode,e)
        assert s and s[0]==parts,(parts,mode,e,s)
        cap[s[1]]+=1
    # Cache repeated labeled extension graphs. Every rival sharing a card
    # has a labeling among these; good-deletion checks use degree deficits.
    seen=set(); ambig=set(); counts=Counter()
    for e in sorted(G):
        for f in sorted(allE-G):
            H=(G-{e})|{f}; frozen=frozenset(H)
            if frozen in seen: continue
            seen.add(frozen)
            D=[len(x) for x in adjacency(n,H)]
            assert D!=[r]*n # regular G cannot be changed by one edge transfer
            good=Counter()
            for a,b in H:
                if D[a]<r or D[b]<r: continue
                K=H-{(a,b)}
                d=D.copy(); d[a]-=1;d[b]-=1
                deficit=[i for i in range(n) if d[i]==r-1]
                if len(deficit)!=2 or any(x not in (r,r-1) for x in d): continue
                restore=edge(*deficit)
                if restore in K: continue
                sig=factor_signature(n,K|{restore},mode,restore)
                if sig is not None and sig[0]==parts:
                    good[sig[1]]+=1
            assert good,(parts,mode,e,f)
            assert sum(good.values())<=2,(parts,mode,e,f,good)
            clipped=good&cap
            counts[sum(clipped.values())]+=1
            assert sum(clipped.values())<=2,(parts,mode,e,f,clipped)
            if sum(clipped.values())==2:
                assert len(clipped)==1,(parts,mode,e,f,clipped)
                ambig.add(next(iter(clipped)))
    expected={o for o in cap if (o[0]=='chord' or
                      (mode=='direct' and o[1]>=4)) and cap[o]>=2}
    assert ambig==expected,(parts,mode,ambig,expected)
    return len(seen),counts[1],counts[2],len(cap),len(ambig)

def main():
    maxn=int(sys.argv[1]) if len(sys.argv)>1 else 14
    maxpart=int(sys.argv[2]) if len(sys.argv)>2 else 8
    totals=[0]*6
    for mode in ('direct','complement','bipartite'):
        sub=[0]*6
        cases=(p for n in range(3,maxn+1) for p in partitions(n)) if mode!='bipartite' else (
            p for n in range(10,2*maxpart+1,2) for p in partitions(n,4,2))
        for p in cases:
            c=check(p,mode)
            if c is None: continue
            for i,v in enumerate((1,)+c): sub[i]+=v
        print(mode,dict(zip(('targets','extensions','single','pairs','types','ambiguous_types'),sub)),flush=True)
        totals=[a+b for a,b in zip(totals,sub)]
    print('PASS',dict(zip(('targets','extensions','single','pairs','types','ambiguous_types'),totals)))
if __name__=='__main__': main()
