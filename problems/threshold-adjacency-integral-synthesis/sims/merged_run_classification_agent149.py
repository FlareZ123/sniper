"""Exact replay of the merged-first-run gap classification.

Finite determinant/splitting comparisons are regression evidence only.
The manuscript proves the unbounded gap bounds and uses Siegel/Baker.
No external packages; Python integers only.
"""
from math import isqrt, lcm


def mul(a,b,M):
    return a[0]*b[0]+M*a[1]*b[1], a[0]*b[1]+a[1]*b[0]


def pell_unit(M):
    a0=isqrt(M)
    assert a0*a0!=M
    m,z,a=0,1,a0
    u0,u1,v0,v1=1,a,0,1
    while u1*u1-M*v1*v1!=1:
        m=z*a-m; z=(M-m*m)//z; a=(a0+m)//z
        u0,u1,v0,v1=u1,a*u1+u0,v1,a*v1+v0
    return u1,v1


def unit_mod(M,mod):
    e=pell_unit(M); x=(1,0); n=0
    while True:
        x=tuple(v%mod for v in mul(x,e,M));n+=1
        if x==(1%mod,0):break
    out=(1,0); p=e
    while n:
        if n&1:out=mul(out,p,M)
        n//=2
        if n:p=mul(p,p,M)
    assert out[0]%mod==1%mod and out[1]%mod==0
    return out


def sq(x):
    return x>=0 and isqrt(x)**2==x


def weighted(k,c,d,ell):
    return [[k,(1+ell)*c,d],[(1+ell)*k,(1+ell)*c-ell,d],[k,c,d]]


def dq(k,c,d):
    return [[k+c,2*c,d],[2*k,k+3*c-2,d],[k,c,d]]


def emin(k,c,d):
    return [[1,2*c,d],[2*k,2*c-1,d],[k,c,d]]


def det(a):
    return (a[0][0]*(a[1][1]*a[2][2]-a[1][2]*a[2][1])
           -a[0][1]*(a[1][0]*a[2][2]-a[1][2]*a[2][0])
           +a[0][2]*(a[1][0]*a[2][1]-a[1][1]*a[2][0]))


def cubic(a):
    return (1,-sum(a[i][i] for i in range(3)),
        sum(a[i][i]*a[j][j]-a[i][j]*a[j][i] for i in range(3) for j in range(i+1,3)),
        -det(a))


def split_from_root(P,t):
    _,a,b,c=P
    if ((t+a)*t+b)*t+c: return False
    aa=a+t;bb=b+t*aa
    D=aa*aa-4*bb
    return sq(D) and (aa+isqrt(D))%2==0


def splits(a):
    P=cubic(a)
    if P[-1]==0:return split_from_root(P,0)
    # A nonzero integer root divides the constant term; exact exhaustive bound.
    c=abs(P[-1])
    for i in range(1,isqrt(c)+1):
        if c%i==0 and any(split_from_root(P,t) for t in (i,-i,c//i,-(c//i))):
            return True
    return False


def gap_roots(L,g):
    D=g*g+4*L
    if not sq(D) or (isqrt(D)-g)%2:return None
    q=(isqrt(D)-g)//2;s=q+g
    return (q,s) if q>0 and s>0 else None


def adj(k,c,d):
    for g in range(c-1):
        L=(c-g-1)*d-(g+1)*(k+g);r=k+d+g+1
        if gap_roots(L,g) and L*r==c*k*d:return True
    return False


def dist(k,c,d):
    for g in range(2-c,2*c+1):
        H=2*c+g-1;r=k+d+H
        L=(2*c+1-g)*k-(g+c-1)*d-g*H
        if gap_roots(L,g) and L*r==c*k*d:return True
    return False


def seidel(k,c,d):
    for w in range(c):
        g=c-2+w;r=k+d+w
        L=(c-w)*r-2*(c-1)*w
        if gap_roots(L,g) and L*r==4*c*k*d:return True
    return False


def dq_prediction(k,c,d):
    if c==1:return sq(d*d+16*k)
    if k>=(2*c-3)*(c-1):return False
    P=cubic(dq(k,c,d))
    for p in range(1,c):
        B=p*p-(k+3*c-2)*p+2*c*(c-1)
        A=p*(p*p-(2*k+4*c-2)*p+k*k-2*k+3*c*c-2*c)
        if B>0 and d*B==A and split_from_root(P,p):return True
    return False


def min_prediction(k,c,d):
    P=cubic(emin(k,c,d))
    for q in range(1,2*c-1):
        A=2*c-1-q;F=A*k-(q-1)*(q-c+1)
        if F>0 and (A*d-4*c*q)*F==q*(q-1)*(q+1)**2 and split_from_root(P,q):return True
    return False


def pell_seeds(C=15):
    """Use actual positive norm-one units preserving both integrality moduli."""
    counts=[0,0,0]
    for c in range(1,C+1):
        if not sq(c):
            M,N,mod=c,c*(c-1),c*(c-1)
            sol=(c,-1);e=unit_mod(M,mod)
            for i in range(2):
                while True:
                    sol=mul(sol,e,M);y,q=sol
                    if q>1:break
                assert y*y-M*q*q==N and q*y%c==0
                k=q*y//c;assert (k+q*q)%(c-1)==0;d=(k+q*q)//(c-1)
                assert k>=2 and d>=1 and q*q*(k+d+1)==c*k*d
                assert split_from_root(cubic(weighted(k,c,d,-1)),q)
                counts[0]+=1
        for g in (0,2):
            if g==0 and c==1:continue
            M=c*(2*c-1 if g==0 else 2*c+1)
            if sq(M):continue
            N=M*((2*c+1)*(c-1) if g==0 else (2*c-1)*(c+1))
            mod=c*(2*c+1)*(c-1) if g==0 else lcm(c*(2*c-1),c*(c+1))
            sol=(3*M,-(4*c-1 if g==0 else 4*c+1));e=unit_mod(M,mod)
            for i in range(2):
                while True:
                    sol=mul(sol,e,M);y,x=sol
                    if x>=2:break
                assert y*y-M*x*x==N
                if g==0:
                    den=c*(2*c+1);num=2*c*x*x+x*y
                    assert num%den==0;k=num//den
                    assert ((2*c+1)*k-x*x)%(c-1)==0;d=((2*c+1)*k-x*x)//(c-1);q=x
                else:
                    den=c*(2*c-1);num=2*c*x*x+x*y
                    assert num%den==0;k=1+num//den
                    den=c*(c+1);num=c*x*x+x*y-2*c*(c+1)
                    assert num%den==0;d=num//den;q=x-1
                assert k>=2 and d>=1
                assert split_from_root(cubic(weighted(k,c,d,1)),q)
                counts[1+g//2]+=1
    return counts


def main():
    hits=[0]*5;N=0
    for c in range(1,13):
        for k in range(2,46):
            for d in range(1,61):
                N+=1
                for i,(a,pred) in enumerate(((weighted(k,c,d,-1),adj(k,c,d)),
                    (weighted(k,c,d,1),dist(k,c,d)),(weighted(k,c,d,-2),seidel(k,c,d)),
                    (dq(k,c,d),dq_prediction(k,c,d)),(emin(k,c,d),min_prediction(k,c,d)))):
                    actual=splits(a)
                    assert actual==pred,(k,c,d,i,actual,pred,cubic(a))
                    hits[i]+=actual
    print('Exact cubic comparisons:',N*5,'per-matrix hits:',hits,flush=True)
    print('Explicit positive Pell-unit family witnesses (A, D gap 0, D gap 2):',pell_seeds(),flush=True)
    # c=2 adjacency: first admissible solution of the negative Pell equation.
    assert adj(35,2,84) and splits(weighted(35,2,84,-1))
    # c=2,3 MIN root-1 families; c=2 DQ impossible by strict bound.
    for n in range(1,101):
        for k in (12*n*n-9*n+1,12*n*n+9*n+1):
            assert split_from_root(cubic(emin(k,2,4)),1)
        if n>=2 and n%3:
            k=(5*n*n-2)//3;assert split_from_root(cubic(emin(k,3,3)),1)
    print('PASS: merged-run classification regressions')


if __name__=='__main__':main()
