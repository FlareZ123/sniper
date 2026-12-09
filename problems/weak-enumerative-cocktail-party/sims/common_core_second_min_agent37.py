"""Exact diagnostics for sharp common-core stability (not part of proof)."""
import math
import random
from functools import lru_cache

def falling(k,t):
    return math.factorial(k)//math.factorial(k-t) if 0<=t<=k else 0

@lru_cache(None)
def P(m,k):
    if k<0:
        return 0
    return sum(math.comb(m,j)*falling(k,m+j) for j in range(m+1))

def pc(s,t,k):
    return falling(k,s)*P(t,k-s)

def vals(m,k):
    return pc(2,m-2,k-1),pc(1,m-2,k-1),pc(0,m-2,k-1)

def pattern(n):
    def go(a,z):
        if len(a)==n:
            yield tuple(a)
            return
        for x in range(z+2):
            yield from go(a+[x],max(z,x))
    yield from go([0],0)

def ext_counts(m,A):
    hist={}
    for mask in range(1<<(2*m)):
        seen={}
        valid=True
        s=t=parts=0
        for i in range(m):
            b=(mask>>(2*i))&3
            if b==0:
                t+=1
                continue
            parts+=1
            if b in (1,2):
                s+=1
            for z in range(2):
                if b>>z&1:
                    a=A[2*i+z]
                    if a in seen and seen[a]!=i:
                        valid=False
                        break
                    seen[a]=i
            if not valid:
                break
        if valid and parts>=2:
            hist[s,t]=hist.get((s,t),0)+1
    return hist

def actual_cp(m,k,A):
    common=(1<<(k-1))-1
    L=[common|(1<<(k-1+a)) for a in A]
    dp={0:1}
    for i in range(m):
        cnt={}
        x=L[2*i]
        y=L[2*i+1]
        while x:
            a=x&-x
            x-=a
            z=y
            while z:
                b=z&-z
                z-=b
                cnt[a|b]=cnt.get(a|b,0)+1
        new={}
        for used,c in dp.items():
            for ab,v in cnt.items():
                if not used&ab:
                    new[used|ab]=new.get(used|ab,0)+c*v
        dp=new
    return sum(dp.values())

def main():
    counts=ck=eq=0
    for m in range(2,5):
        for A in pattern(2*m):
            if len(set(A))==1:
                continue
            counts+=1
            hist=ext_counts(m,A)
            for k in range(m,m+5):
                X,Y,Z=vals(m,k)
                gap=sum(c*pc(s,t,k-1) for (s,t),c in hist.items())
                expect=min((m-1)*(2*X+Y),m*(m-1)*X)
                assert gap>=expect,(m,k,A,gap,expect)
                labs=len(set(A))
                r=sum(A[2*i]!=A[2*i+1] for i in range(m))
                if k==m or m==2 or k==m+1:
                    cls=labs==2 and r==m
                else:
                    cls=labs==2 and sorted(A.count(c) for c in set(A))==[1,2*m-1]
                assert (gap==expect)==cls,(m,k,A,gap,expect,cls)
                ck+=1
                eq+=gap==expect
    rng=random.Random(20261202)
    checks=0
    for m in range(2,5):
        for k in range(m,m+4):
            for _ in range(30):
                A=tuple(rng.randrange(rng.randrange(2,2*m+1)) for i in range(2*m))
                hist=ext_counts(m,A)
                assert actual_cp(m,k,A)==P(m,k)+sum(c*pc(s,t,k-1) for (s,t),c in hist.items())
                checks+=1
    scalar=0
    for m in range(2,41):
        for k in range(m+1,3*m+10):
            X,Y,Z=vals(m,k)
            if m==2 or k==m+1:
                assert Y>(m-2)*X
            else:
                assert Y<(m-2)*X
            scalar+=1
    assert (counts,ck,eq,checks,scalar)==(4355,21775,76,360,1989)
    print("PASS",counts,ck,eq,checks,scalar)

if __name__=="__main__":
    main()
