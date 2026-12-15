#!/usr/bin/env python3
"""Exact integer checks for the two explicit examples in A24's rooted Hall theorem."""
from itertools import combinations

def check_rooted():
    q,r,h=7,12,4
    n,p=1<<q,r-q
    d=[31,30,124,120,48,96,64]
    L=(-426412,-618034,162875,236068)
    assert all((v>>i)&1 and v&((1<<i)-1)==0 for i,v in enumerate(d))
    pc=[i.bit_count() for i in range(1<<r)]
    dn=[0]*n
    for s in range(1,n):
        b=s&-s;dn[s]=dn[s^b]|d[b.bit_length()-1]
    T=[[(0,0,0,0) for _ in range(16)] for _ in range(16)]
    def tx(v):
        a,b,c,d=v;return(-d,a,b-3*d,c)
    T[0][0]=(1,0,0,0)
    for i in range(1,16):T[i][0]=tx(T[i-1][0])
    for i in range(16):
        for j in range(1,16):T[i][j]=tuple(a+b for a,b in zip(T[i][j-1],tx(T[i][j-1])))
    target=tuple(-sum(T[pc[s]][r-pc[dn[s]]][a] for s in range(n)) for a in range(4))
    dot=lambda v:sum(a*b for a,b in zip(L,v))
    assert target==(2601,-15,6847,103) and dot(target)==39693027
    scalar=[[dot(v) for v in row] for row in T]
    BAD=-10**30
    W=[None]+[[BAD]*(n*n*(p+1)) for _ in range(h)]
    for k in range(p+1):
        for U in range(n):
            cnt=[k+pc[U&~dn[s]] for s in range(n)]
            ms=[pc[s]+cnt[s] for s in range(n)]
            g=[None]+[[scalar[pc[s]+t][cnt[s]] for s in range(n)] for t in range(1,h+1)]
            for j in range(q):
                b=1<<j
                for s in range(n):
                    if s&b:
                        ms[s]=max(ms[s],ms[s^b])
                        for t in range(1,h+1):g[t][s]+=g[t][s^b]
            offset=(k*n+U)*n
            for t in range(1,h+1):
                for A in range(n):
                    if ms[A]+t<=r and pc[A]+t<=q:W[t][offset+A]=g[t][A]
    M=[max(W[t]) for t in range(1,h+1)]
    assert M==[4887088,5514125,3711403,1407730]
    sep=sum(a*b for a,b in zip([4,6,4,1],M));assert sep==68886444
    for t in range(2,h+1):
        w=W[t]
        # All 2q Boolean axes are contiguous within each unmatched-count block.
        for j in range(2*q):
            b=1<<j
            for i in range(len(w)):
                if i&b:w[i]=max(w[i],w[i^b])
        for i in range(n*n,len(w)):w[i]=max(w[i],w[i-n*n])
    m=max(12*a+18*b+12*c+3*d for a,b,c,d in zip(*W[1:]) if a!=BAD)
    assert m==80263005 and 12*dot(target)>4*m
    print("ROOTED exact target",dot(target),"separate",sep,"root bound",4*m,"gap",12*dot(target)-4*m)

def check_exchange():
    q,r=8,12
    # Q_i=bit i; K_j=bit (q+j); marks a,b,c=bits 20,21,22.
    Q=lambda i:1<<i
    K=lambda i:1<<(q+i)
    edges=[Q(i)|K(i) for i in range(q)]
    edges += [Q(i)|K(j) for i,j in [(0,1),(1,2),(3,4),(5,6)]]
    M=[Q(1)|K(1),Q(3)|K(3)|K(8)|K(9)|K(10)|K(11),Q(5)|K(5)]
    B=(1<<(q+r))-1
    def defects(J):
        m=0
        for i in range(3):
            if J>>i&1:m|=M[i]
        return m
    # Exact independence number of a base subset: choose Q subset and all compatible K.
    def alpha(C):
        ans=0
        Qmask=C&((1<<q)-1);s=Qmask
        while True:
            Kmask=C&~((1<<q)-1)
            for e in edges:
                if e&s:Kmask&=~e
            ans=max(ans,s.bit_count()+Kmask.bit_count())
            if not s:break
            s=(s-1)&Qmask
        return ans
    def omega(C,R):
        ans=0;J=R
        while True:
            ans=max(ans,J.bit_count()+alpha(C&~defects(J)))
            if not J:break
            J=(J-1)&R
        return ans
    assert omega(B,7)==12
    assert (defects(7)|sum(Q(i) for i in range(q))|sum(K(i) for i in range(q)))==B
    assert all(M)
    count=0
    for s in range(1<<q):
        C=sum(K(i) if s>>i&1 else Q(i) for i in range(q))
        if not all(C&e for e in edges):continue
        count+=1
        assert omega(C,7)==8
    # Path components: 4,3,3,2 upsets, independently.
    assert count==72
    C=Q(0)|Q(1)|K(1)|K(2)|Q(3)|K(4)|Q(5)|K(6)|Q(7)
    assert C.bit_count()==9 and C&M[0]==M[0] and all(C&e for e in edges)
    assert alpha(B&~C)==11 and omega(C,6)==7
    print("MARKED exchange exact unmarked covers",count,"marked exterior",omega(C,6))

if __name__=="__main__":
    check_rooted()
    check_exchange()
