"""Exact direct-propagation and literal weighted-word regression tests.
Requires Python 3.10+ and networkx. No compression lemma used by graph oracle.
"""
from functools import cache
from itertools import combinations
from collections import defaultdict
import networkx as nx


def cooling(g):
    g=nx.convert_node_labels_to_integers(g)
    n=len(g); full=(1<<n)-1
    nei=[(1<<i)|sum(1<<j for j in g[i]) for i in range(n)]
    @cache
    def expand(mask):
        x=mask
        while mask:
            b=mask&-mask; mask-=b; x|=nei[b.bit_length()-1]
        return x
    @cache
    def solve(mask):
        if mask==full:return 0,0
        z=expand(mask)
        if z==full:return 0,1
        left=full^z; M=C=0
        while left:
            b=left&-left; left-=b
            m,c=solve(z|b); M=max(M,m+1); C=max(C,c+1)
        return M,C
    ans=solve(0); states=solve.cache_info().currsize
    solve.cache_clear(); expand.cache_clear()
    return (*ans,states)


def bounds(n):
    if n==2:return 3
    if n==3:return 4
    if n==4:return 6
    return (3*n)//2-(n%2==0)


def compress(w):
    L=0; bonus=0; i=0
    while i<len(w):
        if w[i]=='S':L+=1; bonus=0; i+=1
        elif i+1==len(w):L+=1; bonus=1; i+=1
        elif w[i+1]=='S':L+=2; bonus=1; i+=2
        else:L+=3; bonus=0; i+=2
    return L+bonus


def words(e):
    if e==0:yield ''
    elif e>0:
        for w in words(e-1):yield 'S'+w
        for w in words(e-2):yield 'D'+w


def chain(w):
    g=nx.Graph(); q=len(w)
    for i,c in enumerate(w):
        v=('w',i); con=[('u',j) for j in (i-1,i) if 0<=j<q-1]
        g.add_nodes_from([v]+con)
        if c=='S':g.add_edges_from(combinations([v]+con,2))
        else:g.add_edges_from((('a',i),x) for x in [v]+con)
    return g


def min_example(n):
    if n==2:return nx.complete_graph(2)
    d=n-1; g=nx.path_graph(d-1)
    g.add_edges_from((i,('leaf',i)) for i in range(d-1))
    g.add_edges_from([(d-2,'extra1'),(d-2,'extra2')])
    return g


def main():
    checked=0
    for e in range(25):
        for w in words(e):
            c=compress(w); n=max(1,c)
            assert 2*e+1<=3*n,(e,w,c)
            if e==4 and max(c,compress(w[::-1]))<=3:assert w=='DD'
            if e>=5 and (e+1)%3==0:
                r=(e+1)//3
                if max(c,compress(w[::-1]))<=2*r:
                    assert w=='DS'*(r-1)+'D' or (r==2 and w in ('DDS','SDD')) or (r==3 and w=='DDDD')
            checked+=1
    print('weighted words',checked,flush=True)
    H=nx.empty_graph(2); H4=nx.cycle_graph(4)
    count=states=0; attained=defaultdict(set)
    for g in nx.graph_atlas_g():
        if len(g)<2 or not nx.is_connected(g):continue
        m,n,s=cooling(g); e,c,t=cooling(nx.lexicographic_product(g,H))
        assert n<=c<=bounds(n),(list(g.edges()),n,c)
        if len(g)<=5:
            e4,c4,t4=cooling(nx.lexicographic_product(g,H4)); assert (e,c)==(e4,c4)
            states+=t4
        count+=1;states+=s+t;attained[n].add(c)
    print('connected atlas graphs',count,'states',states,'attained',dict(attained),flush=True)
    count=0
    for n in range(2,10):
        for c in range(n,bounds(n)+1):
            k=c-n
            if k==0:g=min_example(n)
            elif n==2:g=nx.path_graph(3)
            elif n==4 and k==2:
                g=nx.path_graph(6);g.add_edge(3,6)
            else:g=chain('DS'*k+'S'*(n-1-2*k))
            m,b,s=cooling(g);e,p,t=cooling(nx.lexicographic_product(g,H))
            assert (b,p)==(n,c),(n,c,b,p,list(g.edges()))
            count+=1;states+=s+t
    print('all realized parameter pairs',count,'total memoized states',states,flush=True)

if __name__=='__main__':main()
