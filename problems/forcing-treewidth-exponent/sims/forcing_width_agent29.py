"""Independent literal graph-closure checks for the five-rule-set DFVS compilers.
No stopping-set or matching test is used by the forcing oracle.
"""
from itertools import combinations
import random


def arcs_of(n,bits):
    return [(u,v) for i,(u,v) in enumerate((u,v) for u in range(n) for v in range(n) if u!=v) if bits>>i&1]

def fvs(n,arcs):
    for k in range(n+1):
        for deleted in combinations(range(n),k):
            left=set(range(n))-set(deleted)
            while left:
                sinks={v for v in left if not any(a==v and b in left for a,b in arcs)}
                if not sinks: break
                left-=sinks
            if not left: return k

def graph(n,edges):
    adj=[0]*n
    for u,v in edges:
        assert u!=v
        adj[u]|=1<<v;adj[v]|=1<<u
    return adj

def two_pair(n,arcs):
    # Order: l,e,a,b.
    edges=[(4*v+i,4*v+j) for v in range(n) for i,j in [(0,2),(0,3),(1,3)]]
    edges += [(4*v+1,4*u+j) for v,u in arcs for j in (2,3)]
    return graph(4*n,edges)

def three_pair(n,arcs):
    # Order: l,e,f,a,b,c.
    edges=[(6*v+i,6*v+j) for v in range(n) for i,j in [(0,3),(0,4),(1,4),(1,5),(2,5)]]
    edges += [(6*v+i,6*u+j) for v,u in arcs for i in (1,2) for j in (3,4)]
    return graph(6*n,edges)

def twin_leaf(H,L,R):
    # two core copies of every vertex, two separate leaves per L vertex
    n=len(H); edges=[]
    for v in L:
        for u in R:
            if H[v]>>u&1:
                edges += [(2*v+i,2*u+j) for i in (0,1) for j in (0,1)]
    for i,v in enumerate(L):
        edges += [(2*v+j,2*n+2*i+j) for j in (0,1)]
    return graph(2*n+2*len(L),edges)

def corona(H,t):
    n=len(H); edges=[(u,v) for u in range(n) for v in range(u+1,n) if H[u]>>v&1]
    for v in range(n):
        private=list(range(n+t*v,n+t*(v+1)))
        edges += [(v,u) for u in private] + list(combinations(private,2))
    return graph(n*(1+t),edges)

def closure(adj,blue,rules):
    # All rule sets passed to this function are monotone in the blue set.
    while True:
        old=blue
        for v,a in enumerate(adj):
            white=a&~blue
            isblue=blue>>v&1
            if white.bit_count()==1 and (('Z' in rules and isblue) or ('T' in rules and not isblue)):
                blue|=white
            if 'D' in rules and not isblue and not (a&~blue):
                blue|=1<<v
        if old==blue:return blue

def td_exists(adj,seed):
    # Exact white leaf-neighbor removal and isolated-white deletion.
    # An isolated white actor cannot affect another white vertex.
    from functools import lru_cache
    @lru_cache(None)
    def go(white):
        if not white:return True
        for v,a in enumerate(adj):
            if white>>v&1:
                rem=a&white
                if not rem:
                    return go(white&~(1<<v))
        for v,a in enumerate(adj):
            if white>>v&1:
                rem=a&white
                if rem.bit_count()==1 and go(white&~rem&~(1<<v)):
                    return True
        return False
    return go(((1<<len(adj))-1)&~seed)

def opt(adj,rules,upper=None):
    n=len(adj);full=(1<<n)-1
    for k in range(n+1 if upper is None else upper+1):
        for s in combinations(range(n),k):
            seed=sum(1<<i for i in s)
            if (td_exists(adj,seed) if rules=='TD' else closure(adj,seed,rules)==full):return k
    raise AssertionError(('upper bound failed',n,rules,upper))

def pm_count(adj,mask):
    from functools import lru_cache
    @lru_cache(None)
    def rec(m):
        if not m:return 1
        v=(m&-m).bit_length()-1
        rest=m&~(1<<v); ns=rest&adj[v];count=0
        while ns:
            b=ns&-ns;ns-=b;count+=rec(rest&~b)
            if count>=2:return 2
        return count
    return rec(mask)

def urm(adj):
    n=len(adj)
    for k in range(n//2,-1,-1):
        for s in combinations(range(n),2*k):
            if pm_count(adj,sum(1<<v for v in s))==1:return k

if __name__=='__main__':
    dcount=0
    for n in range(1,4):
        for bits in range(1<<(n*(n-1))):
            a=arcs_of(n,bits); t=fvs(n,a)
            H=two_pair(n,a); J=three_pair(n,a)
            assert opt(H,'ZT',2*t)==2*t,(n,a,t,'ZT')
            assert opt(J,'TD',t)==t,(n,a,t,'TD')
            assert opt(J,'ZTD',t)==t,(n,a,t,'ZTD')
            dcount+=1
    print('all small digraphs PASS',dcount,flush=True)
    # Independently exhaust rectangular bipartite input matrices small enough for
    # the literal all-subsets ordinary Z oracle.
    zcount=0
    for r,c in [(0,0),(0,2),(1,1),(1,2),(2,1),(2,2),(1,3),(3,1)]:
        for bits in range(1<<(r*c)):
            H=graph(r+c,[(i,r+j) for i in range(r) for j in range(c) if bits>>(i*c+j)&1])
            mu=urm(H); F=twin_leaf(H,list(range(r)),list(range(r,r+c)))
            expect=2*(r+c)-2*mu
            assert opt(F,'Z',expect)==expect,(r,c,bits,expect)
            zcount+=1
    print('twin-leaf ordinary compiler PASS',zcount,flush=True)
    # Independently enumerate graphs on 1..4 vertices for the two corona identities.
    ccount=0
    for n in range(1,5):
        pairs=list(combinations(range(n),2))
        for bits in range(1<<len(pairs)):
            H=graph(n,[p for i,p in enumerate(pairs) if bits>>i&1]); z=opt(H,'Z')
            assert opt(corona(H,1),'ZD',z)==z,(n,bits,'ZD')
            assert opt(corona(H,2),'ZTD',z)==z,(n,bits,'ZTD')
            ccount+=1
    print('corona identities PASS',ccount,flush=True)
