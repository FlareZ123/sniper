from fractions import Fraction as F
from math import comb

def criterion(k,q):
    assert k>=2 and k%4==2 and q>=2
    m=(k+2)//2
    Q=q**k
    r=q+1
    a=F(q,r)
    f=2*a*a-(a*a/r+a*F(r-2,r)**2)
    u=a-a*F(r-2,r*r)*f**(m//2-1)
    v=1-a**m
    T=F(r**(2*m),q*(q*q-1))
    D=comb(2*m,m)
    return Q, f, u, v, T, T*u+D, T*v+D

if __name__=="__main__":
    Q,f,u,v,T,d,e=criterion(14,7)
    assert (Q,f,u,v,T,d,e)==(678223072849,F(483,512),F(27698520745,34359738368),F(11012415,16777216),F(17592186044416,21),F(2025948984530,3),F(3849118113770,7))
    assert Q-max(d,e)==F(8720234017,3)
    print("k=14 q=7 positive margin:", Q-max(d,e))
    for k,q in [(26,11),(34,13)]:
        Q,*_,d,e=criterion(k,q)
        assert Q>max(d,e)
        print("k=%d q=%d positive margin"% (k,q),Q-max(d,e))
