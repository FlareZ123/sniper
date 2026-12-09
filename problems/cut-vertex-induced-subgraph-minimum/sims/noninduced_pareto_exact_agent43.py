"""Exact F+lambda*R minimization by marked noncut mass r.
Python 3 + networkx. For large k use the proved O(r) terminal list.
For all other k enumerate all labeled compressed rooted skeletons; this is
2^{O(r^2)} and deliberately a reference implementation, not a practical
large-r census. Counts are exact integer component recurrences.
"""
from fractions import Fraction
from itertools import combinations
from functools import lru_cache
import argparse
import networkx as nx


def T(n): return n*(n+1)//2
def u(a): return (1<<a)-1 if a<=4 else T(a)+a+1
def D(a): return a if a<=4 else T(a)
def A(a): return 1+u(a)
def f(s): return 1<<s if s<=3 else 1+(s+3)**2//4

def cutoff(r): return 3*r+9*max(A(r),7,r)


def endpoint_candidates(k,r):
    """Only use for k>=cutoff(r), unless comparing this restricted family."""
    if k<2: raise ValueError('terminal path formula requires k>=2')
    for a in range(1,r):
        b=r-a
        R=A(a)*(k+u(b)); F=T(k)+k*(u(a)+u(b))+u(a)*u(b)+D(a)+D(b)
        yield F,R,('cut-root',a,b,k)
    for a in range(1,r+1):
        b=r+1-a;c=k-1
        V=1+f(a-1) if a<=4 else A(a)
        R=V+f(a-1)*(c-1+u(b))
        F=T(c-2)+(c-1)*(A(a)+A(b))+A(a)*A(b)+D(a)+D(b)
        yield F,R,('noncut-root',a,b,c,'leaf' if a<=4 else 'antipode')


@lru_cache(4096)
def spanning_counts(n,edges):
    es=tuple((1<<x)|(1<<y) for x,y in edges)
    ec=[sum((s&e)==e for e in es) for s in range(1<<n)]
    C=[0]*(1<<n)
    for s in range(1,1<<n):
        bit=s&-s;t=s^bit;z=1<<ec[s];q=t
        # All proper T subset S containing the least vertex of S.
        while True:
            if q!=t:
                Tmask=q|bit;z-=C[Tmask]*(1<<ec[s^Tmask])
            if q==0:break
            q=(q-1)&t
        C[s]=z
        assert z>=0
    return tuple(C)


def counts(g,marks):
    vs=list(g);ix={x:i for i,x in enumerate(vs)}
    es=tuple(sorted(tuple(sorted((ix[x],ix[y]))) for x,y in g.edges()))
    C=spanning_counts(len(vs),es)
    out=[sum(C)]
    for marked in marks:
        m=sum(1<<ix[v] for v in set(marked))
        out.append(sum(z for s,z in enumerate(C) if s&m==m))
    return out


def skeletons(k,r):
    # Use the complete graph atlas for n<=7, with every possible root.
    # Above that size, labeled enumeration is sufficient for completeness.
    lo=r+1;hi=min(k+r,4*r-1)
    def eligible(g):
        cut=set(nx.articulation_points(g));ks=1+len(cut-{0})
        return k-ks if len(g)-ks==r and ks<=k and all(g.degree(v)!=2 for v in cut-{0}) else None
    if lo<=min(hi,7):
        for g in nx.graph_atlas_g():
            if not lo<=len(g)<=min(hi,7) or not nx.is_connected(g):continue
            for v in g:
                h=nx.relabel_nodes(g,{v:0,0:v},copy=True) if v!=0 else g.copy()
                X=eligible(h)
                if X is not None:yield h,X
    for n in range(max(lo,8),hi+1):
        es=list(combinations(range(n),2));g=nx.Graph();g.add_nodes_from(range(n))
        for mask in range(1<<len(es)):
            if mask.bit_count()<n-1:continue
            g.remove_edges_from(list(g.edges()));g.add_edges_from(e for i,e in enumerate(es) if mask>>i&1)
            if not nx.is_connected(g):continue
            X=eligible(g)
            if X is not None:yield g.copy(),X


def compressed_candidates(k,r):
    for g,X in skeletons(k,r):
        ed=tuple(sorted(tuple(sorted(e)) for e in g.edges()))
        if X==0:
            F,R=counts(g,[{0}]);yield F,R,('skeleton',len(g),ed,None,0)
        else:
            for e in list(nx.bridges(g)):
                x,y=e;g.remove_edge(x,y);P=set(nx.node_connected_component(g,0))
                if x not in P:x,y=y,x
                Q=set(g)-P
                FP,U,Rv,C=counts(g.subgraph(P),[{x},{0},{0,x}])
                FQ,V=counts(g.subgraph(Q),[{y}]);g.add_edge(x,y)
                F=FP+FQ+T(X)+X*(U+V)+U*V;R=Rv+C*(X+V)
                yield F,R,('skeleton',len(g),ed,(x,y),X)


def candidates(k,r,force_compressed=False):
    if k<1 or r<1:raise ValueError('k,r must be positive')
    return compressed_candidates(k,r) if force_compressed or k<cutoff(r) else endpoint_candidates(k,r)


def solve(k,r,lam,force_compressed=False):
    best=None;winners=[]
    for F,R,cert in candidates(k,r,force_compressed):
        z=F+lam*R
        if best is None or z<best:best=z;winners=[]
        if z==best:winners.append((F,R,cert))
    return best,winners


if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('k',type=int);ap.add_argument('r',type=int);ap.add_argument('lam',type=Fraction);ap.add_argument('--force-compressed',action='store_true');args=ap.parse_args()
    if args.lam<0:ap.error('lambda must be nonnegative')
    z,w=solve(args.k,args.r,args.lam,args.force_compressed);print('minimum',z,'minimizing candidates',len(w));print(*w[:20],sep='\n')
