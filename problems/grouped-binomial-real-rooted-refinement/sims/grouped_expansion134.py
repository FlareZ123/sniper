"""Exact arithmetic regression for the expansion theorem; no floating point."""
from math import comb

def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0

def T(m, n):
    return sum(C(m*n-1, k) for k in range(m))

def check(n, m):
    N=m*n-1
    B=C(N,m-1)
    old=T(m,n)
    new=T(m+1,n)
    assert B>0 and C(N,m)==(n-1)*B
    convolved=sum(C(n,j)*sum(C(N,k) for k in range(max(0,m-j+1)))
                  for j in range(n+1))
    assert new==convolved
    upper=(1<<n)*old-((1<<n)-2*n)*B
    assert new<=upper<(1<<n)*old

def main():
    count=0
    for n in range(3,41):
        for m in range(1,41):
            check(n,m)
            count+=1
    for q in range(1,101):
        assert T(q,1)==1<<(q-1)
        assert T(q,2)==1<<(2*q-2)
    print(f"{count} exact tail comparisons; 200 n=1/2 binomial witness identities PASS")

if __name__=="__main__":
    main()
