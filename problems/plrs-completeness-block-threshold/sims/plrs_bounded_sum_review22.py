#!/usr/bin/env python3
"""Independent literal-startup replay of the bounded-sum sole-endpoint case.
No signed-recurrence implementation and no reflected-charge pruning are needed.
"""
from collections import Counter

def gaps(c, stop):
    L=len(c); h=[]; T=1; b=[]
    for n in range(stop+1):
        x=int(n<L)+sum(c[i-1]*h[n-i] for i in range(1,min(n,L)+1))
        assert x>0 and (not h or x>h[-1])
        h.append(x); b.append(T-x); T+=x
    return b

def run(m):
    counts=Counter()
    for ell in range(2,min(m,4)+1):
        def dfs(c,h,b,T,Q):
            j=len(h)
            if j==m+1:
                if Q not in (m,m+1): return
                assert b[-1]==0
                assert sum(c[i-1]*b[m-i] for i in range(1,m+1))==Q-m
                counts['prefix']+=1
                # At n=L, H_L is affine in N with slope 1.
                Nmax=T-sum(c[i-1]*h[m+1-i] for i in range(1,m+1))
                for N in range(1,Nmax+1):
                    counts['terminal']+=1
                    B=gaps(c+[N],2*m+1)
                    assert B[:m+1]==b
                    if min(B[:2*m+1])>=0:
                        counts['earlier_pass']+=1
                        assert B[-1]>=0, (m,ell,c,N,B)
                return
            counts['node']+=1
            base=1+sum(c[i-1]*h[j-i] for i in range(1,j))
            for bj in range(min(ell,m-j)+1):
                hj=T-bj; cj=hj-base
                if cj<0 or Q+cj>m+1: continue
                if j<ell and cj!=0 or j==ell and cj==0: continue
                if hj<=h[-1]: continue
                dfs(c+[cj],h+[hj],b+[bj],T+hj,Q+cj)
        dfs([1],[1,2],[0,0],4,1)
    return counts
if __name__=='__main__':
    total=Counter()
    for m in range(2,15):
        c=run(m);total.update(c);print(m,dict(c))
    print('TOTAL',dict(total))
