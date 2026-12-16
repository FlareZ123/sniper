"""Exact certificates for two unit overhangs; Python 3 + SymPy."""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from math import factorial
from collections import defaultdict

def add(*ls):
    return [sum(l[k] if k<len(l) else 0 for l in ls) for k in range(max(map(len,ls)))]

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def scale(a,s): return [s*x for x in a]

def kernels(A):
    return [(A*A*(A-1), A*A,0,0),(-A*(A*A-1),-2*A,A,0),
            (-A*(A*A-1),-2*A,A,0),(-A*(A+1)*(A+2),A*(3*A+4),-2*A,0),
            (A*(A+1)**2,-2*A*(A+1),A,0),((A*A-1)*(A+2),-2*A*A+2*A+6,-(A+6),2)]

def universal():
    R,X,Y,W=ring('X,Y,W',ZZ)
    z=W+2;j=Y+1;i=j+X;q=z+i+j;A=q+1;a=q+2;p=q+1-i;r=q+1-j;x=q-i;y=q-j
    K0,K1,_,K3,K4,K5=kernels(A)
    h=(1,q);U=(i+1,x);V=(j+1,y);ZH=mul((0,1),h)
    H2=add(scale(mul(mul(U,V),K0),q*A*A*a*a*(a+1)*(a+2)),
           scale(mul(mul(h,V),K1),p*q*x*A*a*(a+1)*(a+2)),
           scale(mul(mul(U,h),K1),r*q*y*A*a*(a+1)*(a+2)),
           scale(mul(ZH,K5),p*r*q*x*y*A*A*a))
    H3=add(scale(mul(ZH,K3),p*r*(z-1)*x*y*A*A*a),
           scale(mul(mul(h,h),K4),p*r*(z-1)*x*y*(a+1)*(a+2)))
    H=add(H2,H3);g=z*(z+i);n=A*i
    assert len(H3)==6 and not H3[5]
    for f in H3[:4]+[-H3[4]]:
        assert f and min(f.values())>0 and f[(0,0,0)]>0
    tests=[g*H2[0]-n*(j-1)*H3[1],g*H[0]-n*j*H3[1],
           g*H[1]-n*j*H3[2],g*H[2]-n*j*H3[3],g*H[3],g*H[4],g*H[5]]
    for f in tests:
        assert f and min(f.values())>0 and f[(0,0,0)]>0
    print('Universal counts:',[len(f) for f in tests], flush=True)
    print('Universal constants:',[f[(0,0,0)] for f in tests], flush=True)

def product(shifts,A):
    f=[1]
    for k in shifts: f=mul(f,[A-k,k])
    return f

def numerator(z,i,j,A):
    q=z+i+j;x=z+j;y=z+i;p=x+1;r=y+1;a=q+2;P=q+1;N=p+q+r
    fac=factorial;nfac=fac(N)
    c=[nfac//(fac(p)*fac(q)*fac(r)),nfac//(fac(P+1)*fac(x-1)*fac(r)),
       nfac//(fac(p)*fac(P+1)*fac(y-1)),nfac//(fac(a+2)*fac(q)*fac(z-2)),
       nfac//(fac(P+1)**2*fac(z-2)),nfac//(fac(a+2)*fac(x-1)*fac(y-1))]
    l=product(range(z,z+j),A);h=product(range(y,q),A)
    pairs=[(l,x,y),(l,q,y),(l,x,q),(h,q,q+1),(h,q,q),(l,q,q+1)]
    return add(*(scale(mul(mul(mul(base,[A-k,k]),[A-v,v]),ker),coef)
                 for (base,k,v),ker,coef in zip(pairs,kernels(A),c)))

def carry(z,i,j):
    A=z+i+j+1;d=j+5
    terms=defaultdict(int)
    for k,c in enumerate(numerator(z,i,j,1)): terms[(k,0)]=c
    for b in range(d,0,-1):
        for c in range(d-b+1):
            h,r=divmod(terms.pop((b,c),0),A)
            terms[b-1,c]+=(A-1)*h
            terms[b-1,c+1]+=h
    assert all(terms[0,c]>=0 for c in range(d+1))

def finite(Q=120):
    assert 2**(Q+Q//2)>=(2*Q+1)*(Q+4)**16
    assert 2*(2*Q+1)*(Q+4)**16>=(2*Q+3)*(Q+5)**16
    count=fail=0
    for q in range(4,Q):
        A=q+1
        for z in range(2,q-1):
            for j in range(1,(q-z)//2+1):
                i=q-z-j;d=j+5
                f=numerator(z,i,j,A);assert len(f)==d+1
                assert f[-1]>=0
                b=d*(A-1)*A**d
                if min(f[:-1])<b:
                    carry(z,i,j);fail+=1
                count+=1
        if q%20==0:print('q',q,'cases',count,'direct carry',fail,flush=True)
    print('Finite complete:',count,'direct carry:',fail,flush=True)

if __name__=='__main__':
    universal();finite()
