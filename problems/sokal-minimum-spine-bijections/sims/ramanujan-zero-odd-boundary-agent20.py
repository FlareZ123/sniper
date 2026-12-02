#!/usr/bin/env python3
"""Exact checks supporting the odd boundary band theorem. No sampled signs are proof premises."""
from fractions import Fraction as Q
from math import factorial, prod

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
            for j in range(i+2):
                v[j]+=c*factorial(i+2)//factorial(j+1)
        u.append(v)
    return u

def matching(jmax):
    e=[[1],[1]]
    for j in range(2,jmax+1):
        p=e[-1]+[0]*max(0,len(e[-2])+1-len(e[-1]))
        for k,a in enumerate(e[-2]):p[k+1]+=j*a
        e.append(p)
    return e

def determinant_coefficient(A,d):
    r=len(A);dp={0:[1]+[0]*d}
    for i in range(r):
        nxt={}
        for mask,p in dp.items():
            for j in range(r):
                if mask>>j&1:continue
                sign=(-1)**((mask>>(j+1)).bit_count())
                m=mask|(1<<j)
                q=mul(p,A[i][j],d)
                dest=nxt.setdefault(m,[0]*(d+1))
                for k,v in enumerate(q):dest[k]+=sign*v
        dp=nxt
    return dp[(1<<r)-1][d]

def main():
    u=rows(32);m=[v[0] for v in u];e=matching(31)
    count=0
    for n in range(16):
        for j in range(2*n+2):
            formal=Q(sum((-1)**k*e[j][k]*m[n-k] for k in range(len(e[j]))),factorial(j+1))
            actual=u[n][j] if j<len(u[n]) else 0
            correction=Q((-1)**(n+1),2**(n+1)*factorial(n+1)) if j==2*n+1 else 0
            assert actual-formal==correction,(n,j,actual,formal)
            count+=1
    for s in range(1,9):
        d=2*s+1
        neg=sum(Q(factorial(d)*2**k,factorial(d-2*k)*factorial(k)*64**k*prod(2*s-2*j-1 for j in range(k))) for k in range(1,s+1,2))
        assert neg<Q(3,4),(s,neg)
    assert Q(27,2)*Q(27,40)**9 < Q(1,2)
    assert Q(160)*Q(5,2)*Q(33,32)/(8*64)<1
    assert 2*Q(1,8)*Q(101,100)<1
    assert 960*Q(3,20)**9*Q(101,100)**10<1
    assert 2*Q(3,20)*Q(101,100)<1
    checks=0
    for s in range(1,5):
        d=2*s+1
        for r in range(1,5):
            for gap in (1,2):
                I=[gap*i for i in range(r)];J=[s+j for j in range(r)]
                A=[];B=[]
                for i in I:
                    ar=[];br=[]
                    for j in J:
                        n=i+j
                        ar.append((u[n]+[0]*(d+1))[:d+1])
                        br.append([Q(sum((-1)**k*e[t][k]*m[n-k] for k in range(len(e[t]))),factorial(t+1)) for t in range(d+1)])
                    A.append(ar);B.append(br)
                cof=determinant_coefficient([[[m[i+j]] for j in J[1:]] for i in I[1:]],0)
                expected=Q((-1)**(s+1),2**(s+1)*factorial(s+1))*cof
                assert determinant_coefficient(A,d)-determinant_coefficient(B,d)==expected
                checks+=1
    print(f'{count} exact row/boundary identities; 8 exact small-s inequalities; 5 uniform rational margins; {checks} exact determinant correction identities: PASS')

if __name__=='__main__':main()
