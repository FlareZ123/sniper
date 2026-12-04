"""Unequal-dimension cyclic compression lifting: exact prime-field diagnostic.
Uses elementary operations from unanchored_cycle_agent47.py (same directory).
"""
from itertools import product
from random import Random
from unanchored_cycle_agent47 import eye,tr,mm,mv,sub,add,rank,inv,null,basis,inside,outside_two,coords

def prod(M,t,p):
    H=eye(t)
    for A in M: H=mm(H,A,p)
    return H

def merge(A,B,P,rest_slack,r,p):
    t1,t2,t3=len(A),len(B),len(B[0])
    s=r-t2; I=eye(t1); E=sub(I,prod([A,B,P],t1,p),p)
    K=null(E,p); q=t1-len(K); d=max(0,q-rest_slack)
    if s==0:
        assert d==0 and rank(A,p)==t1 and rank(B,p)==t3
        return mm(A,B,p),[[] for _ in A],[]
    imA=basis(tr(A),p); L=basis(K+null(P,p),p); X=[]
    for _ in range(d):
        R=basis(imA+X,p)
        X.append(outside_two(L+X,R if len(R)<t1 else None,t1,p))
    EX=[mv(E,x,p) for x in X]
    Ccols=EX[:]
    for v in eye(t1):
        if not inside(v,imA+Ccols,p): Ccols.append(v)
    c=len(Ccols); assert c<=s
    C0=tr(Ccols)
    C=tr(Ccols+[[0]*t1 for _ in range(s-c)])
    S=[mv(P,x,p) for x in K+X]
    values=[[0]*s for _ in K]+[coords(C0,v,p)+[0]*(s-c) for v in EX]
    assert rank(S,p)==len(S)
    if S:
        J=null(tr([mv(B,v,p) for v in S]),p)
        seen=[mv(tr(values),u,p) for u in J]
    else: seen=[]
    assert rank(seen,p)==len(seen)
    domain=S[:]; images=values[:]
    for z in null(B,p):
        if inside(z,domain,p): continue
        w=next(w for w in eye(s) if not inside(w,seen,p))
        seen.append(w); domain.append(z); images.append(w)
    for z in eye(t3):
        if not inside(z,domain,p): domain.append(z); images.append([0]*s)
    D=mm(tr(images),inv(tr(domain),p),p)
    N=add(mm(A,B,p),mm(C,D,p),p)
    assert rank([a+c for a,c in zip(A,C)],p)==t1
    assert rank(B+D,p)==t3
    assert rank(sub(I,mm(N,P,p),p),p)<=rest_slack
    assert rank(N,p)>=t1+t3-r
    return N,C,D

def split(A,B,C,D,L,p):
    t1,t2,t3=len(A),len(B),len(B[0]); r=len(L)
    R=[a+c for a,c in zip(A,C)]
    J=B+D; W=[row[:t3] for row in L]
    assert mm(R,J,p)==W[:t1]
    domain=tr(J); images=tr(W)
    for v in null(R,p):
        if not inside(v,domain,p):
            w=next(e for e in eye(r)[t1:] if not inside(e,images,p))
            domain.append(v); images.append(w)
    for v in eye(r):
        if not inside(v,domain,p):
            domain.append(v); images.append(mv(R,v,p)+[0]*(r-t1))
    EA=mm(tr(images),inv(tr(domain),p),p)
    EB=mm(inv(EA,p),L,p)
    assert [row[:t2] for row in EA[:t1]]==A
    assert [row[:t3] for row in EB[:t2]]==B
    assert mm(EA,EB,p)==L
    return EA,EB

def lift(M,r,p):
    t=[len(A) for A in M]; k=len(M)
    if k==1:
        assert M[0]==eye(t[0]); return [eye(r)]
    A,B=M[:2]; t3=len(B[0]); P=prod(M[2:],t3,p)
    N,C,D=merge(A,B,P,sum(r-a for a in t[2:]),r,p)
    L,*rest=lift([N]+M[2:],r,p)
    EA,EB=split(A,B,C,D,L,p)
    return [EA,EB]+rest

def test(M,p):
    t=[len(A) for A in M]; k=len(M); T=sum(t); H=prod(M,t[0],p)
    d=t[0]-rank(sub(eye(t[0]),H,p),p)
    r=max(max(t),max(t[i]+t[(i+1)%k]-rank(M[i],p) for i in range(k)),(T-d+k-2)//(k-1))
    L=lift(M,r,p)
    assert prod(L,r,p)==eye(r)
    S=eye(r); U=[]; V=[]
    for i,E in enumerate(L):
        assert rank(E,p)==r and [row[:t[(i+1)%k]] for row in E[:t[i]]]==M[i]
        U.append(inv(S,p)[:t[i]])
        V.append([row[:t[i]] for row in S]); S=mm(S,E,p)
    for i in range(k):
        assert mm(U[i],V[i],p)==eye(t[i])
        assert mm(U[i],V[(i+1)%k],p)==M[i]
    full=mm([row for a in U for row in a],[sum([v[i] for v in V],[]) for i in range(r)],p)
    assert rank(full,p)==r
    return r

def main():
    for t in ((1,2),(1,3),(1,1,2),(1,2,2),(1,2,3),(3,1,2),(1,2,1,2),(1,1,2,3)):
        lists=[]
        for a,b in zip(t,t[1:]+t[:1]):
            lists.append([[list(v[i*b:(i+1)*b]) for i in range(a)] for v in product(range(2),repeat=a*b)])
        count=0
        for M in product(*lists): test(list(M),2); count+=1
        print('exhaustive F2',t,count,flush=True)
    rng=Random(47121204); count=0
    for p in (2,3,5,7):
        for _ in range(80):
            k=rng.randrange(2,7); t=[rng.randrange(1,9) for _ in range(k)]
            M=[[[rng.randrange(p) for _ in range(b)] for _ in range(a)] for a,b in zip(t,t[1:]+t[:1])]
            test(M,p); count+=1
    print('random',count,flush=True)
if __name__=='__main__': main()
