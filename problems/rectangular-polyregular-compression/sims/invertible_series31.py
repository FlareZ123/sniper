"""Exact decision procedure for the invertible-minimal N-rational subclass.
Requires Python 3, sympy, networkx. Input is promised polynomial growth.
No claim is made when the minimized letter matrices are singular.
"""
from collections import Counter, deque
from itertools import product
import networkx as nx
from sympy import Matrix, eye, zeros, kronecker_product


def basis_closure(seed, mats):
    n = seed.cols
    B = zeros(0, n)
    todo = deque([seed])
    while todo:
        v = todo.popleft()
        candidate = B.col_join(v)
        if candidate.rank() > B.rows:
            B = candidate
            todo.extend(v * A for A in mats)
    return B


def trim_and_order(lam, mats, rho):
    n = lam.cols
    G = nx.DiGraph()
    G.add_nodes_from(range(n))
    for A in mats:
        G.add_edges_from((i, j) for i in range(n) for j in range(n) if A[i,j])
    reach = set().union(*(nx.descendants(G,i)|{i} for i in range(n) if lam[i]))
    coreach = set().union(*(nx.ancestors(G,i)|{i} for i in range(n) if rho[i]))
    H = G.subgraph(reach & coreach)
    S = nx.condensation(H)
    blocks = [sorted(S.nodes[i]['members']) for i in nx.topological_sort(S)]
    order = [i for B in blocks for i in B]
    return (lam.extract([0], order), [A.extract(order,order) for A in mats],
            rho.extract(order,[0]), [len(B) for B in blocks])


def minimize_and_filter(lam, mats, rho, blocks):
    R = basis_closure(lam, mats)
    O = basis_closure(rho.T, [A.T for A in mats]).T
    RO = R*O
    inds = list(RO.T.rref()[1])
    reps = R.extract(inds, range(R.cols))
    P = reps*O
    d = P.rows
    if not d:
        return [], []
    piv = list(P.rref()[1])
    Pinv = P[:,piv].inv()
    coords = lambda V: (V*O)[:,piv]*Pinv
    C = [coords(reps*A) for A in mats]
    if any(A.det()==0 for A in C):
        return C, None
    # Induced invariant tail flag on the reachable/observable quotient.
    start = sum(blocks)
    chosen = zeros(0,d)
    new_sizes = []
    for size in reversed(blocks):
        start -= size
        before = chosen.rows
        for alpha in R[:,:start].T.nullspace():
            v = coords(alpha.T*R)
            if chosen.col_join(v).rank() > chosen.rows:
                chosen = v.col_join(chosen)
        new_sizes.insert(0, chosen.rows-before)
    assert chosen.rows==d
    return [chosen*A*chosen.inv() for A in C], [s for s in new_sizes if s]


def finite_group(C, blocks):
    d = C[0].rows
    ends = [0]
    for b in blocks:
        ends.append(ends[-1]+b)
    def key(A):
        return tuple(v for l,r in zip(ends,ends[1:]) for v in A[l:r,l:r])
    reps = {key(eye(d)): ()}
    repsM = {key(eye(d)): eye(d)}
    todo = deque(reps)
    edges = {}
    while todo:
        g = todo.popleft()
        for a,A in enumerate(C):
            V = repsM[g]*A
            h = key(V)
            edges[g,a]=h
            if h not in reps:
                reps[h]=reps[g]+(a,)
                repsM[h]=V
                todo.append(h)
    return key(eye(d)), reps, repsM, edges


def decide(lam, mats, rho):
    lam, mats, rho, blocks = trim_and_order(lam,mats,rho)
    C, sizes = minimize_and_filter(lam,mats,rho,blocks)
    if not C:
        return True, None
    if sizes is None:
        return None, None
    one,reps,repsM,edges = finite_group(C,sizes)
    B = {(g,a): repsM[g]*C[a]*repsM[h].inv() for (g,a),h in edges.items()}
    witness = next(((e,f) for e,X in B.items() for f,Y in B.items() if X*Y!=Y*X),None)
    return witness is None, (C,one,reps,edges,witness)


def skeleton_cycles(one, edges, w):
    """One-pass finite-state decomposition; edges are (source, letter)."""
    seen={one}; verts=[one]; stack=[]; skeleton=[]; cycles=[]
    for a in w:
        e=(verts[-1],a); h=edges[e]
        if h not in seen:
            skeleton.extend(stack+[e]); seen.add(h); verts=[h]; stack=[]
        elif h in verts:
            i=verts.index(h); cycles.append(tuple(stack[i:]+[e]))
            verts=verts[:i+1]; stack=stack[:i]
        else:
            verts.append(h); stack.append(e)
    return tuple(skeleton+stack),cycles


def walk(one,edges,w):
    g=one; result=[]
    for a in w:
        e=(g,a); result.append(e); g=edges[e]
    return result,g


def reconstruct(one, edges, skeleton, cycles):
    bins={}
    for c in cycles:
        bins.setdefault(c[0][0],[]).append(c)
    result=[]; g=one
    for e in skeleton:
        assert e[0]==g
        for c in bins.pop(g,[]): result.extend(c)
        result.append(e); g=edges[e]
    for c in bins.pop(g,[]): result.extend(c)
    assert not bins
    return tuple(e[1] for e in result)


def matrix_word(C,w):
    A=eye(C[0].rows)
    for a in w: A=A*C[a]
    return A


def selftest():
    a=eye(3); a[0,1]=1; b=eye(3); b[1,2]=1
    assert decide(Matrix([[1,0,0]]),[a,b],Matrix([0,0,1]))[0] is False
    J=eye(2);J[0,1]=1
    assert decide(Matrix([[1,0,0,0]]),[kronecker_product(J,eye(2)),kronecker_product(eye(2),J)],Matrix([0,0,0,1]))[0] is True
    # Singular original presentation, invertible minimal representation.
    assert decide(Matrix([[1,0]]),[Matrix([[0,1],[0,1]])],Matrix([1,1]))[0] is True
    # A finite prefix test has a singular minimal presentation and is out of scope.
    assert decide(Matrix([[1,0,0]]),[Matrix([[0,1,0],[0,1,0],[0,0,1]]),Matrix([[0,0,1],[0,1,0],[0,0,1]])],Matrix([0,1,0]))[0] is None
    # S3 finite control, count accepted a-edges; square gives degree two.
    A=Matrix([[0,1,0,1],[1,0,0,0],[0,0,1,0],[0,0,0,1]])
    B=Matrix([[1,0,0,0],[0,0,1,0],[0,1,0,0],[0,0,0,1]])
    assert A*B!=B*A
    lam=Matrix([[1,0,0,0]]);rho=Matrix([0,0,0,1])
    ans,data=decide(kronecker_product(lam,lam),[kronecker_product(A,A),kronecker_product(B,B)],kronecker_product(rho,rho))
    assert ans is True
    C,one,reps,edges,_=data
    assert len(reps)==6
    count=0
    for n in range(10):
        for w in product(range(2),repeat=n):
            s,cs=skeleton_cycles(one,edges,w)
            w2=reconstruct(one,edges,s,cs)
            x,g=walk(one,edges,w);y,h=walk(one,edges,w2)
            assert Counter(x)==Counter(y) and g==h
            assert len(s)<=len(reps)**2 and all(len(c)<=len(reps) for c in cs)
            assert matrix_word(C,w)==matrix_word(C,w2)
            count+=1
    print('PASS: 5 decision cases; group order 6;',count,'exact edge-multiset and matrix replays')

if __name__=='__main__': selftest()
