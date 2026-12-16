#!/usr/bin/env python3
"""Exact order 26,28,30 five-server completion, with inherited pair-common bounds.
Run in the problem's sims directory. No numerical solver required.
"""
from fractions import Fraction as Q
from b5_mixture_certificate import H, dense, star, joint

# Allocation (rT,bT,rW,bW,u_red), with the reference excluded from W.
WIT = {
    26: [(Q(736,1000), (5,1,0,4,0)), (Q(264,1000), (0,6,5,0,1))],
    28: [(Q(77,100), (5,1,0,5,0)), (Q(23,100), (0,6,5,0,1))],
    30: [(Q(78,100), (5,1,0,6,0)), (Q(22,100), (6,0,0,6,0))],
}

def check_mixture(n):
    M=n-2; d=6; p=M-d-1; A=3*(n-1)//5
    W=WIT[n]
    assert sum(w for w,_ in W)==1 and all(w>0 for w,_ in W)
    def cost(g,h,j,v):
        r,s,x,y,u=v
        assert min(r,s,x,y)>=0 and u in (0,1)
        assert r+x+u>0 and s+y>0 and r+s<=d and x+y<=p
        k,m=(r+s,d) if g==0 else (x+y,p)
        if k==m:return Q(1)
        T=d-(g==0); X=p-(g==1)
        R=H(T,r,h)*H(X,x,j); B=H(T,s,h)*H(X,y,j)
        Z=H(T,r+s,h)*H(X,x+y,j)
        if g==0 and u:R=Z=0
        return Q(k,m)+Q(m-k,m)*(R+B-Z)
    mx=[]
    for g in range(2):
        mx.append(max(sum(w*cost(g,h,j,v) for w,v in W)
            for h in range(1,d-(g==0)+1)
            for j in range(max(0,d-h-(g==0)),p-(g==1)+1)))
    U=sum(w*(1 if u else int(not(r and s))) for w,(r,s,x,y,u) in W)
    val=2+d*mx[0]+p*mx[1]+U
    assert val<A+1,(n,val,A)
    return val

def verify(n):
    A=3*(n-1)//5
    extra=[]; mixed=[]
    for e,w in ((0,0),(2,3)):
        M=n-e
        for d in range(2,M):
            if dense(M,e,w,d,A) or star(M,e,d,A) or joint(M,e,w,d,A):continue
            # A23's extra-white lemma: pair-common residual, min degree >=5,
            # |V minus N(u)| odd and at least 3, giving (M-d+3)/2 white vertices.
            if d>=5 and M-d>=3 and (M-d)%2==1 and e+M-(M-d+3)//2<=A:
                extra.append((e,d));continue
            assert e==2 and d==6,(n,e,d)
            mixed.append((e,d));print(n,'mixture',check_mixture(n),'target',A+1)
    assert mixed==[(2,6)]
    print('PASS b=5',n,'extra-white cells',extra)

if __name__=='__main__':
    for n in (26,28,30):verify(n)
