from functools import lru_cache
from itertools import product

def longest(N):
    @lru_cache(None)
    def go(S):
        return max([0]+[1+go(S|a) for a in N if a&~S])
    return go(0)

def indep(N):
    n=len(N)
    return max(s.bit_count() for s in range(1<<n) if all(not(N[i]&s) for i in range(n) if s>>i&1))

def closed(N):
    return longest([x|1<<i for i,x in enumerate(N)])

def matrix(a,b,bits):
    N=[0]*(a+b)
    for i in range(a):
        for j in range(b):
            if bits>>(i*b+j)&1:
                N[i]|=1<<(a+j);N[a+j]|=1<<i
    return N

def padding(N,a,r):
    n=len(N); A=(1<<a)-1
    extra=((1<<r)-1)<<n
    return [x|(extra if i<a else 0) for i,x in enumerate(N)]+[A]*r

def double_B(N,a):
    b=len(N)-a; D=[0]*(a+2*b)
    for i in range(a):
        for j in range(b):
            if N[i]>>(a+j)&1:
                u=a+2*j;D[i]|=3<<u;D[u]|=1<<i;D[u+1]|=1<<i
    for j in range(b):
        u=a+2*j;D[u]|=1<<(u+1);D[u+1]|=1<<u
    return D

padding_checks=double_checks=0
for a,b in product(range(1,4),repeat=2):
    for bits in range(1<<(a*b)):
        N=matrix(a,b,bits);g=closed(N);al=indep(N)
        for r in range(1,4):
            P=padding(N,a,r);pg=closed(P)
            assert max(g,b+r)<=pg<=max(g+2,b+r)
            assert indep(P)==max(al,b+r)
            padding_checks+=1
            D=double_B(P,a)
            assert closed(D)==pg
            assert longest(D)==2*(b+r)
            double_checks+=1
print('padding and alpha checks:',padding_checks,'doubled closed and open checks:',double_checks)
