#!/usr/bin/env python3
"""Constructive exact cyclic discrepancy profiles; prime-field diagnostics.
All vector subspaces use lists of column vectors.  Matrix dimensions, including
zero rows/columns, are explicit where needed.  No numerical rank tests.
"""
from itertools import product, permutations
from random import Random
import argparse


def eye(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def cols(A, n=None):
    if n is None:
        n = len(A[0]) if A else 0
    return [[A[i][j] for i in range(len(A))] for j in range(n)]


def mat(V, n):
    return [[v[i] for v in V] for i in range(n)]


def mm(A, B, p, n=None):
    if n is None:
        n = len(B[0]) if B else 0
    assert all(len(a) == len(B) for a in A)
    return [[sum(a[k] * B[k][j] for k in range(len(B))) % p
             for j in range(n)] for a in A]


def mv(A, v, p):
    return [sum(a*b for a,b in zip(row, v)) % p for row in A]


def rref(A, n, p):
    A = [[x % p for x in a] for a in A]
    assert all(len(a) == n for a in A)
    piv = []
    for j in range(n):
        i = len(piv)
        q = next((h for h in range(i,len(A)) if A[h][j]), None)
        if q is None:
            continue
        A[i], A[q] = A[q], A[i]
        a = pow(A[i][j], -1, p)
        A[i] = [(a*x) % p for x in A[i]]
        for h in range(len(A)):
            if h != i and A[h][j]:
                b = A[h][j]
                A[h] = [(x-b*y) % p for x,y in zip(A[h],A[i])]
        piv.append(j)
        if len(piv) == len(A):
            break
    return A, piv


def rank(A, n, p):
    return len(rref(A, n, p)[1])


def basis(V, n, p):
    A,piv = rref(V,n,p)
    return A[:len(piv)]


def extend(U, V, n, p):
    """Append original vectors of V to independent U, to span U+V."""
    U = [u[:] for u in U]
    for v in V:
        if rank(U+[v],n,p) > len(U):
            U.append(v[:])
    return U


def ker(A, n, p):
    A,piv = rref(A,n,p)
    out = []
    for j in range(n):
        if j in piv:
            continue
        v = [0]*n
        v[j] = 1
        for i,k in enumerate(piv):
            v[k] = -A[i][j] % p
        out.append(v)
    return out


def inv(A, p):
    n = len(A)
    H,piv = rref([a+b for a,b in zip(A,eye(n))],2*n,p)
    assert piv == list(range(n))
    return [h[n:] for h in H]


def restrict(V, B, n, p):
    """Subspace span(V) intersect ker B, with V independent."""
    A = mm(B,mat(V,n),p,len(V))
    return [mv(mat(V,n),u,p) for u in ker(A,len(V),p)]


def intersect(U,V,n,p):
    return restrict(U,ker(V,n,p),n,p)


def image(A,V,p):
    return basis([mv(A,v,p) for v in V],len(A),p)


def inside(v,V,n,p):
    return rank(V+[v],n,p) == len(V)


def adapt_two_flags(F,G,n,p):
    """Simultaneous adapted basis, by complements on the intersection grid."""
    F = [[], *sorted(F,key=len), eye(n)]
    G = [[], *sorted(G,key=len), eye(n)]
    # Repeated subspaces are harmless; each list is nested.
    for H in (F,G):
        assert all(all(inside(v,y,n,p) for v in x) for x,y in zip(H,H[1:]))
    I = [[intersect(x,y,n,p) for y in G] for x in F]
    out = []
    for a in range(1,len(F)):
        for b in range(1,len(G)):
            old = basis(I[a-1][b]+I[a][b-1],n,p)
            new = extend(old,I[a][b],n,p)[len(old):]
            out.extend(new)
    assert len(out) == n and rank(out,n,p) == n
    # Verify each actual flag intersection has its own subset of the basis.
    for row in I:
        for X in row:
            assert sum(inside(v,X,n,p) for v in out) == len(X)
    return out


def observe(M,t,b,p):
    """Greedy two-flag observability with fixed output-row budgets."""
    k = len(t)
    B = [[] for _ in t]
    for j in range(k):
        n = t[(j+1)%k]
        for _ in range(b[j]):
            incoming = []
            for a in range(k-1):
                u = (j+1+a)%k
                X = eye(t[u])
                for off in range(a,0,-1):
                    h = (j+off)%k
                    X = image(M[h],restrict(X,B[h],t[(h+1)%k],p),p)
                incoming.append(X)
            outgoing = []
            P = eye(n)
            C = []
            for a in range(k-1):
                h = (j-a)%k
                C += mm(B[h],P,p,n)
                outgoing.append(ker(C,n,p))
                P = mm(M[h],P,p,n)
            outgoing.append(ker(B[j]+M[j],n,p))
            T = adapt_two_flags(incoming,outgoing,n,p)
            dual = inv(mat(T,n),p)
            f = [sum(row[a] for row in dual)%p for a in range(n)]
            B[j].append(f)
            assert rank(B[j],n,p)==len(B[j])
    for i in range(k):
        n = t[i]
        assert rank(B[i]+M[i],t[(i+1)%k],p)==t[(i+1)%k]
        P=eye(n); C=[]
        for a in range(1,k):
            j=(i-a)%k
            C += mm(B[j],P,p,n)
            P=mm(M[j],P,p,n)
        assert rank(C,n,p)==n, (M,t,b,i,B)
    return B


def interval_labels(arcs,k,R,p):
    """At constant depth R, assign labels spanning at every cycle position."""
    assert all(sum(x in I for I in arcs)==R for x in range(k))
    if R==0:
        assert not arcs
        return []
    for a,I in enumerate(arcs):
        if len(I)==k:
            Y=interval_labels(arcs[:a]+arcs[a+1:],k,R-1,p)
            Y=[y+[0] for y in Y]
            Y.insert(a,[0]*(R-1)+[1]);return Y
    # Pick a boundary with both an ending interval and a beginning one.
    for x in range(k):
        y=(x+1)%k
        ends=[a for a,I in enumerate(arcs) if x in I and y not in I]
        starts=[a for a,I in enumerate(arcs) if y in I and x not in I]
        if ends:
            assert starts
            a,b=ends[0],starts[0];break
    else:
        raise AssertionError('no boundary')
    A,D=arcs[a],arcs[b]
    ids=[j for j in range(len(arcs)) if j not in (a,b)]
    rem=[arcs[j] for j in ids]
    Y=[None]*len(arcs)
    if not A&D:
        Z=interval_labels(rem+[A|D],k,R,p)
        for j,z in zip(ids,Z):Y[j]=z
        Y[a]=Y[b]=Z[-1]
    else:
        assert len(A|D)==k
        Z=interval_labels(rem+[A&D],k,R-1,p)
        for j,z in zip(ids,Z):Y[j]=z+[0]
        Y[a]=[0]*(R-1)+[1];Y[b]=Z[-1]+[1]
    assert all(rank([Y[j] for j,I in enumerate(arcs) if x in I],R,p)==R
               for x in range(k))
    return Y


def compress(V,t,l,N,R,p):
    """Split longest nonzero interval threads, then label pair-union arcs."""
    k=len(t)
    spaces=[cols(A,t[i]) for i,A in enumerate(V)]
    threads=[]; arcs=[]
    while any(spaces):
        best=None
        for s in range(k):
            X=spaces[s]
            for a in range(k):
                if a:
                    X=intersect(X,spaces[(s-a)%k],N,p)
                if not X:break
                assert a<k-1, 'nonzero full cyclic thread'
                if best is None or a>best[0]:best=(a,s,X[0])
        m,s,w=best
        I={(s-a)%k for a in range(m+1)}
        outside=basis([v for j,X in enumerate(spaces) if j not in I for v in X],N,p)
        assert not inside(w,outside,N,p), ('longest thread in outside span',V,spaces,w,I)
        f=next(f for f in ker(outside,N,p) if sum(a*b for a,b in zip(f,w))%p)
        c=pow(sum(a*b for a,b in zip(f,w))%p,-1,p)
        f=[c*a%p for a in f]
        for j in range(k):
            old=spaces[j]
            spaces[j]=restrict(old,[f],N,p)
            assert len(old)-len(spaces[j])==int(j in I)
        threads.append(w)
        arcs.append({j for j in range(k) if j in I or (j+1)%k in I})
    assert len(threads)==N and rank(threads,N,p)==N
    for j in range(k):
        u=t[j]+t[(j+1)%k]-l[j]
        assert sum(j in I for I in arcs)==u
        arcs.extend([{j}]*(R-u))
    labels=interval_labels(arcs,k,R,p)[:N]
    Q=mm(mat(labels,R),inv(mat(threads,N),p),p,N)
    return [mm(Q,A,p,t[i]) for i,A in enumerate(V)]


def fixed_dim(M,t,p):
    H=eye(t[0])
    for i in range(len(t)):
        H=mm(H,M[i],p,t[(i+1)%len(t)])
    C=[[a-b for a,b in zip(row,idrow)] for row,idrow in zip(H,eye(t[0]))]
    return ker(C,t[0],p)


def construct(M,t,b,p):
    """Return exact profiles at R=max_i(t_i+b_i), or None if impossible."""
    k=len(t); S=sum(b)
    u=[t[i]+b[i] for i in range(k)];R=max(u)
    l=[t[(i+1)%k]-b[i] for i in range(k)]
    dspace=fixed_dim(M,t,p);d=len(dspace)
    if any(not 0<=l[i]<=rank(M[i],t[(i+1)%k],p) or u[i]>S+d or u[i]-l[i]>S
           for i in range(k)):
        return None
    e=max(0,R-S)
    assert e<=min(l) and e<=d
    W=[None]*k;W[0]=dspace[:e]
    for i in range(k-1,0,-1):
        W[i]=[mv(M[i],x,p) for x in W[(i+1)%k]]
    assert [mv(M[0],x,p) for x in W[1]]==W[0]
    T=[mat(extend(W[i],eye(t[i]),t[i],p),t[i]) for i in range(k)]
    tq=[n-e for n in t]
    Q=[]
    for i in range(k):
        j=(i+1)%k
        A=mm(inv(T[i],p),mm(M[i],T[j],p,t[j]),p,t[j])
        assert all(row[:e]==[0]*e for row in A[e:])
        Q.append([row[e:] for row in A[e:]])
    B=observe(Q,tq,b,p)
    offsets=[0]
    for n in t:offsets.append(offsets[-1]+n)
    total=offsets[-1]; relations=[]
    for i in range(k):
        j=(i+1)%k
        for x in W[j]+[mv(T[j],[0]*e+y,p) for y in ker(B[i],tq[j],p)]:
            a=mv(M[i],x,p);v=[0]*total
            v[offsets[i]:offsets[i+1]]=a
            v[offsets[j]:offsets[j+1]]=[-z%p for z in x]
            relations.append(v)
    rel=basis(relations,total,p)
    N=total-len(rel)
    assert N==S+e
    C=mat(extend(rel,eye(total),total,p),total)
    Z=inv(C,p)[len(rel):]
    V=[[row[offsets[i]:offsets[i+1]] for row in Z] for i in range(k)]
    for i in range(k):
        j=(i+1)%k
        assert rank(V[i],t[i],p)==t[i]
        assert rank([a+c for a,c in zip(V[i],V[j])],t[i]+t[j],p)==u[i]
    compressed=(N>R)
    if compressed:
        assert e==0
        V=compress(V,t,l,N,R,p)
    U=[]
    for i in range(k):
        j=(i+1)%k
        A=[a+c for a,c in zip(V[i],V[j])]
        target=[a+c for a,c in zip(eye(t[i]),M[i])]
        # Solve row-wise U_i A=target_i using a basis of independent columns.
        X=[];Y=[]
        for x,y in zip(cols(A,t[i]+t[j]),cols(target,t[i]+t[j])):
            if rank(X+[x],R,p)>len(X):X.append(x);Y.append(y)
        assert len(X)==u[i]
        Xt=extend(X,eye(R),R,p)
        Yt=Y+[[0]*t[i] for _ in range(R-len(Y))]
        Ui=mm(mat(Yt,t[i]),inv(mat(Xt,R),p),p,R)
        assert mm(Ui,V[i],p,t[i])==eye(t[i])
        assert mm(Ui,V[j],p,t[j])==M[i]
        D=[[a-c for a,c in zip(x,y)] for x,y in zip(V[j],mm(V[i],M[i],p,t[j]))]
        assert rank(D,t[j],p)==b[i]
        U.append(Ui)
    return U,V,e,compressed


def random_tests(ncase,seed=807913):
    rng=Random(seed);ok=0;bad=0;positive_e=0;compressed=0;singular=0;hetero=0;byfield={}
    for p in (2,3,5,7):
        count=0
        for it in range(ncase):
            k=rng.randrange(2,8);t=[rng.randrange(1,6) for _ in range(k)]
            if it%6==0:
                t=[rng.randrange(1,5)]*k
            # Some cases plant a fixed thread with possibly nonsplit extensions.
            f=rng.randrange(0,min(t)+1) if it%3==0 else 0
            M=[]
            for i in range(k):
                j=(i+1)%k
                A=[[rng.randrange(p) for _ in range(t[j])] for __ in range(t[i])]
                for a in range(t[i]):
                    for c in range(f):A[a][c]=int(a==c)
                if it%11==0 and not f:
                    A=[[0]*t[j] for _ in range(t[i])]
                M.append(A)
            h=[t[(i+1)%k]-rank(M[i],t[(i+1)%k],p) for i in range(k)]
            b=[rng.randrange(h[i],t[(i+1)%k]+1) for i in range(k)]
            ans=construct(M,t,b,p)
            if ans is None:bad+=1;continue
            ok+=1;count+=1
            positive_e+=ans[2]>0;compressed+=ans[3]
            singular+=any(rank(M[i],t[(i+1)%k],p)<min(t[i],t[(i+1)%k]) for i in range(k))
            hetero+=len(set(t))>1
        byfield[p]=count
    print('constructive PASS',ok,'rejected necessary-condition failures',bad,
          'positive fixed thread',positive_e,'compressed',compressed,
          'singular',singular,'heterogeneous',hetero,'byfield',byfield)


# Independent literal binary enumeration, no call to the construction.
def brank(xs):
    p={}
    for x in xs:
        while x:
            j=x.bit_length()-1
            if j in p:x^=p[j]
            else:p[j]=x;break
    return len(p)


def bapply(a,x):
    y=0
    for j,c in enumerate(a):
        if x>>j&1:y^=c
    return y


def oracle():
    from collections import defaultdict
    def fr(r,t):return [v for v in permutations(range(1,1<<r),t) if brank(v)==t]
    count=0;positive=0
    for r in (2,3):
        for t in product(range(1,r+1),repeat=3):
            if t!=min(t[i:]+t[:i] for i in range(3)) or sum(t)>6:continue
            vv=[fr(r,x) for x in t];vv[0]=[tuple(1<<j for j in range(t[0]))]
            maps=[list(product(range(1<<t[i]),repeat=t[(i+1)%3])) for i in range(3)]
            pairs=[]
            for i in range(3):
                j=(i+1)%3;dic={}
                for v in vv[i]:
                    vc={bapply(v,x):x for x in range(1<<t[i])}
                    for w in vv[j]:
                        rest=[(y,vc[bapply(w,y)]) for y in range(1<<t[j]) if bapply(w,y) in vc]
                        ds=brank(v+w)-t[i]
                        dic[v,w]=(ds,[m for m in maps[i] if all(bapply(m,y)==x for y,x in rest)])
                pairs.append(dic)
            poss=defaultdict(set)
            for v in product(*vv):
                pp=[pairs[i][v[i],v[(i+1)%3]] for i in range(3)]
                ds=tuple(x[0] for x in pp)
                for mm0 in product(*(x[1] for x in pp)):poss[mm0].add(ds)
            for mm0 in product(*maps):
                H=mm0[0]
                for m in mm0[1:]:H=tuple(bapply(H,c) for c in m)
                d=t[0]-brank(tuple(x^(1<<j) for j,x in enumerate(H)))
                for b in product(*(range(min(t[(i+1)%3],r-t[i])+1) for i in range(3))):
                    S=sum(b)
                    want=all(b[i]>=t[(i+1)%3]-brank(mm0[i]) and
                             t[i]+b[i]<=S+d and t[i]-t[(i+1)%3]+2*b[i]<=S for i in range(3))
                    got=b in poss[mm0]
                    assert want==got,(r,t,mm0,b,d,want,got)
                    count+=1;positive+=got
    print('independent literal binary oracle PASS',count,'decisions',positive,'feasible')


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--cases',type=int,default=200)
    ap.add_argument('--oracle',action='store_true');args=ap.parse_args()
    random_tests(args.cases)
    if args.oracle:oracle()
