#!/usr/bin/env python3
"""Exact A3 graph-ring Smith tests for false-twin and independent-join formulas.

Dependency: SymPy. All matrices come from literal cubic monomial edge relations;
unit elimination uses integral row operations only. Torsion is compared by
prime-power direct-summand multiplicities, not a field rank or numerical rank.
"""
import argparse
from collections import Counter, deque
from itertools import combinations, product
from math import comb
from random import Random

from sympy import Matrix, factorint
from sympy.matrices.normalforms import smith_normal_form
from sympy.polys.domains import ZZ


def add_scaled(v, w, scale):
    for i, a in w.items():
        b = v.get(i, 0) + scale * a
        if b:
            v[i] = b
        else:
            v.pop(i, None)


def quotient_smith(nrows, relations):
    """Return free rank and elementary-divisor multiplicities."""
    pivots = {}
    pending = deque(relations)
    residual = []
    while pending:
        v = pending.popleft()
        # The pivot vectors are triangular in insertion order, but a new
        # vector can contain several existing pivot rows.
        for i, w in pivots.items():
            if i in v:
                add_scaled(v, w, -v[i])
        if not v:
            continue
        i = next((i for i, a in v.items() if abs(a) == 1), None)
        if i is None:
            residual.append(v)
            continue
        if v[i] == -1:
            v = {j: -a for j, a in v.items()}
        pivots[i] = v
        remain = []
        for w in residual:
            if i in w:
                pending.append(w)
            else:
                remain.append(w)
        residual = remain
    rank = len(pivots)
    primary = Counter()
    if residual:
        rows = sorted(set().union(*(v.keys() for v in residual)))
        pos = {i: k for k, i in enumerate(rows)}
        a = [[0] * len(residual) for _ in rows]
        for j, v in enumerate(residual):
            for i, x in v.items():
                a[pos[i]][j] = x
        D = smith_normal_form(Matrix(a), domain=ZZ)
        for i in range(min(D.shape)):
            q = abs(int(D[i, i]))
            if q:
                rank += 1
                for p, k in factorint(q).items():
                    primary[int(p) ** int(k)] += 1
    return nrows - rank, primary


def literal_ring(n, edges, marks=()):
    """Q3 graph ring, optionally imposing 3*x_i**d=0 (d=0,1,2)."""
    bydeg = [[] for _ in range(2*n+1)]
    for a in product(range(3), repeat=n):
        bydeg[sum(a)].append(a)
    out = []
    for d, basis in enumerate(bydeg):
        idx = {a: i for i, a in enumerate(basis)}
        cols = []
        if d >= 2:
            for a in bydeg[d-2]:
                for i, j in edges:
                    v = {}
                    for u, w in ((2, 0), (1, 1), (0, 2)):
                        if a[i] + u <= 2 and a[j] + w <= 2:
                            b = list(a)
                            b[i] += u
                            b[j] += w
                            k = idx[tuple(b)]
                            v[k] = v.get(k, 0) + 1
                    if v:
                        cols.append(v)
        for i, s in marks:
            if d >= s:
                for a in bydeg[d-s]:
                    if a[i] + s <= 2:
                        b = list(a)
                        b[i] += s
                        cols.append({idx[tuple(b)]: 3})
        out.append(quotient_smith(len(basis), cols))
    return out


def plus_shift(out, arr, shift, multiplicity=1):
    for i, (f, t) in enumerate(arr):
        j = i + shift
        if j >= len(out):
            assert f == 0 and not t
            continue
        oldf, oldt = out[j]
        out[j] = oldf + multiplicity*f, oldt + Counter(
            {p: multiplicity*k for p, k in t.items()})


def false_twins(n, edges, v, copies):
    """Replace v by copies mutually nonadjacent, same neighbors."""
    N = {j if i == v else i for i, j in edges if v in (i, j)}
    E = set(edges)
    for i in range(n, n+copies-1):
        for j in N:
            E.add(tuple(sorted((i, j))))
    return n+copies-1, sorted(E), N


def contracted(n, edges, v, N):
    """Delete v and merge all its neighbors to b, retaining one mark if needed."""
    C = [i for i in range(n) if i != v and i not in N]
    f = {i: 0 for i in N}
    f.update({i: j+1 for j, i in enumerate(C)})
    E = set()
    mark = False
    for i, j in edges:
        if v in (i, j):
            continue
        a, b = f[i], f[j]
        if a == b:
            assert a == 0
            mark = True
        else:
            E.add(tuple(sorted((a, b))))
    return len(C)+1, sorted(E), [(0, 2)] if mark else []


def predict_twins(n, edges, v, copies):
    n2, E2, N = false_twins(n, edges, v, copies)
    Q = literal_ring(n, edges)
    out = [(0, Counter()) for _ in range(2*n2+1)]
    if not N:
        A = [1]
        for _ in range(copies-1):
            A = poly_mul(A, [1, 1, 1])
        for k, c in enumerate(A):
            plus_shift(out, Q, k, c)
    else:
        plus_shift(out, Q, 0)
        K = literal_ring(*contracted(n, edges, v, N))
        for k in range(1, copies):
            c = comb(copies-1, k)
            plus_shift(out, K, k, c)
            plus_shift(out, K, k+1, c)
    return n2, E2, out


def poly_mul(a, b):
    c = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c


def binpoly(n):
    return [comb(n,k) for k in range(n+1)]


def independent_poly(n, edges):
    I = [0]*(n+1)
    for k in range(n+1):
        for S in combinations(range(n), k):
            A = set(S)
            if not any(i in A and j in A for i,j in edges):
                I[k] += 1
    return I


def comp_counts(n, edges):
    adj = [set() for _ in range(n)]
    for i,j in edges:
        adj[i].add(j)
        adj[j].add(i)
    colors = {}
    c = b = 0
    for i in range(n):
        if i in colors:
            continue
        c += 1
        colors[i] = 0
        stack = [i]
        bi = True
        while stack:
            j = stack.pop()
            for k in adj[j]:
                if k not in colors:
                    colors[k] = 1-colors[j]
                    stack.append(k)
                elif colors[k] == colors[j]:
                    bi = False
        b += bi
    return c,b


def predict_join(a, n, edges):
    N = a+n
    J = set((i, j) for i in range(n) for j in range(n,N)) | set(edges)
    if n == 0:
        F = [1]
        for _ in range(a):
            F = poly_mul(F,[1,1,1])
        return N, sorted(J), [(f,Counter()) for f in F]
    c,b = comp_counts(n,edges)
    I = independent_poly(n,edges)
    out = [(0,Counter()) for _ in range(2*N+1)]
    F = poly_mul([1,1],I)
    for k,f in enumerate(F):
        out[k] = (f,Counter())
    for k,f in enumerate(binpoly(b)):
        old,t = out[k+2]
        out[k+2] = (old+f,t)
    for k in range(n+1):
        f,t = out[k+2]
        q = I[k]-(comb(b,k) if k <= b else 0)
        p = (comb(c,k) if k<=c else 0)-(comb(b,k) if k<=b else 0)
        assert q>=0 and p>=0
        t.update({x:y for x,y in [(2,p),(3,q)] if y})
    # Positive support contribution: R or R0.
    R = [(1,Counter()),(2,Counter()),(1,Counter({3:1})),
         (0,Counter({3:1}))] if edges else [
         (1,Counter()),(2,Counter()),(2,Counter()),(1,Counter())]
    for k in range(1,a):
        plus_shift(out,R,k,comb(a-1,k))
    return N, sorted(J), out


def literal_h1_cubic(n, edges):
    """Literal d0 in j=2n-3: rows (edge, one deficit component)."""
    rows = [(i,j,k) for i,j in edges for k in [-1]+[x for x in range(n) if x not in (i,j)]]
    idx = {r:k for k,r in enumerate(rows)}
    cols = []
    for a in product(range(3), repeat=n):
        if sum(a)!=3:
            continue
        v={}
        for i,j in edges:
            if a[i]+a[j] >= 2:
                outside = [k for k in range(n) if k not in (i,j) and a[k]]
                assert len(outside)<=1
                v[idx[(i,j,outside[0] if outside else -1)]]=1
        if v:
            cols.append(v)
    return quotient_smith(len(rows),cols)


def partitions(n,lo=1):
    if n==0:
        yield ()
    for a in range(lo,n+1):
        for q in partitions(n-a,a):
            yield (a,)+q


def multipartite(parts):
    labels=[i for i,a in enumerate(parts) for _ in range(a)]
    return len(labels),[(i,j) for i,j in combinations(range(len(labels)),2) if labels[i]!=labels[j]]


def expected_multipartite_h1(parts):
    n,E=multipartite(parts)
    e=len(E)
    r=len(parts)
    p=sum(comb(a,2) for a in parts) if r>=2 else 0
    w=sum(comb(a,2)*(n-a) for a in parts)
    t=sum(parts[i]*parts[j]*parts[k] for i,j,k in combinations(range(r),3))
    if r==1:
        return 0,Counter()
    if r==2:
        return w-p-e+n-1,Counter()
    if r==3:
        return w+2*t-p-e+1,Counter({3:n-2})
    return w+2*t-p-e,Counter({2:1,3:n-1})


def labeled_graphs(n):
    E=list(combinations(range(n),2))
    for mask in range(1<<len(E)):
        yield [e for k,e in enumerate(E) if mask>>k&1]


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--full",action="store_true")
    args=parser.parse_args()
    twin=join=mp=0
    # All labeled base graphs through order four, every distinguished vertex;
    # all orders three with three copies. Larger cases optional.
    for n in range(1,5):
        for E in labeled_graphs(n):
            for v in range(n):
                for a in ([2,3] if n<=3 else [2]):
                    n2,E2,pred=predict_twins(n,E,v,a)
                    assert literal_ring(n2,E2)==pred,(n,E,v,a)
                    twin+=1
            for a in range(1,4 if n<=3 else 3):
                n2,E2,pred=predict_join(a,n,E)
                assert literal_ring(n2,E2)==pred,(a,n,E)
                join+=1
    rng=Random(57314)
    for _ in range(30 if args.full else 10):
        n=5
        E=[e for e in combinations(range(n),2) if rng.randrange(2)]
        v=rng.randrange(n)
        a=rng.choice([2,3]) if args.full else 2
        n2,E2,pred=predict_twins(n,E,v,a)
        assert literal_ring(n2,E2)==pred,(n,E,v,a)
        twin+=1
        n2,E2,pred=predict_join(a,n,E)
        assert literal_ring(n2,E2)==pred,(a,n,E)
        join+=1
    for n in range(1,11 if args.full else 9):
        for P in partitions(n):
            n2,E=multipartite(P)
            assert literal_h1_cubic(n2,E)==expected_multipartite_h1(P),(P,literal_h1_cubic(n2,E),expected_multipartite_h1(P))
            mp+=1
    print(f"PASS exact graded false-twin={twin}, independent-join={join}, literal multipartite cubic={mp}")



def blowup(n,edges,sizes):
    lab=[i for i,a in enumerate(sizes) for _ in range(a)]
    E=set(edges)
    return len(lab),[(i,j) for i,j in combinations(range(len(lab)),2)
                     if tuple(sorted((lab[i],lab[j]))) in E]


def predict_blowup(n,edges,sizes):
    N=sum(sizes)
    adj=[set() for _ in range(n)]
    for i,j in edges:
        adj[i].add(j)
        adj[j].add(i)
    active=[i for i in range(n) if adj[i] and sizes[i]>1]
    iso=[i for i in range(n) if not adj[i]]
    P=[1]
    for i in iso:
        for _ in range(sizes[i]-1):
            P=poly_mul(P,[1,1,1])
    out=[(0,Counter()) for _ in range(2*N+1)]
    for k in range(len(active)+1):
        for S in combinations(active,k):
            if any(j in adj[i] for i,j in combinations(S,2)):
                continue
            parent=list(range(n))
            def root(i):
                while parent[i]!=i:
                    parent[i]=parent[parent[i]]
                    i=parent[i]
                return i
            for i in S:
                b=min(adj[i])
                for j in adj[i]:
                    parent[root(j)]=root(b)
            roots=sorted({root(i) for i in range(n)})
            lab={i:j for j,i in enumerate(roots)}
            M=set();E=set()
            for i,j in edges:
                u,v=lab[root(i)],lab[root(j)]
                if u==v:
                    M.add((u,2))
                else:
                    E.add(tuple(sorted((u,v))))
            Q=literal_ring(len(roots),sorted(E),sorted(M))
            shifts=P[:]
            for i in S:
                B=binpoly(sizes[i]-1)
                B[0]=0
                shifts=poly_mul(shifts,B)
            for d,c in enumerate(shifts):
                if c:
                    plus_shift(out,Q,d,c)
    return out


def cycle_predicted_torsion(sizes):
    L=len(sizes)
    out=[Counter() for _ in range(2*sum(sizes)+1)]
    if not L%2:
        return out
    E={(i,(i+1)%L) if i+1<L else (0,i) for i in range(L)}
    for k in range(L+1):
        for S in combinations(range(L),k):
            if any((i,j) in E for i,j in combinations(S,2)):
                continue
            P=[1]
            for i in S:
                # ((1+t)^a-(1+t))/t
                B=binpoly(sizes[i])
                B[1]-=1
                P=poly_mul(P,B[1:])
            for d,c in enumerate(P):
                if c:
                    out[(L+3)//2+d][3]+=c
    return out


def simultaneous_tests(full=False):
    rng=Random(571303)
    count=cyc=0
    for n in range(1,5):
        for E in labeled_graphs(n):
            sizes=[1+rng.randrange(2) for _ in range(n)]
            if sum(sizes)>7:
                sizes[-1]=1
            N,F=blowup(n,E,sizes)
            assert literal_ring(N,F)==predict_blowup(n,E,sizes),(n,E,sizes)
            count+=1
    for L in range(3,8):
        E=sorted({tuple(sorted((i,(i+1)%L))) for i in range(L)})
        sizeslist=[[1]*L]
        for i in range(L):
            a=[1]*L
            a[i]=2
            if sum(a)<=8:
                sizeslist.append(a)
        if L<=5:
            for i,j in combinations(range(L),2):
                a=[1]*L
                a[i]=a[j]=2
                sizeslist.append(a)
        if L<=4:
            sizeslist.append([2]*L)
        for sizes in sizeslist:
            N,F=blowup(L,E,sizes)
            got=literal_ring(N,F)
            exp=cycle_predicted_torsion(sizes)
            assert [x[1] for x in got]==exp,(L,sizes,got,exp)
            cyc+=1
    print(f"PASS simultaneous independent blowup={count}, cycle full torsion={cyc}")

if __name__=="__main__":
    main()
    simultaneous_tests()
