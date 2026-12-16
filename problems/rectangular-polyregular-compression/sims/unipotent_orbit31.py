"""Exact finite unipotent orbit quotient and local image-gauge criterion.

Input: minimal rational letter matrices in a basis adapted to a common
invariant block flag (sizes). The manuscript proves how to obtain such a flag
from a polynomial-growth nonnegative rational presentation. No floating point.
The optional decidability test uses the matrix-semigroup finiteness routine
from finite_control_transport31.py on restricted exterior-power representations.
"""
from collections import Counter, deque
from itertools import combinations
from random import Random
from sympy import Matrix, eye, zeros, diag
from finite_control_transport31 import (key, matword, finite_monoid,
                                      inventory_reconstruct, split, commute)


def row_basis(A):
    R, pivots = A.rref()
    return R[:len(pivots), :]


def row_signature(A, sizes):
    """Invariant under adding later block rows to earlier block rows."""
    d = A.rows
    assert sum(sizes) == d
    pos = 0
    out = []
    for k in sizes:
        R, piv = A[pos+k:,:].rref()
        R = R[:len(piv), :]
        rem = A[pos:pos+k,:].copy()
        for i,j in enumerate(piv):
            rem -= rem[:,j]*R[i,:]
        out.append((R.rows, key(R), key(rem)))
        pos += k
    return tuple(out)


def unipotent_lift(A, B, sizes):
    """Solve A=(Id+X)B, X strictly block upper. Return None if impossible."""
    d = A.rows
    W = eye(d)
    pos = 0
    for k in sizes:
        j = pos+k
        R = B[j:,:]
        for i in range(pos,j):
            diff = (A[i,:]-B[i,:]).T
            if j == d:
                if diff != zeros(d,1):
                    return None
                continue
            try:
                v,params=R.T.gauss_jordan_solve(diff)
            except ValueError:
                return None
            v=v.subs({t:0 for t in params})
            W[i,j:] = v.T
        pos = j
    assert W*B == A
    return W


def orbit_graph(C, sizes, cap=None):
    """Enumerate finite left-unitriangular classes. A cap is only experimental."""
    d=C[0].rows
    reps=[eye(d)]; words=[()]
    seen={row_signature(reps[0],sizes):0}; edges={}
    i=0
    while i<len(reps):
        for a,M in enumerate(C):
            A=reps[i]*M; sig=row_signature(A,sizes)
            if sig not in seen:
                if cap is not None and len(reps)>=cap:
                    return None
                seen[sig]=len(reps); reps.append(A); words.append(words[i]+(a,))
            j=seen[sig]
            W=unipotent_lift(A,reps[j],sizes)
            assert W is not None
            edges[i,a]=(j,W)
        i+=1
    return reps,words,edges


def sccs(n, edges):
    adj=[[] for _ in range(n)]
    for (p,a),(q,W) in edges.items(): adj[p].append(q)
    reach=[]
    for p in range(n):
        r={p}; todo=[p]
        while todo:
            q=todo.pop()
            for t in adj[q]:
                if t not in r:r.add(t);todo.append(t)
        reach.append(r)
    comp=[None]*n; parts=[]
    for p in range(n):
        if comp[p] is None:
            part=sorted(q for q in reach[p] if p in reach[q]);
            for q in part:comp[q]=len(parts)
            parts.append(part)
    return comp,parts


def gauge_test(reps, edges, alphabet):
    comp,parts=sccs(len(reps),edges)
    d=reps[0].rows; gauges={}; bad=[]
    for k,part in enumerate(parts):
        r=part[0]
        G={r:eye(d)}; queue=deque([r])
        while queue:
            p=queue.popleft()
            for a in range(alphabet):
                q,W=edges[p,a]
                if comp[q]==k and q not in G:
                    G[q]=G[p]*W;queue.append(q)
        assert set(G)==set(part)
        basis=reps[r].columnspace()
        E=Matrix.hstack(*basis) if basis else zeros(d,0)
        Ks=[]
        for p in part:
            for a in range(alphabet):
                q,W=edges[p,a]
                if comp[q]!=k:continue
                K=G[p]*W*G[q].inv()
                if E.cols:
                    L,params=E.gauss_jordan_solve(K*E)
                    assert not params.rows
                    assert E*L==K*E
                else:L=zeros(0)
                Ks.append(((p,a),L))
        for i,(e,K) in enumerate(Ks):
            for f,L in Ks[i+1:]:
                if K*L!=L*K:bad.append((k,e,f))
        gauges[k]=Ks
    return not bad,comp,parts,bad,gauges


def exterior(A,k):
    n=A.rows; ids=list(combinations(range(n),k))
    return Matrix([[A.extract(i,j).det() for j in ids] for i in ids])


def wedge_rows(B):
    k=B.rows;n=B.cols
    return Matrix([[B.extract(range(k),ids).det()
                    for ids in combinations(range(n),k)]])


def reachable_action(v,C):
    """Restriction of right action to the span of reachable row vectors."""
    R=Matrix.vstack(v) if v!=zeros(1,v.cols) else zeros(0,v.cols)
    while True:
        new=row_basis(Matrix.vstack(R,*(R*A for A in C)))
        if new.rows==R.rows:break
        R=new
    R=new
    if not R.rows:return []
    result=[]
    for A in C:
        X,params=R.T.gauss_jordan_solve((R*A).T)
        assert not params.rows
        result.append(X.T)
    return result


def finite_vector_orbit(v,C):
    D=reachable_action(v,C)
    if not D:return True
    F,index,bad=finite_monoid(D,D[0].rows)
    return F is not None


def finite_subspace_orbit(seed,C,cache=None):
    """Decidable under root-of-unity-or-zero spectral promise.

    At fixed rank k use a Pluecker vector. Finite projective orbit implies
    finite actual wedge-vector orbit since all nonzero cycle multipliers are
    rational roots of unity, hence +/-1. Then recurse at rank drops.
    """
    if cache is None:cache={}
    B=row_basis(seed); k=B.rows;n=B.cols
    if k==0:return True
    sk=(k,key(B))
    if sk in cache:return cache[sk]
    ext=[exterior(A,k) for A in C]
    if not finite_vector_orbit(wedge_rows(B),ext):
        cache[sk]=False;return False
    todo=deque([B]); seen={key(B)}; dropped=[]
    while todo:
        W=todo.popleft()
        for A in C:
            V=row_basis(W*A)
            if V.rows<k:dropped.append(V)
            elif key(V) not in seen:seen.add(key(V));todo.append(V)
    answer=all(finite_subspace_orbit(V,C,cache) for V in dropped)
    cache[sk]=answer
    return answer


def finite_orbit_decision(C,sizes):
    """Finiteness of the matrix quotient = finiteness of decorated tail orbits."""
    d=C[0].rows;I=eye(d); pos=0
    lifted=[diag(A,1) for A in C]
    cache0={};cache1={}
    for k in sizes:
        B=I[pos+k:,:]
        if not finite_subspace_orbit(B,C,cache0):return False
        tail=B.row_join(zeros(B.rows,1))
        for i in range(pos,pos+k):
            seed=tail.col_join(I[i,:].row_join(Matrix([[1]])))
            if not finite_subspace_orbit(seed,lifted,cache1):return False
        pos+=k
    return True


def reconstruct(edges, w):
    """Same inventory loop erasure as preceding checkpoint, translated state labels."""
    ee={((p,0),a):((q,0),W) for (p,a),(q,W) in edges.items()}
    return inventory_reconstruct(ee,w)


def main():
    E=lambda d,i,j:Matrix(d,d,lambda a,b:int(a==i and b==j))
    N=E(3,0,1)+E(3,1,2)
    h=diag(1,0,1)+E(3,0,1); k=diag(1,0,1)+E(3,1,2)
    # k differs from the intended idempotent by its row-2 entry: yes diag
    # has row2 zero, row2=e3, row3=e3. Both idempotent, hk infinite.
    assert h*h==h and k*k==k and h*k*h*k!=h*k
    A=eye(3)+E(3,0,1); B=diag(0,1,1)+E(3,1,2)
    assert not commute(split(A)[0],split(B)[0])
    P=diag(1,1,1,0)
    cases=[
        ('infinite Jordan control monoid',[h,k],[1,1,1],True,True),
        ('globally noncommuting increments',[A,B],[1,1,1],True,True),
        ('larger nilpotent transport',[eye(3)+N,diag(0,1,1)],[1,1,1],True,True),
        ('singular-only nonrectangular',[P+E(4,0,1),P+E(4,1,2)],[1,1,1,1],True,False),
        ('infinite left orbit',[eye(3)+N,diag(1,1,0)],[1,1,1],False,None),
        ('finite noncommuting control',[Matrix([[0,1],[1,0]]),Matrix([[1,0],[1,0]])],[2],True,True),
        ('invertible scattered pair',[eye(3)+E(3,0,1),eye(3)+E(3,1,2)],[1,1,1],True,False),
    ]
    rng=Random(311261213); count=0
    for name,C,sizes,finite,answer in cases:
        decision=finite_orbit_decision(C,sizes)
        assert decision==finite,(name,decision,finite)
        if not decision:
            print(name,': infinite quotient (decided by exterior action)',flush=True)
            continue
        reps,words,edges=orbit_graph(C,sizes)
        yes,comp,parts,bad,gauges=gauge_test(reps,edges,len(C))
        assert yes==answer,(name,yes,answer,bad)
        if yes:
            for i in range(240):
                w=tuple(rng.randrange(len(C)) for j in range(rng.randrange(24)))
                w2=reconstruct(edges,w)
                assert matword(C,w)==matword(C,w2),(name,w,w2)
                if name.startswith('infinite Jordan'):
                    assert matword(C,w)[0,2]==sum(x==0 and y==1 for x,y in zip(w,w[1:]))
                if name.startswith('globally'):
                    n=w.index(1) if 1 in w else len(w)
                    assert matword(C,w)[0,2]==n*sum(x==1 for x in w)
                count+=1
        print(name,':',len(reps),'states',len(parts),'SCCs, gauge',yes,flush=True)
    print('exact full-matrix inventory replays:',count)

if __name__=='__main__':main()
