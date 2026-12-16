#!/usr/bin/env python3
"""Exact replay of rectangular opposite rank-ball intersections (F2),
including all rank budgets and literal 3-cycle completions."""
from itertools import product

def rank(rows,n):
    p=[0]*n;r=0
    for x in rows:
        while x:
            j=x.bit_length()-1
            if p[j]:x^=p[j]
            else:p[j]=x;r+=1;break
    return r

def tr(A,q):
    return tuple(sum(((x>>j)&1)<<i for i,x in enumerate(A)) for j in range(q))

def xor(A,B):return tuple(x^y for x,y in zip(A,B))

def exhaustive(p,q):
    mats=list(product(range(1<<q),repeat=p))
    rs={A:rank(A,q) for A in mats};ts={A:tr(A,q) for A in mats}
    full=sum(1<<i for i,N in enumerate(mats) if rs[N]==min(p,q))
    right,left={},{}
    for A in mats:
        rb,lb=[0]*(q+1),[0]*(p+1)
        for i,N in enumerate(mats):
            h=rs[xor(N,A)]
            r=h+q-rank(A+N,q);l=h+p-rank(ts[A]+ts[N],p)
            rb[r]|=1<<i;lb[l]|=1<<i
        for i in range(1,q+1):rb[i]|=rb[i-1]
        for i in range(1,p+1):lb[i]|=lb[i-1]
        right[A],left[A]=rb,lb
    checks=0
    for A in mats:
        for C in mats:
            h=rs[xor(A,C)];z=q-rank(A+C,q);w=p-rank(ts[A]+ts[C],p)
            for u in range(q+1):
                for v in range(p+1):
                    pred=u>=q-rs[A] and v>=p-rs[C] and u+v>=h+z+w
                    common=right[A][u]&left[C][v]
                    assert bool(common)==bool(common&full)==pred,(p,q,A,C,u,v)
                    checks+=1
    return checks

def literal(p,q):
    mats=list(product(range(1<<q),repeat=p));ys=list(product(range(1<<p),repeat=q))
    ts={A:tr(A,q) for A in mats};rs={A:rank(A,q) for A in mats}
    checks=0
    # [ I_p A X ; I_p N C ; Y I_q I_q ]; X,N,Y are free.
    for A in mats:
        for C in mats:
            h=rs[xor(A,C)];z=q-rank(A+C,q);w=p-rank(ts[A]+ts[C],p)
            predicted=max(p+q-min(rs[A],rs[C]),(p+q+h+z+w+1)//2)
            best=min(2*p+q,p+2*q)
            for X in mats:
                top=tuple((1<<i)|(A[i]<<p)|(X[i]<<(p+q)) for i in range(p))
                for N in mats:
                    mid=tuple((1<<i)|(N[i]<<p)|(C[i]<<(p+q)) for i in range(p))
                    for Y in ys:
                        bottom=tuple(Y[i]|(1<<(p+i))|(1<<(p+q+i)) for i in range(q))
                        best=min(best,rank(top+mid+bottom,p+2*q))
            assert best==predicted,(p,q,A,C,best,predicted)
            checks+=1
    return checks

if __name__=='__main__':
    total=0
    for p,q in product(range(1,4),repeat=2):
        n=exhaustive(p,q);total+=n;print('exhaustive',p,q,n,flush=True)
    lit=sum(literal(p,q) for p,q in product(range(1,3),repeat=2))
    print('PASS exhaustive budget decisions',total,'literal cycles',lit,flush=True)
