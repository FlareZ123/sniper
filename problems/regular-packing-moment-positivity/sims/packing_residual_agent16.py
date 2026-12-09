from fractions import Fraction as Q
from math import factorial, comb
from functools import lru_cache

def rows(N, c=Q(1)):
    a=[[Q(1)]]
    for n in range(1,N+1):
        prev=a[-1]; cur=[]; t=Q(0)
        for k in range(n+1):
            if k<n:t+=(2*n+k+c)*prev[k]
            cur.append(t)
        a.append(cur)
    return a

def count(pattern,n):
    N=3*n+5; pred=[0]*N
    order=sorted(range(5),key=lambda j:pattern[j])
    for off in range(0,3*n+1,3):
        for i,j in zip(order,order[1:]):pred[off+j]|=1<<(off+i)
    full=(1<<N)-1
    @lru_cache(None)
    def f(mask):
        if mask==full:return 1
        return sum(f(mask|1<<j) for j in range(N) if not(mask>>j&1) and not(pred[j]&~mask))
    return f(0)

def rising(x,n):
    r=Q(1)
    for i in range(n):r*=x+i
    return r

def beta(a,b):
    return Q(factorial(a-1)*factorial(b-1),factorial(a+b-1))

if __name__=='__main__':
    ar=rows(40)
    print('posets', [int(sum(ar[n])) for n in range(9)])
    for n in range(9):
        for pattern in [(1,3,5,2,4),(2,4,5,1,3)]:
            assert count(pattern,n)==sum(ar[n]),(pattern,n,count(pattern,n),sum(ar[n]))
    print('18 independent exact poset counts passed')
    for c in [0,1,2,5]:
        a=rows(40,Q(c));p=c+2;d=[r[-1] for r in a]
        for m in range(1,41):
            C=Q(factorial(2*m),2**m*factorial(m))
            w=[C*a[m][k]*Q(factorial(k+p-1),factorial(2*m+k+p-1)) for k in range(m+1)]
            Cm=Q(factorial(2*m-2),2**(m-1)*factorial(m-1))
            old=[Cm*a[m-1][k]*Q(factorial(k+p-1),factorial(2*m-2+k+p-1)) for k in range(m)]
            for k in range(m+1):
                assert (2*m+k+p-1)*w[k]==(2*m-1)*(old[k] if k<m else 0)+(k+p-1)*(w[k-1] if k else 0)
            for n in range(min(m,6)):
                J=m-n
                source=sum(d[n+j+1]*beta(3*n+j+p+2,2*j+1)/(factorial(j)*2**j) for j in range(J))
                rem=Q(factorial(2*J-1),2**(J-1)*factorial(J-1))*sum(a[m][k]*Q(factorial(2*n+k+p-1),factorial(2*m+k+p-1)) for k in range(m+1))
                assert source+rem==sum(a[n]),(c,n,m,source,rem,sum(a[n]))
        print('finite decomposition and killed birth recursion passed c=',c)
    for c in [Q(-1),Q(-1,2),Q(0),Q(1,2),Q(1)]:
        a=rows(40,c);shape=(c+3)/3
        z=[r[-1]/(12**n*rising(shape,n)) for n,r in enumerate(a)]
        for j in range(len(z)):
            for n in range(len(z)-j):
                assert sum((-1)**i*comb(j,i)*z[n+i] for i in range(j+1))>=0
        print('diagonal compact differences passed c=',c)
