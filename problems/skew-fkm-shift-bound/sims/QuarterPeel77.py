"""Exact certificate for the quarter-deficit one-sided shift theorem.
Python 3 + SymPy. All finite checks are exact integer arithmetic.
The large-q and unbounded-tail reductions are proved in the manuscript.
"""
from itertools import product
from math import comb, factorial, prod
from sympy.polys.rings import ring
from sympy import ZZ

R, X, J, V, Z = ring('X,J,V,Z', ZZ)

def check_sign(z,i,j,v):
    p=z+j; q=p+i; y=z+i; r=y+v; a=q+v; A=a-1
    den=a*(a+1)*(a+2); n1=q*r*(q+1); n2=p*r*(z-1)
    P0=(A-1)*A*((i+1)*A-p)
    P1=A*((i+1)*A+p*(A-2)); P2=A*p
    S0=-(A*A-1)*((i+v+2)*A-2*p)
    S1=-2*(A*A*p+(i+v+2)*A-3*p)
    S2=(i+v+2)*A-6*p
    R1=A*((A+2)*(q-v)-(v+1)*A); R2=-A*(q-v)
    C0=den*P0
    tests=[(A-y)*C0]
    for e1 in (0,1):
        C1=den*P1+e1*n2*R1
        tests.append(y*(C0+n1*S0)+(A-y)*C1)
        for e2 in (0,1):
            C2=den*P2+e2*n2*R2
            tests.append(y*(C1+n1*S1)+(A-y)*C2)
    for e2,e3 in product((0,1),repeat=2):
        C2=den*P2+e2*n2*R2
        tests.append(y*(C2+e3*n1*S2))
    fs=[f-A**4 for f in tests]
    assert all(f[(0,0,0,0)]>0 and all(c>0 for c in f.values()) for f in fs)
    return len(fs),sum(map(len,fs)),min(f[(0,0,0,0)] for f in fs)

def signs():
    count=terms=0; minconst=None
    for res in range(4):
        # j<=v, j>=8, j=4J+8+res
        j=4*J+8+res; z=Z+2; i=z+J+2+X; v=j+V
        n,c,m=check_sign(z,i,j,v);count+=n;terms+=c;minconst=m if minconst is None else min(minconst,m)
        # v<=j, v>=2, v=4V+a0, a0 the least representative >=2
        a0=2+(res-2)%4; v=4*V+a0; j=v+J; i=z+V+a0//4+X
        n,c,m=check_sign(z,i,j,v);count+=n;terms+=c;minconst=min(minconst,m)
    print('signs:',count,'polynomials',terms,'positive coefficients; min constant',minconst,flush=True)
    assert count==88


def tails():
    # Jensen logarithmic derivative of D/A^(2j+5), for v>=j+16.
    count=0; minconst=None
    for res in range(4):
        j=4*J+8+res; z=Z+2; i=z+J+2+X
        q=z+i+j;p=z+j;a=q+j+16+V;A=a-1
        u=2*a+2*z+q+1;w=2*a+z+1-j
        f=2*A*q*w+2*A*p*u-(2*j+5)*u*w
        assert f[(0,0,0,0)]>0 and all(c>0 for c in f.values())
        count+=len(f);minconst=f[(0,0,0,0)] if minconst is None else min(minconst,f[(0,0,0,0)])
    print('tail monotonicity:',count,'positive coefficients; min constant',minconst,flush=True)


def middle():
    # q>=560 follows from the uniform exponential argument, eight-step induction.
    assert all(2**(q//8-9)>=64*q**6 for q in range(560,568))
    assert 568**6<2*560**6
    count=0
    for q in range(59,560):
        for k in range(2,min(q-6,(4*q-13)//5)+1):
            b=min(q-4-k//4,(q-2+k)//2)
            if b<k: continue
            a=q+k;A=a-1
            mv=prod(min(4+k//4+h,k) for h in range(1,k))
            B=comb(2*q+k-6,q-6);C=comb(q+2*k,k)
            T=prod(range(a-b+1,a-1))
            assert 4*B*mv*T>=64*q**6*C*factorial(k-1)*A**(b-2),(q,k,b)
            count+=1
    print('middle:',count,'size pairs',flush=True)


def small():
    finite=tail=0
    for q in range(11,59):
        for z in range(2,q):
            for j in range(8,q-z):
                i=q-z-j
                p=z+j;y=z+i
                for v in range(2,j+17):
                    k=min(j,v);b=min(j,i+v)
                    if i<z+k//4:continue
                    a=q+v;A=a-1;r=y+v;den=a*(a+1)*(a+2);d=k+b+3
                    D=comb(q+a+z,q)*comb(a+z,p)
                    mv=prod(min(A-y-h,y+h) for h in range(1,k))
                    ml=prod(min(A-z-h,z+h) for h in range(b))
                    L=D*mv*ml
                    if v<j+16:
                        assert L>=d*(A-1)*(q+1)*den*A**(k+b-1),(z,i,j,v,1)
                        assert L*2*p*q*r*y>=den*A**(k+b+3),(z,i,j,v,2)
                        finite+=1
                    else:
                        assert L>=d*(q+1)*den*A**(2*j),(z,i,j,v,3)
                        assert L*p*q*y>=den*A**(2*j+2),(z,i,j,v,4)
                        tail+=1
    print('small:',finite,'finite cases;',tail,'infinite tails',flush=True)

if __name__=='__main__':
    signs(); tails(); middle(); small()
    print('PASS: all one-sided regions i>=z+floor(min(j,v)/4)',flush=True)
