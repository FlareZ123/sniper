#!/usr/bin/env python3
"""Exhaustive F2 tests of three-defect cycles with an identity mixed path."""
from itertools import product
from opposite_center_agent47 import rank,tr,xor
def mats(p,q): return list(product(range(1<<q),repeat=p))
def mul(A,C):return tuple(xorrows(C,a) for a in A)
def xorrows(C,a):
    out=0
    for i,c in enumerate(C):
        if a>>i&1:out^=c
    return out
def check(p,q,t):
    As,Bs,Cs=mats(p,t),mats(p,q),mats(t,q)
    rb={B:rank(B,q) for B in Bs};rc={C:rank(C,q) for C in Cs}
    tb={B:tr(B,q) for B in Bs};tc={C:tr(C,q) for C in Cs}
    dR={(B,N):rb[xor(B,N)]+q-rank(B+N,q) for B,N in product(Bs,repeat=2)}
    dL={(C,D):rc[xor(C,D)]+t-rank(tc[C]+tc[D],t) for C,D in product(Cs,repeat=2)}
    count=0
    for A in As:
        ra=rank(A,t);costs={}
        for N,D in product(Bs,Cs):
            E=xor(N,mul(A,D))
            costs[N,D]=t+rank(E,q)+p-rank(tuple(a|(e<<t) for a,e in zip(A,E)),t+q)+q-rank(D+E,q)
        for B,C in product(Bs,Cs):
            AC=mul(A,C); H=xor(B,AC)
            h=rb[H]; z=q-rank(B+AC,q); w=p-rank(tb[B]+tb[AC],p)
            local=max(p+t-ra,p+q-rb[B],t+q-rc[C])
            for a,b in product(range(1,4),repeat=2):
                predicted=max(local,(a*p+b*q+t+h+z+w+a+b)//(a+b+1))
                best=min(max(local,costs[N,D],p+q-rb[N],t+q-rc[D],p+(dR[B,N]+a-1)//a,q+(dL[C,D]+b-1)//b) for N,D in product(Bs,Cs))
                assert best==predicted,(p,q,t,A,B,C,a,b,predicted,best)
                count+=1
    return count
def literal(p,q,t):
    ps=[p,p,t,q];qs=[t,q,q,p]
    fixed=[(0,0),(0,3),(1,3),(1,1),(2,0),(2,2),(3,1),(3,2)]
    free=[(i,j) for i in range(4) for j in range(4) if (i,j) not in fixed]
    ident=lambda n:tuple(1<<i for i in range(n))
    domains=[mats(ps[i],qs[j]) for i,j in free]
    offsets=[0,t,t+q,t+2*q];count=0
    for A,B,C in product(mats(p,t),mats(p,q),mats(t,q)):
        blocks={(0,0):A,(0,3):ident(p),(1,3):ident(p),(1,1):B,(2,0):ident(t),(2,2):C,(3,1):ident(q),(3,2):ident(q)}
        AC=mul(A,C);h=rank(xor(B,AC),q);z=q-rank(B+AC,q);w=p-rank(tr(B,q)+tr(AC,q),p)
        pred=max(p+t-rank(A,t),p+q-rank(B,q),t+q-rank(C,q),(p+q+t+h+z+w+2)//3)
        best=sum(qs)
        for entries in product(*domains):
            blocks.update(zip(free,entries))
            rows=tuple(sum(blocks[i,j][k]<<offsets[j] for j in range(4)) for i in range(4) for k in range(ps[i]))
            best=min(best,rank(rows,sum(qs)))
            assert best>=pred,(p,q,t,A,B,C,pred,best)
        assert best==pred,(p,q,t,A,B,C,pred,best)
        count+=1
    return count
if __name__=='__main__':
    total=0
    for p,q,t in product(range(1,3),repeat=3):
        n=check(p,q,t);total+=n;print('core',p,q,t,n,flush=True)
    print('PASS core',total,flush=True)
    for shape in [(1,1,1),(1,1,2),(1,2,1),(2,1,1)]:
        print('literal',shape,literal(*shape),flush=True)
