"""Exact polygon certificate for independently biased six-binary moment lifts."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb

s=F(478,1000)
H=list(map(lambda n:F(n,1000),(838,909,960,1002,1038,1069,1096)))
X=[(1-s)*F(j,6) for j in range(7)]

def elementary(xs):
    p=[F(1)]
    for x in xs:
        q=p+[F(0)]
        for i,v in enumerate(p):q[i+1]+=x*v
        p=q
    return p

def verify():
    assert all(h>0 for h in H)
    # beta capacity: numerator after clearing the two positive denominators.
    def cap(x,hr,hd):
        return (hr+s)*(hd+s)-(x+s)*(hd+s)-(1-x)*(hr+s)
    nc=0
    for j in range(3):
        left=(X[j],H[j],H[6-j]);right=(X[j+1],H[j+1],H[5-j])
        u,v=cap(*left),cap(*right)
        mid=cap(*[(x+y)/2 for x,y in zip(left,right)])
        # quadratic Bernstein coefficients on the entire segment.
        for w in (u,2*mid-(u+v)/2,v):
            assert w>=F(7,10000)
            nc+=1
    assert s*(H[0]+s)/(H[6]+s)<=F(2,5)
    # Exchangeable auxiliary law, supported on counts 1,2,6.
    theta=s/(1+s)
    m=[F(0)]*7
    m[6]=(30*theta*theta-12*theta+2)/20
    m[2]=6*theta-1-5*m[6]
    m[1]=1-m[2]-m[6]
    assert min(m)>=0 and sum(m)==1
    assert sum(i*m[i] for i in range(7))==6*theta
    assert sum(i*(i-1)*m[i] for i in range(7))==30*theta*theta
    # Multi-affine reserve normalized by product U.  Seven vertices suffice
    # for each factor; exchangeability reduces to multisets of six vertices.
    nr=0
    for indices in combinations_with_replacement(range(7),6):
        ef=elementary([X[i] for i in indices])
        eh=elementary([H[i] for i in indices])
        assert sum(m[i]*(16*ef[6-i]-eh[6-i])/comb(6,i)
                   for i in range(7))>=F(1,100)
        nr+=1
    assert nc==9 and nr==924
    print('PASS 9 quadratic capacity Bernstein coefficients, 924 exact reserve inequalities, normalized reserve >= 1/100.')

if __name__=='__main__':verify()
