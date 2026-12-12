#!/usr/bin/env python3
"""Exact lower certificate K_6(1)>3.0456 via a single coarsening."""
from fractions import Fraction as Q
from coarsening_certificate114 import iv,plus,sub,prod,log_iv,xlog,phi,logmean
D=10**6
EPS=441846
ALLOC=(16080,54812,929108)
FINE=((243987,386242,369771),(297751,408434,293815),
      (314446,407566,277988),(325523,402339,272138))
TRANSFER=((231445,172361),(137075,103847),(107539,83802),(90554,73377))

def certificate():
    e=Q(EPS,D);assert 0<e<1 and sum(ALLOC)==D
    assert all(sum(row)==D and min(row)>0 for row in FINE)
    assert sum(map(sum,TRANSFER))==D
    # Reverse coarse q=2, symmetric frequencies, both marker references s.
    A=plus(iv(0),prod(iv(e),sub(log_iv(iv(2*e)),iv(1))))
    a,b,c=[e*Q(v,D) for v in ALLOC]
    d=[e/2,a,b,e,e/2]
    for row,tr in zip(FINE,TRANSFER):
        x=[(1-e)*Q(v,4*D) for v in row]
        v,w=[c*Q(z,D) for z in tr]
        delta=[sum(x[max(0,i-2):min(i+1,3)]) for i in range(5)]
        delta[1]+=v;delta[2]+=w
        A=plus(A,plus(phi(x[1],v),phi(x[0],w)))
        for h,z in enumerate(x):A=plus(A,sub(prod(iv(z),logmean(d[h+1],delta[h+1])),xlog(z)))
        A=plus(A,xlog(sum(x)));d=[p+q for p,q in zip(d,delta)]
    assert sum(d)==3
    L=plus(iv(1),A)
    assert L[0]>log_iv(iv(Q(30456,10000)))[1]
    assert L[1]<log_iv(iv(Q(30457,10000)))[0]
    print('Exact certificate: 3.0456 < selected factorial growth < 3.0457')

if __name__=='__main__':certificate()
