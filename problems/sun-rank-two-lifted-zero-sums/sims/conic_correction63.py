#!/usr/bin/env python3
"""Finite diagnostics for the analytic conic-concentration correction theorem."""
from random import Random
from conic_pool_exchange63 import rank, ev

def capacity(n, M, t):
    q, u = divmod(n, M)
    return q*t + min(u, t)

def scalar_checks():
    checked = 0
    for p in (5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
        M=p-1
        for k in range(2, (p+5)//6+1):
            L=p-k; c=2*k-2; f=L-c
            for E in range(max(0,p-4*k+4)+1):
                if p < max(4*k+E-4,6*k-5): continue
                translated=p>=7*k+E-7
                for n in range(5*M+3-2*k-E,6*M+4):
                    m=max(0,6*M+3-2*k-n)
                    if translated:
                        a=max(0,c-m); r=max(0,L-(n-4*M))
                        assert 0<=r<=f and 0<=a<=c and a+r<=L
                        assert 2*f-r>=p-1 and (a==0 or n>=5*M)
                        for t in range(1,L+1):
                            demand=5*t+min(t,a)-max(0,t-(L-r))
                            assert capacity(n,M,t)>=demand,(p,k,E,n,m,t,'translated')
                        checked+=1
                    m=max(m,k-1)
                    a=min(c,max(0,n-5*M)); b=3*k-3-a
                    assert 0<=b<=min(f,m)
                    assert a+f+b==p-1
                    for t in range(1,L+1):
                        demand=4*t+min(t,c)+min(t,a)
                        assert capacity(n,M,t)>=demand,(p,k,E,n,m,t,'through')
                    checked+=1
    print('PASS scalar Hall profiles',checked)

def geometry_checks():
    rng=Random(631215)
    checks=0
    for p in (5,7,11,13,17,19,23):
        d=next(i for i in range(2,p) if pow(i,(p-1)//2,p)==p-1)
        polys=[(lambda x,y:(x*y-1)%p,False),
               (lambda x,y:(x*x-d*y*y-1)%p,False),
               (lambda x,y:(y-x*x-1)%p,False),
               (lambda x,y:(x*y+x+y)%p,True),
               (lambda x,y:(x*x-d*y*y+x)%p,True),
               (lambda x,y:(y-x*x)%p,True)]
        for Q,through in polys:
            C=[(x,y) for x in range(p) for y in range(p) if Q(x,y)==0 and (x,y)!=(0,0)]
            off=[(x,y) for x in range(p) for y in range(p) if Q(x,y)!=0 and (x,y)!=(0,0)]
            for s in (4,5,6):
                if len(C)<s: continue
                for _ in range(60):
                    B=rng.sample(C,s); A=B+[(0,0)]
                    rs=[rank([ev(x,j) for x in A],p) for j in (1,2,3)]
                    assert rs[0]==3 and rs[1]==(min(5,s+1) if through else min(6,s+1))
                    if through and s>=5: assert rs[2]-rs[1]==s-4
                    if not through and s==6:
                        assert rank([ev(x,3) for x in B],p)-rank([ev(x,2) for x in B],p)==1
                    if (through and s==4) or (not through and s==5):
                        v=rng.choice(off); A.append(v)
                        rr=[rank([ev(x,j) for x in A],p) for j in (1,2,3)]
                        if through: assert rr[1]-rr[0]==3
                        else: assert rr[2]-rr[1]==1
                    checks+=1
    print('PASS moment rank profiles',checks)

if __name__=='__main__':
    scalar_checks()
    geometry_checks()
