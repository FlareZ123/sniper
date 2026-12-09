#!/usr/bin/env python3
"""Exact joint-probability certificates for smaller unrestricted NCI lattices."""
from math import comb
from fractions import Fraction

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def certificate(projective=False):
    q=49
    k=q+int(projective)
    v=q*q+(q+1 if projective else 0)
    r=q+1
    assert (v*r)%k==0
    b=v*r//k
    w=11
    scale=256
    if projective:
        N=100
        single=[(-1856,1856,-301,12),(-1794,1794,-367,6)]
        joint=(-4736,4736,4736,-1305,-1305,646,36)
    else:
        N=103
        single=[(-454,454,-74,3),(-882,882,-181,3)]
        joint=(-2330,2330,2330,-645,-645,316,18)
    D=C(k,w)
    avoid=[C(k-j,w) for j in range(k+1)]
    def score(num):
        assert 0<num<=D
        return (D**scale//num**scale).bit_length()-1
    f=[0,0]+[score(D-avoid[j]) for j in range(2,k+1)]
    for A,B,E,den in single:
        assert all(A+B*j+E*j*(j-1)<=den*f[j] for j in range(k+1))
    A,B,Cc,E,F,G,den=joint
    tested=0
    for x in range(k+1):
        for y in range(k+1-x):
            if x>=2 and y>=2:
                num=D-avoid[x]-avoid[y]+avoid[x+y]
            elif x>=2:
                num=D-avoid[x]
            elif y>=2:
                num=D-avoid[y]
            elif x==y==1:
                num=D-avoid[2]
            else:
                num=D
            assert A+B*x+Cc*y+E*x*(x-1)+F*y*(y-1)+G*x*y<=den*score(num),(x,y)
            tested+=1
    def e_single(t):
        return max((a*b+c*r*t+d*t*(t-1))//(m*scale) for a,c,d,m in single)
    def e_joint(s,t):
        return (A*b+B*r*s+Cc*r*t+E*s*(s-1)+F*t*(t-1)+G*s*t)//(den*scale)
    def expectation_upper(count,exponent):
        z=count.bit_length()-exponent
        return Fraction(2**z,1) if z>=0 else Fraction(1,2**(-z))
    single_bad={t for t in range(1,2*N-1) if e_single(t)-comb(v,t).bit_length()>=12}
    bound_single=sum((expectation_upper(comb(v,t),e_single(t)) for t in single_bad),Fraction())
    residual=[]
    bound_joint=Fraction()
    worst=None
    for t in range(1,N):
        for s in range(max(1,N-t),t+1):
            if s in single_bad or t in single_bad or s+t in single_bad:
                continue
            exp=e_joint(s,t)
            count=comb(v,s+t)*comb(s+t,s)
            bound_joint+=expectation_upper(count,exp)
            margin=exp-count.bit_length()
            worst=margin if worst is None else min(worst,margin)
            residual.append((s,t))
    assert bound_single+bound_joint<Fraction(1,1000)
    triples=[]
    for m in range(3):
        for a in range(3):
            triples.append(tuple(3*x+(m*x+a)%3 for x in range(3)))
    triples.extend(tuple(3*a+y for y in range(3)) for a in range(3))
    assert len(triples)==12
    h=2*(k-1)-55
    used=set()
    for tr in triples[:55-(k-1)]:
        pairs={tuple(sorted((tr[i],tr[j]))) for i in range(3) for j in range(i+1,3)}
        assert used.isdisjoint(pairs)
        used|=pairs
    assert len(used)==3*(55-(k-1))
    assert 55-len(used)+len(used)//3==h
    assert 55-len(used)+2*len(used)//3==k-1
    assert v-1-(k-1)*b!=0
    if projective:
        assert single_bad==set(range(100,160))
        assert (len(residual),worst,tested,v+(h+1)*b+2)==(400,384,1326,110297)
    else:
        assert single_bad==set(range(103,155))
        assert (len(residual),worst,tested,v+(h+1)*b+2)==(650,258,1275,105303)
    print("PASS", "projective" if projective else "affine",
          "order",v+(h+1)*b+2,"joint inequalities",tested,
          "single sizes",min(single_bad),max(single_bad),
          "residual splits",len(residual),"minimum margin",worst,
          "total expected count < 1/1000")

if __name__=="__main__":
    certificate()
    certificate(projective=True)
