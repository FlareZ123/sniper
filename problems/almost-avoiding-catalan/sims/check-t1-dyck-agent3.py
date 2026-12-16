#!/usr/bin/env python3
"""Independent exact one-deletion checks; no non-stdlib dependencies."""
from itertools import permutations, combinations
from math import comb, factorial
from functools import lru_cache

@lru_cache(None)
def dyck(n):
    if n == 0: return ('',)
    return tuple('U'+a+'D'+b for i in range(n) for a in dyck(i) for b in dyck(n-1-i))

def weighted_and_leaf(n):
    t = j = 0
    for p in dyck(n):
        a = len(p)-len(p.lstrip('U'))
        d = len(p)-len(p.rstrip('D'))
        t += (n-a)*(n-d)
        j += sum(p[i:i+2]=='UD' for i in range(a, 2*n-d-1))
    return t,j

def almost(p, typ):
    witness = (1<<len(p))-1
    for i,j,k in combinations(range(len(p)),3):
        a,b,c = p[i],p[j],p[k]
        if (a>b>c if typ==321 else c<a<b):
            witness &= (1<<i)|(1<<j)|(1<<k)
            if not witness: return False
    return True

def hook_count(n):
    total=0
    for b in range(1, (n-1)//2+1):
        a=n-1-b
        denom=factorial(a+2)*factorial(b+1)
        num=factorial(n)*(a-b+1)*(a+1)*b
        f,r=divmod(num,denom)
        assert r==0
        total+=f*f
    return total

def formula(n):
    den=8*(2*n-1)*(n+2)
    num=comb(2*n,n)*((2*n-15)*(2*n-1)*(n+2)+(n+2)+48*(2*n-1))
    q,r=divmod(num,den)
    assert r==0
    return q-1

def main():
    for n in range(101): assert hook_count(n)==formula(n),n
    print('hook/formula exact agreement n=0..100')
    for n in range(1,12):
        N=n-1
        t,j=weighted_and_leaf(N)
        C=comb(2*N,N)//(N+1)
        H=1 if N==0 else comb(2*N,N)//2
        assert t==hook_count(n),n
        assert j==H-2*C+1,n
        print(f'n={n}: source nonavoiders={t}, extra leaves={j}')
        if n<=8:
            a=b=0
            for p in permutations(range(n)):
                a+=almost(p,321); b+=almost(p,231)
            assert a==t+comb(2*n,n)//(n+1)
            assert b-a==j,(n,b-a,j)
    print('all independent checks passed')
if __name__=='__main__':main()
