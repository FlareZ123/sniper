"""Exhaustive member-subset checks for sampled generic assignment matrices."""
import itertools as it
import random


def opts(c, rows, cols):
    return min((sum(c[i][j] for i,j in zip(rows,p)),
                sum(1 << (i*len(c[0])+j) for i,j in zip(rows,p)))
               for p in it.permutations(cols))


def check(t,s,ncases):
    rng=random.Random(105)
    count=0
    for _ in range(ncases):
        x=list(range(t*s)); rng.shuffle(x)
        c=[[1 << x[i*s+j] for j in range(s)] for i in range(t)]
        rows=tuple(range(t))
        F=[opts(c,rows,C)[1] for C in it.combinations(range(s),t)]
        D=[[opts(c,tuple(r for r in rows if r!=i),C)[1]
            for C in it.combinations(range(s),t-1)] for i in rows]
        P={}
        for S in it.combinations(range(s),t-1):
            U=0; price=[]
            for i in rows:
                cost,match=opts(c,tuple(r for r in rows if r!=i),S)
                U|=match; price.append(cost)
            pp=0
            for j in set(range(s))-set(S):
                row=min(rows,key=lambda i:price[i]+c[i][j])
                pp|=1 << (row*s+j)
            P[pp]=(S,U)
        for U in range(1 << (t*s)):
            if any(not(f&~U) for f in F): continue
            if not all(any(not(f&~U) for f in DD) for DD in D): continue
            B=0
            for f in F:
                n=f&~U
                if n.bit_count()==1: B|=n
            if not all(f&B for f in F): continue
            count+=1
            assert B in P
            S,U0=P[B]
            assert not U0&~U
    print(t,s,'count',count,'PASS',flush=True)
    return count


if __name__=='__main__':
    total=sum(check(t,s,n) for t,s,n in
              [(2,3,200),(2,5,200),(3,3,100),(3,4,100),(3,5,40),(4,4,20)])
    print('TOTAL',total)
