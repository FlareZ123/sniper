#!/usr/bin/env python3
"""Exact integer-word budget certificates; no LP or floating arithmetic."""
from collections import Counter
from math import factorial, comb
from functools import lru_cache
import random, sys
fac = lru_cache(None)(factorial)
def cd(a,b): return -(-a//b)
def multin(*parts):
    z=fac(sum(parts))
    for p in parts: z//=fac(p)
    return z

def balance(k,h,l,u,v):
    assert h+l==u+v and 1<=l<=min(u,v)<=max(u,v)<=h
    for j in range(min(u,v)-l):
        lo,hi=l+j,h-1-j
        b=cd(hi*k,lo)
        assert 0<=lo*b-hi*k<=lo*(b-k)
        k=b
    return k

def seed(A,C):
    z,s=divmod(2*C,A*A);v,w=divmod(s,A)
    lam=2*A*z+(A+v if v else 0)+(1+w if w else 0)
    k=cd(3*C+lam,A); rem=A*k-3*C-lam
    assert 0<=rem<A and z+bool(v)+bool(w)+bool(rem)<=C+k
    return k

def capacity(A,B,h,l,u,v,k):
    lo,hi=0,k+1
    while hi-lo>1:
        m=(lo+hi)//2
        if A*balance(m,h,l,u,v)<=B: lo=m
        else: hi=m
    return lo

def data(p,q,r,x,y):
    a=p+q+r-x-y;P=p+q-x;R=q+r-y
    return a-1,P,R,multin(p,q,r),multin(P+1,x-1,r),multin(p,R+1,y-1),multin(a+2,x-1,y-1)

def transport(p,q,r,x,y):
    A,P,R,D,B,E,C=data(p,q,r,x,y);a=A+1
    k=seed(A,C);z1=P*(P+1)*r;z2=R*(R+1)*p
    k1=k//2 if x+y<=4 else k*z2//(z1+z2);k2=k-k1
    d1=balance(k1,a,y,P,r);d2=balance(k2,a,x,R,p)
    repaired=A*d1>B or A*d2>E
    if repaired:
        cap1=capacity(A,B,a,y,P,r,k);cap2=capacity(A,E,a,x,R,p,k)
        assert cap1+cap2>=k,(p,q,r,x,y,'cycle')
        k1=min(k,cap1);k2=k-k1
        d1=balance(k1,a,y,P,r);d2=balance(k2,a,x,R,p)
    assert A*d1<=B and A*d2<=E
    assert balance(B+cd(B,A),P,x,p,q)+balance(E+cd(E,A),R,y,q,r)<=D,(p,q,r,x,y,'absorption')
    return repaired

def mul(P,b,c):
    Q=[0]*(len(P)+1)
    for i,a in enumerate(P): Q[i]+=b*a;Q[i+1]+=c*a
    return Q

def boundary(m,u):
    p,q,r,x,y=m+u,2*m,m,m,m;A,P,R,D,B,E,C=data(p,q,r,x,y)
    hs=lambda *v: Counter(j for k in v for j in range(1,k))
    V=[hs(p,q,r),hs(P,x,r),hs(p,R,y),hs(A+1,x,y)]
    G=V[0]&V[1]&V[2]&V[3];S=[list((v-G).elements())+s for v,s in zip(V,([0,0],[0,-1],[0,-1],[-1,-2]))]
    d=len(S[0]);Q=[0]*(d+1)
    for s,w in zip(S,(D,-B,-E,C)):
        F=[1]
        for j in s: F=mul(F,A-j,j)
        for i,z in enumerate(F): Q[i]+=w*z
    if u==0:
        den=2*(m+1)*(2*m-1)**2*(2*m+1)
        nums=[2*(2*m**4+m**3-2*m*m-m+1),m*(2*m*m+3*m-4),2*m*m]
    else:
        den=4*(2*m+1)*(2*m+3)
        nums=[(2*m+1)*(2*m+3),2*m*m+5*m+4,m+4,1]
    assert len(Q)==len(nums) and all(v*den==D*A**d*w for v,w in zip(Q,nums))
    assert all(v>=d*(A-1)*A**d for v in Q[:-1]) and Q[-1]>=A**d

def determinant_check(p,q,r,x,y,t):
    A,P,R,D,B,E,C=data(p,q,r,x,y);a=A+1;N=p+q+r
    lam=[a,R,r];mu=[a-p,r-y,0]
    M=[]
    for i in range(3):
        row=[]
        for j in range(3):
            v=lam[i]-mu[j]-i+j;w=t+lam[i]-mu[j]-1
            row.append(comb(w,v) if 0<=v<=w else 0)
        M.append(row)
    det=M[0][0]*(M[1][1]*M[2][2]-M[1][2]*M[2][1])-M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])+M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0])
    def H(*ls):
        z=1
        for k in ls:
            for j in range(1,k): z*=t+j
        return z
    rhs=t*(D*t*t*H(p,q,r)-B*t*(t-1)*H(P,x,r)-E*t*(t-1)*H(p,R,y)+C*(t-1)*(t-2)*H(a,x,y))
    assert fac(N)*det==rhs

def main(limit=30):
    counts=Counter()
    for a in range(3,limit+1):
        for q in range(3,a+1):
            for x in range(1,q):
                for y in range(1,q-x+1):
                    if x+y==2 or not (2*x<=q and 2*y<=q or 4*(x+y)<=3*q): continue
                    for u in range(max(0,3-x),a-q-max(0,3-y)+1):
                        v=a-q-u;p=x+u;r=y+v
                        if q==x+y and u+v<=1:
                            boundary(x,u+v);counts['boundary']+=1
                        else:
                            counts['adjusted seed']+=transport(p,q,r,x,y)
                            counts['transport']+=1
    print('finite width <=',limit,dict(counts))
    R=random.Random(31018);c=Counter()
    for _ in range(2000):
        q=R.randrange(3,200);x=R.randrange(1,q);y=R.randrange(1,q-x+1)
        if not (2*x<=q and 2*y<=q or 4*(x+y)<=3*q): continue
        u=R.randrange(max(0,3-x),200);v=R.randrange(max(0,3-y),200)
        if x+y==2 or q+u+v<31 or (q==x+y and u+v<=1): continue
        p=x+u;r=y+v
        assert not transport(p,q,r,x,y);c['transport']+=1
        for t in (1,2,7): determinant_check(p,q,r,x,y,t);c['determinant evaluations']+=1
    for m in range(3,100):
        boundary(m,0);boundary(m,1);c['boundary']+=2
    print('sample',dict(c))
if __name__=='__main__': main(int(sys.argv[1]) if len(sys.argv)>1 else 30)
