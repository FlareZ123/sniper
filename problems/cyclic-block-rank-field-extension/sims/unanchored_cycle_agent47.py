"""Constructive exact diagnostics for cyclic compression lifting over prime fields.
Run: python3 unanchored_cycle_agent47.py. No third-party dependencies.
The proof is independent of these finite tests.
"""
from itertools import product
from random import Random

def eye(n): return [[int(i==j) for j in range(n)] for i in range(n)]
def tr(A): return [list(row) for row in zip(*A)]
def mm(A,B,p):
    return [[sum(x*y for x,y in zip(a,b))%p for b in zip(*B)] for a in A]
def mv(A,v,p): return [sum(x*y for x,y in zip(a,v))%p for a in A]
def sub(A,B,p): return [[(x-y)%p for x,y in zip(a,b)] for a,b in zip(A,B)]
def add(A,B,p): return [[(x+y)%p for x,y in zip(a,b)] for a,b in zip(A,B)]
def rref(A,p):
    B=[list(row) for row in A]; piv=[]
    for j in range(len(B[0]) if B else 0):
        i=len(piv); k=next((k for k in range(i,len(B)) if B[k][j]%p),None)
        if k is None: continue
        B[k],B[i]=B[i],B[k]; a=pow(B[i][j]%p,-1,p)
        B[i]=[x*a%p for x in B[i]]
        for k in range(len(B)):
            if k!=i:
                c=B[k][j]; B[k]=[(x-c*y)%p for x,y in zip(B[k],B[i])]
        piv.append(j)
        if len(piv)==len(B): break
    return B,piv
def rank(A,p): return len(rref(A,p)[1])
def inv(A,p):
    n=len(A); B,piv=rref([a+b for a,b in zip(A,eye(n))],p)
    assert piv==list(range(n)); return [row[n:] for row in B]
def null(A,p):
    B,piv=rref(A,p); n=len(A[0]); out=[]
    for j in range(n):
        if j in piv: continue
        v=[0]*n; v[j]=1
        for i,k in enumerate(piv): v[k]=-B[i][j]%p
        out.append(v)
    return out
def basis(vs,p):
    out=[]
    for v in vs:
        if rank(out+[v],p)>len(out): out.append(v)
    return out
def inside(v,vs,p): return rank(vs+[v],p)==rank(vs,p)
def outside_two(L,R,n,p):
    # Union of two proper subspaces is not the whole space.
    e=eye(n)
    v=next(x for x in e if not inside(x,L,p))
    if R is None or not inside(v,R,p): return v
    w=next(x for x in e if not inside(x,R,p))
    if not inside(w,L,p): return w
    return [(x+y)%p for x,y in zip(v,w)]
def prod(M,t,p):
    H=eye(t)
    for A in M: H=mm(H,A,p)
    return H
def coords(C,v,p):
    # Full-column-rank linear system, with v in its image.
    s=len(C[0]); B,piv=rref([a+[b] for a,b in zip(C,v)],p)
    assert piv==list(range(s))
    return [B[i][-1] for i in range(s)]

def merge(A,B,P,s,m,p):
    t=len(A); I=eye(t); H=prod([A,B,P],t,p); E=sub(I,H,p)
    K=null(E,p); q=t-len(K); d=max(0,q-(m-2)*s)
    imA=basis(tr(A),p); L=basis(K+null(P,p),p); X=[]
    for _ in range(d):
        R=basis(imA+X,p)
        X.append(outside_two(L+X,R if len(R)<t else None,t,p))
    EX=[mv(E,x,p) for x in X]
    Ccols=EX[:]
    for v in eye(t):
        if not inside(v,imA+Ccols,p): Ccols.append(v)
    assert len(Ccols)<=s
    for v in eye(t):
        if len(Ccols)==s: break
        if not inside(v,Ccols,p): Ccols.append(v)
    C=tr(Ccols)
    S=[mv(P,x,p) for x in K+X]
    values=[[0]*s for _ in K]+[coords(C,v,p) for v in EX]
    assert rank(S,p)==len(S)
    # D is prescribed on S; injectivity on S intersect ker B is forced.
    if S:
        J=null(tr([mv(B,v,p) for v in S]),p)
        Jvals=[mv(tr(values),u,p) for u in J]
    else: Jvals=[]
    assert rank(Jvals,p)==len(Jvals)
    domain=S[:]; images=values[:]; seen=Jvals[:]
    for z in null(B,p):
        if inside(z,domain,p): continue
        w=next(w for w in eye(s) if not inside(w,seen,p))
        seen.append(w); domain.append(z); images.append(w)
    for z in eye(t):
        if not inside(z,domain,p): domain.append(z); images.append([0]*s)
    D=mm(tr(images),inv(tr(domain),p),p)
    N=add(mm(A,B,p),mm(C,D,p),p)
    assert rank([a+c for a,c in zip(A,C)],p)==t
    assert rank(B+D,p)==t
    assert rank(sub(I,mm(N,P,p),p),p)<=(m-2)*s
    return N,C,D

def split(A,B,C,D,L,p):
    t=len(A); r=len(L); R=[a+c for a,c in zip(A,C)]
    J=B+D; W=[row[:t] for row in L]
    assert mm(R,J,p)==W[:t]
    domain=tr(J); images=tr(W)
    for v in null(R,p):
        if not inside(v,domain,p):
            w=next(e for e in eye(r)[t:] if not inside(e,images,p))
            domain.append(v); images.append(w)
    for v in eye(r):
        if not inside(v,domain,p):
            domain.append(v); images.append(mv(R,v,p)+[0]*(r-t))
    EA=mm(tr(images),inv(tr(domain),p),p)
    EB=mm(inv(EA,p),L,p)
    assert [row[:t] for row in EA[:t]]==A
    assert [row[:t] for row in EB[:t]]==B
    assert mm(EA,EB,p)==L
    return EA,EB

def lift(M,s,p):
    t=len(M[0]); m=len(M)
    if s==0:
        assert prod(M,t,p)==eye(t)
        return M
    if m==1:
        assert M[0]==eye(t)
        return [eye(t+s)]
    A,B=M[:2]; P=prod(M[2:],t,p)
    N,C,D=merge(A,B,P,s,m,p)
    L,*rest=lift([N]+M[2:],s,p)
    EA,EB=split(A,B,C,D,L,p)
    return [EA,EB]+rest

def test(M,p):
    t=len(M[0]); k=len(M); I=eye(t)
    q=rank(sub(I,prod(M,t,p),p),p)
    s=max(max(t-rank(A,p) for A in M),(q+k-2)//(k-1))
    L=lift(M,s,p); r=t+s
    assert prod(L,r,p)==eye(r)
    assert all([row[:t] for row in E[:t]]==A and rank(E,p)==r for A,E in zip(M,L))
    V=[]; U=[]; S=eye(r)
    for E in L:
        V.append([row[:t] for row in S]); U.append(inv(S,p)[:t])
        S=mm(S,E,p)
    for i in range(k):
        assert mm(U[i],V[i],p)==I
        assert mm(U[i],V[(i+1)%k],p)==M[i]
    full=mm([row for a in U for row in a],[sum([v[i] for v in V],[]) for i in range(r)],p)
    assert rank(full,p)==r
    return s

def main():
    for p,t,ks in [(2,1,(2,3,4,5)),(3,1,(2,3,4,5)),(2,2,(2,3))]:
        mats=[[list(a[i*t:(i+1)*t]) for i in range(t)] for a in product(range(p),repeat=t*t)]
        for k in ks:
            count=all_singular=0
            for M in product(mats,repeat=k):
                test(list(M),p); count+=1
                all_singular+=all(rank(A,p)<t for A in M)
            print('exhaustive',p,t,k,count,'all singular',all_singular,flush=True)
    rng=Random(47111204); count=all_singular=0
    for p in (2,3,5,7):
        for t in range(2,9):
            for _ in range(8):
                k=rng.randrange(2,7)
                M=[[[rng.randrange(p) for _ in range(t)] for _ in range(t)] for _ in range(k)]
                if _%2==0:
                    for A in M: A[-1]=A[0][:]
                test(M,p); count+=1
                all_singular+=all(rank(A,p)<t for A in M)
    print('random',count,'all singular',all_singular,flush=True)
if __name__=='__main__': main()
