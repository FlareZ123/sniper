"""Exact witnesses and independent subset-state saturation certificate.
Only standard-library Python. No optimization or heuristic assumptions in replay.
"""
from itertools import combinations

# (n, expected e, edges); rows 0,4,5,7,10 are prior A130 seeds.
S = {
0:(12,15,[(0,1),(0,2),(0,6),(1,2),(1,8),(2,10),(3,4),(3,5),(3,7),(4,5),(4,9),(5,11),(6,7),(8,9),(10,11)]),
1:(13,20,[(0,6),(0,8),(0,10),(1,3),(1,4),(1,6),(2,3),(2,5),(2,10),(2,11),(3,4),(4,9),(4,10),(5,10),(5,12),(7,8),(7,11),(8,10),(9,11),(9,12)]),
2:(14,20,[(0,1),(0,7),(0,8),(1,4),(1,6),(2,6),(2,10),(2,11),(3,5),(3,10),(4,13),(5,6),(5,13),(6,8),(7,10),(7,12),(7,13),(8,9),(9,12),(11,12)]),
3:(15,22,[(0,8),(0,9),(0,14),(1,7),(1,9),(1,13),(2,3),(2,5),(2,6),(3,8),(3,12),(3,13),(4,9),(4,11),(4,14),(5,7),(6,8),(7,13),(9,10),(10,11),(10,12),(12,13)]),
4:(4,6,list(combinations(range(4),2))),
5:(5,10,list(combinations(range(5),2))),
7:(7,13,[(0,1),(0,2),(0,3),(0,5),(1,2),(1,4),(1,6),(2,3),(2,4),(2,5),(2,6),(3,4),(5,6)]),
8:(8,12,[(0,1),(0,2),(1,3),(1,5),(2,3),(2,4),(2,5),(3,6),(4,5),(4,7),(5,7),(6,7)]),
9:(9,13,[(0,3),(0,4),(0,6),(0,7),(1,3),(1,6),(1,8),(2,5),(2,6),(3,5),(3,8),(4,7),(5,7)]),
10:(10,15,[(0,1),(0,2),(0,4),(0,6),(1,7),(1,9),(2,3),(2,6),(2,8),(3,5),(3,7),(4,5),(4,6),(6,8),(8,9)]),
11:(11,16,[(0,3),(0,5),(1,3),(1,4),(1,8),(2,7),(2,9),(2,10),(3,6),(3,10),(4,5),(4,7),(5,7),(6,8),(6,10),(7,9)]),
}

def union(*seeds):
    n=e=0; edges=[]
    for m,f,es in seeds:
        edges.extend((n+u,n+v) for u,v in es); n+=m; e+=f
    return n,e,edges

S[6]=union(S[9],S[9])
U=(0,15,10,13,4,15,14,17,8,7,10,9)

def has6(n,edges):
    a=[set() for _ in range(n)]
    for u,v in edges: a[u].add(v); a[v].add(u)
    d=list(map(len,a)); states={(1<<v,v) for v in range(n)}
    for _ in range(5):
        states={(mask|1<<w,w) for mask,v in states for w in a[v]
                if not(mask>>w&1) and d[v]<=d[w]}
        if not states:return False
    return True

def check(g):
    n,e,edges=g; es=set(edges)
    assert len(edges)==len(es)==e
    assert all(0<=u<v<n for u,v in es)
    assert not has6(n,es),('old 6-path',n,e)
    missing=0
    for u,v in combinations(range(n),2):
        if (u,v) not in es:
            missing+=1
            assert has6(n,es|{(u,v)}),('failed insertion',n,e,u,v)
    return missing

if __name__=='__main__':
    total=0
    for r in range(12):
        n,e,es=S[r]; assert n%12==r and 4*e-5*n==U[r]
        # Seed fits the smallest order >=15 with residue r.
        first=15+(r-15)%12; assert n<=first and (first-n)%12==0
        a=check(S[r]); b=check(union(S[r],S[0])); total+=a+b
        print(r,n,e,U[r],a,b,'PASS')
    print('nonedge checks:',total)
    assert max(U)==17
    for P in U:
        C=148*(P+2)+74; N=10*C+16
        assert N>max(64*(P+4)+21,2*C+2)
    print('cutoffs:',tuple(10*(148*(P+2)+74)+16 for P in U))
