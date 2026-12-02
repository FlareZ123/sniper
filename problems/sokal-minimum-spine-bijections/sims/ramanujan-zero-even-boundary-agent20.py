#!/usr/bin/env python3
"""Exact replay of finite algebra and rational inequalities for the even boundary theorem."""
from fractions import Fraction as Q
from math import factorial, prod
from itertools import combinations

def mul(p,q,d):
    out=[0]*(d+1)
    for i,a in enumerate(p):
        for j,b in enumerate(q[:d-i+1]):
            if i+j<=d:out[i+j]+=a*b
    return out

def rows(nmax):
    u=[[1]]
    for n in range(1,nmax+1):
        v=[0]*(n+1)
        for i,c in enumerate(u[-1]):
            for j in range(i+2):v[j]+=c*factorial(i+2)//factorial(j+1)
        u.append(v)
    return u

def matching(jmax):
    e=[[1],[1]]
    for j in range(2,jmax+1):
        p=e[-1]+[0]*max(0,len(e[-2])+1-len(e[-1]))
        for k,a in enumerate(e[-2]):p[k+1]+=j*a
        e.append(p)
    return e

def detcoef(A,d):
    r=len(A);dp={0:[1]+[0]*d}
    for i in range(r):
        nxt={}
        for mask,p in dp.items():
            for j in range(r):
                if mask>>j&1:continue
                sign=(-1)**((mask>>(j+1)).bit_count());m=mask|(1<<j)
                q=mul(p,A[i][j],d);dest=nxt.setdefault(m,[0]*(d+1))
                for k,v in enumerate(q):dest[k]+=sign*v
        dp=nxt
    return dp[(1<<r)-1][d]

def odd(n):return Q((-1)**(n+1),2**(n+1)*factorial(n+1))
def df(n):return prod(range(n,0,-2))

def main():
    u=rows(32);m=[v[0] for v in u];e=matching(32)
    checks=0;dets=0
    for neg in (Q(-1),Q(-1,2),Q(0)):
        T=1-2*neg
        corrections=[]
        for n in range(16):
            if n:T=df(2*n+1)+(2*n+2)*T
            ev=Q((-1)**(n+1)*T,factorial(2*n+3));corrections.append(ev)
            b=Q(sum((-1)**k*e[2*n+2][k]*(m[n-k] if n>=k else neg) for k in range(n+2)),factorial(2*n+3))
            assert -b==ev and abs(ev)<=Q(n+2,df(2*n+3))
            checks+=1
        for s in range(5):
            d=2*s+2
            for r in range(1,5):
                for gap in (1,2):
                    I=[gap*i for i in range(r)];J=[s+j for j in range(r)]
                    A=[];B=[]
                    for i in I:
                        ar=[];br=[]
                        for j in J:
                            n=i+j;ar.append((u[n]+[0]*(d+1))[:d+1])
                            br.append([Q(sum((-1)**k*e[t][k]*(m[n-k] if n>=k else neg) for k in range(len(e[t]))),factorial(t+1)) for t in range(d+1)])
                        A.append(ar);B.append(br)
                    C=detcoef([[[m[i+j]] for j in J[1:]] for i in I[1:]],0)
                    expected=(corrections[s]+Q(r-1,2)*odd(s))*C
                    assert detcoef(A,d)-detcoef(B,d)==expected
                    dets+=1
    alternants=0
    for r in range(2,5):
        t=list(range(1,r+1));alt=lambda J:detcoef([[[Q(x)**j] for j in J] for x in t],0)
        for tail in combinations(range(1,8),r-1):
            J=(0,)+tail;A=alt(J);B=alt((-1,)+tail)
            nonmin=sum(alt(J[:i]+(J[i]-1,)+J[i+1:]) for i in range(1,r))
            assert A>0 and B>=A/t[0] and 0<=nonmin<=sum(Q(1,x) for x in t[1:])*A
            assert B+nonmin==sum(Q(1,x) for x in t)*A
            alternants+=1
    r=64
    assert Q(r*r,8)>Q(r-1,9)+Q(r+1,4)*Q(25,4)*Q(47,10)
    assert Q(47,10)**2>22
    for s in range(1,13):
        k=s+1;d=2*k
        N=sum(Q(factorial(d)*2**j,factorial(d-2*j)*factorial(j)*r**j*prod(2*s-2*l-1 for l in range(j))) for j in range(1,s+1,2))
        F=(2*s+1)*(5+Q(k,3))*Q(4,r)**k
        A=Q(r+2*s+2,2*s+3)
        cofb=Q(10,3)*Q(2*s+1,2)*Q(2*s+3,2)*Q(2*s+5,2)*A**(s+1)
        C=(Q(r,2)+s+2)*df(2*s+1)*cofb/Q(r,2)**d if s%2==0 else 0
        assert N+F+C<1,(s,N+F+C)
    s=13;k=s+1;B=3*(2*s+1)*Q(s+1,s);D=df(2*s-1)
    R0=12*(1+Q(1,192))*k*(B/16)**s/D
    assert R0**4*2**k<Q(15,16)**4
    assert Q(15,14)*Q(11,4)*Q(3,16)*Q(29,27)*Q(15,14)*Q(6,5)<Q(4,5)
    assert 12*(2*s+1)*(5+Q(k,3))*Q(3,40)**k<Q(1,32)
    assert Q(2*s+3,2*s+1)*(5+Q(k+1,3))/(5+Q(k,3))*Q(3,40)<1
    assert 432*(s+1)**2*(s+2)*Q(3,20)**s*Q(101,100)**(s+1)<Q(1,32)
    assert Q((s+2)*(s+3),(s+1)**2)*Q(3,20)*Q(101,100)<1
    print('PASS:',checks,'exceptional entry identities,',dets,'determinant corrections,',alternants,'alternant identities, 20 exact rational margins')

if __name__=='__main__':main()
