#!/usr/bin/env python3
"""Independent exact regression for one-cut decomposition and separator support/DP.
Python standard library; no external data. Bitmask vertices; empty not a fort.
"""
from itertools import combinations
from collections import Counter
from random import Random

def bits(s):
    while s:
        b=s&-s; s-=b; yield b.bit_length()-1

def subs(s):
    t=s
    while True:
        yield t
        if not t: break
        t=(t-1)&s

def adj(n, edges):
    a=[0]*n
    for u,v in edges: a[u]|=1<<v; a[v]|=1<<u
    return a

def fort(a,S,V):
    return bool(S) and all((a[v]&S).bit_count()!=1 for v in bits(V^S))

def minimal(a,V):
    out=[]
    for S in sorted(subs(V),key=int.bit_count):
        if fort(a,S,V) and not any(F&S==F for F in out): out.append(S)
    return out

def components(a,V):
    out=[]
    while V:
        reached=V&-V
        while True:
            nr=reached
            for u in bits(reached): nr |= a[u]&V
            if nr==reached: break
            reached=nr
        out.append(reached); V^=reached
    return out

def one_cut(a,v,truth=None):
    V=(1<<len(a))-1; b=1<<v; H=components(a,V^b)
    truth=minimal(a,V) if truth is None else truth
    A=[];B=[];C=[];D=[]
    for h in H:
        m=minimal(a,h); mv=minimal(a,h|b)
        A.append([f^b for f in mv if f&b and not any(g&f==g for g in m)])
        B.append([f^b for f in mv if f&b and any(g&f==g for g in m)])
        C.append([f for f in mv if not f&b])
        D.append([g for g in m if (g&a[v]).bit_count()==1])
    from itertools import product
    through={b|sum(s) for s in product(*A)}
    for i in range(len(H)):
        through|={b|sum(s) for s in product(*(B[j] if j==i else A[j] for j in range(len(H))))}
    avoid=set(sum(C,[]))
    for i,j in combinations(range(len(H)),2):
        avoid|={f|g for f in D[i] for g in D[j]}
    assert through=={f for f in truth if f&b}, (a,v,through,truth)
    assert avoid=={f for f in truth if not f&b}, (a,v,avoid,truth)

def support_bound(a,B,truth):
    V=(1<<len(a))-1; H=components(a,V^B); k=B.bit_count()
    for F in truth:
        T=F&B; actual=sum(bool(F&h) for h in H)
        M=sum(any((a[u]&T).bit_count()==1 for u in bits(h)) for h in H)
        bound=M+k-T.bit_count() if T else k+1
        assert actual<=bound, (a,B,F,actual,bound)

def signature_count(a,B,x):
    """Count minimal forts containing x in B via exact component signatures."""
    V=(1<<len(a))-1; bverts=tuple(bits(B)); zero=(0,)*len(bverts)
    H=components(a,V^B); ans=0
    for T in subs(B):
        if not T>>x&1: continue
        us=tuple(subs(T))
        def signature(h,S):
            sig=[]
            for U in us:
                states=set()
                for W in subs(S):
                    if all((a[v]&(W|U)).bit_count()!=1 for v in bits(h^W)):
                        c=tuple(min(2,(a[v]&W).bit_count()) for v in bverts)
                        states.add((c,bool(W),W!=S))
                sig.append(frozenset(states))
            return tuple(sig)
        def merge(P,Q):
            return tuple(frozenset((tuple(min(2,p+q) for p,q in zip(c,d)),n or m,s or t)
                for c,n,s in r for d,m,t in w) for r,w in zip(P,Q))
        identity=tuple(frozenset({(zero,False,False)}) for _ in us)
        dp=Counter({identity:1})
        for h in H:
            local=Counter(signature(h,S) for S in subs(h)); nxt=Counter()
            for p,pn in dp.items():
                for q,qn in local.items(): nxt[merge(p,q)]+=pn*qn
            dp=nxt
        def boundary_valid(U,c):
            return all(((a[v]&U).bit_count()+d)!=1 for v,d in zip(bverts,c) if not U>>v&1)
        for p,mult in dp.items():
            valid=False; bad=False
            for U,r in zip(us,p):
                for c,n,s in r:
                    if not boundary_valid(U,c): continue
                    if U==T and not s: valid=True
                    if (U or n) and (U!=T or s): bad=True
            if valid and not bad: ans+=mult
    return ans

def main():
    graphs=cuts=sep_tests=dp_tests=0
    for n in range(1,6):
        es=list(combinations(range(n),2)); V=(1<<n)-1
        for m in range(1<<len(es)):
            a=adj(n,(es[i] for i in bits(m))); truth=minimal(a,V); graphs+=1
            for v in range(n): one_cut(a,v,truth); cuts+=1
            for k in range(min(2,n)+1):
                for bt in combinations(range(n),k):
                    B=sum(1<<v for v in bt); support_bound(a,B,truth); sep_tests+=1
                    # Through-count DP checked exhaustively for n<=4, and all genuine
                    # two-separators in connected graphs of order 5.
                    if n<=4 or (k==2 and len(components(a,V))==1 and len(components(a,V^B))>1):
                        for x in bt:
                            assert signature_count(a,B,x)==sum(bool(f>>x&1) for f in truth),(a,B,x)
                            dp_tests+=1
    rng=Random(1387)
    for n in range(6,10):
        es=list(combinations(range(n),2)); V=(1<<n)-1
        for _ in range(50):
            a=adj(n,(e for e in es if rng.random()<rng.choice([.2,.35,.5,.75]))); truth=minimal(a,V); graphs+=1
            for v in range(n): one_cut(a,v,truth); cuts+=1
            for k in range(1,4):
                bt=rng.sample(range(n),k); B=sum(1<<v for v in bt)
                support_bound(a,B,truth);sep_tests+=1
                x=bt[0]; assert signature_count(a,B,x)==sum(bool(f>>x&1) for f in truth),(a,B,x);dp_tests+=1
    # Sharp support bound with min degree 2: k+1 triangles, linked by k vertices.
    for k in range(1,6):
        n=4*k+3; a=adj(n,[(3*i+j,3*i+(j+1)%3) for i in range(k+1) for j in range(3)] + [(3*(k+1)+i,3*j) for i in range(k) for j in (i,i+1)])
        B=sum(1<<(3*(k+1)+i) for i in range(k)); F=sum(3<<(3*i) for i in range(k+1));V=(1<<n)-1
        assert fort(a,F,V) and not any(fort(a,S,V) for S in subs(F) if S!=F)
        assert min(z.bit_count() for z in a)>=2 and len(components(a,V^B))==k+1
        support_bound(a,B,[F]);sep_tests+=1
    print(f'PASS graphs={graphs} vertex_decompositions={cuts} separator_support_checks={sep_tests} signature_DP_checks={dp_tests} sharp_leafless_examples=5')
if __name__=='__main__':main()
