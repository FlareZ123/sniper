"""Exact rational moment checks, independent exhaustive permutation oracle."""
from fractions import Fraction as F
from itertools import permutations
from math import factorial


def moments(k, n, sigma):
    if n < k:
        return F(0), F(0)
    b = F(k-1, n)
    m = [(2*i-sigma) for i in range(1, (n+sigma)//2+1)]
    a = [min(F(1), F(k, h)) for h in m]
    mean = sum((x-b for x in a), F(0))
    var = sum(((x-b)*(1-x+b) for x in a), F(0))
    for i, (h, x) in enumerate(zip(m,a)):
        for j in range(i+1, len(m)):
            y = a[j]
            c = -(y-b)*(1-x)/(h-1) if j+1 <= h else F(0)
            c += b*(1-y)/(m[j]-1) - b*(1-b)/(n-1)
            var += 2*c
    return mean, var


def oracle(k, n, sigma):
    s = q = 0
    for p in permutations(range(1,n+1)):
        v = sum(p[i-1]>=k and sum(z < p[i-1] for z in p[:2*i-sigma]) < k
                for i in range(1,(n+sigma)//2+1))
        s += v; q += v*v
    N = factorial(n)
    return F(s,N), F(q,N)-F(s,N)**2


def fast_moments(k,n,sigma):
    if n<k: return F(0),F(0)
    b=F(k-1,n)
    m=[2*i-sigma for i in range(1,(n+sigma)//2+1)]
    a=[min(F(1),F(k,h)) for h in m]
    pre=[F(0)]
    for x in a: pre.append(pre[-1]+x-b)
    var=F(0)
    for i,(h,x) in enumerate(zip(m,a)):
        var+=(x-b)*(1-x+b)
        z=min(h,len(m))
        if z>i+1: var-=2*(1-x)/(h-1)*(pre[z]-pre[i+1])
        if i: var+=2*i*(b*(1-x)/(h-1)-b*(1-b)/(n-1))
    return pre[-1],var


if __name__=='__main__':
    count=0
    for n in range(9):
        for k in range(1,n+2):
            for sigma in (0,1):
                assert moments(k,n,sigma)==oracle(k,n,sigma)==fast_moments(k,n,sigma), (k,n,sigma)
                count+=1
    print('Exact exhaustive oracle agreement:',count,'(K,n,sigma) cases, n<=8')
    for k in range(1,9):
        for n in range(k,41):
            for s in (0,1): assert moments(k,n,s)==fast_moments(k,n,s)
    print('Linear-time prefix sum formula agrees on all extra n<=40 cases')
