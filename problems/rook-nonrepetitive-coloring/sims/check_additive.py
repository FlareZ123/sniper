#!/usr/bin/env python3
"""Independent small cyclic-group audit of the additive rook theorem."""
from collections import Counter, defaultdict
from itertools import product

def criterion(A,B,m):
    ds=Counter((a-b)%m for a in A for b in B)
    if max(ds.values())>2:return False
    for d in range(1,m):
        if any((a+d)%m in A for a in A) and any((b+d)%m in B for b in B):
            if any((a+d)%m in A and (a+2*d)%m in A for a in A):return False
            if any((b+d)%m in B and (b+2*d)%m in B for b in B):return False
    return True

def direct(A,B,m,maxhalf=None):
    cells=list(product(A,B)); n=len(cells)
    cols=[(a+b)%m for a,b in cells]; classes=defaultdict(list)
    for i,c in enumerate(cols):classes[c].append(i)
    adj=[set(j for j,(a,b) in enumerate(cells) if j!=i and (a==x or b==y)) for i,(x,y) in enumerate(cells)]
    if maxhalf is None:maxhalf=n//2
    for u in range(n):
        for v in classes[cols[u]]:
            if u==v:continue
            def dfs(a,b,seen,k):
                if v in adj[a]:return True
                if k>=maxhalf:return False
                for aa in adj[a]:
                    if seen>>aa&1:continue
                    for bb in classes[cols[aa]]:
                        if bb!=aa and not(seen>>bb&1) and bb in adj[b]:
                            if dfs(aa,bb,seen|(1<<aa)|(1<<bb),k+1):return True
                return False
            if dfs(u,v,(1<<u)|(1<<v),1):return False
    return True

if __name__=='__main__':
    import sys
    maxm=int(sys.argv[1]) if len(sys.argv)>1 else 7
    for m in range(2,maxm+1):
        subsets=[frozenset(i for i in range(m) if mask>>i&1) for mask in range(1,1<<m)]
        cnt=good=0
        for A,B in product(subsets,repeat=2):
            expected=criterion(A,B,m)
            assert direct(A,B,m,3)==expected,(m,A,B,expected,'short')
            if expected:
                assert direct(A,B,m)==expected,(m,A,B,'all')
                good+=1
            cnt+=1
        print(m,cnt,good,flush=True)
