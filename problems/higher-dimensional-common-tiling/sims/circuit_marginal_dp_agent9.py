"""Exact DP for the one-dimensional marginal span bound. Usage: python script.py m r"""
from functools import lru_cache

def feasible(m,r,N):
    L=N-m+1
    if L<m:
        return False
    @lru_cache(None)
    def f(j,tot,last,c0):
        if j==L:
            return all(x==r for x in tot) and last[-1]>0 and all(
                sum(last[-k:])>=max(3,last[-1]+1) for k in range(2,m+1))
        for v in range(r-tot[j%m]+1):
            if (j==0 or j==L-1) and v==0:
                continue
            window=last+(v,)
            if 0<j<m and sum(window)<max(3,c0+1):
                continue
            if j>=m-1 and sum(window[-m:])==0:
                continue
            nt=list(tot)
            nt[j%m]+=v
            if f(j+1,tuple(nt),window[-m:],v if j==0 else c0):
                return True
        return False
    return f(0,(0,)*m,(),0)

if __name__=='__main__':
    import sys
    m,r=map(int,sys.argv[1:])
    for N in range(r*m*m-4*(m-1),2*m-2,-1):
        z=feasible(m,r,N)
        print(m,r,N,z,flush=True)
        if z:
            break
