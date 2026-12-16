"""Literal graph diagnostics for the regular-near-polygon theorem.
Enumerate all ordered pairs, all lines, all witness edges and exact matchings.
Tests are finite supplements to the analytic proof, not an extrapolation.
"""
from itertools import product,combinations
from collections import deque,Counter
from check_dual_polar9 import Polar,perfect


def make_graph(lines,n):
    g=[set() for _ in range(n)]
    for L in lines:
        for x,y in combinations(L,2):
            assert y not in g[x],('two lines through an edge',x,y)
            g[x].add(y);g[y].add(x)
    return g


def distances(g):
    D=[]
    for x in range(len(g)):
        d=[-1]*len(g);d[x]=0;todo=deque([x])
        while todo:
            y=todo.popleft()
            for z in g[y]:
                if d[z]<0:d[z]=d[y]+1;todo.append(z)
        assert min(d)>=0
        D.append(d)
    return D


def check(name,lines,n):
    g=make_graph(lines,n);D=distances(g);v=len(g[0]);diam=max(map(max,D))
    assert all(len(N)==v for N in g)
    for x in range(n):
        for L in lines:
            m=min(D[x][y] for y in L)
            assert sum(D[x][y]==m for y in L)==1,(name,x,L)
    ca={0:(0,0,v)}
    for x in range(n):
        for y in range(n):
            if x==y:continue
            d=D[x][y];a=tuple(sum(D[u][y]==d+i for u in g[x]) for i in (-1,0,1))
            assert sum(a)==v
            assert ca.setdefault(d,a)==a,(name,x,y,a,ca[d])
    ca[diam+1]=(0,0,0)
    tested=Counter();witnesses=0
    for x in range(n):
        for y in range(n):
            if x==y:continue
            d=D[x][y];c,a,b=ca[d]
            L=[[u for u in g[x] if D[u][y]==d+i] for i in (-1,0,1)]
            R=[[u for u in g[y] if D[u][x]==d+i] for i in (-1,0,1)]
            assert list(map(len,L))==[c,a,b]==list(map(len,R))
            em=c-ca[d-1][0]
            ep=ca[d+1][0]-c if b else 0
            # Exact witness-degree assertions; both sides independently.
            for i,h,deg in ((1,d-1,em),(2,d,ep)):
                edges=[[j for j,z in enumerate(R[i]) if D[u][z]==h] for u in L[i]]
                assert all(len(e)==deg for e in edges),(name,x,y,i,deg)
                assert all(sum(j in e for e in edges)==deg for j in range(len(R[i])))
                witnesses+=len(L[i])*len(R[i])
                if deg:assert perfect(L[i],R[i],edges)
                if not deg:
                    assert all(D[u][z]==(d if i==1 else d+2) for u in L[i] for z in R[i])
            assert all(D[u][z]>=d+1 for u in L[1] for z in R[2])
            assert all(D[u][z]>=d+1 for u in L[2] for z in R[1])
            tested[('middle-full' if a and em else 'middle-empty' if a else 'no-middle',
                    'plus-full' if b and ep else 'plus-empty' if b else 'no-plus')]+=1
    print(name,'vertices',n,'v',v,'intersection',ca,'pairs',n*(n-1),'witness-tests',witnesses,
          'regimes',dict(tested),flush=True)
    return n*(n-1),witnesses,tested


def hamming(q,d):
    V=list(product(range(q),repeat=d));idx={x:i for i,x in enumerate(V)};lines=[]
    for j in range(d):
        for other in product(range(q),repeat=d-1):
            lines.append([idx[other[:j]+(a,)+other[j:]] for a in range(q)])
    return lines,len(V)


def cycle(n):return [[i,(i+1)%n] for i in range(n)],n


def projective_plane_incidence(q):
    P=[]
    for j in range(3):
        for t in product(range(q),repeat=2-j):P.append((0,)*j+(1,)+t)
    edges=[(i,j+len(P)) for i,x in enumerate(P) for j,y in enumerate(P)
           if sum(a*b for a,b in zip(x,y))%q==0]
    return edges,2*len(P)


def linegraph_lines(edges,n):
    return [[i for i,e in enumerate(edges) if v in e] for v in range(n)],len(edges)


def polar_lines(p,kind,anis):
    # Rank-two dual polar: enumerate all isotropic points, then all totally
    # isotropic planes as spans of independent perpendicular point vectors.
    X=Polar(p,2,kind,anis);f=X.f
    P=[v for v,_ in X.projective(X.n) if X.singular(v)]
    planes={X.space([x,y]) for x,y in combinations(P,2) if X.pair(x,y)==0}
    V=list(planes)
    assert all(len(U)==X.q**2 for U in V)
    lines=[[i for i,U in enumerate(V) if x in U] for x in P]
    assert all(len(L)>1 for L in lines)
    return lines,len(V)


def main():
    cases=[]
    for q,d in ((2,2),(2,3),(2,4),(3,2),(3,3),(4,2)):
        cases.append((f'Hamming({d},{q})',*hamming(q,d)))
    for n in (4,6,8,10,12):cases.append((f'C{n}',*cycle(n)))
    for q in (2,3):cases.append((f'projective-plane flag graph q={q}',*linegraph_lines(*projective_plane_incidence(q))))
    for p,kind,anis in ((2,'symplectic',0),(3,'symplectic',0),(2,'orthogonal',2),(2,'hermitian',0),(2,'hermitian',1)):
        cases.append((f'dual polar {kind}/{p}/{anis}',*polar_lines(p,kind,anis)))
    # Flag graph of GQ(2,2) incidence geometry: a regular near octagon.
    lines,n=polar_lines(2,'symplectic',0)
    edges=[(v,n+j) for j,L in enumerate(lines) for v in L]
    cases.append(('GQ(2,2) flag graph',*linegraph_lines(edges,n+len(lines))))
    pairs=edges=0;counts=Counter()
    for name,lines,n in cases:
        a,b,c=check(name,lines,n);pairs+=a;edges+=b;counts.update(c)
    print('PASS',len(cases),'graphs',pairs,'ordered pairs',edges,'witness pair tests',dict(counts),flush=True)
if __name__=='__main__':main()
