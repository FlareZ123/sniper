#!/usr/bin/env python3
"""Exact one-hot lifting oracle for a complete ordered-neighbor histogram table.
Uses the integral reconstruction and A21's kernel, not a SAT dependency.
"""
from itertools import permutations, product
from collections import Counter
from math import factorial
from reconstruct30 import reconstruct,views
import argparse,json,random

def vadd(*terms):
    return tuple(sum(a*v[i] for a,v in terms) for i in range(len(terms[0][1])))

def unit(c,k):return tuple(int(i==c) for i in range(k))
def isunit(v):return all(x in (0,1) for x in v) and sum(v)==1

def two_sat(n,clauses):
    # Literals are signed variable IDs (1-based), positive is Boolean true.
    g=[[] for _ in range(2*n)];rg=[[] for _ in range(2*n)]
    def idx(l):return 2*(abs(l)-1)+(l>0)
    def edge(a,b):g[a].append(b);rg[b].append(a)
    for a,b in clauses:
        a,b=idx(a),idx(b);edge(a^1,b);edge(b^1,a)
    seen=[False]*(2*n);order=[]
    for i in range(2*n):
        if seen[i]:continue
        seen[i]=True;stack=[(i,0)]
        while stack:
            u,j=stack[-1]
            if j<len(g[u]):
                v=g[u][j];stack[-1]=(u,j+1)
                if not seen[v]:seen[v]=True;stack.append((v,0))
            else:order.append(u);stack.pop()
    comp=[-1]*(2*n);nc=0
    for u in reversed(order):
        if comp[u]>=0:continue
        comp[u]=nc;stack=[u]
        while stack:
            v=stack.pop()
            for w in rg[v]:
                if comp[w]<0:comp[w]=nc;stack.append(w)
        nc+=1
    if any(comp[2*i]==comp[2*i+1] for i in range(n)):return None
    a=[comp[2*i+1]>comp[2*i] for i in range(n)]
    assert all(a[abs(x)-1]==(x>0) or a[abs(y)-1]==(y>0) for x,y in clauses)
    return a

def lift(n,H,check=True):
    labels=tuple(range(n));P=list(permutations(labels));pairs=list(permutations(labels,2));triples=list(permutations(labels,3));assert n>=5
    assert set(H)==set(P);k=len(H[P[0]]);assert k>=1 and all(len(h)==k and sum(h)==n and all(isinstance(x,int) and x>=0 for x in h) for h in H.values())
    freq=[sum(h[c] for h in H.values()) for c in range(k)];used=[c for c,x in enumerate(freq) if x];m=n*n*(n-1);d=factorial(n-2)
    if len(used)>m or any(x%d for x in freq):return None,{'reason':'global frequency'}
    if len(used)<k:
        z,stats=lift(n,{p:tuple(h[c] for c in used) for p,h in H.items()},check)
        return (None if z is None else {v:used[c] for v,c in z.items()}),stats
    E=[unit(c,k) for c in range(k)]
    B,probes,_=reconstruct(n);W={}
    for v,z in B.items():
        a=tuple(sum(a*H[p][c] for p,a in z.items()) for c in range(k-1));W[v]=a+(1-sum(a),)
    if check:
        for p in P:
            h=tuple(sum(W[v][c] for v in views(p)) for c in range(k))
            if h!=H[p]:return None,{'reason':'linear consistency','seat':p}
    # Normalize left endpoint values to zero using the known full kernel.
    L={p:W[(-1,)+p] for p in pairs};J={p:vadd((1,W[p]),(-1,L[p[1:]]),(1,L[p[:2]])) for p in triples};K={p:vadd((1,W[p+(-1,)]),(1,L[p])) for p in pairs}
    assert all(sum(x)==1 for x in J.values()) and all(sum(x)==2 for x in K.values())
    D={vadd((1,e),(1,f),(-1,g)) for e,f,g in product(E,repeat=3)}
    assert len(D)==k*k+k*(k-1)*(k-2)//2
    domains={}
    for a in labels:
        ds=[{vadd((1,x),(-1,J[p])) for x in D} for p in triples if p[0]==a]
        domains[a]=sorted(set.intersection(*ds))
        if not domains[a]:return None,{'reason':'empty label-vector domain','label':a}
    order=sorted(labels,key=lambda a:(len(domains[a]),a));A={};stats={'domains':[len(domains[a]) for a in labels],'leaves':0,'nodes':0,'pair prunes':0,'2sat':0}
    # Coordinate intervals for each complement, safe necessary pruning.
    lo={a:tuple(min(z[c] for z in domains[a]) for c in range(k)) for a in labels};hi={a:tuple(max(z[c] for z in domains[a]) for c in range(k)) for a in labels}
    def possible():
        for d,e in pairs:
            for c in range(k):
                mn=sum(A[a][c] if a in A else lo[a][c] for a in labels if a not in (d,e));mx=sum(A[a][c] if a in A else hi[a][c] for a in labels if a not in (d,e))
                if mn>K[d,e][c] or mx<K[d,e][c]-2:return False
        return True
    def solve_leaf():
        stats['leaves']+=1;T=tuple(sum(A[a][c] for a in labels) for c in range(k));dom={};P2={};binary={}
        for d,e in pairs:
            p=(d,e);z=vadd((1,K[p]),(-1,T),(1,A[d]),(1,A[e]));assert sum(z)==2
            if min(z)<0:return None
            P2[p]=z;dom[p]=[c for c,x in enumerate(z) if x];assert 1<=len(dom[p])<=2
            if len(dom[p])==2:binary[p]=len(binary)+1
        clauses=[]
        def lit(p,i):return (binary[p] if i else -binary[p]) if p in binary else None
        for a,b,c in triples:
            p=(a,b);q=(b,c);base=vadd((1,J[a,b,c]),(1,A[a]));
            for i,u in enumerate(dom[p]):
                for j,v in enumerate(dom[q]):
                    if isunit(vadd((1,base),(1,E[v]),(-1,E[u]))):continue
                    l,r=lit(p,i),lit(q,j)
                    if l is None and r is None:return None
                    if l is None:l=r
                    if r is None:r=l
                    clauses.append((-l,-r))
        stats['2sat']+=1;ass=two_sat(len(binary),clauses)
        if ass is None:return None
        LC={p:dom[p][int(ass[binary[p]-1])] if p in binary else dom[p][0] for p in pairs};Z={}
        for p in pairs:
            Z[(-1,)+p]=LC[p];r=vadd((1,P2[p]),(-1,E[LC[p]]));assert isunit(r);Z[p+(-1,)]=r.index(1)
        for a,b,c in triples:
            r=vadd((1,J[a,b,c]),(1,A[a]),(1,E[LC[b,c]]),(-1,E[LC[a,b]]));assert isunit(r);Z[a,b,c]=r.index(1)
        return Z
    def dfs(i):
        stats['nodes']+=1
        if i==n:return solve_leaf()
        a=order[i]
        for z in domains[a]:
            A[a]=z
            if possible():
                r=dfs(i+1)
                if r is not None:return r
            else:stats['pair prunes']+=1
        del A[a];return None
    z=dfs(0)
    if z is not None and check:
        for p in P:assert tuple(sum(z[v]==c for v in views(p)) for c in range(k))==H[p]
    return z,stats

def test():
    rng=random.Random(301211);valid=0;bad=0;maxnodes=0
    for n,k,repeat in ((5,2,20),(5,3,80),(5,4,20),(6,3,15),(7,2,3)):
        P=list(permutations(range(n)));V=sorted({v for p in P for v in views(p)})
        for _ in range(repeat):
            z={v:rng.randrange(k) for v in V};H={p:tuple(sum(z[v]==c for v in views(p)) for c in range(k)) for p in P};w,stats=lift(n,H);assert w is not None;valid+=1;maxnodes=max(maxnodes,stats.get('nodes',0))
            q=P[0];a=next(c for c,x in enumerate(H[q]) if x);b=(a+1)%k;h=list(H[q]);h[a]-=1;h[b]+=1;HH=H|{q:tuple(h)};w,st=lift(n,HH);assert w is None;bad+=1
    # Explicit all-n cone obstruction: internal adjacency is in the signed
    # incidence image, but each view occurs in a zero seating.
    for n in (5,6,7,8):
        P=list(permutations(range(n)));H={};zero=set();V=set()
        for p in P:
            h=int(any(p[i:i+2]==(0,1) for i in range(1,n-2)));H[p]=(n-h,h);v=views(p);V.update(v)
            if h==0:zero.update(v)
            assert h==sum(t[:2]==(0,1) and t[2]>=0 for t in v)-int((-1,0,1) in v)
        assert zero==V;z,st=lift(n,H);assert z is None
        assert st.get('reason') not in ('linear consistency','global frequency')
        print(n,'positive seats',sum(h[1] for h in H.values()),'zero views',len(zero),'oracle',st,flush=True)
    # Balanced swaps preserve global frequency; find a literal projection failure.
    n=5;k=3;P=list(permutations(range(n)));V=sorted({v for p in P for v in views(p)})
    z={v:rng.randrange(k) for v in V};H={p:tuple(sum(z[v]==c for v in views(p)) for c in range(k)) for p in P}
    q=P[0];found=False
    for p in P[1:]:
        if H[p]==H[q]:continue
        w,st=lift(n,H|{p:H[q],q:H[p]})
        if st.get('reason')=='linear consistency':found=True;break
    assert found
    print('valid lifts',valid,'frequency failures',bad,'balanced projection failure',q,p,'max successful search nodes',maxnodes,flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--test',action='store_true');p.add_argument('--input');p.add_argument('--output');a=p.parse_args()
    if a.test:test()
    else:
        x=json.load(open(a.input));n=x['n'];P=list(permutations(range(n)));H=dict(zip(P,map(tuple,x['histograms'])));z,s=lift(n,H);result={'stats':s,'lift':None if z is None else [z[v] for v in sorted(z)]};out=json.dumps(result,indent=2);print(out)
        if a.output:open(a.output,'w').write(out+'\n')
