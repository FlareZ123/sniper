#!/usr/bin/env python3
"""Literal triangle-port certificates with degree residues all 2 mod rad(s)."""
from collections import Counter
from math import prod
import random
from palette_degree_ports_agent47 import Group, factor, types, chromatic


def parity_balance(n,edges):
    ds=[0]*n
    for u,v in edges:ds[u]+=1;ds[v]+=1
    odd=[v for v in range(n) if ds[v]%2];assert len(odd)%2==0
    E=edges.copy()
    for i in range(0,len(odd),2):E.extend([(odd[i],n),(odd[i+1],n)]);n+=1
    return n,E


def subgroup(g,k):
    r=k-1;gens=[0]*r
    for p,a in factor(g.s):
        left=min(a,r);i=0
        for j,(q,b) in enumerate(g.tp):
            if q!=p or not left:continue
            c=min(b,left);z=g.scale(p**(b-c),g.basis[j]);gens[i]=g.add(gens[i],z);left-=c;i+=1
        assert left==0
    gens=[z for z in gens if z];M=g.subgroup(gens)
    assert len(M)==prod(p**min(a,r) for p,a in factor(g.s))>=4
    if len(gens)==1:gens.append(g.scale(2,gens[0]))
    assert 2<=len(gens)<=r and 0 not in gens and len(gens)==len(set(gens))
    a=next(x for x in M if x and all(g.add(x,z) for z in gens))
    P=[a]+[g.add(a,z) for z in gens]
    assert 0 not in P and 3<=len(P)<=k
    return M,gens,a,P


def build(g,n,edges,k,known_clique=False):
    n0=n
    R=prod(p for p,a in factor(g.s))
    if R%2==0:n,edges=parity_balance(n,edges)
    M,Z,a,P=subgroup(g,k)
    if known_clique:
        cmax=n0;colors={v:v for v in range(n0)}
        for v in range(n0,n):
            bad={colors[u] for a,b in edges for u in ([a] if b==v else [b] if a==v else [])}
            colors[v]=next(c for c in range(n0) if c not in bad)
        assert all(colors[u]!=colors[v] for u,v in edges)
    else:cmax,colors=chromatic(n,edges,range(n))
    if cmax>len(M):return False,0
    D=[0]*n
    for u,v in edges:D[u]+=1;D[v]+=1
    T=[next(t for t in range(g.s-1,g.s-1+R) if (D[v]+2*t-2)%R==0) for v in range(n)]
    baseline=g.add(P[0],P[1]);choices={}
    for i in range(2,len(P)):
        for x,z in [(P[0],P[i]),(P[1],P[i])]:
            choices[g.sub(g.add(x,z),baseline)]=(x,z)
    reps={0:[]};Q=[0]
    for m in Q:
        for delta in choices:
            h=g.add(m,delta)
            if h not in reps:reps[h]=reps[m]+[delta];Q.append(h)
    assert set(reps)==set(M) and max(map(len,reps.values()))<=len(M)-1
    cs=sorted(M);W=[cs[colors[v]] for v in range(n)]
    labels=[(u,v,a) for u,v in edges];nn=n
    for v in range(n):
        b=g.add(g.scale(D[v],a),g.scale(T[v],baseline));m=g.sub(W[v],b)
        pairs=[choices[z] for z in reps[m]]+[(P[0],P[1])]*(T[v]-len(reps[m]))
        for x,z in pairs:
            y=next(y for y in P if g.add(x,y)!=W[v] and g.add(z,y)!=W[v]);labels.extend([(v,nn,x),(v,nn+1,z),(nn,nn+1,y)]);nn+=2
    actual=[0]*nn;deg=[0]*nn
    for u,v,x in labels:
        assert x in P;actual[u]=g.add(actual[u],x);actual[v]=g.add(actual[v],x);deg[u]+=1;deg[v]+=1
    assert actual[:n]==W and all(actual[u]!=actual[v] for u,v,x in labels)
    assert all(d%R==2%R for d in deg)
    return True,len(labels)


def main():
    rng=random.Random(471281);S=Counter()
    for s in range(4,33):
        for tp in types(s):
            g=Group(tp);A=max(a for p,a in factor(s))
            for k in range(3,max(4,A+2)):
                for _ in range(5):
                    n=rng.randrange(2,8);p=rng.random();E=[(u,v) for u in range(n) for v in range(u+1,n) if rng.random()<p]
                    ans,ne=build(g,n,E,k);chi,_=chromatic(n,E,range(n));cap=prod(p**min(a,k-1) for p,a in factor(s))
                    assert ans==(chi<=cap);S['tests']+=1;S['positive']+=ans;S['edges']+=ne
    # Sharpness under all-adjacent-degree-difference divisibility: literal
    # full cliques plus parity balance, including noncyclic groups.
    for p,k,a in [(2,3,2),(2,3,3),(2,4,3),(2,5,4),(3,3,2),(3,4,3)]:
        n=p**(k-1);E=[(u,v) for u in range(n) for v in range(u+1,n)]
        for tp in types(p**a):
            ans,ne=build(Group(tp),n,E,k,True);assert ans;S['sharp']+=1;S['edges']+=ne
    print(dict(S));print('PASS literal triangle-port weights and all degree residues')

if __name__=='__main__':main()
