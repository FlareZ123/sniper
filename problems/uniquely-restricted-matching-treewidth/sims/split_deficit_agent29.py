#!/usr/bin/env python3
"""Literal finite checks of split-graph completion formula and two-copy hardness lift."""
from functools import lru_cache
from itertools import combinations

def optimum(n,edges,unique=True):
    A=[0]*n
    for u,v in edges:A[u]|=1<<v;A[v]|=1<<u
    @lru_cache(None)
    def count(s):
        if not s:return 1
        i=(s&-s).bit_length()-1;t=s^(1<<i);q=A[i]&t;total=0
        while q:
            b=q&-q;q^=b;total+=count(t^b)
            if total>=2:return 2
        return total
    for k in range(n//2,-1,-1):
        for vs in combinations(range(n),2*k):
            c=count(sum(1<<v for v in vs))
            if (c==1 if unique else c>0):return k

def subopt(n,E,delete):
    # Keep unused vertices isolated: they do not change the matching optimum.
    return optimum(n,[(u,v)for u,v in E if u not in delete and v not in delete])

def main():
    count=0;doubles=0
    for c in range(1,4):
        for i in range(1,4):
            n=c+i;possible=[(u,v)for u in range(c)for v in range(c,n)]
            for mask in range(1<<len(possible)):
                E=[e for j,e in enumerate(possible)if mask>>j&1]
                G=E+list(combinations(range(c),2));q=optimum(n,E,False);b=optimum(n,E)
                assert optimum(n,G,False)==(c+q)//2
                pred=b
                for x,y in combinations(range(c),2):
                    deleted={x,y}|{v for u,v in E if u in (x,y)}
                    pred=max(pred,1+subopt(n,E,deleted))
                assert optimum(n,G)==pred
                count+=1
                if q==c:
                    EE=E+[(u+n,v+n)for u,v in E]
                    C=list(range(c))+list(range(n,n+c));S=EE+list(combinations(C,2))
                    assert optimum(2*n,S,False)==2*c
                    assert 2*b<=optimum(2*n,S)<=2*b+1
                    doubles+=1
    print('split formula PASS',count,'literal graphs;',doubles,'saturated-side two-copy lifts')
if __name__=='__main__':main()
