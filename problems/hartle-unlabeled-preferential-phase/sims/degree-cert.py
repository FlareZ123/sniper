"""Exact joint resolvent and parameter enclosures (degree-weighted proxy)."""
from fractions import Fraction as F

def zero_interval(a,b,M=56):
    a,b=F(a),F(b)
    assert a>0 and b>0 and M>=0
    prev=[]; z=F(0)
    for u in range(M+1):
        cur=[F(0)]*(u+3)
        for j in range(u+1,-1,-1):
            v=b if u==0 and j==1 else F(0)
            if u and j: v+=(u+a)*prev[j-1]
            v+=a*cur[j+1]
            cur[j]=v/(b+u+a+1+a*(j>0))
        z+=cur[0]
        prev=cur
    # J=0 and U>=M+1 imply B>=M+2, and B<=Poisson attempts.
    return z,z+(a/(a+b))**(M+2)

def check(a,b,sgn):
    a,b=F(a),F(b)
    l,h=zero_interval(a,b)
    l,h=b-a*(1-l),b-a*(1-h)
    assert (h<0 if sgn<0 else l>0)
    print('a=',a,'b=',b,'sign=',sgn,'range=',float(l),float(h),flush=True)

if __name__=='__main__':
    check('1','0.9038008905',-1)
    check('1','0.9038008906',1)
    check('1.1151294296','1',1)
    check('1.1151294297','1',-1)
    check('1.19831','1',-1)
    print('EXACT CHECKS PASS')
