from math import gcd,isqrt
from collections import Counter

def divisors(n):
    out=set()
    for i in range(1,isqrt(n)+1):
        if n%i==0: out.update((i,n//i))
    return out

def regular(w,C):
    b=[C-x for x in w]
    return all(sum(x%d==0 for x in w)<=sum(x%d==0 for x in b) for d in set.union(*(divisors(x) for x in w)))

def coeff(w,C):
    deg=4*C-2*sum(w)
    a=[1]+[0]*deg
    for x in w:
        for k in range(x,deg+1): a[k]+=a[k-x]
    for x in w:
        d=C-x
        for k in range(deg,d-1,-1): a[k]-=a[k-d]
    assert a==a[::-1]
    return min(a)

def represented(x,A,B):
    return x>=0 and ((x*pow(A,-1,B))%B)*A<=x

def check(limit=5000):
    count=Counter(); samples={}; minc=10**10
    for g in range(2,limit//6+1):
        for A in range(2,isqrt((limit-1)//g)+1):
            for B in range(A+1,(limit-1)//(g*A)+1):
                if gcd(A,B)>1: continue
                a,b=g*A,g*B; L=g*A*B; C=L+1
                for h in range(a+b+1,(C+1)//2,g):
                    N=C-h
                    if represented(N//g,A,B): continue
                    w=(1,a,b,h)
                    if not regular(w,C): continue
                    assert L%h!=0
                    cases=tuple(k for k,x in [('N',N),('D',C-a),('E',C-b)] if x%h==0)
                    assert cases
                    count[cases]+=1; samples.setdefault(cases,(w,C)); minc=min(minc,coeff(w,C))
    assert minc>=0
    print('C <=',limit,'regular deficient-pair systems',sum(count.values()),'cases',count,'examples',samples,'minimum coefficient',minc)
if __name__=='__main__':
    import sys
    check(int(sys.argv[1]) if len(sys.argv)>1 else 5000)
