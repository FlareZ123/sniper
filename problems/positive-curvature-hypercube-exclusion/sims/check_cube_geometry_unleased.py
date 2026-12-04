"""Exact anchored-cube enumeration; standard library only."""
from itertools import combinations
from collections import Counter

class Field:
    def __init__(self, p, f):
        self.p, self.f = p, f
        n = len(f)-1
        q = self.q = p**n
        self.el = range(q)
        ds = [[(a//p**i)%p for i in range(n)] for a in self.el]
        def enc(v): return sum(x*p**i for i,x in enumerate(v))
        self.add = [[enc([(x+y)%p for x,y in zip(a,b)]) for b in ds] for a in ds]
        self.neg = [enc([(-x)%p for x in a]) for a in ds]
        def mul(a,b):
            v = [0]*(2*n-1)
            for i,x in enumerate(a):
                for j,y in enumerate(b): v[i+j] = (v[i+j]+x*y)%p
            for i in range(2*n-2,n-1,-1):
                for j in range(n): v[i-n+j] = (v[i-n+j]-v[i]*f[j])%p
            return enc(v[:n])
        self.mul = [[mul(a,b) for b in ds] for a in ds]
        self.inv = [None]+[row.index(1) for row in self.mul[1:]]


def elation(F, S):
    A,M = F.add,F.mul
    rep = [min(A[y][z] for z in S) for y in F.el]
    nodes = [(x,y) for x in F.el for y in sorted(set(rep))]
    N = [{},{}]
    for i in (0,1):
        for x,y in nodes:
            N[i][x,y] = {(s,rep[A[y][M[x][s]]]) for s in F.el}
    return N,rep


def homology(F):
    A,M,I,Z = F.add,F.mul,F.inv,F.neg
    def rep(x,y): return min((x,y),(Z[x],Z[y]))
    nodes = {rep(x,y) for x in F.el for y in F.el if x or y}
    N = {}
    for x,y in nodes:
        if y:
            N[x,y] = {rep(s,M[I[y]][A[1][Z[M[x][s]]]]) for s in F.el}
        else:
            N[x,y] = {rep(I[x],t) for t in F.el}
    return [N,N],rep(1,0)


def census(N,a,expected_k,expected_four,antipode=None):
    # Coordinates on the two parts are tagged only when comparing whole cubes.
    neigh = sorted(N[0][a]); q = len(neigh)
    pair = {}
    for i,j in combinations(neigh,2):
        other = (N[1][i]&N[1][j])-{a}
        assert len(other)==1
        pair[i,j] = next(iter(other))
    assert len(set(pair.values()))==len(pair)
    triples = {}; links = Counter()
    for T in combinations(neigh,3):
        ps = [pair[P] for P in combinations(T,2)]
        cand = set.intersection(*(N[0][p] for p in ps))-set(neigh)
        assert len(cand)<=1
        if cand:
            triples[T] = next(iter(cand))
            for P in combinations(T,2): links[P]+=1
    assert all(links[P]==expected_k for P in pair)
    assert len(triples)==q*(q-1)*expected_k//6
    quads = []
    # Every Q4 yields four valid anchored triples.
    for U in combinations(neigh,4):
        if not all(T in triples for T in combinations(U,3)): continue
        ps = {pair[P] for P in combinations(U,2)}
        bs = {triples[T] for T in combinations(U,3)}
        assert len(ps)==6 and len(bs)==4 and not bs.intersection(U)
        top = set.intersection(*(N[1][b] for b in bs))-ps-{a}
        assert len(top)==1
        top=next(iter(top))
        cube = {(0,p) for p in ps|{a,top}}|{(1,b) for b in bs|set(U)}
        assert len(cube)==16
        assert all(sum((1-side,v) in cube for v in N[side][u])==4 for side,u in cube)
        if antipode:
            assert top==antipode(a)
            for side,u in cube:
                frontier={u}; seen={u}
                for step in range(1,5):
                    frontier={w for v in frontier for w in N[(side+step-1)%2][v]
                              if ((side+step)%2,w) in cube}
                    if step%2==0:
                        if step==4: assert frontier-seen=={antipode(u)}
                        seen|=frontier
        quads.append((set(U),cube))
    assert len(quads)==expected_four
    if quads:
        for (U,C),(V,D) in combinations(quads,2):
            assert len(U&V)<=1
            want={(0,a),(0,antipode(a))}
            for b in U&V: want|={(1,b),(1,antipode(b))}
            assert C&D==want
        assert all(sum(set(T)<=U for U,_ in quads)==1 for T in triples)
    # No Q5: any pair in a 5-set would have at least three completing triples.
    assert expected_k<=2
    return len(triples),len(quads)


def closure(F,S):
    N,rep=elation(F,S); A,M=F.add,F.mul
    K={w for w in F.el if all(M[w][s] in S for s in S)}
    a=(0,0); neigh=sorted(N[0][a])
    for b,c in combinations(neigh,2):
        pts=N[1][b]&N[1][c]
        blocks=set.intersection(*(N[0][p] for p in pts))
        assert len(pts)==len(S) and len(blocks)==len(K)
        assert blocks=={(A[b[0]][M[A[b[0]][c[0]]][k]],0) for k in K}
    return len(K),len(neigh)*(len(neigh)-1)//2


if __name__=='__main__':
    for f in ([1,1],[1,1,1],[1,1,0,1],[1,1,0,0,1],
              [1,0,1,0,0,1],[1,1,0,0,0,0,1]):
        F=Field(2,f); q=F.q; N,rep=elation(F,{0,1})
        K={x for x in F.el if F.mul[F.mul[x][x]][F.mul[x][x]]==x}
        anti=None
        if len(K)==4:
            omega=min(K-{0,1})
            anti=lambda v:(v[0],rep[F.add[v[1]][omega]])
        t,c=census(N,(0,0),2 if anti else 0,q*(q-1)//12 if anti else 0,anti)
        print('E',q,'anchored Q3,Q4',t,c)
        if anti: print('quotient closure',q,closure(F,K))
        if q>=8: print('non-subfield closure',q,closure(F,{0,1,2,F.add[1][2]}))
    for p,f in [(p,[0,1]) for p in (3,5,7,11,13,17,19,23,29,31)]+[
        (3,[1,0,1]),(5,[2,0,1]),(3,[1,2,0,1]),(7,[1,0,1])]:
        F=Field(p,f); q=F.q; N,a=homology(F)
        k=sum(F.add[F.add[F.mul[x][x]][F.neg[x]]][1]==0 for x in F.el)
        print('B',q,'anchored Q3,Q4',*census(N,a,k,0))
    print('PASS')
