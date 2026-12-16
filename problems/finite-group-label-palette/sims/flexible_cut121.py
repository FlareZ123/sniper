#!/usr/bin/env python3
"""Exact graph-only flexible-cut finder for the signed C8 normal form.
Vertices numbered 0..n-1; edges simple and undirected. No dependencies.
"""
from itertools import combinations, product
from random import Random
import argparse

def components(n, edges, allowed=None):
    if allowed is None: allowed=set(range(n))
    adj=[[] for _ in range(n)]
    for u,v in edges:
        if u in allowed and v in allowed: adj[u].append(v);adj[v].append(u)
    out=[]; seen=set()
    for s in sorted(allowed):
        if s in seen: continue
        seen.add(s); q=[s]
        for u in q:
            for v in adj[u]:
                if v not in seen:seen.add(v);q.append(v)
        out.append(q)
    return out

def sat(n,clauses):
    """Literal 2*v+b means x[v]=b. Return model and SCC labels, or None."""
    adj=[[] for _ in range(2*n)]; rev=[[] for _ in range(2*n)]
    for a,b in clauses:
        for u,v in ((a^1,b),(b^1,a)):adj[u].append(v);rev[v].append(u)
    seen=[False]*(2*n); order=[]
    for s in range(2*n):
        if seen[s]:continue
        seen[s]=True; stack=[(s,0)]
        while stack:
            u,i=stack[-1]
            if i==len(adj[u]):order.append(u);stack.pop();continue
            v=adj[u][i];stack[-1]=(u,i+1)
            if not seen[v]:seen[v]=True;stack.append((v,0))
    cc=[-1]*(2*n);k=0
    for s in reversed(order):
        if cc[s]>=0:continue
        q=[s];cc[s]=k
        for u in q:
            for v in rev[u]:
                if cc[v]<0:cc[v]=k;q.append(v)
        k+=1
    if any(cc[2*i]==cc[2*i+1] for i in range(n)):return None
    x=[int(cc[2*i+1]>cc[2*i]) for i in range(n)]
    assert all(x[a//2]==a%2 or x[b//2]==b%2 for a,b in clauses)
    return x,cc

def blocks(n,cc):
    groups={}
    for i in range(n):groups.setdefault(tuple(sorted((cc[2*i],cc[2*i+1]))),set()).add(i)
    return list(groups.values())

def shifted(clauses,T):
    return [(a^int(a//2 in T),b^int(b//2 in T)) for a,b in clauses]

def flip(x,T):return [v^int(i in T) for i,v in enumerate(x)]

def toggle(P,term):
    t=tuple(sorted(set(term)))
    if t in P:P.remove(t)
    else:P.add(t)

def value(P,x):return sum(all(x[i] for i in t) for t in P)%2

def derivative(P,T):
    Q=set()
    for t in P:
        inside=[i for i in t if i in T]
        for k in range(1,len(inside)+1):
            for u in combinations(inside,k):toggle(Q,[i for i in t if i not in u])
    return Q

def linear_one(n,clauses,P,initial=None):
    assert all(len(t)<=1 for t in P)
    a=sat(n,clauses) if initial is None else initial
    if a is None:return None
    x,cc=a
    if value(P,x):return x
    for T in blocks(n,cc):
        if not sum((i,) in P for i in T)%2:continue
        b=sat(n,clauses+shifted(clauses,T))
        if b is not None:
            y=b[0]
            if not value(P,y):y=flip(y,T)
            assert value(P,y)
            return y
    return None

def quadratic_one(n,clauses,P,initial=None):
    assert all(len(t)<=2 for t in P)
    a=sat(n,clauses) if initial is None else initial
    if a is None:return None
    x,cc=a
    if value(P,x):return x
    if all(len(t)<=1 for t in P):return linear_one(n,clauses,P,a)
    for T in blocks(n,cc):
        D=derivative(P,T)
        if not D:continue
        y=linear_one(n,clauses+shifted(clauses,T),D)
        if y is not None:
            if not value(P,y):y=flip(y,T)
            assert value(P,y)
            return y
    return None

def good(n,edges,F,U):
    """Independent literal verifier; U is a set."""
    if len(U)%2!=1:return False
    cut=[(u,v) for u,v in edges if (u in U)!=(v in U)]
    return all(sum(v not in F for v in c)<=1 for c in components(n,cut))

def find_good(n,edges,F):
    """Return odd good cut, or None iff no graph-only cut exists.
    FPT in # flexible vertices of degree >=4 or with a flexible neighbor.
    """
    F=set(F); R=set(range(n))-F
    adj=[[] for _ in range(n)]
    for u,v in edges:adj[u].append(v);adj[v].append(u)
    comp=components(n,edges,R); ci={v:i for i,c in enumerate(comp) for v in c};k=len(comp)
    H=sorted(v for v in F if len(adj[v])>=4 or any(w in F for w in adj[v]));Hset=set(H)
    L=sorted(F-Hset)
    def finish(x,h,free=None):
        U={v for v in R if x[ci[v]]}|{v for v in H if h[v]}
        for v in L:
            bits=[x[ci[w]] for w in adj[v]]
            if bits and sum(bits)*2>len(bits):U.add(v)
        if len(U)%2==0:
            assert free is not None
            U.symmetric_difference_update([free])
        assert good(n,edges,F,U)
        return U
    for bits in product(range(2),repeat=len(H)):
        h=dict(zip(H,bits)); clauses=[]
        cutH=[(u,v) for u,v in edges if u in Hset and v in Hset and h[u]!=h[v]]
        for c in components(n,cutH,Hset):
            boundary=[(w,2*ci[w]+h[v]) for v in c for w in adj[v] if w in R]
            # Literal is agreement. Distinct rigid vertices cannot both disagree.
            clauses.extend((a,b) for (w,a),(z,b) in combinations(boundary,2) if w!=z)
        clauses=list(set(clauses)); init=sat(k,clauses)
        if init is None:continue
        P=set()
        for i,c in enumerate(comp):
            if len(c)%2:toggle(P,[i])
        if sum(bits)%2:toggle(P,[])
        for v in L:
            ns=[ci[w] for w in adj[v]]
            if len(ns)<=1:return finish(init[0],h,v)
            if len(ns)==2:
                i,j=ns
                if i!=j:
                    for b in (0,1):
                        other=sat(k,clauses+[(2*i+b,2*i+b),(2*j+(1-b),2*j+(1-b))])
                        if other is not None:return finish(other[0],h,v)
                toggle(P,[i])
            else:
                assert len(ns)==3
                for i,j in combinations(ns,2):toggle(P,[i,j])
        x=quadratic_one(k,clauses,P,init)
        if x is not None:return finish(x,h)
    return None

def old_test(n,edges,F):
    return any(any(len(c)%2 for c in components(n,[(u,v) for u,v in edges if not (u in S and v in S)])) for S in [F]+[F|{w} for w in set(range(n))-F])

def brute(n,edges,F):
    for m in range(1<<n):
        if m.bit_count()%2:
            U={i for i in range(n) if m>>i&1}
            if good(n,edges,F,U):return U
    return None

def coloring(n,edges):
    adj=[[] for _ in range(n)]
    for u,v in edges:adj[u].append(v);adj[v].append(u)
    c=[-1]*n;par=[None]*n;c[0]=0;q=[0]
    for u in q:
        for v in adj[u]:
            if c[v]<0:c[v]=1-c[u];par[v]=u;q.append(v)
            assert c[v]!=c[u]
    assert len(q)==n
    return c,par,q

def lift(n,edges,M,F,N,pi,U):
    """Construct genuine/matching edge bits and loop bits; verify residues.
    M triples (u,v,sign). F positive, N negative-only; optional mixed chosen by compatibility.
    """
    assert good(n,edges,F,U)
    c,par,q=coloring(n,edges);C=sum(c)%2;S=sum(s for _,_,s in M)%2
    B0=(len(edges)+len(M)-pi*(n//2))%2
    assert len(F)%2==(1^B0^C^S)
    extra=(C^S^(len(N)%2));assert not extra or F
    mixed=min(F) if extra else -1
    es=[(u,v,0) for u,v in edges]+list(M);deg=[0]*n; red=[0]*n;idx={}
    for i,(u,v,s) in enumerate(es):
        deg[u]+=1;deg[v]+=1;red[v]+=s
        if i<len(edges):idx[frozenset((u,v))]=i
    assert all(d%2==pi for d in deg)
    target=[c[i]^int(i in U)^int(i in F)^(deg[i]//2%2) for i in range(n)]
    bits=[0]*len(es)
    for v in reversed(q[1:]):
        if red[v]%2!=target[v]:
            i=idx[frozenset((par[v],v))];assert bits[i]==0
            bits[i]=1;red[v]+=1;red[par[v]]+=1
    assert all(red[i]%2==target[i] for i in range(n))
    base=[(deg[i]//2+red[i])%4 for i in range(n)]
    out=[(r+2*(i in N))%4 for i,r in enumerate(base)];loopbits={}
    cut=[(u,v) for u,v in edges if (u in U)!=(v in U)]
    for cc in components(n,cut):
        rig=[v for v in cc if v not in F]
        assert len(rig)<=1
        phase=(out[rig[0]]//2)^c[rig[0]] if rig else 0
        for v in cc:
            if v in F:
                R=2*(phase^c[v])+(c[v]^int(v in U));delta=(R-base[v]-2*(v==mixed))%4
                assert delta in (1,3);loopbits[v]=(delta-1)//2;out[v]=R
    assert all(out[u]!=out[v] for u,v in edges)
    # Independently sum ordinary weights using original incidence convention.
    W=[0]*n
    for (u,v,s),b in zip(es,bits):W[u]+=1+2*b;W[v]+=1+2*(b^s)
    for v in N:W[v]+=4
    for v,b in loopbits.items():W[v]+=2+4*b+4*(v==mixed)
    assert all((W[i]-pi)%8==2*out[i] for i in range(n))
    assert all(W[u]%8!=W[v]%8 for u,v in edges)
    return bits,loopbits,mixed

def family(m,negative=False):
    """K_{m,m} rigid blocks, two flexible vertices. Good-cut family or strategy obstruction."""
    k=3 if negative else 4;n=2*m*k+2;F={n-2,n-1};e=[]
    for i in range(k):e += [(2*m*i+a,2*m*i+m+b) for a in range(m) for b in range(m)]
    e += [(2*m*i,n-2) for i in (0,1,2)]
    e += [(2*m*i+m,n-1) for i in ((0,1,2) if negative else (0,1,3))]
    return n,e,F

def tests():
    rng=Random(1214112);pcases=0;gcases=0;wins=0;new=0;lifts=0
    for n in range(1,9):
        for z in range(500):
            cl=[(rng.randrange(2*n),rng.randrange(2*n)) for _ in range(rng.randrange(2*n+1))]
            P=set()
            for _ in range(rng.randrange(2*n+1)):toggle(P,[rng.randrange(n) for _ in range(rng.randrange(3))])
            a=quadratic_one(n,cl,P)
            b=any(value(P,x) and all(x[u//2]==u%2 or x[v//2]==v%2 for u,v in cl) for x in product(range(2),repeat=n))
            assert (a is not None)==b;pcases+=1
    for n in (2,4,6):
        for a in range(1,n//2+1):
            es=list(product(range(a),range(a,n)))
            for mask in range(1<<len(es)):
                e=[p for j,p in enumerate(es) if mask>>j&1]
                if len(components(n,e))!=1:continue
                for f in range(1<<n):
                    F={j for j in range(n) if f>>j&1};u=find_good(n,e,F);v=brute(n,e,F)
                    assert (u is not None)==(v is not None);gcases+=1
                    if u is not None:wins+=1;new+=not old_test(n,e,F)
    for z in range(2000):
        n=rng.choice((4,6,8,10));a=rng.randrange(1,n);p=rng.random();e=[(i,j) for i in range(a) for j in range(a,n) if rng.random()<p]
        if len(components(n,e))!=1:continue
        F={i for i in range(n) if rng.random()<0.5};u=find_good(n,e,F);v=brute(n,e,F);assert (u is not None)==(v is not None);gcases+=1
        if u is None:continue
        wins+=1;new+=not old_test(n,e,F)
        for pi in range(2):
            deg=[0]*n
            for i,j in e:deg[i]+=1;deg[j]+=1
            T=[i for i in range(n) if deg[i]%2!=pi];rng.shuffle(T);M=[(T[i],T[i+1],rng.randrange(2)) for i in range(0,len(T),2)];C=a%2;B0=(len(e)+len(M)-pi*n//2)%2;S=sum(s for _,_,s in M)%2
            if len(F)%2!=(1^B0^C^S):
                if not M:continue
                i,j,s=M[0];M[0]=(i,j,s^1);S^=1
            for _ in range(4):
                N={i for i in range(n) if i not in F and rng.random()<0.5}
                if not F and len(N)%2!=(C^S):N.symmetric_difference_update([0])
                lift(n,e,M,F,N,pi,u);lifts+=1
    for m in (1,2,3,4,5,8,16,32):
        n,e,F=family(m);u=find_good(n,e,F);assert u is not None and not old_test(n,e,F)
        n,e,F=family(m,True);assert find_good(n,e,F) is None
    print('quadratic SAT comparisons',pcases,'literal cut comparisons',gcases,'good',wins,'beyond old test',new,'signed lifts',lifts,'family pairs',8)

if __name__=='__main__':tests()
