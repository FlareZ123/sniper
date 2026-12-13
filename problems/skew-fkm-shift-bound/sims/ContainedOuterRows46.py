"""Exact certificates for doubly contained outer rows, A46.
Requires SymPy for the eight universal polynomial sign checks.
Finite cases and literal determinant checks use Python integers only.
"""
from math import factorial, comb
from itertools import permutations
import sympy as s


def mul(f,g):
    h=[0]*(len(f)+len(g)-1)
    for i,a in enumerate(f):
        for j,b in enumerate(g): h[i+j]+=a*b
    return h


def prod_range(A,b,n):
    h=[1]
    for t in range(b,b+n): h=mul(h,[A-t,t])
    return h


def symbolic():
    q,i,j,Z=s.symbols('q i j Z',integer=True)
    p=q-i; r=q-j; z=q-i-j; A=q-1
    B=(q+1)*(q+2)
    b2=B-(p+r)*(q+2)+p*r
    b1=(p+r)*(q+2)-3*p*r
    b0=2*p*r
    P=s.Poly((A+Z-1)*(b2*A*A+b1*A*(Z-1)+b0*(Z-1)**2),Z)
    R=s.Poly(A*(A+1-Z)*(q*Z-1),Z)
    num=p*r*(z-1); den=q*(q+1)
    C=[den*P.nth(k)+num*R.nth(k) for k in range(3)]
    low=4*z*den*P.nth(0)+2*z*num*R.nth(0)+j*(2*i+j-1)*den*P.nth(1)
    top=z*r*C[0]+i*A*j*den*P.nth(1)
    X,Y,W=s.symbols('X Y W',nonnegative=True)
    sub={q:W+2+2*(Y+1)+X,i:Y+1+X,j:Y+1}
    counts=[]
    for expr in [P.nth(0),P.nth(2),P.nth(3),*C,low,top]:
        poly=s.Poly(expr.subs(sub,simultaneous=True),X,Y,W)
        assert poly.nth(0,0,0)>0 and all(c>0 for c in poly.coeffs())
        counts.append(len(poly.terms()))
    assert 2**96 >= 4*129*66**11
    assert 2*129*66**11 > 131*67**11
    print('PASS universal sign certificate',counts,'total',sum(counts))


def numpoly(q,i,j):
    A=q-1; p=q-i; r=q-j; z=q-i-j; N=2*q+z; d=j+3
    D=comb(N,q)*comb(p+r,p); B=(q+1)*(q+2)
    B1=D*p//(q+1); B2=D*r//(q+1); C=D*p*r//B
    B3=factorial(N)//(factorial(q+2)*factorial(q)*factorial(z-2))
    E=factorial(N)//(factorial(q+1)**2*factorial(z-2)); K=E-B3
    assert K*(q+1)==B3 and B1*(q+1)==D*p and B2*(q+1)==D*r and C*B==D*p*r
    P=mul([A-1,1],[D*A*A-(B1+B2)*A*(A+1)+C*(A+1)*(A+2), (B1+B2)*A-C*(3*A+4),2*C])
    R=[-K*A*q,K*A*(q*q+1),-K*A*q]
    f=mul(P,prod_range(A,z,j)); h=mul(R,prod_range(A,r,j))
    for k,c in enumerate(h): f[k]+=c
    return f,A**d


def det_eval(q,i,j,t):
    lam=[q,q,q-j]; mu=[i,0,0]; N=2*q+q-i-j
    M=[]
    for u in range(3):
        row=[]
        for v in range(3):
            h=t+lam[u]-mu[v]-1; k=lam[u]-mu[v]-u+v
            row.append(comb(h,k) if 0<=k<=h else 0)
        M.append(row)
    val=0
    for p in permutations(range(3)):
        sign=(-1)**sum(p[u]>p[v] for u in range(3) for v in range(u+1,3))
        val+=sign*M[0][p[0]]*M[1][p[1]]*M[2][p[2]]
    return factorial(N)*val


def run():
    n=checks=0
    for q in range(4,64):
        for j in range(1,(q-2)//2+1):
            for i in range(j,q-j-1):
                n+=1; f,den=numpoly(q,i,j); A=q-1; d=j+3
                g=[d*(A-1)]*d+[1]
                assert len(f)==len(g) and all(c>=den*v for c,v in zip(f,g)),(q,i,j)
                if q<=10:
                    # At t>0 and s=1, F=sum f[k]/A^d * t^(d-k)*(t+A)^k.
                    from math import prod
                    r=q-j; z=q-i-j
                    for t in range(1,5):
                        G=prod(t+h for h in range(q))*prod(t+h for h in range(1,r))*prod(t+h for h in range(2,z))
                        val=sum(c*t**(d-k)*(t+A)**k for k,c in enumerate(f))
                        assert G*val==den*det_eval(q,i,j,t),(q,i,j,t)
                        checks+=1
    print('PASS finite conductor cases',n,'literal determinant evaluations',checks)

if __name__=='__main__':
    symbolic(); run()
