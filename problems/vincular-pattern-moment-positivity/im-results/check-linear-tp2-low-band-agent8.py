from math import comb, factorial
from itertools import permutations
from collections import Counter

def poly(n, kind):
    z=Counter()
    for p in permutations(range(n)):
        h=sum(sum(p[i]<min(p[j],p[j+1]) for i in range(j)) for j in range(1,n-1) if (p[j]<p[j+1])==(kind==1))
        for k in range(h+1): z[k]+=comb(h,k)
    return z

def f(e,d,t):
    return factorial(t)*comb(t-e,d) if t>=e+d else 0

def threshold(k):
    n=3*k
    while (n+1-3*k)*(n+2-3*k)<6*k*k: n+=1
    return n

def chk():
    count=0
    for k in range(1,11):
        n=threshold(k)
        for j in range(k+1):
            for e in range(j+1):
                for d in range(2*j+1):
                    for E in range(k-j+1):
                        for D in range(2*(k-j)+1):
                            for a,b in [(1,1),(1,4),(2,2),(3,7)]:
                                def g(i,l): return f(e,d,i)*f(E,D,l)+f(E,D,i)*f(e,d,l)
                                assert g(n,n+a+b)>=g(n+a,n+b),(k,j,e,d,E,D,a,b)
                                count+=1
    for kind in (1,2):
        for n in range(3,8): assert 6*poly(n,kind)[1]==f(1,2,n)
    print('PASS',count,'paired compressed-type comparisons; 10 single-mark identities')
if __name__=='__main__': chk()
