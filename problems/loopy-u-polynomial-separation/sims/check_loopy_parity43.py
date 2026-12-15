"""Independent graph-level check of A105's 26v and A43's 23v witnesses."""
from itertools import combinations, permutations, product
from math import prod

I = range(4)
M = (((0, 1), (2, 3)), ((0, 2), (1, 3)), ((0, 3), (1, 2)))
D = tuple(combinations(I, 2))
DEC = [(1,4),(4,5),(2,6),(2,7),(6,7),(3,8),(3,9),(3,10)]
W = (1,2,3,4)

def parity(p):
    return sum(a>b for a,b in combinations(p,2)) % 2

def match_type(d):
    return next(i for i,m in enumerate(M) if d in m)

def sign(i,d):
    m = M[i]
    mate = {a:b for x,y in m for a,b in [(x,y),(y,x)]}
    if mate[d[0]] == d[1]:
        return None
    return parity((*d,mate[d[0]],mate[d[1]]))

def edge(a,b):
    return tuple(sorted((a,b)))

def skeleton(n,s):
    E = []
    if n==26:
        for j,d in enumerate(D):
            E += [(a,14+j) for a in d] + [(a,20+j) for a in d]
            E += [(11+match_type(d),14+j)]
            E += [(11+i,20+j) for i in range(3) if sign(i,d)==s]
        E += [(14+D.index(m[0]),14+D.index(m[1])) for m in M]
    else:
        for j,d in enumerate(D):
            i=match_type(d)
            E += [(a,17+j) for a in d]
            E += [(11+i,17+j),(14+(i+1-2*s)%3,17+j)]
        E += [(11+i,14+i) for i in range(3)]
        E += list(combinations(range(11,14),2))
    return [edge(a,b) for a,b in E]

def check_graphs(n):
    for s in (0,1):
        E=skeleton(n,s)+DEC
        assert len(E)==len(set(E))==(47 if n==26 else 38)
        assert all(0<=a<b<n for a,b in E)
        seen={0}
        while True:
            new=seen|{b for a,b in E if a in seen}|{a for a,b in E if b in seen}
            if new==seen: break
            seen=new
        assert seen==set(range(n))
        for p in permutations(I):
            dp=[D.index(edge(*[p[a] for a in d])) for d in D]
            mp=[match_type(D[dp[D.index(m[0])]]) for m in M]
            f=dict(enumerate(p))
            f.update({11+i:11+j for i,j in enumerate(mp)})
            if n==26:
                for offset in (14,20): f.update({offset+i:offset+j for i,j in enumerate(dp)})
            else:
                f.update({14+i:14+j for i,j in enumerate(mp)})
                f.update({17+i:17+j for i,j in enumerate(dp)})
            assert set(f)==set(f.values())==set(I)|set(range(11,n))
            assert {edge(f[a],f[b]) for a,b in skeleton(n,s)}==set(skeleton(n,s^parity(p)))

def fixed_root_sum(n,s):
    # Eliminate every remaining connected component after fixing the three
    # or six matching vertices and the four root vertices. No incidence
    # matrices or specialized factor formulas enter this computation.
    E=skeleton(n,s)
    hubs=list(range(11,14 if n==26 else 17))
    rem=set(range(hubs[-1]+1,n))
    parts=[]
    while rem:
        part={min(rem)}
        while True:
            add={b for a,b in E if a in part and b in rem}|{a for a,b in E if b in part and a in rem}
            if add<=part: break
            part|=add
        rem-=part
        parts.append(sorted(part))
    tables=[]
    for part in parts:
        es=[(a,b) for a,b in E if a in part or b in part]
        boundary=sorted({x for e in es for x in e if x in hubs})
        table={}
        for bc in product(I,repeat=len(boundary)):
            col=dict(enumerate(I)); col.update(zip(boundary,bc))
            v=0
            for c in product(I,repeat=len(part)):
                col.update(zip(part,c))
                v+=prod(W[k] for k in c)*2**sum(col[a]==col[b] for a,b in es)
            table[bc]=v
        tables.append((boundary,table))
    he=[(a,b) for a,b in E if a in hubs and b in hubs]
    H=0
    for c in product(I,repeat=len(hubs)):
        col=dict(zip(hubs,c))
        H+=prod(W[k] for k in c)*2**sum(col[a]==col[b] for a,b in he)*prod(t[tuple(col[x] for x in bd)] for bd,t in tables)
    return H

if __name__=='__main__':
    for n,expected,delta in [(26,(7046574119816400000,7046567130834360000),40256536550400000),(23,(1960890123465520,1960890252807760),-745011302400)]:
        check_graphs(n)
        H=tuple(fixed_root_sum(n,s) for s in (0,1))
        assert H==expected
        assert 24*240*(H[0]-H[1])==delta
        print(f'{n} vertices: simple, connected, 48 parity transports; H={H}; U difference={delta}')
