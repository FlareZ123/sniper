"""Exact modular regression for the odd-prime Franel valuation theorem."""
from math import gcd

def vp(n,p):
    assert n
    v=0
    while n%p==0:
        n//=p
        v+=1
    return v

def signed_sum(p,q,h):
    n=p**q-1
    M=p**(vp(h,p)+q+1)
    b=1
    s=0
    for k in range(n+1):
        u=(-b if k%2 else b)
        s=(s+pow(u,h+1,M))%M
        if k<n:
            b=b*(n-k)//(k+1)
    return s,M

def main():
    count=0
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43):
        for q in range(1,6):
            if p**q>12000:
                break
            for h in sorted(set(range(1,13)) | {p**m*u for m in (1,2,3,5,8,12) for u in (1,2,5)}):
                value,M=signed_sum(p,q,h)
                assert value==(-h*p**q)%M, (p,q,h,value,M)
                count+=1
    print(f"PASS: {count} exact signed-sum congruences")

if __name__=="__main__":
    main()
