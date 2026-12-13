"""Exact min/max vertex-cost DP on cacti, arbitrary cost table, fixed n,D,k,Delta.
Cycle envelope folded into a constant-width cyclic chain. Small atlas test.
"""
from functools import lru_cache
from itertools import product
from fractions import Fraction as Q

def put(tab,key,lo,hi):
    if key in tab:
        a,b=tab[key];tab[key]=(min(a,lo),max(b,hi))
    else:tab[key]=(lo,hi)

def plus(A,B):
    C={}
    for i,(a,b) in A.items():
        for j,(c,d) in B.items():put(C,i|j,a+c,b+d)
    return C

def combine(A,B,S,K):
    C={}
    for (s,k,i),(a,b) in A.items():
        for (t,l,j),(c,d) in B.items():
            if s+t<=S and k+l<=K:put(C,(s+t,k+l,i|j),a+c,b+d)
    return C

def lifted(A,s,k):return {(s,k,m):v for m,v in A.items()}
def merge(A,B):
    for key,(a,b) in B.items():put(A,key,a,b)

def cactus_solver(n,D,phi,Delta=None):
    cap=n-1 if Delta is None else Delta
    full=1 if Delta is None else 3
    def vertex(d,e):
        if not (1<=d<=cap and 1<=e<=D):return {}
        x=phi(d,e)
        return {(1 if e==D else 0)|(2 if Delta is not None and d==Delta else 0):(x,x)}

    @lru_cache(None)
    def T(s,k,h,e,p):
        if s<1 or k<0 or 2*k>s-1 or not 0<=h<s or e<0 or h+e>D:return {}
        if h==0:return vertex(p,e) if s==1 and k==0 else {}
        out={};N=s-1;E=max(e,h)
        for W in range(1,min(cap-p,N)+1):
            v=vertex(p+W,max(h,e))
            if not v:continue
            if W<=2:merge(out,plus(v,B(N,k,h,e,W)))
            if W>=2:merge(out,plus(v,F(N,k,W,h,E,2)))
            for L in range(1,h):
                for w in (1,2):
                    if W<=w:continue
                    for u in range(1,N):
                        for c in range(k+1):
                            A=B(u,c,h,max(e,L),w)
                            if A:
                                C=F(N-u,k-c,W-w,L,E,1)
                                if C:merge(out,plus(v,plus(A,C)))
        return out

    @lru_cache(None)
    def F(N,k,W,H,E,z):
        if min(N,k,W,H,E,z)<0 or W>N or z>W or 2*k>N:return {}
        if N==0:return {0:(0,0)} if k==W==z==0 else {}
        if W==0 or H==0:return {}
        out={}
        for w in (1,2):
            if w>W:continue
            for u in range(w,N+1):
                for c in range(k+1):
                    for h in range(1,min(H,u)+1):
                        A=B(u,c,h,E,w)
                        if A:
                            C=F(N-u,k-c,W-w,H,E,max(0,z-(h==H)))
                            if C:merge(out,plus(A,C))
        return out

    @lru_cache(None)
    def B(s,k,h,e,w):
        if s<1 or h<1 or h>s or e<0 or h+e>D or k<0 or 2*k>s:return {}
        if w==1:return T(s,k,h-1,e+1,1)
        if w!=2 or k==0 or s<2 or cap<2:return {}
        out={}
        for g in range(3,min(s+1-2*(k-1),2*D+1)+1):
            q=g//2
            for Z in range(e,min(D-q,max(e,h-1))+1):
                for t in range(g):
                    if t==0 and Z!=e:continue
                    if t!=0 and Z+min(t,g-t)>h:continue
                    merge(out,cycle(s,k,h,e,g,Z,t))
        return out

    def cycle(S,K,H,E,g,Z,t):
        q=g//2; K-=1
        cols=[(i,i+q) for i in range(q)]
        if g%2:cols[-1]+= (2*q,)
        edges=[(j,(j+1)%g) for j in range(g)]
        def dist(i,j):return min((i-j)%g,(j-i)%g)
        def valid_edges(m):return all(abs(m[i]-m[j])<=1 for i,j in edges if i in m and j in m)
        assignments=[]
        for col in cols:
            vals=[]
            for a in product(*(range(-1 if i==0 else 0,Z+1) for i in col)):
                if valid_edges(dict(zip(col,a))):vals.append(a)
            assignments.append(vals)
        @lru_cache(None)
        def compatible(i,a,j,b):
            if i==j:return a==b
            m=dict(zip(cols[i],a));m.update(zip(cols[j],b));return valid_edges(m)
        @lru_cache(None)
        def neighbors(i,a,j):
            if i==j:return [a]
            if q==2: return [b for b in assignments[j] if compatible(i,a,j,b)]
            seam={i,j}=={0,q-1}
            if not seam:
                x,y=a[:2]
            elif i==q-1:
                x,y=a[-1],a[0]
            else:
                x,y=a[1],a[0]
            opts=[]
            if seam and i==0 and g%2:
                for v in range(x-1,x+2):
                    for z in range(y-1,y+2):
                        for w in range(z-1,z+2):opts.append((v,w,z))
            else:
                for v in range(x-1,x+2):
                    for w in range(y-1,y+2):
                        if len(cols[j])==3:
                            for z in range(w-1,w+2):opts.append((v,w,z))
                        else:opts.append((v,w))
            return [b for b in opts if all((-1 if u==0 else 0)<=v<=Z for u,v in zip(cols[j],b)) and compatible(i,a,j,b)]
        @lru_cache(None)
        def local(i,a,b,c):
            m={}
            for j,x in (((i-1)%q,a),(i,b),((i+1)%q,c)):
                for u,v in zip(cols[j],x):
                    if u in m and m[u]!=v:return {}
                    m[u]=v
            if not valid_edges(m):return {}
            out={(0,0,0):(0,0)}
            for u in cols[i]:
                p=m[u];lower=max(m[(u-1)%g],m[(u+1)%g])-1
                if u==0:
                    if p!=lower:return {}
                    hs=(Z,)
                else:
                    if p<lower:return {}
                    hs=(p,) if p>lower else range(p+1)
                ext=q+m[(u+q)%g] if g%2==0 else q+max(m[(u+q)%g],m[(u+q+1)%g])
                if u!=0:ext=max(ext,Z+dist(u,0))
                if u==t:
                    if E not in hs or ext!=H:return {}
                    continue
                if ext<1:return {}
                opts={}
                for h in hs:
                    if h+dist(u,t)>H:continue
                    for s in range(h+1,S-(g-2)+1):
                        for k in range(min(K,(s-1)//2)+1):
                            merge(opts,lifted(T(s,k,h,ext,2),s,k))
                out=combine(out,opts,S,K)
                if not out:return {}
            return out
        out={}
        def finalize(tab):
            for (s,k,m),(a,b) in tab.items():
                if s==S and k==K:put(out,m,a,b)
        if q==1:
            for a in assignments[0]:finalize(local(0,a,a,a))
        elif q==2:
            for a in assignments[0]:
                for b in assignments[1]:
                    if compatible(0,a,1,b):finalize(combine(local(0,b,a,b),local(1,a,b,a),S,K))
        else:
            for a0 in assignments[0]:
                for a1 in neighbors(0,a0,1):
                    states={(a0,a1):{(0,0,0):(0,0)}}
                    for i in range(1,q-1):
                        nxt={}
                        for (a,b),vals in states.items():
                            for c in neighbors(i,b,i+1):
                                z=combine(vals,local(i,a,b,c),S,K)
                                if z:merge(nxt.setdefault((b,c),{}),z)
                        states=nxt
                    for (a,b),vals in states.items():
                        if not compatible(q-1,b,0,a0):continue
                        z=combine(vals,local(q-1,a,b,a0),S,K)
                        z=combine(z,local(0,b,a0,a1),S,K)
                        finalize(z)
        return out

    def solve(k):
        out={}
        for h in range(1,D+1):merge(out,T(n,k,h,0,0))
        return out.get(full)
    return solve

def test_atlas(nlo=2,nhi=7,ds=None):
    import networkx as nx
    from random import Random
    rng=Random(5202);graphs=[]
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        blocks=list(nx.biconnected_components(G))
        if any(len(B)>2 and any(d!=2 for v,d in G.subgraph(B).degree()) for B in blocks):continue
        graphs.append((G,sum(len(B)>2 for B in blocks),nx.diameter(G),max(dict(G.degree()).values())))
    tests=0;bad=0
    for n in range(nlo,nhi+1):
        for cost in range(2):
            tab={(d,e):Q(rng.randrange(-17,18),rng.randrange(1,8)) if cost==0 else Q(e**2,d**2) for d in range(1,n) for e in range(1,n)}
            phi=lambda d,e:tab[d,e]
            ref={}
            for G,k,D,L in graphs:
                if len(G)!=n:continue
                ec=nx.eccentricity(G);v=sum(phi(d,ec[u]) for u,d in G.degree())
                put(ref,(D,k,None),v,v);put(ref,(D,k,L),v,v)
            for D in (range(1,n) if ds is None else ds):
                for L in [None]+list(range(1,n)):
                    solver=cactus_solver(n,D,phi,L)
                    for k in range((n-1)//2+1):
                        ans=solver(k);truth=ref.get((D,k,L))
                        assert ans==truth,(n,D,k,L,ans,truth)
                        if truth is None:bad+=1
                        else:tests+=1
        print('n',n,'cumulative',tests,bad,flush=True)
    print('atlas cactus graphs',len(graphs),'feasible comparisons',tests,'infeasible',bad,flush=True)
if __name__=='__main__':
    import sys
    test_atlas(int(sys.argv[1]) if len(sys.argv)>1 else 2,int(sys.argv[2]) if len(sys.argv)>2 else 7,list(map(int,sys.argv[3:])) or None)
