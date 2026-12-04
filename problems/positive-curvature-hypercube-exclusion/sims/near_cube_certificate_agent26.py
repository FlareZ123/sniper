"""Exact certificate for the 3-pair lemma, no third-party packages."""
from itertools import combinations, permutations, product

PAIRS = tuple(combinations(range(3), 2))
ROWS = {
    ((0,0,0),(0,0,1)): ('b2 b3 y z2', 'u3 u2 z1 x'),
    ((0,0,0),(0,1,2)): ('b1 b3 b2 u2', 'z3 z1 z2 x'),
    ((0,0,1),(0,0)): ('x u2 u3 u1', 'z1 y b2 b3'),
    ((0,0,1),(0,1)): ('b1 b3 y z1', 'u2 u1 z2 x'),
    ((0,1,1),(0,)): ('b1 b2 y b3', 'u2 u1 z1 x'),
    ((0,1,2),(0,)): ('x u1 u3 u2', 'y b2 b1 b3'),
    ((1,1,1),()): ('x u1 u2 u3', 'b3 y b1 b2'),
    ((1,2,1),()): ('x u3 u2 u1', 'y b2 b1 b3'),
}
EXCEPTION = ((0,0,0),(0,0,0))

def partitions(n):
    if n == 0:
        yield ()
    else:
        for p in partitions(n-1):
            for i in range(max(p,default=-1)+2):
                yield p+(i,)

def normalize(p):
    m={}
    return tuple(m.setdefault(z,len(m)) for z in p)

def orbit(t,zs):
    dt=dict(zip(PAIRS,t))
    dz=dict(zip((p for p,s in zip(PAIRS,t) if not s),zs))
    for perm in permutations(range(3)):
        for flip in (False,True):
            tnew,znew=[],[]
            for i,j in PAIRS:
                a,b=perm[i],perm[j]
                p=tuple(sorted((a,b)))
                s=dt[p]
                if s and ((a>b)^flip): s=3-s
                tnew.append(s)
                if s==0: znew.append(dz[p])
            yield tuple(tnew),normalize(znew)

def edge(a,b):
    assert a!=b
    return frozenset((a,b))

def graph(t,zs):
    E={edge('x','y')}
    for i in range(1,4):
        E.update([edge('x',f'b{i}'),edge('y',f'u{i}'),edge(f'b{i}',f'u{i}')])
    for (i,j),s in zip(PAIRS,t):
        if s==1: E.add(edge(f'u{i+1}',f'b{j+1}'))
        if s==2: E.add(edge(f'u{j+1}',f'b{i+1}'))
    for (i,j),z in zip((p for p,s in zip(PAIRS,t) if not s),zs):
        for h in (i,j):
            E.update([edge(f'z{z+1}',f'b{h+1}'),edge(f'z{z+1}',f'u{h+1}')])
    return E

def verify():
    cases=set()
    count=0
    for t in product(range(3),repeat=3):
        for zs in partitions(t.count(0)):
            count+=1
            cases.add(min(orbit(t,zs)))
    assert cases==set(ROWS)|{EXCEPTION}
    for case,(ps,ls) in ROWS.items():
        P,L=ps.split(),ls.split()
        assert len(P)==len(L)==4 and len(set(P+L))==8
        E=graph(*case)
        for i,j in product(range(4),repeat=2):
            if i!=j and (i,j)!=(3,2):
                assert edge(P[i],L[j]) in E,(case,P[i],L[j])
    print(f'{count} raw patterns; {len(cases)} symmetry classes; {len(ROWS)} explicit embeddings; one forced common hub')

if __name__=='__main__':
    verify()
