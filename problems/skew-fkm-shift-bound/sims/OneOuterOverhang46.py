"""Exact certificate for the three-row one-cell-overhang theorem.
Universal signs use a sparse integer polynomial ring; finite cases and
independent literal determinant checks use Python integers only.
"""
from math import comb, factorial, prod
from itertools import permutations
from sympy.polys.rings import ring
from sympy import ZZ


def mul(f,g):
    h=[0]*(len(f)+len(g)-1)
    for i,a in enumerate(f):
        for j,b in enumerate(g): h[i+j]+=a*b
    return h


def shift_product(A,c,n):
    f=[1]
    for h in range(c,c+n): f=mul(f,[A-h,h])
    return f


def signs():
    rr,X,Y,W,Z=ring('X,Y,W,Z',ZZ)
    z=W+2
    counts=[]
    for i,j,b in [(X+Y+1,X+1,X+1),(Y+1,X+Y+2,Y+2)]:
        q=z+i+j;p=z+j;y=z+i;r=y+1;a=q+1;A=q
        P=(A+Z-1)*A*((i+1)*A+p*(Z-1))
        S=-(A+Z-1)*(A+1-Z)*((a+2-p)*A+2*p*(Z-1))
        R=A*(A+1-Z)*(2*A+(q-1)*(Z-1))
        den=a*(a+1)*(a+2);n1=q*r*(q+1);n2=p*r*(z-1)
        B=y*Z+j
        T=den*B*P+n1*y*Z*S;H=n2*B*R
        def cf(F,k):
            return rr.from_dict({m[:-1]+(0,):c for m,c in F.items() if m[-1]==k})
        T=[cf(T,k) for k in range(5)];H=[cf(H,k) for k in range(5)]
        C=[t+h for t,h in zip(T,H)]
        D=i+j+1-b;dm=z*(z+D);dn=D*A
        polynomials=[H[0],H[1],H[2],-H[3],C[2],C[3],C[4],
                     dm*T[0]-dn*(b-1)*H[1],dm*C[0]-dn*b*H[1],
                     dm*C[1]-dn*b*H[2]]
        for F in polynomials:
            assert F.get((0,0,0,0),0)>0 and all(c>0 for c in F.values())
        assert H[4]==0
        counts.append([len(F) for F in polynomials])
    assert 2**96 >= 129*67**12
    assert 2*129*67**12 > 131*68**12
    print('PASS universal signs',counts,'total',sum(map(sum,counts)))


def actual_parameters(z,i,j):
    q=z+i+j;p=z+j;y=z+i;r=y+1;a=q+1;A=q;N=p+q+r
    D=comb(N,q)*comb(p+r,p);B1=D*p//(q+1)
    B2=factorial(N)//(factorial(p)*factorial(a+1)*factorial(y-1))
    C=B2*p//(a+2)
    B3=factorial(N)//(factorial(a+2)*factorial(q)*factorial(z-2))
    E=factorial(N)//(factorial(q+1)*factorial(a+1)*factorial(z-2))
    assert B1*(q+1)==D*p and C*(a+2)==B2*p
    assert E*(q+1)==B3*(a+2)
    return q,p,y,r,a,A,N,D,B1,B2,C,E-B3,2*B3-E


def endpoint(z,i,j):
    q,p,y,r,a,A,N,D,B1,B2,C,K,H=actual_parameters(z,i,j)
    b=min(j,i+1);d=b+4
    L=shift_product(A,z,b);U=shift_product(A,a-b,b)
    V=[j,y];Q=[0,q]
    P=mul([A-1,1],[A*((D-B1)*A-B1),A*B1]);P.append(0)
    S=mul(mul([A-1,1],[A+1,-1]),[-(B2-C)*A+2*C,-2*C])
    R=mul([A*(A+1),-A],[K*A-H,H]);R.append(0)
    f=mul(L,mul(V,P));g=mul(L,mul(Q,S));h=mul(U,mul(V,R))
    return [x+y+z for x,y,z in zip(f,g,h)],A**d


def det_eval(z,i,j,t):
    q,p,y,r,a,A,N,*_=actual_parameters(z,i,j)
    lam=[a,a,r];mu=[a-p,1,0]
    M=[]
    for u in range(3):
        row=[]
        for w in range(3):
            h=t+lam[u]-mu[w]-1;k=lam[u]-mu[w]-u+w
            row.append(comb(h,k) if 0<=k<=h else 0)
        M.append(row)
    return factorial(N)*sum((-1)**sum(pi[u]>pi[w] for u in range(3) for w in range(u+1,3))*prod(M[u][pi[u]] for u in range(3)) for pi in permutations(range(3)))


def run():
    cases=checks=0
    for q in range(4,64):
        for z in range(2,q-1):
            for i in range(1,q-z):
                j=q-z-i;b=min(j,i+1);d=b+4;A=q
                f,den=endpoint(z,i,j)
                assert len(f)==d+1 and all(c>=den*d*(A-1) for c in f[:-1]) and f[-1]>=den,(z,i,j,f)
                cases+=1
                if q<=10:
                    y=z+i;r=y+1
                    for t in range(1,5):
                        G=prod(t+h for h in range(q))*prod(t+h for h in range(1,y))*prod(t+h for h in range(2,z))*prod(t+h for h in range(r,r+j-b))
                        value=sum(c*t**(d-k)*(t+A)**k for k,c in enumerate(f))
                        assert G*value==den*det_eval(z,i,j,t),(z,i,j,t)
                        checks+=1
    print('PASS finite conductor cases',cases,'independent determinant evaluations',checks)

if __name__=='__main__':
    signs();run()
