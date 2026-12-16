"""Finite regressions for nearhalf-structure-agent22.md. Python 3, networkx, numpy.
Run: python nearhalf-agent22-check.py. These checks are not general proofs.
"""
from collections import Counter
from itertools import combinations, permutations, product
import networkx as nx
import numpy as np


def sharp(h, a):
    m = 3*a
    G = nx.Graph()
    for i in range(m):
        for k in range(h):
            G.add_edge(2*(k*m+i), 2*(k*m+i)+1)
            G.add_edge(2*(k*m+i)+1, 2*(k*m+(i+1)%m))
        for k in range(h-1):
            G.add_edge(2*(k*m+i)+1, 2*((k+1)*m+i))
    word = [i for i in range(a-1) for _ in range(2)] + [a-1]*3 + list(range(a-2,-1,-1))
    for i,j in enumerate(word):
        G.add_edge(2*h*m+j, 2*i)
        G.add_edge(2*h*m+a+j, 2*((h-1)*m+i)+1)
    return G


def face_data(G):
    planar, E = nx.check_planarity(G)
    assert planar
    col = nx.bipartite.color(G)
    ef, faces = {}, []
    for u,v in E.edges():
        if (u,v) in ef:
            continue
        F = E.traverse_face(u,v)
        for s,t in zip(F, F[1:]+F[:1]):
            ef[s,t] = len(faces)
        faces.append(F)
    K = np.zeros((len(faces),len(faces)),dtype=np.int64)
    uf = nx.utils.UnionFind((v,f) for f,F in enumerate(faces) for v in F)
    for u,v in G.edges():
        if col[u]:
            u,v = v,u
        f,g = ef[u,v],ef[v,u]
        K[f,g] += 1
        K[g,f] -= 1
        uf.union((u,f),(v,g))
        uf.union((u,g),(v,f))
    assert not K.sum(axis=1).any()
    return col, faces, ef, K, list(uf.to_sets())


def rankmod(A,p):
    A = [[int(x)%p for x in row] for row in A]
    r = 0
    for c in range(len(A[0])):
        i = next((i for i in range(r,len(A)) if A[i][c]),None)
        if i is None:
            continue
        A[i],A[r] = A[r],A[i]
        v = pow(A[r][c],-1,p)
        A[r] = [v*x%p for x in A[r]]
        for i in range(r+1,len(A)):
            v = A[i][c]
            if v:
                A[i] = [(x-v*y)%p for x,y in zip(A[i],A[r])]
        r += 1
    return r


def valid(G,i,h,col):
    M = 2*h+1
    return (min(i.values()) == 0 and max(i.values()) == M
            and all(i[v]%2 == col[v] and
                    sum(i[u]==i[v]+1 for u in G[v]) == (3 if i[v]==0 else 0 if i[v]==M else 2 if i[v]%2 else 1)
                    and all(abs(i[u]-i[v])==1 for u in G[v]) for v in G))


def track_test(G,h):
    col,faces,ef,K,C = face_data(G)
    T = len(C)
    L = np.eye(len(G),dtype=int)+nx.to_numpy_array(G,dtype=int)
    assert all(len(K)-rankmod(K,p)==T for p in (2,3,7,1009))
    assert len(G)-rankmod(L,2)==T
    tid = {corner:j for j,S in enumerate(C) for corner in S}
    radial = nx.Graph()
    radial.add_edges_from(((0,v),(1,f)) for v,f in tid)
    root = (1,0)
    tree = list(nx.bfs_edges(radial,root))
    gt = list(nx.bfs_edges(G,next(iter(G))))
    seen, ans = set(), Counter()
    for b in product((0,1),repeat=T-1):
        b = (0,)+b
        w = {root:0}
        for u,v in tree:
            s,t = (u,v) if u[0]==0 else (v,u)
            w[v] = w[u]^b[tid[s[1],t[1]]]
        z = np.array([w[1,f] for f in range(len(faces))])
        assert tuple(z) not in seen
        seen.add(tuple(z))
        assert not ((K@z)%2).any()
        if (K@z).any():
            ans['nonintegrable'] += 1
            continue
        x = lambda u,v: 1-int(z[ef[u,v]]^z[ef[v,u]])
        i = {gt[0][0]:0}
        for u,v in gt:
            i[v] = i[u]+(1-2*col[u])*(2*x(u,v)-1)
        assert all(i[v]-i[u]==(1-2*col[u])*(2*x(u,v)-1) for u,v in G.edges())
        lo = min(i.values()); i = {v:y-lo for v,y in i.items()}
        M = max(i.values()); assert M%2 and all(i[v]%2==col[v] for v in G)
        roots = [v for v in G if sum(x(v,u) for u in G[v])==3]
        A = [v for v in roots if col[v]==0]; B = [v for v in roots if col[v]==1]
        a = len(A); k = M//2
        assert a==len(B)
        assert (6*k+2)*a-len(G)==6*(sum(i[v]//2 for v in A)+sum(k-i[v]//2 for v in B))
        ok = valid(G,i,h,col)
        assert ok==(len(G)==(6*h+2)*a and M<=2*h+1)
        ans['valid' if ok else 'other_integrable'] += 1
        if ok:
            a = len(G)//(6*h+2)
            S = sum(len(F)==4 for F in faces)
            s0 = sum(len(F)==4 and any(v in roots for v in F) for F in faces)
            R = [sum(1-x(u,v) for u,v in zip(F,F[1:]+F[:1])) for F in faces]
            assert all(r>=2 and not r%2 for r in R)
            assert R.count(2)==s0
            assert S-2*a-4==S-s0+sum(r//2-2 for r in R if r>=4)
            assert all(len(F)<=2*r+2*(r//(2*h)) for F,r in zip(faces,R))
    return T,dict(ans)


def roots_test(G,h):
    col = nx.bipartite.color(G); M=2*h+1; a=len(G)//(6*h+2)
    A=[v for v in G if col[v]==0]; B=[v for v in G if col[v]==1]
    dist=dict(nx.all_pairs_shortest_path_length(G)); ans=Counter()
    for X in combinations(A,a):
        for Y in combinations([v for v in B if all(dist[u][v]>=M for u in X)],a):
            R=set(X+Y); ans['separated']+=1
            pack=all(dist[u][v]>=3 for u,v in combinations(R,2))
            W=set(G)-R-set().union(*(set(G[v]) for v in R))
            match=pack and 2*len(nx.max_weight_matching(G.subgraph(W),maxcardinality=True))==len(W)
            D=nx.DiGraph()
            D.add_edges_from((u,v,{'capacity':1}) for u,v in G.edges())
            D.add_edges_from((v,u,{'capacity':1}) for u,v in G.edges())
            D.add_edges_from(('s',u,{'capacity':3}) for u in X)
            D.add_edges_from((v,'t',{'capacity':3}) for v in Y)
            flow=nx.maximum_flow_value(D,'s','t')==3*a
            i={v:min(dist[v][u] for u in X) for v in G}
            code=valid(G,i,h,col) and set(Y)=={v for v in G if i[v]==M}
            assert flow==match==code
            ans['valid']+=code
            ans['packing_without_flow']+=pack and not flow
    return dict(ans)


def charge_test():
    for h in range(2,101):
        q=3*h+1; n=2*q
        A=lambda x:6*x if x>=0 else q+3*x
        B=lambda x:6*x+2 if x>=0 else 2+3*x
        mate=lambda x:(h-x+h)%(2*h+1)-h
        assert len({A(x)%n for x in range(-h,h+1)})==2*h+1
        assert all((A(x)+B(mate(x)))%n==0 for x in range(-h,h+1))
        assert all((f(r)+2*f(-r))%n==c for f,c in [(A,0),(B,6)] for r in range(h+1))
        assert all((x<0)==(mate(x)<0) for x in range(-h,h+1))


def cycle_test():
    Q=[(0,0,0)]+[p for r in (1,2) for p in set(permutations((r,-r,-r)))]
    base=[Q,[(-1,-1,0),(2,2,2)],[(-2,-2,1),(-1,0,-1)],
          [(-2,-2,1),(-2,1,-2)],[(1,1,1)]]
    V=sorted({tuple(sorted(tuple(x[i] for i in p) for x in rows))
              for rows in base for p in permutations(range(3))})
    mate=lambda x:(4-x)%5-2
    A=np.zeros((len(V),5,5,5),dtype=np.int64)
    for j,t in enumerate(V):
        for l,r,x in t:
            A[j,x+2,mate(l)+2,r+2]+=1
    P=set()
    for t in product(range(len(V)),repeat=4):
        B=[]
        for m in ((0,-2,1,-2),(-2,0,-2,1)):
            b=np.eye(5,dtype=np.int64)
            for i,j in enumerate(t):
                b=b@A[j,m[i]+2]
            B.append(b)
        if all(b.any() for b in B):
            P.add(tuple(tuple(b.flat) for b in B))
    E=np.zeros((5,5),dtype=int); F=E.copy(); E[4,4]=1; F[1,1]=1
    assert P=={(tuple(E.flat),tuple(F.flat))}
    print('cycle variants',len(V),'four-node groups',len(V)**4,'only surviving relation 000/111')


if __name__=='__main__':
    print('networkx',nx.__version__,'numpy',np.__version__)
    for h,a in [(2,a) for a in range(1,9)]+[(3,1),(3,3),(4,2),(5,2)]:
        print('tracks sharp',h,a,track_test(sharp(h,a),h),flush=True)
    for m in range(4,18,2):
        print('tracks prism',m,track_test(nx.circular_ladder_graph(m),2),flush=True)
    for a in (1,2,3):
        print('roots sharp',a,roots_test(sharp(2,a),2),flush=True)
    G=sharp(2,2); R={13,24,6,27}; W=set(G)-R-set().union(*(set(G[v]) for v in R))
    assert all(nx.shortest_path_length(G,u,v)==5 for u in (13,24) for v in (6,27))
    assert all(nx.shortest_path_length(G,u,v)>=3 for u,v in combinations(R,2))
    assert {1,18}<=set(nx.isolates(G.subgraph(W)))
    charge_test(); cycle_test(); print('all checks passed')
