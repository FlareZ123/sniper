"""Symbolic infinite-family proof for near-full overlaps, bounded deficits.
Requires SymPy. Run python ThreeDenseDeviations31.py FIRST_I LAST_I
(default 0 4), checking 0<=i,j<=4, 1<=u<=8, i+j>0.
"""
from math import factorial
from sympy.polys.rings import ring
from sympy import ZZ
from functools import reduce
from operator import mul
from SingletonOuterRow31 import mono, word_product, wsum, wpoly, pmul, padd, pscale
from FullMiddleDenseTail31 import carry
from LowOverlap31 import literal_det
R,Q,V,Z=ring('Q,V,Z',ZZ)
def prod(seq):return reduce(mul,seq,R.one)
def rise(a,n):return prod(a+i for i in range(n))
def symbolic(i,j,u):
    qb=i+j+3;q0=max(qb,u+1)
    q=Q+q0;v=V+u
    z=q-i-j;x=q-i;y=q-j;p=x+u;r=y+v;a=q+u+v;A=a-1;d=u+i+2*j+3
    K1=rise(p+1,i+1);K2=rise(r+1,u+j+2);K=K1*K2
    b1=rise(x,i+1)*K2
    b2=rise(y,j+1)*K1*rise(r+j+2,u+1)
    c=rise(x,u+1)*rise(y,j+1)*K1
    b3=rise(z-1,u+j+2)*K1
    e=rise(z-1,i+j+2)*rise(r+j+2,u+1)
    t=A;s=Z-1
    w=lambda start,n:prod(t+(start+k)*s for k in range(n))
    F=(K*t*t*(t+s)*w(z,u+j)*w(z,i+j)
       -b1*(t-s)*t*(t+s)*w(z,u+i+j)*w(z,j)
       -b2*(t-s)*t*(t+s)*w(r,j)*w(z,u+j)*w(z,i)
       +c*(t-s)*(t-2*s)*(t+s)*w(r,u+j)*w(z,j)*w(z,i)
       -b3*(t-s)*(t-2*s)*t*w(r,u+j)*w(z,i+j)
       +e*(t-s)**2*t*w(r,j)*w(z,u+i+j))
    fac=4**(q0-qb)*rise(a+3,2*qb-i-j-2)
    den=factorial(qb-i+u)*factorial(qb)*K1*A**d
    n=terms=0
    for k in range(d+1):
        co=R.from_dict({(l,m,0):val for (l,m,n),val in F.items() if n==k})
        goal=d*(A-1) if k<d else 1
        g=co*fac-den*goal
        assert all(co>0 for co in g.values()),(i,j,u,k)
        assert g.get((0,0,0),0)>0
        n+=1;terms+=len(g)
    return n,terms
def quotient(i,j,u,q,v):
    z=q-i-j;x=q-i;y=q-j;p=x+u;r=y+v;a=q+u+v;A=a-1
    N=p+q+r;P=q+u;Rt=q+v;nf=factorial(N)
    D=nf//(factorial(p)*factorial(q)*factorial(r))
    B1=nf//(factorial(P+1)*factorial(x-1)*factorial(r))
    B2=nf//(factorial(p)*factorial(Rt+1)*factorial(y-1))
    C=nf//(factorial(a+2)*factorial(x-1)*factorial(y-1))
    B3=nf//(factorial(a+2)*factorial(q)*factorial(z-2))
    E=nf//(factorial(P+1)*factorial(Rt+1)*factorial(z-2))
    w=lambda start,n:tuple(range(start,start+n))
    pairs=[(D,(0,0,1)+w(z,u+j)+w(z,i+j)),(-B1,(-1,0,1)+w(z,u+i+j)+w(z,j)),
           (-B2,(-1,0,1)+w(r,j)+w(z,u+j)+w(z,i)),(C,(-1,-2,1)+w(r,u+j)+w(z,j)+w(z,i)),
           (-B3,(-1,-2,0)+w(r,u+j)+w(z,i+j)),(E,(-1,-1,0)+w(r,j)+w(z,u+i+j))]
    d=u+i+2*j+3;F=(0,)*(d+1)
    for coeff,word in pairs:
        assert len(word)==d
        F=padd(F,pscale(wpoly(word),coeff))
    G=tuple(range(r))+tuple(range(1,z))+tuple(range(2,z))
    return p,q,r,x,y,A,F,G
def main(first,last):
    for i in range(first,last+1):
        n=terms=samples=words=0
        for j in range(5):
            if i+j==0:continue
            for u in range(1,9):
                k,l=symbolic(i,j,u);n+=k;terms+=l
                q0=max(i+j+3,u+1)
                for dq,dv in [(0,0),(1,2),(3,1)]:
                    p,q,r,x,y,A,F,G=quotient(i,j,u,q0+dq,u+dv)
                    C=carry(F,A)
                    assert all(c>0 and max(w)<=A for w,c in C.items())
                    assert len(G)+len(F)-1==p+q+r and max(G)<=A
                    assert pmul(wpoly(G),wsum(C))==literal_det(p,q,r,x,y)
                    samples+=1;words+=len(C)
        print(f'PASS i={i}: {n} endpoint inequalities, {terms} positive coefficients, {samples} determinant identities, {words} compressed quotient terms.',flush=True)
if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 0,int(sys.argv[2]) if len(sys.argv)>2 else 4)
