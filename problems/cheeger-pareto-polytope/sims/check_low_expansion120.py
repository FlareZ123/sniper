#!/usr/bin/env python3
"""Literal graph and exhaustive all-cut DP for the balanced-path construction.
The theorem is analytic; this checker independently evaluates every cut in each
selected finite graph by conditioning on the five roots and decomposing the
remaining literal graph into paths. Uses only Python's standard library.
"""
import argparse,itertools,json,math
from collections import Counter
from fractions import Fraction

def graph(s,k):
    assert isinstance(s,int) and s>=1 and 1<=k<=2*s
    g=math.gcd(k,2*s);d=k//g;L=2*s//g
    edges=set();cells={};roots=[];n=0
    def allocate(q):
        nonlocal n
        ans=list(range(n,n+q));n+=q;return ans
    def edge(a,b):
        assert a!=b
        z=tuple(sorted((a,b)));assert z not in edges;edges.add(z)
    for i in range(4):
        p=allocate(4*s);cells[('P',i)]=p;roots.append(p[0])
        for v in p[1:]:edge(p[0],v)
    H=allocate(2*s);cells[('H',)]=H;roots.append(H[0])
    for v in H[1:]:edge(H[0],v)
    for i,j in itertools.combinations(range(4),2):
        q=[]
        for _ in range(g):
            path=allocate(L);q+=path
            for u,v in zip(path,path[1:]):edge(u,v)
            marks=[]
            for t,v in enumerate(path,1):
                mark=t*d//L-(t-1)*d//L;assert mark in (0,1)
                if mark:
                    marks.append(v)
                    for r in (roots[i],roots[j],roots[4]):edge(v,r)
            assert len(marks)==d
        cells[('Q',i,j)]=q
    assert n==30*s and len(edges)==n+18*k-6*g-5
    adj=[set() for _ in range(n)]
    for u,v in edges:adj[u].add(v);adj[v].add(u)
    for i,j in itertools.combinations(range(4),2):
        Q=set(cells[('Q',i,j)])
        for B in (cells[('P',i)],cells[('P',j)],H):
            assert sum(len(adj[v]&Q) for v in B)==k
    for i in range(4):
        S=set(cells[('P',i)]+H)
        for j in range(4):
            if i!=j:S.update(cells[('Q',min(i,j),max(i,j))])
        assert len(S)==12*s and sum(len(adj[v]-S) for v in S)==6*k
    return adj,roots,len(edges)

def free_paths(adj,roots):
    roots=set(roots);seen=set(roots);paths=[]
    for v in range(len(adj)):
        if v in seen:continue
        comp={v};stack=[v];seen.add(v)
        while stack:
            u=stack.pop()
            for w in adj[u]-roots-seen:seen.add(w);comp.add(w);stack.append(w)
        if len(comp)==1:paths.append([v]);continue
        deg={u:len(adj[u]&comp) for u in comp}
        assert all(x<=2 for x in deg.values())
        ends=[u for u in comp if deg[u]==1];assert len(ends)==2
        path=[ends[0]];prev=None
        while len(path)<len(comp):
            nxt=(adj[path[-1]]&comp)-({prev} if prev is not None else set())
            assert len(nxt)==1
            prev=path[-1];path.append(nxt.pop())
        assert set(path)==comp;paths.append(path)
    assert len(seen)==len(adj)
    return paths

INF=10**9

def path_dp(costs):
    # States: selected cardinality and last vertex selection bit.
    a=[[costs[0][0],INF],[INF,costs[0][1]]]
    for c0,c1 in costs[1:]:
        b=[[INF,INF] for _ in range(len(a)+1)]
        for n,(x0,x1) in enumerate(a):
            b[n][0]=min(b[n][0],x0+c0,x1+1+c0)
            b[n+1][1]=min(b[n+1][1],x0+1+c1,x1+c1)
        a=b
    return [min(x) for x in a]

def convolution(a,b):
    out=[INF]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x>=INF:continue
        for j,y in enumerate(b):
            z=x+y
            if z<out[i+j]:out[i+j]=z
    return out

def check(s,k):
    adj,roots,e=graph(s,k);n=len(adj);paths=free_paths(adj,roots);rootset=set(roots)
    h=Fraction(k,2*s);best=None;mass_best=None;states=0
    for bm in range(32):
        selected={roots[j] for j in range(5) if bm>>j&1};shift=len(selected)
        base=sum(len(adj[r]&(rootset-selected)) for r in selected)
        tables=[];isolated=Counter()
        for path in paths:
            costs=[]
            for v in path:
                R=adj[v]&rootset;c0=len(R&selected);c1=len(R-selected);costs.append((c0,c1))
            if len(path)==1:isolated[costs[0]]+=1
            else:tables.append(path_dp(costs))
        for (c0,c1),q in isolated.items():tables.append([(q-j)*c0+j*c1 for j in range(q+1)])
        tables.sort(key=len)
        total=[base]
        for table in tables:total=convolution(total,table)
        assert len(total)==n-4
        for free_size,c in enumerate(total):
            size=shift+free_size
            if not 0<size<=n//2:continue
            states+=1
            assert Fraction(c,size)>=h,(s,k,bm,size,c,h)
            if best is None or Fraction(c,size)<best:best=Fraction(c,size)
            if bm>>4&1:
                assert c>=6*k,(s,k,bm,size,c,'mass')
                mass_best=c if mass_best is None else min(mass_best,c)
    assert best==h and mass_best==6*k
    return {'s':s,'k':k,'gcd':math.gcd(k,2*s),'n':n,'edges':e,'h':str(h),'mass':6*k,'root_profiles':32,'cardinality_profiles':states,'all_subsets_covered':str(2**n)}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--smax',type=int,default=3)
    ap.add_argument('--case',nargs=2,type=int,action='append')
    args=ap.parse_args()
    cases=args.case if args.case else [(s,k) for s in range(1,args.smax+1) for k in range(1,2*s+1)]
    rows=[]
    for s,k in cases:
        r=check(s,k);rows.append(r);print('PASS',json.dumps(r,sort_keys=True),flush=True)
    print('TOTAL',json.dumps({'cases':len(rows),'root_profiles':32*len(rows),'cardinality_profiles':sum(r['cardinality_profiles'] for r in rows)},sort_keys=True))
if __name__=='__main__':main()
