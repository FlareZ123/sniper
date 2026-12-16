from fractions import Fraction as F
import sys

def data(k,phase,q):
    L=2*k+1; e=k*(k+1); K=k+1
    if phase==1:
        m=2*k*k+q; E=2*k**3+q*q; P=2*k; v=k*k; z=2*q; H=q*q
    elif phase==2:
        m=2*k*k+k+q; t=(k+q)//2; E=L*k*k+2*q*t; P=L; v=k*k+t; z=2*q; H=k*k-2*t*(k-q)
    elif phase==3:
        m=2*e+q; t=q//2; E=L*e+max(q*(q-1),(2*q-1)*t); P=L; v=e; z=2*q-1; H=E-L*e
        if q==K and q%2==0: P=L+1; v=e+t; z=0; H=0
    else:
        m=K*L+q; t=(K+q)//2; E=max((L+1)*e+2*q*t,L*(e+t)+q*q); P=L+1; v=e+t; z=2*q; H=E-L*v
    if z==0 or z==P: a=b=F(v,P)
    else: a=F(H,z); b=F(v-H,P-z)
    def h(p):
        j,r=divmod(p,P)
        return j*v+a*min(r,z)+b*max(0,r-z) if z else F(v*p,P)
    assert 0<=a<=b and h(2*m)==E,(k,phase,q,m,E,P,v,z,H,a,b,h(2*m))
    return m,E,h

if __name__=='__main__':
    checks=0
    Kmax=int(sys.argv[1]) if len(sys.argv)>1 else 100
    for k in range(2,Kmax+1):
        for phase,qs in [(1,range(k+1)),(2,range(1,k+1)),(3,range(1,k+2)),(4,range(1,k+1))]:
            for q in qs:
                m,E,h=data(k,phase,q); s=m*m-E
                for p in range(2,m):
                    hp=h(p)
                    if hp>=m-2: break
                    emax=min(m-2,p*p//4,s//(2*m-p))
                    assert emax<=hp,(k,phase,q,p,m,E,emax,hp)
                    checks+=1
    print('pointwise exact checks',checks)
