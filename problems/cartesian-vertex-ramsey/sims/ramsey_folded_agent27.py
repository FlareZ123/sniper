from fractions import Fraction
from itertools import combinations_with_replacement, product
from bisect import bisect_right
from functools import lru_cache
from math import gcd,lcm

@lru_cache(None)
def vals(m):
    return sorted({Fraction(a,d) for d in range(3,m+1,2) for a in range(1,d,2)})

def obstruction(m,w):
    w=sorted(w);n=len(w)
    if n<2:return None
    if 2*w[-1]+w[-2]>=2:return 'rectangle'
    if n>=3:
        if any(w[k]<=w[k-1]+w[k-2] for k in range(2,n)):return 'opposite cube corners'
        if w[-1]+w[-3]>=1:return 'adjacent cube corners'
    for i in range(n):
        if m%w[i].denominator:
            other=w[-2] if i==n-1 else w[-1]
            L=lcm(*(x.denominator for j,x in enumerate(w) if i!=j))
            if w[i]+other>=1+Fraction(1,L):return 'forced fold rectangle'
    return None

def greedy(m,n):
    A=vals(m);w=[]
    for i in range(n):
        t=w[-1]+w[-2] if i>=2 else 0
        j=bisect_right(A,t)
        if j==len(A):return None
        w.append(A[j])
    return w

def fib(n):
    a,b=1,1
    for _ in range(n-1):a,b=b,a+b
    return a

def exact_search(m,n):
    # n>=3. Componentwise greedy lower bound, followed by exhaustive pruning.
    A=vals(m);w0=greedy(m,n)
    if not w0 or w0[-1]+w0[-3]>=1 or 2*w0[-1]+w0[-2]>=2:return None,0
    if not obstruction(m,w0):return w0,1
    nodes=0
    def rec(w):
        nonlocal nodes
        nodes+=1
        if len(w)==n:return w if not obstruction(m,w) else None
        t=w[-1]+w[-2] if len(w)>=2 else (w[-1] if w else 0)
        j=bisect_right(A,t) if len(w)>=2 else (0 if not w else bisect_right(A,t)-1)
        for x in A[j:]:
            low=w+[x]
            while len(low)<n:
                if len(low)<2: low.append(low[-1]);continue
                k=bisect_right(A,low[-1]+low[-2])
                if k==len(A):break
                low.append(A[k])
            if len(low)<n or low[-1]+low[-3]>=1 or 2*low[-1]+low[-2]>=2:break
            if not obstruction(m,low):return low
            y=rec(w+[x])
            if y:return y
        return None
    return rec([]),nodes

if __name__=='__main__':
    for n in range(3,13):
        T=fib(n)+fib(n-2);total=0
        for m in range(max(5,T+1+(T%2)),2*T,2):
            assert m%2
            w,nodes=exact_search(m,n);total+=nodes
            if w:
                print(n,'minimum',m,'lower',T+1,'nodes',total,'weights',','.join(map(str,w)),flush=True);break
            print('reject',n,m,nodes,flush=True)
