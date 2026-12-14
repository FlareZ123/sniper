"""Exact 21-vertex U/loopy certificate. Python 3, no dependencies."""
from itertools import product, permutations, combinations
from math import prod
P=7
B=(2,3,4,5)
D=(2,5,6,3)
I=tuple(range(4))
A=list(permutations(I,2))
def parity(p):
    return sum(a>b for i,a in enumerate(p) for b in p[i+1:])%2
def w(a,b):
    return B[a] if a==b else 1
def match(side):
    E=[(u,v) for u,v in combinations(A,2) if len(set(u+v))==4 and parity(u+v)==side]
    assert len(E)==6 and len({u for edge in E for u in edge})==12
    return E
def ports(side):
    p={}
    for (i,j),(k,l) in match(side):
        assert (j,l) not in p and (l,j) not in p
        p[j,l]=i;p[l,j]=k
    assert set(p)==set(A)
    assert all({p[j,l] for l in I if l!=j}==set(I)-{j} for j in I)
    return p
def graph(side):
    G=[set() for _ in range(21)]
    def add(a,b):
        assert a!=b and b not in G[a]
        G[a].add(b);G[b].add(a)
    for a,b in [(1,4),(2,5),(2,6),(3,7),(3,8),(7,8)]:add(a,b)
    for u in A:add(u[0],9+A.index(u))
    for u,v in combinations(A,2):
        if u[1]==v[1]:add(9+A.index(u),9+A.index(v))
    for u,v in match(side):add(9+A.index(u),9+A.index(v))
    assert sum(map(len,G))==72
    seen={0};todo=[0]
    while todo:
        for v in G[todo.pop()]-seen:seen.add(v);todo.append(v)
    assert len(seen)==21
    return G
for e in range(2):graph(e)
for p in permutations(I):
    for e in range(2):
        mapped={frozenset(tuple(p[i] for i in u) for u in edge) for edge in match(e)}
        assert mapped=={frozenset(edge) for edge in match(e^parity(p))}
ED=list(combinations(I,2))
def H(side):
    p=ports(side);tables=[]
    for j in I:
        ls=[l for l in I if l!=j];table={}
        for cs in product(I,repeat=3):
            value=0
            for xs in product(I,repeat=3):
                if any(l<j and x!=c for l,x,c in zip(ls,xs,cs)):continue
                t=prod(D[x]*w(x,p[j,l]) for l,x in zip(ls,xs))
                t*=prod(w(x,y) for x,y in combinations(xs,2))
                t*=prod(w(x,c) for l,x,c in zip(ls,xs,cs) if l>j)
                value=(value+t)%P
            table[cs]=value
        tables.append(table)
    return sum(prod(tables[j][tuple(cs[ED.index(tuple(sorted((j,l))))] for l in I if l!=j)] for j in I) for cs in product(I,repeat=6))%P
def local(c):
    leaf=sum(D[x]*w(c,x) for x in I)%P
    tri=sum(D[x]*D[y]*w(c,x)*w(c,y)*w(x,y) for x,y in product(I,repeat=2))%P
    return [1,leaf,leaf*leaf%P,tri]
def det(M):
    return sum((-1)**parity(p)*prod(M[i][p[i]] for i in I) for p in permutations(I))%P
if __name__=='__main__':
    assert all(d*(b-1)%P==b for d,b in zip(D,B))
    M=[local(c) for c in I]
    d=det(M)
    assert d==prod(B[j]-B[i] for i,j in combinations(I,2))%P==5
    h=[H(e) for e in range(2)]
    assert h==[3,6]
    total=prod(D)*d*(h[0]-h[1])%P
    assert total==2
    print('matrix',M,'det',d,'H',h,'root product',prod(D)%P,'difference',total)
    print('PASS: 21 vertices, 36 edges, equal U and loopy evaluations differ by 2 mod 7')
