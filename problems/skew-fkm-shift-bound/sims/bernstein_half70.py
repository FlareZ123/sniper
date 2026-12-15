"""Exact regression for half-middle reserve and full-normalization estimates.

The analytic theorem has c>=8192; finite constructions deliberately exercise
smaller c at the new aspect ratios. No inference of the theorem from tests.
"""
from fractions import Fraction as F
from math import comb, factorial
from bernstein_aggregate70 import part, radix_num, regular, add
from bernstein_mixed70 import split
from bernstein_four_run70 import bernstein
from UniformMiddle3 import residues, polyword

def construct(r,s,c,margin=None):
    S,R=min(r,s),max(r,s)
    assert S<c and R>=c+2
    if margin is None:
        margin=200*(c+1)
    K=R-1
    C,P=part(r,s,c)
    b=bernstein(P,K);orig=b[:];rec=[0]*(c+1)
    alt=[(-1)**j*comb(c+1,j) for j in range(c+2)]
    count=0;Kpow=K**(c+1)
    for k,H in residues(r,s,c):
        d=K-k;rem=H;num=[0]*(c+2)
        if k:
            mix=split(c,k,K,H)
            for u,m,a in mix:
                mm=m.numerator//m.denominator
                rem-=mm*a;num[u]+=mm*Kpow;count+=int(mm>0)
            u,_,mx=max(mix,key=lambda z:z[2])
            assert 0<=rem<len(mix)*mx
        else:
            u=0
        tail,nn=radix_num(rem,[k]*u+[d]*(c+1-u),k,u,K)
        num=add(num,tail);count+=nn
        q=regular(num,H,k,K,alt)
        b=[z-v for z,v in zip(b,q)];rec=add(rec,q)
    assert b[0]>0,(r,s,c,"constant")
    core=bernstein(polyword(range(c)),K)
    assert all(margin*factorial(c)*b[j]>=C*core[j] for j in range(1,c+1)),(r,s,c,"reserve")
    assert all(2*b[j]>c*(c+1)*K**c for j in range(1,c+1))
    for i in range(c+1):
        a,rem=divmod(b[i],K**i)
        assert rem==0 and a>=0 and not any(b[:i])
        tail,nn=radix_num(a,[K]*(c-i),0,0,K)
        q=[0]*i+[K**i*v for v in tail]
        b=[z-v for z,v in zip(b,q)];rec=add(rec,q);count+=nn
        assert b[i]==0
    assert not any(b) and rec==orig
    return count

def scalars():
    c=8192;S=c//2
    assert 2**S>288*S**3
    assert 11**8>2*10**8
    assert 36000*S**3<2**(S//2)
    assert 4*(c+1)**2*1000*10**(c-1)<11**(c-1)
    assert F(10000,38809)+F(1,1000)<F(13,50)
    assert F(13,50)*(1+F(1,c)+F(1,2))*F(4,5)<F(1,3)-F(1,100)
    assert F(13,50)*(1+F(1,c)+F(2,c))*F(10,9)<F(1,3)-F(1,100)
    assert F(13,50)*(1+F(1,2*c)+F(2,8))<F(1,3)-F(1,125)
    assert F(13,50)*(1+F(1,c)+1)*F(4,5)<F(1,2)-F(1,20)
    assert (c//64)**64>c*3**128
    assert F(3,1)*(F(10,11)**(c//20-1)+F(1,2)**(c//8))<F(1,100*(c+1))
    assert 3**S>100*c*(c+1)**2
    for j in range(2,c+1):
        m=j-1;M=c-1
        e=max(F(1)+F(4*m*(M-m),M-1),F(c-1) if m>=M//2 else F(5))
        assert e*F(64,64+j)>F(32,7)
    print("PASS exact analytic endpoint scalar inequalities (8192)",flush=True)

if __name__=="__main__":
    scalars()
    total=0;count=0
    for c in (48,64,96,128):
        S=c//2
        for R in (c+2,3*c//2,2*c+1,4*c):
            for r,s in ((R,S),(S,R)):
                n=construct(r,s,c)
                count+=1;total+=n
                print("PASS half-middle",r,s,c,n,"word types",flush=True)
    print("ALL PASS",count,"half-middle constructions;",total,"word types",flush=True)
