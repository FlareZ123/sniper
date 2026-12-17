#!/usr/bin/env python3
"""Literal separation and small Schur-complement verification (A40)."""
from itertools import product
from random import Random

def par(x): return x.bit_count() & 1

def dot(x,y): return par(x & y)

def apply(A,x): return sum(dot(row,x)<<i for i,row in enumerate(A))

def lin(vs):
    out=[0]
    for v in vs: out += [x^v for x in out]
    return out

def basis(vs):
    piv={}; out=[]
    for x in vs:
        y=x
        while y:
            h=y.bit_length()-1
            if h in piv: y^=piv[h]
            else: piv[h]=y;out.append(x);break
    return out

def rank(vs): return len(basis(vs))

def gram(vs,f): return [sum(f(v,w)<<j for j,w in enumerate(vs)) for v in vs]

def sym(k,bits):
    A=[0]*k; t=0
    for i in range(k):
        for j in range(i,k):
            v=(bits>>t)&1;t+=1
            A[i]|=v<<j; A[j]|=v<<i
    return A

def solve(A,x): return next((v for v in range(1<<len(A)) if apply(A,v)==x),None)

def one(H,x,v):
    d=len(H); A=[h|(((x>>i)&1)<<d) for i,h in enumerate(H)]+[x|(v<<d)]
    s=solve(H,x)
    expected=rank(H)+(2 if s is None else v^dot(x,s))
    assert rank(A)==expected

def verify_schur():
    count=0
    for d in range(5):
        for b in range(1<<(d*(d+1)//2)):
            H=sym(d,b)
            for x in range(1<<d):
                for v in range(2): one(H,x,v);count+=1
    rng=Random(40)
    for d in (5,6,7):
        for _ in range(1000): one(sym(d,rng.getrandbits(d*(d+1)//2)),rng.randrange(1<<d),rng.randrange(2));count+=1
    print('one-direction rank identities:',count)

def separation():
    n=16;Z=[60,112,7680,14336];U=[57658,39867,59206,51694]
    L=lin(Z);V=lin(U);inv={L[a]^V[b]:(a,b) for a,b in product(range(16),repeat=2)}
    assert len(inv)==256
    def b(v,w):
        a,c=inv[v];d,e=inv[w]
        return dot(a,e)^dot(c,d)
    B=[]
    for i in range(n):
        z=sum(((v>>i)&1)<<j for j,v in enumerate(Z))
        u=sum(((v>>i)&1)<<j for j,v in enumerate(U))
        B.append(L[u]^V[z])
    assert rank(B)==8 and set(lin(basis(B)))==set(inv)
    for i in range(n):
        assert 1<<i not in inv
        for j in range(i+1,n+1):
            v=(1<<j)-(1<<i)
            assert v not in inv or v in L
    # Exact coordinate mixed check. A subset zeta transform counts all column
    # space vectors supported on S; if |S|>=2 dim(W) no toggle can lower cost.
    arr=[0]*(1<<n)
    for v in inv:arr[v]=1
    for i in range(n):
        for s in range(1<<n):
            if s>>i&1:arr[s]+=arr[s^(1<<i)]
    tested=0
    for S,cnt in enumerate(arr):
        k=cnt.bit_length()-1;h=S.bit_count()
        assert cnt==1<<k
        if h>=2*k:continue
        tested+=1;W=basis(v for v in inv if not v&~S);assert len(W)==k
        G=gram(W,b);forms={tuple(G)}
        for i in range(n):
            if S>>i&1:
                x=sum(((w>>i)&1)<<j for j,w in enumerate(W))
                atom=tuple(x if x>>j&1 else 0 for j in range(k))
                forms|={tuple(a^b for a,b in zip(g,atom)) for g in forms}
        assert all(rank(g)>=2*k-h for g in forms),(S,W,G)
    # Reverse four blocks; swap the last two, also reverse the first of those.
    blocks=[12,48,64,1536,6144,8192];cinv=[1,2,4,8,32,48]
    order=list(range(n))
    for x in blocks[:4]:
        p=[i for i in order if x>>i&1];lo=order.index(p[0]);order[lo:lo+len(p)]=p[::-1]
    p=[i for i in order if blocks[4]>>i&1];q=[i for i in order if blocks[5]>>i&1];lo=order.index(p[0]);order[lo:lo+len(p)+len(q)]=q+p[::-1]
    pos={x:i for i,x in enumerate(order)}
    K=[sum(int((i<j)!=(pos[i]<pos[j]))<<j for j in range(n) if i!=j) for i in range(n)]
    diag=blocks[0]|blocks[1]|blocks[2]|blocks[3]|blocks[4]
    K=[row^((1<<i) if diag>>i&1 else 0) for i,row in enumerate(K)]
    Bp=[a^b for a,b in zip(B,K)]
    assert rank(K)==6 and rank(Bp)==7
    # Check the particular Schur certificate independently from literal rank.
    idx={v:i for i,v in enumerate(lin(blocks))};A=Z;w=1548
    c=lambda v,w:dot(idx[v],apply(cinv,idx[w]))
    H=gram(A,c);x=sum((b(v,w)^c(v,w))<<i for i,v in enumerate(A));sol=solve(H,x)
    assert H==[2,1,12,12] and sol is not None
    assert 6-2*len(A)+rank(H)==1 and b(w,w)^c(w,w)^dot(x,sol)==0
    print('rank8->rank7 separation; critical coordinate supports:',tested)
    print('Bprime rows:',Bp)
    bs=basis(Bp); print('seven row generators:',bs); print('row coefficients:',[lin(bs).index(x) for x in Bp])

if __name__=='__main__':verify_schur();separation()
