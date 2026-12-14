"""Exact small instances of the dense three-copy continuant construction.
The theorem uses a=floor(epsilon*m), q=floor(a/200) asymptotically.
Tests use an explicit larger anchor pool to satisfy the same density bound.
"""
from fractions import Fraction as F
from math import lcm
from sympy import Matrix, ZZ
from sympy.polys.matrices import DomainMatrix


def construct(m, a, word, verify=True):
    assert m >= 5 and len(word) == m
    sides = [[], []]
    def new(s, k):
        start = len(sides[s])
        sides[s] += [None] * k
        return list(range(start, start + k))
    groups = []
    for i in range(m):
        k = 3 if i == 0 else 2 if i >= m-2 else 1
        groups.append([new(i % 2, k) for _ in range(2 if i == m-1 else 3)])
    special = new(1, 3)
    ordinary = [new(s,a) for s in (0,1)]
    reserve = [new(s,1)[0] for s in (0,1)]
    N = max(map(len,sides))
    for s in (0,1): new(s,N-len(sides[s]))
    edges = {(r,c) for r in range(N) for c in range(N)}
    def edge(s,u,v): return (u,v) if s == 0 else (v,u)
    def remove(s,U,V):
        edges.difference_update(edge(s,u,v) for u in U for v in V)
    # Adjacent full triple positions have same-copy complete edges only.
    for i in range(m-2):
        for j,U in enumerate(groups[i]):
            for k,V in enumerate(groups[i+1]):
                if j != k: remove(i%2,U,V)
    # Last link: A-A and B-B full, C linked by matchings to A and B.
    i = m-2
    for j in (0,1):
        remove(i%2,groups[i][j],groups[i+1][1-j])
    for V in groups[-1]:
        U = groups[-2][2]
        remove(i%2,U,V)
        edges.update(edge(i%2,u,v) for u,v in zip(U,V))
    # Same matching to special anchor for the first three groups.
    for U in groups[0]:
        remove(0,U,special)
        edges.update(zip(U,special))
    def degrees():
        d = [[0]*N for _ in (0,1)]
        for r,c in edges: d[0][r]+=1; d[1][c]+=1
        return d
    base = degrees()
    cursors = [0,0]
    for i,W in enumerate(word):
        s = i%2
        flat = [u for U in groups[i] for u in U]
        assert len({base[s][u] for u in flat}) == 1
        k = base[s][flat[0]]-W
        assert 0 <= k <= a
        omitted = [ordinary[1-s][(cursors[1-s]+j)%a] for j in range(k)]
        cursors[1-s] += k
        remove(s,flat,omitted)
    d=degrees()
    assert min(min(x) for x in d)*10 >= 9*N, (N,min(min(x) for x in d))
    for i,W in enumerate(word): assert all(d[i%2][u]==W for U in groups[i] for u in U)
    # Symmetric signless matrix and gauge fix last column to zero.
    M = [[0]*(2*N-1) for _ in range(2*N-1)]
    b = [3]*(2*N-1)
    for u in groups[0][0]: b[u]=2
    for v in special: b[N+v]=2
    for r,c in edges:
        if N+c < 2*N-1:
            M[r][N+c]=1; M[N+c][r]=1
    for i in range(2*N-1): M[i][i] = d[i//N][i%N]
    dm=DomainMatrix.from_Matrix(Matrix(M)).convert_to(ZZ)
    db=DomainMatrix.from_Matrix(Matrix(b)).convert_to(ZZ)
    num, den=dm.solve_den(db)
    sol=[F(int(z),3*int(den)) for z in num.to_Matrix()]+[F(0)]
    u,v=sol[:N],sol[N:]
    shift=(min(v)-min(u))/2
    u=[z+shift for z in u]; v=[z-shift for z in v]
    assert min(u+v)>0
    assert max(u+v)<F(1,30)
    for i,gg in enumerate(groups):
        pot=[u,v][i%2]
        for U in gg: assert len({pot[j] for j in U})==1
    for j in special: assert v[j]==v[special[0]]
    # Actual matrix, with one matching replaced by K3,3 gadget.
    U=groups[0][0]; V=special
    E={(r,c):u[r]+v[c] for r,c in edges if (r,c) not in set(zip(U,V))}
    z=u[U[0]]+v[V[0]]; e=z/3+F(1,9); f=F(2,9)-z/3
    assert e-u[U[0]]>0 and e-v[V[0]]>0 and f>0
    for r in U:
        for j in range(3): E[r,N+j]=e
    for c in V:
        for j in range(3): E[N+j,c]=e
    for j in range(3):
        for k in range(3): E[N+j,N+k]=f
    n=N+3
    rows=[F(0)]*n; cols=[F(0)]*n
    L=1
    for (r,c),z in E.items():
        rows[r]+=z; cols[c]+=z; L=lcm(L,z.denominator)
    assert rows==cols==[F(1)]*n
    ur=u+[e-v[V[0]]]*3; vc=v+[e-u[U[0]]]*3
    assert min(ur+vc)>0
    assert all(z==ur[r]+vc[c] for (r,c),z in E.items())
    assert sum(z*z for z in E.values())==sum(ur+vc)
    # Support of a doubly stochastic matrix has a perfect matching; additive
    # positive extension supplies the matching maximum and Erdos equality.
    sizes=[len(g[0]) for g in groups]
    P=[1,word[0]]
    for i in range(1,m): P.append(word[i]*P[-1]-sizes[i-1]*sizes[i]*P[-2])
    s=(m-1)%2
    A,B=[g[0] for g in groups[-1]]
    x=E[edge(s,B,reserve[1-s])]-E[edge(s,A,reserve[1-s])]
    s=(m-2)%2
    A,B,C=[g[0] for g in groups[-2]]
    y=E[edge(s,A,reserve[1-s])]+E[edge(s,B,reserve[1-s])]-2*E[edge(s,C,reserve[1-s])]
    assert x==F((-1)**(m-1)*2,P[-1]),(x,P[-1])
    assert y==F((-1)**(m-1),P[-2]),(y,P[-2])
    assert (2*L)%P[-1]==0 and L%P[-2]==0
    p,q=P[-1],P[-2]
    recovered=[]
    for i in reversed(range(m)):
        w=(p+q-1)//q; recovered.append(w)
        if i:
            delta=w*q-p; h=sizes[i-1]*sizes[i]
            assert delta%h==0
            p,q=q,delta//h
    assert recovered[::-1]==list(word)
    return n,L,P[-2:]


def main():
    # Balance sizes analytically; choose near-complete test alphabet after
    # finding main order. These modest test values are not asymptotic claims.
    for m in (5,6,7,8):
        a=100
        sizes=[3]+[1]*(m-3)+[2,2]
        counts=[sum((2 if i==m-1 else 3)*sizes[i] for i in range(m) if i%2==s)+a+1+(3 if s else 0) for s in (0,1)]
        N=max(counts)
        for k in range(2):
            word=[N-9-((i+k)%2) for i in range(m)]
            n,L,pair=construct(m,a,word)
            print('PASS',m,n,word,pair,'lcd digits',len(str(L)),flush=True)

if __name__=='__main__': main()
