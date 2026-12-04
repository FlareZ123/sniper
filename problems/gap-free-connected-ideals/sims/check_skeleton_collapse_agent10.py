#!/usr/bin/env python3
"""Finite diagnostics of relative elementary collapses; the proof is analytic."""
from math import comb
import networkx as nx

def subsets(mask):
    s=mask
    while True:
        yield s
        if not s: break
        s=(s-1)&mask

def components(mask,adj):
    sizes=[]
    while mask:
        todo=mask&-mask; seen=0
        while todo:
            bit=todo&-todo; todo^=bit; seen|=bit
            todo |= adj[bit.bit_length()-1] & mask & ~seen
        sizes.append(seen.bit_count()); mask ^= seen
    return sorted(sizes,reverse=True)

def check(g):
    n=len(g); full=(1<<n)-1
    adj=[sum(1<<j for j in g.neighbors(i)) for i in range(n)]
    cs=[components(m,adj) for m in range(1<<n)]
    first=[x[0] if x else 0 for x in cs]
    second=max((x[1] if len(x)>1 else 0 for x in cs),default=0)
    connected={s:[] for s in range(2,n+1)}
    for S in range(1<<n):
        s=S.bit_count()
        if s<2 or first[S]!=s:continue
        A=full^S
        for i in range(n):
            if S>>i&1:A &= ~adj[i]
        connected[s].append((S,A))
    num=pairs=removed=0
    for q in range(max(2,second+1),n+1):
        base={m for m in range(1<<n) if first[m]<q}
        for r in range(q,n+1):
            F={m for m in range(1<<n) if first[m]<=r}
            M=0; lower=set()
            for s in range(r,q-1,-1):
                for S,A in connected[s]:
                    if not A:continue
                    a=A&-A; rest=A^a
                    if rest.bit_count()>=r-s:M+=comb(rest.bit_count(),r-s)
                    for U in sorted(subsets(rest),key=int.bit_count,reverse=True):
                        if U.bit_count()<r-s:break
                        f=S|U; h=f|a
                        assert f in F and h in F
                        assert {k for k in F if k&f==f}=={f,h}
                        if f.bit_count()==r:lower.add(f)
                        F.remove(f);F.remove(h);pairs+=1
            assert base<=F and {m for m in range(1<<n) if m.bit_count()<r}<=F
            Y=base|{m for m in range(1<<n) if m.bit_count()<=r}
            assert F<=Y and Y-F==lower and len(lower)==M
            assert all((m^b) in F for m in F for b in (1<<j for j in range(n)) if m&b)
            num+=1;removed+=M
    return num,pairs,removed

if __name__=='__main__':
    count=cases=pairs=removed=0
    for g in nx.graph_atlas_g():
        a,b,c=check(g);count+=1;cases+=a;pairs+=b;removed+=c
    print('PASS:',count,'atlas graphs,',cases,'q/r cases,',pairs,'certified free pairs,',removed,'removed top-skeleton faces')
