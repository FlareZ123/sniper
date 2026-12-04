"""Exact protected seed certificate; standard-library Python 3."""
from math import gcd,lcm,isqrt

def regular(C,W):
    ds=set()
    for w in W:
        for t in range(1,isqrt(w)+1):
            if w%t==0:ds.update((t,w//t))
    return all(sum((C-w)%t==0 for w in W)>=sum(w%t==0 for w in W) for t in ds)

def pair_member(n,a,b):
    return any((n-i*a)%b==0 for i in range(n//a+1))

def midpoint(C,W):
    assert regular(C,W)
    D=sum(C-2*w for w in W);assert D>=0
    M=D//2;F=[0]*(M+1);F[0]=1
    for w in W:
        for i in range(w,M+1):F[i]+=F[i-w]
    for w in W:
        n=C-w
        for i in range(M,n-1,-1):F[i]-=F[i-n]
    assert min(F)>=0
    return D,len(F),min(F),max(F)

def main():
    C,T,d=2057,2040,17
    A=[680,24,255];V=[187,121]
    W=A+[d]+V;N=[C-w for w in W]
    assert T==C-d and all(T%w==0 and C%w for w in A)
    assert all(C%w==0 for w in V+[d])
    assert all(2*w<C for w in W)
    assert all([n for n in N if n%w==0]==[T] for w in A)
    for i in range(3):
        j,k=(i+1)%3,(i+2)%3
        g=gcd(A[j],A[k]);assert lcm(A[j],A[k])==T and C%g
        repair=(C-A[0] if i==0 else C-V[i-1])
        assert sorted(n for n in N if n%g==0)==sorted([T,repair])
        represented=[n for n in N if pair_member(n,A[j],A[k])]
        assert sorted(represented)==sorted([T] if i==0 else [T,repair])
    assert not regular(C,A[1:]+[d]+V)
    total=0
    for mask in [1,3,5,7]:
        E=[A[i] for i in range(3) if mask>>i&1]
        out=midpoint(C,E+[d]+V);total+=out[1]
        print("PASS mask",mask,out)
    print("TOTAL",total,"exact midpoint coefficients")

if __name__=="__main__":
    main()
