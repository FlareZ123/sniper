"""Exact replay of finite-control unipotent transport (Agent 31).

Core input is a rational minimal representation in a basis adapted to the
finite-graded SCC filtration, with block sizes and recurring singular alphabet.
The dossier proof handles transient letters/rank-one resets outside this core.
This executable checks the finite criterion and reconstructs literal positive
words via finite-state edge-inventory coding; not a formal proof of the theorem.
"""
from collections import Counter, deque
from math import lcm
from random import Random
from sympy import (Matrix, Rational, Poly, binomial, cyclotomic_poly, diag,
                   eye, kronecker_product, symbols, totient, zeros)


def key(M):
    return tuple(M)

def matword(C, w):
    M = eye(C[0].rows)
    for a in w:
        M = M*C[a]
    return M

def horner(P, A):
    v = zeros(A.rows)
    for c in P.all_coeffs():
        v = v*A + c*eye(A.rows)
    return v

def fitting(C):
    d = C.rows
    Cd = C**d
    basis = Cd.columnspace() + Cd.nullspace()
    r = Cd.rank()
    T = Matrix.hstack(*basis)
    X = T.inv()*C*T
    assert X[:r, r:] == zeros(r, d-r)
    assert X[r:, :r] == zeros(d-r, r)
    return T, X[:r,:r], X[r:,r:]

def root_period(E):
    """Return a common eigenvalue period, or None if some eigenvalue is not a root of unity."""
    if E.rows == 0:
        return 1
    x = symbols('x')
    p = Poly(E.charpoly(x).as_expr(), x, domain='QQ')
    factors = [f.monic() for f, m in p.factor_list()[1]]
    period = 1
    for f in factors:
        order = next((k for k in range(1, 2*E.rows**2+1)
                      if totient(k) == f.degree() and
                      Poly(cyclotomic_poly(k,x),x,domain='QQ') == f),None)
        if order is None:
            return None
        period = lcm(period, order)
    return period

def periodic(C):
    """Finite cyclic semigroup iff nonzero Jordan blocks are semisimple roots of unity."""
    _, E, _ = fitting(C)
    if not E.rows:
        return True
    if root_period(E) is None:
        return False
    p = Poly(E.charpoly().as_expr(), E.charpoly().gen, domain='QQ')
    return horner(p.sqf_part(), E) == zeros(E.rows)

def split(C):
    """C = B D, B unipotent on full space, D of finite power order, [B,D]=0."""
    T,E,K = fitting(C)
    p = root_period(E)
    assert p is not None, 'polynomial-growth spectral promise failed'
    r = E.rows
    B0 = eye(r)
    if r:
        N = E**p-eye(r)
        assert N**r == zeros(r)
        B0 = sum((binomial(Rational(1,p),k)*N**k for k in range(r)), zeros(r))
    B = T*diag(B0,eye(K.rows))*T.inv()
    D = B.inv()*C
    assert B*D == D*B == C
    assert (B-eye(C.rows))**C.rows == zeros(C.rows)
    assert periodic(D)
    return B,D

def log(B):
    d = B.rows
    N = B-eye(d)
    assert N**d == zeros(d)
    return sum((Rational((-1)**(j+1),j)*N**j for j in range(1,d)), zeros(d))

def exp(H):
    d = H.rows
    assert H**d == zeros(d)
    from math import factorial
    return sum((H**j/factorial(j) for j in range(d)), zeros(d))

def commute(A,B):
    return A*B == B*A

def graded(A,sizes):
    pos=0; out=[]
    for d in sizes:
        out.extend(A[pos:pos+d,pos:pos+d]);pos+=d
    assert pos==A.rows
    return tuple(out)

def graded_group(C,sizes,I):
    d=C[0].rows
    reps=[eye(d)]; seen={graded(reps[0],sizes):0}; transitions={}; i=0
    while i<len(reps):
        R=reps[i]
        for a in I:
            X=R*C[a]; z=graded(X,sizes)
            if z not in seen:
                seen[z]=len(reps);reps.append(X)
            j=seen[z]
            transitions[i,a]=(j,X*reps[j].inv())
        i+=1
    return reps,transitions

def finite_monoid(gens,d):
    """Effective under McNaughton-Zalcstein: enumerate, reject on nontorsion element."""
    elems=[eye(d)]; seen={key(elems[0]):0}; i=0
    while i<len(elems):
        for X in gens:
            Y=elems[i]*X; k=key(Y)
            if k not in seen:
                if not periodic(Y):
                    return None,None,Y
                seen[k]=len(elems);elems.append(Y)
        i+=1
    return elems,seen,None

def flat(M):
    return Matrix(list(M))

def basis_matrices(ms,d):
    if not ms:
        return []
    return [v.reshape(d,d) for v in Matrix.hstack(*(flat(M) for M in ms)).columnspace()]

def lift(Q,H,L):
    """Solve XQ=QH with X in the commuting nilpotent log span L."""
    d=Q.rows
    if not L:
        return zeros(d) if Q*H==zeros(d) else None
    A=Matrix.hstack(*(flat(X*Q) for X in L)); b=flat(Q*H)
    try:
        sol,params=A.gauss_jordan_solve(b)
    except ValueError:
        return None
    sol=sol.subs({v:0 for v in params})
    X=sum((c*M for c,M in zip(sol,L)),zeros(d))
    assert X*Q==Q*H
    return X

def analyze(C,sizes,I,U):
    d=C[0].rows
    R,inv=graded_group(C,sizes,I)
    IB=[B for j,B in inv.values()]
    if any(not commute(B,E) for B in IB for E in IB):
        return 'reject-I',None
    sing={}
    for a in U:
        B,D=split(C[a])
        for g,Rg in enumerate(R):
            sing[g,a]=(Rg*B*Rg.inv(),Rg*D*Rg.inv())
    UB=[B for B,D in sing.values()]
    allB=IB+UB
    if any(not commute(B,E) for B in allB for E in allB):
        return 'outside-commutation',None
    F,index,bad=finite_monoid([D for B,D in sing.values()],d)
    if F is None:
        return 'outside-finiteness',bad
    L=basis_matrices([log(B) for B in allB],d)
    # Generator transport suffices for all of F by composition, but directly
    # check every Q here to additionally exercise the edge construction.
    for Q in F:
        for H in L:
            if lift(Q,H,L) is None:
                return 'outside-transport',None
    edges={}
    for q,Q in enumerate(F):
        for g,Rg in enumerate(R):
            for a in I+U:
                if a in I:
                    j,B=inv[g,a]; D=eye(d)
                else:
                    j=g;B,D=sing[g,a]
                X=lift(Q,log(B),L)
                assert X is not None
                W=exp(X); k=index[key(Q*D)]
                assert Q*Rg*C[a]==W*F[k]*R[j]
                edges[(q,g),a]=((k,j),W)
    return 'accept',(R,F,edges)

def edge_walk(edges,w):
    state=(0,0); walk=[]
    for a in w:
        target,_=edges[state,a]
        walk.append((state,a,target));state=target
    return walk,state

def inventory_reconstruct(edges,w):
    walk,last=edge_walk(edges,w)
    visited={(0,0)}; skeleton=[]; stack=[]; cycles=[]
    def stack_vertices():
        return [skeleton[-1][2] if skeleton else (0,0)]+[e[2] for e in stack]
    for e in walk:
        target=e[2]
        if target not in visited:
            skeleton.extend(stack+[e]);stack=[];visited.add(target)
        elif target in stack_vertices():
            j=stack_vertices().index(target)
            cycles.append(tuple(stack[j:]+[e]));stack=stack[:j]
        else:
            stack.append(e)
    skeleton.extend(stack)
    assert len(skeleton)<=len(visited)**2
    counts=Counter(cycles); inserted=set(); out=[]
    for i in range(len(skeleton)+1):
        s=skeleton[i][0] if i<len(skeleton) else last
        if s not in inserted:
            for cyc,n in sorted(counts.items()):
                if cyc[0][0]==s:
                    out.extend(cyc*n)
            inserted.add(s)
        if i<len(skeleton):
            out.append(skeleton[i])
    w2=tuple(e[1] for e in out)
    walk2,last2=edge_walk(edges,w2)
    assert walk2==out and last2==last
    assert Counter(walk2)==Counter(walk)
    return w2

def E(d,i,j):
    return Matrix(d,d,lambda a,b:int(a==i and b==j))

def main():
    I2=eye(2);I3=eye(3);N=E(3,0,1)+E(3,1,2)
    P1=diag(1,0);P2=diag(0,1);P=Matrix([[1,0],[1,0]]);Q=Matrix([[0,1],[0,1]])
    T=Matrix([[0,1],[1,0]])
    tp=kronecker_product
    # Noncommuting rank-three finite resets and genuinely noncentral transport.
    A=[eye(6)+tp(N,P1),eye(6)+tp(N,P2),tp(I3,T),tp(I3,P),tp(I3,Q)]
    assert A[3]*A[4]!=A[4]*A[3] and A[3]*A[0]!=A[0]*A[3]
    # Recurring singulars have infinite powers, so the Jordan split is essential.
    J=[eye(6)+tp(N,I2),tp(I3,T),tp(I3+N,P1),tp(I3+N,P2)]
    assert not periodic(J[2])
    D=diag(1,0,1)
    cases=[(A,[2,2,2],[0,1,2],[3,4],'accept'),
           (J,[2,2,2],[0,1],[2,3],'accept'),
           ([eye(3)+E(3,0,1),diag(1,1,0)],[1,1,1],[0],[1],'accept'),
           ([eye(3)+N,diag(1,1,0)],[1,1,1],[0],[1],'outside-transport'),
           ([D+E(3,0,1),D+E(3,1,2)],[1,1,1],[],[0,1],'outside-finiteness'),
           ([eye(3)+E(3,0,1),eye(3)+E(3,1,2),diag(1,1,0)],[1,1,1],[0,1],[2],'reject-I')]
    rng=Random(311261213); count=0
    for i,(C,sizes,I,U,want) in enumerate(cases):
        status,data=analyze(C,sizes,I,U)
        assert status==want,(i,status,want)
        if status=='accept':
            R,F,edges=data
            # Independent products and literal edge multiset reconstruction.
            for _ in range(240):
                w=tuple(rng.choice(I+U) for __ in range(rng.randrange(24)))
                walk,(q,g)=edge_walk(edges,w)
                M=eye(C[0].rows)
                for s,a,t in walk:
                    M=M*edges[s,a][1]
                assert M*F[q]*R[g]==matword(C,w)
                w2=inventory_reconstruct(edges,w)
                assert matword(C,w2)==matword(C,w)
                if i==0:
                    st=0;m=0
                    for a in w:
                        if a==0 and st==0 or a==1 and st==1:m+=1
                        if a==2:st=1-st
                        elif a==3:st=0
                        elif a==4:st=1
                    assert matword(C,w)[0,4]==(m*(m-1)//2 if st==0 else 0)
                count+=1
            print(i,status,'graded group',len(R),'finite control',len(F),'edges',len(edges))
        else:print(i,status)
    print('exact full-matrix/positive word inventory replays:',count)

if __name__=='__main__':main()
