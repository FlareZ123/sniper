"""Exact weighted-cycle NN relaxation, maximizing over compositions.
A rooted-tour return adds a distinguished terminal (cherry) split at x.
All computations are integers; no graph metric feasibility asserted.
"""
from functools import lru_cache
import sys
NEG=-10**9
@lru_cache(None)
def F(t,m):
    if m<1 or m>t:return NEG
    if m==1:return 0
    return max(min(a,t-a)+F(a,i)+F(t-a,m-i)
               for a in range(1,t)
               for i in range(max(1,m-(t-a)),min(a,m-1)+1))
def marked(T,n,x):
    @lru_cache(None)
    def G(l,r,m):
        if m<2 or m>r-l or not l<x<r:return NEG
        if m==2:return min(x-l,r-x)
        best=NEG
        for k in range(l+1,r):
            if k==x:continue
            for i in range(max(1,m-(r-k)),min(k-l,m-1)+1):
                if k<x:v=F(k-l,i)+G(k,r,m-i)
                else:v=G(l,k,i)+F(r-k,m-i)
                best=max(best,min(k-l,r-k)+v)
        return best
    return G(0,T,n)+min(x,T-x)
def bound(T,n):
    assert T>=n>=2
    return max(marked(T,n,x) for x in range(1,T//2+1))
if __name__=='__main__':
    n=int(sys.argv[1])
    for t in range(n,2*n-1):print(n,t,bound(t,n),flush=True)
