"""Exact Taylor coefficients and Hurwitz obstruction. Python 3 + sympy.
Run python five-row-density-agent20.py 1000.
"""
import sympy as s
from fractions import Fraction as F
from math import comb, factorial
n=s.symbols('n')
Q=s.prod(5*n+i for i in range(1,5)); P=3152*n**5+6528*n**4+5193*n**3+1969*n**2+354*n+24; R=176576*n**6+405628*n**5+375873*n**4+179491*n**3+46568*n**2+6228*n+336
au=-n**2/(3*(3*n+1)*(3*n+2)); bu=2*(7*n+2)/(3*(2*n+1)*(3*n+1)*(3*n+2))
av=n**4/(5*Q); bv=-2*n**2*P/(3*(2*n+1)*(3*n+1)*(3*n+2)*(4*n+1)*(4*n+3)*Q); cv=2*R/(15*(2*n+1)**2*(3*n+1)*(3*n+2)*(4*n+1)*(4*n+3)*Q)

def ratseries(expr,N):
    p,q=map(lambda x:s.Poly(x,n),s.fraction(s.cancel(expr)))
    pp=list(map(F,p.all_coeffs()));qq=list(map(F,q.all_coeffs()));shift=q.degree()-p.degree();assert shift>=0
    out=[]
    for i in range(N-shift):out.append(((pp[i] if i<len(pp) else 0)-sum(qq[j]*out[i-j] for j in range(1,min(i+1,len(qq)))))/qq[0])
    return [F(0)]*shift+out

def init(N):
    a,b,c,d,e=[ratseries(x,N) for x in [au,bu,av,bv,cv]]
    u=[F(0)]*N;v=[F(0)]*N
    for k in range(N):
        def delta(f):return sum(f[l]*(-1)**(k-l)*comb(k-1,k-l) for l in range(1,k))
        u[k]=(b[k]+sum(a[j]*u[k-j] for j in range(1,k+1))-delta(u))/(1-a[0])
        v[k]=(e[k]+sum(d[j]*u[k-j] for j in range(k+1))+sum(c[j]*v[k-j] for j in range(1,k+1))-delta(v))/(1-c[0])
    S=[[0]*N for _ in range(N)];S[0][0]=1
    for k in range(1,N):
        for j in range(1,k+1):S[k][j]=S[k-1][j-1]+j*S[k-1][j]
    def conv(f):
        b=[]
        for k in range(N-1):b.append(f[k+1]-sum(b[j]*(-1)**(k-j)*S[k][j] for j in range(k)))
        return [v/F(factorial(k)) for k,v in enumerate(b)]
    return conv(u),conv(v)

def poly(x):return list(reversed(list(map(int,s.Poly(s.cancel(x),n).all_coeffs()))))
Du=3*(2*n+1)*(3*n+1)*(3*n+2)
Dv=15*(2*n+1)**2*(3*n+1)*(3*n+2)*(4*n+1)*(4*n+3)*Q
opsu=[poly(Du),poly(Du*au),[0]];opsv=[poly(Dv),poly(Dv*av),poly(Dv*bv)]

def weights(P,k):
    v=[1];out=[P[0]]+[0]*(len(P)-1)
    for p in range(1,len(P)):
        v=[-(k+j)*(v[j] if j<len(v) else 0)+(k+j)*(v[j-1] if j else 0) for j in range(p+1)]
        for j,z in enumerate(v):out[j]+=P[p]*z
    return out

def extend(f,ops,N,g=None):
    p,a,b=ops;d=max(len(p),len(a))-1
    f=f[:d]
    for k in range(N-d):
        wp,wa,wb=[weights(q,k) for q in ops]
        w=[0]*(d+2)
        for j,z in enumerate(wp):w[j+1]+=z;w[j]-=z
        for j,z in enumerate(wa):w[j+1]-=z
        rhs=sum(z*g[k+j] for j,z in enumerate(wb)) if g is not None else 0
        f.append((rhs-sum(z*f[k+j-1] for j,z in enumerate(w[:-1]) if k+j-1>=0))/w[-1])
    return f

def E(f):return [(k+1)*f[k+1]-k*f[k] for k in range(len(f)-1)]
def powers(f,m):
    for _ in range(m):f=E(f)
    return f

def gsolve(a,u,N):
    g=[F(1,4)]
    for j in range(N-1):g.append(((j+a)*g[-1]+u[j])/(j+1))
    return g

def get(N):
    iu,iv=init(16); U=extend(iu,opsu,N+15);V=extend(iv,opsv,N+5,U)
    assert U[:len(iu)]==iu and V[:len(iv)]==iv
    u2=powers(U,2);v4=powers(V,4)
    g1=gsolve(F(1,4),u2,N);g2=gsolve(F(1,2),u2,N)
    p=[F(1)];q=[F(0)]
    for j in range(N-1):
        p.append((j+F(1,2))*p[-1]/(j+1));q.append(((j+F(1,2))*q[-1]+p[-2])/(j+1))
    f=[p[j]/12+q[j]/32-u2[j]-g1[j]/4-g2[j]/3+16*v4[j]/5 for j in range(N)]
    return f,U,V

def obstruction():
    T=25216*n**8+9888*n**7-14496*n**6+11208*n**5+23832*n**4+7383*n**3-1522*n**2-939*n-90
    Q3=137855872*n**11+860969696*n**10+2047036856*n**9+2032587274*n**8-24192441*n**7-1894061166*n**6-1671661480*n**5-524330624*n**4+36004789*n**3+62751860*n**2+13865604*n+927360
    for shift,signs in [(s.Rational(3,4),[1]*6+[-1,-1]),(s.Rational(4,5),[1]*8)]:
        a=s.Poly(T.subs(n,n+shift),n).all_coeffs();assert all(x>0 for x in a)
        H=s.Matrix(8,8,lambda i,j:a[2*j-i+1] if 0<=2*j-i+1<=8 else 0)
        dets=[H[:k,:k].det() for k in range(1,9)]
        assert list(map(s.sign,dets))==signs
        if shift==s.Rational(3,4): assert dets[6]==-21155797687975352900472867524352000
    assert s.gcd(T,Q3)==1

if __name__=='__main__':
    import sys
    N=int(sys.argv[1]) if len(sys.argv)>1 else 1000
    assert N>=15
    f,U,V=get(N)
    assert all(x>=0 for x in U+V)
    assert f[:9]==[0]*9 and all(x>0 for x in f[9:])
    obstruction()
    print('Exact coefficients: first 9 zero, next',N-9,'strictly positive.')
    print('h_9..h_14:',f[9:15])
    print('Hurwitz and gcd obstruction checks passed.')
