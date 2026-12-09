"""Constructive augmented-matching bound and common-thread diagnostic.
Prime-field implementation; proof works over every field.
"""
from random import Random
from itertools import product
from unanchored_cycle_agent47 import eye,rank,basis,inside,mm,mv,tr,inv
from heterogeneous_cycle_agent47 import lift,prod
from rank_one_cycle_agent47 import lower,reduced,fan_dp

def complete_basis(vs,n,p):
    return basis(vs+eye(n),p)
def lin(c,rows,n,p):
    if not rows:return [0]*n
    return [sum(x*y for x,y in zip(c,col))%p for col in zip(*rows)]
def zero(n):return [0]*n
def diff(a,b,p):return [(x-y)%p for x,y in zip(a,b)]
def null_cols(cols,m,p):
    # kernel of map specified by its columns, including zero-dimensional codomain
    if not cols:return []
    if m==0:return eye(len(cols))
    from unanchored_cycle_agent47 import null
    return null(tr(cols),p)
def maxlift(Pcols,Bcols,t,n,p):
    # P surj T -> F given by columns; first len(Bcols) domain vectors constrained.
    f=len(Pcols[0]); q=len(Bcols)
    kP=null_cols(Pcols,f,p)
    pp=complete_basis(kP,t,p)
    sec=pp[len(kP):]
    assert len(sec)==f
    # right inverse of P from images of basis complement
    if f:
        im=[lin(v,Pcols,f,p) for v in sec]
        si=inv(tr(im),p)
    def section(b):
        return lin(mv(si,b,p),sec,t,p) if f else zero(t)
    kB=null_cols(Bcols,f,p)
    bb=complete_basis(kB,q,p)
    out=[kP[j] if j<len(kP) else zero(t) for j in range(len(kB))]
    out += [section(lin(v,Bcols,f,p)) for v in bb[len(kB):]]
    if q:
        cols=tr(mm(tr(out),inv(tr(bb),p),p))
    else:cols=[]
    for e in eye(t):
        if len(cols)==n:break
        if not inside(e,cols,p):cols.append(e)
    cols += [zero(t) for _ in range(n-len(cols))]
    assert len(cols)==n
    assert all(lin(c,Pcols,f,p)==b for c,b in zip(cols,Bcols))
    rB=rank(Bcols,p) if f else 0
    assert rank(cols,p)==min(t,n,rB+t-f+n-q)
    return cols

def factors(A,p):
    q=len(A[0]);f=len(A); ac=tr(A)
    C=complete_basis(basis(ac,p),f,p)[rank(ac,p):]
    return ac+C

def edge_lift(Pcols,Bcols,t,n,Ltar,Lsrc,p):
    f=len(Pcols[0]);q=len(Bcols);d=len(Ltar)
    if not d:return tr(maxlift(Pcols,Bcols,t,n,p))
    Tbase=complete_basis(Ltar,t,p)
    Ebase=basis(Lsrc+eye(n)[:q],p)
    assert len(Ebase)==q
    Dbase=complete_basis(Ebase,n,p)
    Lproj=[lin(v,Pcols,f,p) for v in Ltar]
    Fhead=basis(Lproj,p);a=len(Fhead)
    Fbase=complete_basis(Fhead,f,p)
    Fi=inv(tr(Fbase),p)
    def bar(v):return mv(Fi,v,p)[a:]
    QP=[bar(lin(v,Pcols,f,p)) for v in Tbase[d:]]
    qb=[bar(lin(v[:q],Bcols,f,p)) for v in Ebase[d:]]
    if t==d:
        # quotient target is zero, all projected constraints zero
        assert all(not any(x) for x in qb)
        cols=[zero(0) for _ in range(n-d)]
    else:
        cols=maxlift(QP,qb,t-d,n-d,p)
    images=Ltar[:]+[lin(v,Tbase[d:],t,p) for v in cols]
    for j in range(d,q):
        b=lin(Dbase[j][:q],Bcols,f,p)
        error=diff(b,lin(images[j],Pcols,f,p),p)
        # choose coefficients for correction in Ltar using linear solve
        from rank_one_cycle_agent47 import lin_solve
        s=lin_solve(tr(Lproj),error,d,p);assert s is not None
        corr=lin(s[0],Ltar,t,p)
        images[j]=[(x+y)%p for x,y in zip(images[j],corr)]
    M=mm(tr(images),inv(tr(Dbase),p),p)
    assert all(mv(M,v,p)==w for v,w in zip(Lsrc,Ltar))
    assert all(lin(c,Pcols,f,p)==b for c,b in zip(tr(M)[:q],Bcols))
    assert rank(M,p)==min(t,n,rank(Bcols,p)+t-f+n-q)
    return M

def build(A,B,p,threads=()):
    k=len(A);q=[len(a[0]) for a in A]
    P=[factors(a,p) for a in A]; t=[len(c) for c in P]
    L=[ [x[i]+[0]*(t[i]-q[i]) for x in threads] for i in range(k)]
    M=[edge_lift(P[i],tr(B[i]),t[i],t[(i+1)%k],L[i],L[(i+1)%k],p) for i in range(k)]
    d=len(threads);tau=lower(A,B,p)
    r=max(tau,(sum(t)-d+k-2)//(k-1))
    H=prod(M,t[0],p)
    from unanchored_cycle_agent47 import sub
    assert rank(sub(eye(t[0]),H,p),p)<=t[0]-d
    assert all(rank(M[i],p)>=t[i]+t[(i+1)%k]-r for i in range(k))
    G=lift(M,r,p)
    assert prod(G,r,p)==eye(r)
    U=[];V=[];S=eye(r)
    for i in range(k):
        U.append(mm(tr(P[i]),inv(S,p)[:t[i]],p))
        V.append([row[:q[i]] for row in S])
        S=mm(S,G[i],p)
    assert all(mm(U[i],V[i],p)==A[i] and mm(U[i],V[(i+1)%k],p)==B[i] for i in range(k))
    C=mm([row for a in U for row in a],[sum([v[i] for v in V],[]) for i in range(r)],p)
    assert rank(C,p)<=r
    return r

def tests():
    rng=Random(47161204);rd=th=0
    for p in (2,3,5,7):
        for _ in range(80):
            for retry in range(300):
                k=rng.randrange(3,8);qs=[rng.randrange(1,5) for _ in range(k)]
                ps=[rng.randrange(1,1+min(5,qs[i]+qs[(i+1)%k])) for i in range(k)]
                A=[[[rng.randrange(p) for _ in range(qs[i])] for _ in range(ps[i])] for i in range(k)]
                B=[[[rng.randrange(p) for _ in range(qs[(i+1)%k])] for _ in range(ps[i])] for i in range(k)]
                if reduced(A,B,p):break
            else:continue
            build(A,B,p);rd+=1
            # Find independent common threads greedily in ker signed cycle.
            from unanchored_cycle_agent47 import null
            ofs=[sum(qs[:i]) for i in range(k)];N=sum(qs)
            C=[]
            for i in range(k):
                j=(i+1)%k
                for a,b in zip(A[i],B[i]):
                    row=zero(N);row[ofs[i]:ofs[i]+qs[i]]=a
                    row[ofs[j]:ofs[j]+qs[j]]=[-x%p for x in b]
                    C.append(row)
            K=null(C,p);threads=[]
            for _ in range(100):
                x=lin([rng.randrange(p) for _ in K],K,N,p)
                xs=[x[ofs[i]:ofs[i]+qs[i]] for i in range(k)]
                if all(not inside(xs[i],[w[i] for w in threads],p) for i in range(k)):threads.append(xs)
            if threads:
                build(A,B,p,threads);th+=1
        print("field",p,rd,th,flush=True)
    print("PASS",rd,"random augmented cycles;",th,"common-thread cases")
if __name__=="__main__":tests()
