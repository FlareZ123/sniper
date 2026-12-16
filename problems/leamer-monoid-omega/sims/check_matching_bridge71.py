#!/usr/bin/env python3
"""Construct the short R-class bridge for every drop-regime target with L=B+2.
The theorem proves all coordinates and parameters; this finite loop is regression only.
"""
from matching_lengths71 import Matching
from math import gcd

def allocate(total,count,lo,hi):
    assert count*lo<=total<=count*hi
    a=[lo]*count;left=total-count*lo
    for i in range(count):
        e=min(hi-lo,left);a[i]+=e;left-=e
    assert left==0
    return a

def small_atoms(M,Q,R,N,t,first=None):
    h,k=M.h,M.k
    if first is None:qs=allocate(Q,t,h,2*h-1)
    else:qs=[first]+allocate(Q-first,t-1,h,2*h-1)
    ns=allocate(N,t,1,k)
    rs=[]
    for n in ns:
        a=min(k-n,R);rs.append(a);R-=a
    assert R==0
    A=list(zip(qs,rs,ns));assert all(M.atom(*u) for u in A)
    return A

def bridge(M,q,r,n):
    a,k,h,d,B=M.a,M.k,M.h,M.d,M.B
    assert B>=2 and k>=2 and d<=B*(h-1)
    assert q>=h*(B+2) and n>=B+2
    W=n+r;Q=(2*h-1)*(B+1);anchor=(h,0,1)
    if W<=k*B+1:
        A=small_atoms(M,h*B,r,n-1,B)+[(q-h*B,0,1)]
        case=0
    elif W>=k*B+3:
        A=[(h*B,r,n-2),anchor,(q-h*(B+1),0,1)]
        case=1
    elif q<=Q:
        p=max(h,q-(2*h-1)*B)
        A=small_atoms(M,q,r,n,B+1,p)
        case=2
    elif r>=1:
        A=small_atoms(M,h*B,r-1,n-1,B)+[(q-h*B,1,1)]
        case=3
    else:
        A=[(h*B,a-1,k*B),(h,1,1),(q-d-h*(B+1),0,1)]
        case=4
    assert len(A)<=B+1 and all(M.atom(*u) for u in A),(M.__dict__,q,r,n,A)
    S=sum(u[1] for u in A);assert S%a==r
    assert sum(u[0] for u in A)+d*(S//a)==q and sum(u[2] for u in A)==n
    z=(q,r,n)
    assert any(u==anchor or M.member(*M.subtract(M.subtract(z,u),anchor)) for u in A),(M.__dict__,z,A)
    return case

if __name__=='__main__':
    import random
    random.seed(71007);counts=[0]*5
    for i in range(50000):
        a=random.randint(4,100);k=random.randint(2,a-2);B=(a-2)//k+1
        h=random.randint(2,100);ds=[j for j in range(1,B*(h-1)+1) if gcd(j,a)==1]
        d=random.choice(ds);M=Matching(a,k,h,d)
        q=random.randint(h*(B+2),max(h*(B+2),3*h*(B+2)+d))
        r=random.randrange(a);n=random.randint(B+2,k*(B+2)+a)
        counts[bridge(M,q,r,n)]+=1
    print('50000 direct bridge constructions PASS, cases',counts)
