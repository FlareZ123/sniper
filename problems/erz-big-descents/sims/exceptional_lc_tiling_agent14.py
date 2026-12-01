from math import comb
from functools import lru_cache


def C(n,k):
    return comb(n,k) if 0<=k<=n else 0


@lru_cache(None)
def L(m,j,N):
    return sum(C(r,m-r)*C(N-r,j) for r in range(m+1)) if m>=0 else 0


def components(h,k,N):
    U=lambda j:L(h-1,j,N-1)
    V=lambda j:L(h,j,N-1)
    X=lambda j:L(h-2,j,N-1)
    A=U(k)*(V(k)+V(k-1))-(U(k-1)+U(k-2))*V(k+1)
    B=X(k)*U(k)-X(k-1)*U(k+1)
    D=L(h,k,N)**2-L(h-1,k-1,N)*L(h+1,k+1,N)
    if h>=2:
        rem=L(h-2,k,N-1)**2-L(h-3,k-1,N-1)*L(h-1,k+1,N-1)
    else:
        assert h==1
        rem=-C(N,k-1)*C(N-1,k+1)
    assert D==A+B+rem
    assert A>=0 and B>=0
    return A,B,rem


def main():
    comparisons=0
    for N in range(1,51):
        for m in range(N):
            for j in range(1,N+1):
                assert L(m,j,N)*L(m+1,j-1,N)>=L(m+1,j,N)*L(m,j-1,N)
                comparisons+=1
    recurrences=rows=charges=0
    for n in range(3,121):
        for k in range(1,(2*n-2)//3):
            h,N=k+2,n
            assert L(h,k,N)**2>L(h-1,k-1,N)*L(h+1,k+1,N)
            rows+=1
            while h>=1:
                A,B,_=components(h,k,N)
                recurrences+=1
                if h>=3 and h%2:
                    t=(h-1)//2
                    S=N-t
                    assert B*(k+1)*(S-k)>=t*S*C(S-1,k)**2
                    charges+=1
                h-=2;N-=1
            if k%2:
                S=n-(k+1)//2
                T=(k+1)*(k+3)//8
                assert T>=k
                assert T*S*C(S-1,k)**2>(k+1)*(S-k)*C(S,k-1)*C(S-1,k+1)
    print(f'{comparisons} adjacent ratio checks; {rows} strict deficits; {recurrences} decomposition identities; {charges} odd charges')


if __name__=='__main__':main()
