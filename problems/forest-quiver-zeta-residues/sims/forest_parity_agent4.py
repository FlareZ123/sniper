#!/usr/bin/env python3
"""Exact rational diagnostics for the outward-tree normalized residue recurrence.
NetworkX supplies only the test trees. Fractions evaluate all identities exactly.
No finite computation is a premise of the analytic theorem.
"""
from fractions import Fraction as Q
from itertools import product
import random
import networkx as nx


def add(a,b,c=1):
    out=dict(a)
    for e,v in b.items():
        out[e]=out.get(e,Q(0))+c*v
        if not out[e]: del out[e]
    return out

def mul(a,b):
    out={}
    for e,c in a.items():
        for f,d in b.items():
            out[e+f]=out.get(e+f,Q(0))+c*d
    return {e:c for e,c in out.items() if c}

def check(children,weights,n,x,brute=True):
    m=len(weights); M=sum(weights); r=n-1; z=x**(-M*n)
    mass=[0]*m; sizes=[0]*m
    single=set(); powcache={0:Q(1)}
    def u(e):
        if e not in powcache: powcache[e]=x**e
        return powcache[e]
    def prep(v):
        for w in children[v]: prep(w)
        mass[v]=weights[v]+sum(mass[w] for w in children[v]); sizes[v]=sum(sizes[w]+1 for w in children[v])
    prep(0)
    for w in range(1,m): single.add(M*r+mass[w])
    def S(a): return sum(c/(1-z*u(e)) for e,c in a.items())
    def P(a,s): return sum(c/u(e*s) for e,c in a.items())
    Dchecks=0
    def solve(v):
        nonlocal Dchecks
        F={0:Q(1)}; child=[]
        for w in children[v]:
            G,Sw=solve(w); b=M*r+mass[w]; ub=u(b)
            # Normalized exponential coefficients: branch F_e(k)/A_e.
            branch={}
            for e,c in G.items():
                ue=u(e); assert e!=b
                branch=add(branch,{e:c*(1-ub)*ue/(ue-ub), b:c*(1-ub)*ub/(ub-ue)})
            assert branch[0]==1
            K=(1-ub)/(1-z*ub)
            assert S(branch)==K*Sw
            F=mul(F,branch); child.append(branch)
            for s in range(1,7):
                rhs=(ub-1)*sum(P(G,s-j)/u(b*j) for j in range(1,s))
                assert P(branch,s)==rhs and 0<=rhs<=1
        h=len(child); U=add(F,{0:Q(h-1)})
        for branch in child: U=add(U,branch,-1)
        assert all(e>M*n for e in U)
        D=sum(c/(z*u(e)-1) for e,c in U.items())
        assert D>=0
        for s in range(1,7):
            pv=[P(c,s) for c in child]; assert all(0<=a<=1 for a in pv)
            union=product_prob(pv)-1+sum(1-a for a in pv)
            assert P(U,s)==union and union>=0
            assert P(F,s)==product_prob(pv)
        normalized=S(F)
        assert normalized==sum(S(c) for c in child)+(1-h)/(1-z)-D
        Dchecks+=1
        return F,normalized
    F,Sroot=solve(0)
    A=Q(1)
    for w in range(1,m): A/=1-u(M*r+mass[w])
    H=(1-z)*A*Sroot
    if brute:
        d=[1-len(c) for c in children]; E=[w+M*r*t for w,t in zip(weights,d)]
        ideals=[]; factors={}
        for a in range(1,(1<<m)-1):
            if any((a>>w)&1 and not (a>>v)&1 for v in range(m) for w in children[v]): continue
            e=sum(E[v] for v in range(m) if (a>>v)&1); assert e!=0
            ideals.append(a); factors[a]=1/(u(e)-1)
        chain={}
        for a in ideals:
            chain[a]=factors[a]*(1+sum(v for b,v in chain.items() if b&a==b))
        assert H==1+sum(chain.values())
    depth=[0]*m
    def dep(v):
        for w in children[v]: depth[w]=depth[v]+1; dep(w)
    dep(0)
    parity=all((depth[v]%2==1 if not children[v] else depth[v]%2==0 if len(children[v])>=2 else True) for v in range(m))
    if parity: assert Sroot<0 and H*((-1)**m)>0
    return Dchecks,int(parity)

def product_prob(a):
    p=Q(1)
    for x in a: p*=x
    return p

def rooted(T,root):
    order=list(nx.bfs_tree(T,root)); ids={v:i for i,v in enumerate(order)}
    return [[ids[w] for w in T[v] if ids[w]>ids[v]] for v in order]

def parity_tree(rng):
    # Make a nontrivial branching skeleton with every branching depth even.
    ch=[[]]
    def addchild(v):
        w=len(ch); ch.append([]); ch[v].append(w); return w
    def build(v,k):
        h=rng.randint(2,3)
        for i in range(h):
            if i==0 and k:
                w=addchild(v); u=addchild(w); build(u,k-1)
            else:
                w=addchild(v)
                if rng.randrange(3)==0 and k:
                    w=addchild(w); w=addchild(w)
    build(0,rng.randrange(1,4)); return ch

def main():
    rng=random.Random(20261206); cases=nodes=parity=literal=0
    for m in range(2,8):
        for T in nx.nonisomorphic_trees(m):
            for root in T:
                if T.degree(root)<2: continue
                ch=rooted(T,root)
                for n,x in [(2,Q(2)),(3,Q(3,2))]:
                    d,p=check(ch,[rng.randint(1,3) for _ in ch],n,x)
                    cases+=1;nodes+=d;parity+=p;literal+=1
    for _ in range(20):
        ch=parity_tree(rng)
        d,p=check(ch,[rng.randint(1,3) for _ in ch],2,Q(3,2),len(ch)<=11)
        assert p
        cases+=1;nodes+=d;parity+=p;literal+=int(len(ch)<=11)
    print(f'PASS: {cases} rooted weighted instances, {nodes} exact vertex recurrences, {literal} literal ideal-chain comparisons, {parity} parity-family signs')
if __name__=='__main__': main()
