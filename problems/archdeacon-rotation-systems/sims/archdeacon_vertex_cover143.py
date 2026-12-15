#!/usr/bin/env python3
"""Exact checks for Agent 143's vertex-covered parity repair note."""
from collections import Counter
from itertools import combinations, permutations, product


def faces(s):
    return [s[:i] + s[i+1:] for i in range(len(s))]


def delta(f, s):
    return sum((-1)**i * f[t] for i, t in enumerate(faces(s)))


def cyc_sign(row, a, b, c):
    j = row.index(a)
    cut = row[j:] + row[:j]
    return 1 if cut.index(b) < cut.index(c) else -1


def signs(rows, q):
    return tuple((-1)**i * cyc_sign(rows[a], *t)
                 for i, (a, t) in enumerate(zip(q, faces(q))))


def pairings(A):
    a,b,c,d = A
    return a+b-c-d, a-b+c-d, a-b-c+d


def kind(A):
    L = pairings(A)
    return 'p' if not any(L) else ('o' if L[0] % 4 else 'e')


def root_data(rows):
    W = tuple(range(1, len(rows)))
    Ts = list(combinations(W, 3))
    Ys = list(combinations(W, 4))
    A = {T: signs(rows, (0,) + T) for T in Ts}
    O = {T for T in Ts if kind(A[T]) == 'o'}
    al = {T: A[T][0] for T in Ts}
    be = {T: (-1 if T in O else 1)*al[T] for T in Ts}
    h = {T: sum(v != 0 for v in pairings((be[T],) + A[T][1:])) for T in Ts}
    B = {Y: (delta(be, Y)//4) % 2 for Y in Ys}
    assert all(delta(al, Y) == 0 and delta(be,Y) % 4 == 0 for Y in Ys)
    assert all(v in (0,1) for v in h.values())
    assert sum(h.values()) == sum(kind(A[T]) != 'p' for T in Ts)-sum(T in O and h[T]==0 for T in Ts)
    # Complete-simplex Hodge identity for the odd-triple signed cochain.
    g = {T: al[T] * (T in O) for T in Ts}
    div = Counter()
    for T in Ts:
        for i,P in enumerate(faces(T)):
            div[P] += (-1)**i*g[T]
    assert 4*sum(B.values()) + sum(x*x for x in div.values()) == len(W)*len(O)
    return W,Ts,Ys,A,O,be,h,B


def consistent(eqs):
    piv = {}
    for mask, b in eqs:
        while mask:
            j = mask.bit_length()-1
            if j not in piv:
                piv[j] = (mask,b)
                break
            x,y = piv[j]
            mask ^= x
            b ^= y
        if not mask and b:
            return False
    return True


def all_graphs(m):
    W=tuple(range(m))
    Ts=list(combinations(W,3)); Ys=list(combinations(W,4))
    E=list(combinations(W[1:],2)); tid={T:i for i,T in enumerate(Ts)}
    masks=[sum(1<<j for j,e in enumerate(E) if set(e)<=set(T)) for T in Ts]
    no=0
    for k in range(1<<len(E)):
        O={T for T,M in zip(Ts,masks) if (k&M).bit_count()%2}
        beta={T:1-2*(T in O) for T in Ts}
        ok1=consistent((sum(1<<tid[T] for T in faces(Y) if T in O),
                        (delta(beta,Y)//4)%2) for Y in Ys)
        # For an induced two-edge path, the two selected oriented terms
        # in r_xy+r_yz-r_xz must cancel.
        eq=[]
        for x,y,z in Ts:
            entries=[(E.index(e), sg) for e,sg in [((x,y),1),((y,z),1),((x,z),-1)] if e in E and k>>E.index(e)&1]
            if len(entries)==2:
                (i,s),(j,t)=entries
                eq.append(((1<<i)|(1<<j),int(s==t)))
        ok2=consistent(eq)
        assert ok1==ok2
        if m==6:
            # There are 12 labeled five-cycles on the five nonpivot vertices.
            edges=[e for j,e in enumerate(E) if k>>j&1]
            degree=Counter(v for e in edges for v in e)
            is_c5=(len(edges)==5 and len(degree)==5 and set(degree.values())=={2})
            assert ok1 != is_c5
        no+=not ok1
    return 1<<len(E), no


def min_cost(W,Ts,Ys,h,B):
    b=W[0]
    # Fix all pair-cochain entries incident with b to zero. Every
    # coboundary has such a representative, by adding a vertex cut.
    E=list(combinations(W[1:],2))
    d0={T:0 if b in T else B[(b,)+T] for T in Ts}
    best=3*len(Ts)+1
    for bits in product((0,1), repeat=len(E)):
        x=dict(zip(E,bits))
        d={T:d0[T]^ (sum(x.get(P,0) for P in combinations(T,2))%2) for T in Ts}
        assert all(delta(d,Y)%2==B[Y] for Y in Ys)
        best=min(best,sum((3-2*h[T])*d[T] for T in Ts))
    return best


def clone(rows,v):
    n=len(rows)
    out=[]
    for i,r in enumerate(rows):
        if i==v:
            out.append((n,)+r)
        else:
            k=r.index(v)+1
            out.append(r[:k]+(n,)+r[k:])
    out.append((v,)+rows[v])
    return tuple(out)


def witness():
    rows=((1,2,3,4,5,6),(0,2,3,4,5,6),(0,4,5,6,1,3),
          (0,1,2,4,5,6),(0,2,3,5,6,1),(0,3,4,6,1,2),(0,5,1,2,3,4))
    W,Ts,Ys,A,O,be,h,B=root_data(rows)
    assert Counter(kind(signs(rows,Q)) for Q in combinations(range(7),4))=={'p':1,'e':24,'o':10}
    assert all(kind(signs(rows,Q))!='o' for Q in combinations(W,4))
    E=set(Ts)-O
    assert Counter(P for T in E for P in combinations(T,2))=={P:2 for P in combinations(W,2)}
    C=[(0,)+T for T in sorted(E)]+[(1,)+T for T in sorted(E) if 1 not in T]
    assert len(C)==15 and all(kind(signs(rows,Q))!='o' for Q in C)
    assert all(v==2 for v in Counter(T for Q in C for T in combinations(Q,3)).values())
    assert [Q for Q in C if kind(signs(rows,Q))=='p']==[(0,2,3,5)]
    assert sum(T in O and h[T]==0 for T in Ts)==3
    assert min_cost(W,Ts,Ys,h,B)==4
    # Analytic minimum certificate: dual B is a simple 6-cycle.
    cycle=(1,4,5,2,3,6)
    assert {tuple(x for x in W if x not in Y) for Y in Ys if B[Y]}=={tuple(sorted((cycle[i],cycle[(i+1)%6]))) for i in range(6)}
    D={(1,3,4),(1,4,5),(2,3,4),(2,3,6)}
    assert all(h[T]==1 for T in D)
    assert all(sum(T in D for T in faces(Y))%2==B[Y] for Y in Ys)
    # The obstruction is stable under every non-root clone.
    for n in range(8,13):
        rows=clone(rows,1)
        assert len(rows)==n
        assert all(kind(signs(rows,Q))!='o' for Q in combinations(range(1,n),4))
        assert [Q for Q in C if kind(signs(rows,Q))=='p']==[(0,2,3,5)]
    print('7-vertex witness: (p,e,o)=(1,24,10), 15-cycle, q=3, minimum repair penalty=4; clones through 12 checked')


def small_systems():
    opts=[]
    for a in range(5):
        V=tuple(v for v in range(5) if v!=a)
        opts.append([(V[0],)+p for p in permutations(V[1:])])
    k=0
    for rows in product(*opts):
        if kind(signs(rows,(1,2,3,4)))=='o':continue
        W,Ts,Ys,A,O,be,h,B=root_data(rows)
        assert all(sum(T in O for T in faces(Y))%2==0 for Y in Ys)
        assert all(B[Y]==0 or sum(T in O for T in faces(Y))==2 for Y in Ys)
        assert consistent((sum(1<<i for i,T in enumerate(Ts) if T in O and T in faces(Y)),B[Y]) for Y in Ys)
        k+=1
    assert k==3888
    print('all 3888 rooted five-vertex systems with odd-free deletion: sign, Hodge, syndrome identities checked')


if __name__=='__main__':
    for m in (4,5,6):
        n,bad=all_graphs(m)
        assert (bad==0) == (m<=5)
        print(f'anchored graphs m={m}: {n} classes, {bad} infeasible; two exact criteria agree')
    small_systems()
    witness()
