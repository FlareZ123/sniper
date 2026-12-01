"""Standalone diagnostics for uniform-residue-planarity-agent8.md.
Requires NetworkX. The analytic proofs do not depend on these checks.
"""
from collections import Counter, deque
from fractions import Fraction
from math import gcd, lcm
import networkx as nx

def data(d,c):
    g=gcd(2*d+1,c); M=(2*d+1)//g; h=(M-1)//2; t=c//g
    p=[0]+[1 if (j*t)%M<=h else 2 for j in range(1,h+1)]
    f=[3]+[3-p[j] for j in range(1,h+1)]+[p[j] for j in range(h,0,-1)]+[0]
    q=[Fraction(1)]
    for i in range(len(f)-1):
        q.append(q[-1]*f[i]/(3-f[i+1]))
    m=lcm(*(x.denominator for x in q)); n=[int(x*m) for x in q]
    k=max(max((3-f[i+1]+n[i]-1)//n[i],(f[i]+n[i+1]-1)//n[i+1])
          for i in range(len(f)-1))
    return g,M,h,t,p,f,[k*x for x in n]

def annular(d,c):
    g,M,h,t,p,f,n=data(d,c)
    G=nx.Graph()
    G.add_nodes_from((i,j) for i,a in enumerate(n) for j in range(a))
    for i in range(len(f)-1):
        a,b=n[i:i+2]; r,s=f[i],3-f[i+1]
        if r==s:
            assert r in (1,2) and a==b
            G.add_edges_from(((i,j),(i+1,(j+k)%b)) for j in range(a) for k in range(r))
        elif s==1:
            assert b==r*a
            G.add_edges_from(((i,j),(i+1,r*j+k)) for j in range(a) for k in range(r))
        elif r==1:
            assert a==s*b
            G.add_edges_from(((i,s*j+k),(i+1,j)) for j in range(b) for k in range(s))
        else:
            raise AssertionError((r,s))
    assert nx.is_connected(G) and set(dict(G.degree()).values())=={3}
    lev={v:min(v[0],2*h+1-v[0]) for v in G}; S={}
    for v,j in lev.items():
        z=(j*t+h)%M-h; r=abs(z)*g
        if j==0:
            S[v]=(0,None); continue
        choices=[u for u in G[v] if ((lev[u]==j-1)==(z>0))]
        assert len(choices)==1
        S[v]=(r,choices[0])
    for u,v in G.edges:
        a=S[u][0] if S[u][1]==v else -S[u][0]
        b=S[v][0] if S[v][1]==u else -S[v][0]
        assert (a+b-c)%(2*d+1)==0
    return G

def direct_states(G,d,c):
    # Direct port CSP, not the type-path theorem or topological argument.
    verts=tuple(G); ns={v:tuple(G[v]) for v in verts}
    dom={v:[(0,None)]+[(r,u) for r in range(1,d+1) for u in ns[v]] for v in verts}
    L=2*d+1
    def a(s,u): return s[0] if s[1]==u else -s[0]
    def propagate(D):
        Q=deque((u,v) for u,v in G.edges for u,v in [(u,v),(v,u)])
        while Q:
            u,v=Q.popleft(); vals={a(t,u) for t in D[v]}
            new=[s for s in D[u] if (c-a(s,v)+d)%L-d in vals]
            if not new: return False
            if len(new)!=len(D[u]):
                D[u]=new; Q.extend((w,u) for w in ns[u] if w!=v)
        return True
    def rec(D):
        if not propagate(D): return
        u=min((v for v in verts if len(D[v])>1),key=lambda v:len(D[v]),default=None)
        if u is None:
            yield {v:D[v][0] for v in verts}; return
        for s in D[u]:
            X=D.copy(); X[u]=[s]; yield from rec(X)
    yield from rec(dom)

def sharp(d):
    G=nx.Graph()
    A={k:[(k,0,i) for i in range(2 if k==0 else 3)] for k in range(d+1)}
    B={k:[(k,1,i) for i in range(2 if k==d else 3)] for k in range(d+1)}
    for k in range(d+1):
        if k in (0,d):
            G.add_edges_from((u,v) for u in A[k] for v in B[k])
        else:
            G.add_edges_from((A[k][i],B[k][j]) for i in range(3) for j in (i,(i+1)%3))
        if k<d: G.add_edges_from(zip(B[k],A[k+1]))
    return G

def check_c(G,d):
    col=nx.bipartite.color(G); n=len(G); t=n//(6*d+4)
    for S in direct_states(G,d,d+1):
        M={frozenset((v,u)) for v,(r,u) in S.items() if u is not None}
        assert len(M)==3*d*t
        assert sum(r for r,u in S.values())==3*d*(d+1)*t
        for side in (0,1):
            heights=Counter(r if side==0 else d-r for v,(r,u) in S.items() if col[v]==side)
            assert all(heights[k]==t*(2 if (side,k) in [(0,0),(1,d)] else 3) for k in range(d+1))
        yield 1

if __name__=="__main__":
    count=skips=maxn=0
    for d in range(1,21):
        for c in range(1,d+1):
            if sum(data(d,c)[-1])>5000:
                skips+=1; continue
            G=annular(d,c)
            assert nx.check_planarity(G)[0] and nx.is_bipartite(G)
            count+=1; maxn=max(maxn,len(G))
    print("annular cases",count,"skips",skips,"maxorder",maxn)
    for d in range(1,4):
        G=sharp(d)
        assert len(G)==6*d+4 and set(dict(G.degree()).values())=={3}
        assert not nx.check_planarity(G)[0]
        count=sum(check_c(G,d)); assert count==1
        print("sharp",d,len(G),"states",count)
    for d in range(1,5):
        k=(3*d+2)*(2 if (3*d+2)%2 else 1); G=nx.circular_ladder_graph(k)
        assert nx.check_planarity(G)[0] and nx.is_bipartite(G)
        count=sum(check_c(G,d)); assert count==0
        print("prism",d,len(G),"states",count)
