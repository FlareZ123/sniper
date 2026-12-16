from itertools import combinations
from fractions import Fraction as F
from collections import Counter

TREES = [
[(1,0),(1,2),(0,4),(2,3),(4,5)],
[(1,0),(1,2),(1,3),(0,4),(4,5)],
[(1,0),(1,2),(1,3),(0,4),(0,5)],
[(1,0),(1,2),(0,3),(0,5),(3,4)],
[(1,0),(1,2),(0,3),(0,4),(0,5)],
[(1,0),(0,2),(0,3),(0,4),(0,5)],
]
PAIRS = list(combinations(range(6),2))

def solve(a,b):
    n=len(a); mat=[[F(v) for v in row]+[F(w)] for row,w in zip(a,b)]
    for j in range(n):
        pivot=next((i for i in range(j,n) if mat[i][j]),None)
        if pivot is None:return None
        mat[j],mat[pivot]=mat[pivot],mat[j]
        v=mat[j][j];mat[j]=[u/v for u in mat[j]]
        for i in range(n):
            if i!=j and mat[i][j]:
                v=mat[i][j];mat[i]=[u-v*w for u,w in zip(mat[i],mat[j])]
    return [row[-1] for row in mat]

def patterns():
    for tid,tree0 in enumerate(TREES):
        tree={tuple(sorted(e)) for e in tree0}; adj=[set() for _ in range(6)]
        for i,j in tree:adj[i].add(j);adj[j].add(i)
        possible=[(i,j) for i,j in PAIRS if (i,j) not in tree and not adj[i]&adj[j]]
        for bits in range(1<<len(possible)):
            H={e for z,e in enumerate(possible) if bits>>z&1};N=[set() for _ in range(6)]
            for i,j in H:N[i].add(j);N[j].add(i)
            if any(N[i]&N[j] for i,j in H):continue
            Q=[[0]*6 for _ in range(6)]
            for i,j in PAIRS:
                q=1 if (i,j) in tree else 4 if (i,j) in H else 2 if N[i]&N[j] else 3
                Q[i][j]=Q[j][i]=q
            yield tid,bits,H,[[5-2*q for q in row] for row in Q]

def comps(n,k):
    if k==1:yield (n,);return
    for j in range(n+1):
        for y in comps(n-j,k-1):yield (j,)+y

def form(B,x):return sum(B[i][j]*x[i]*x[j] for i in range(6) for j in range(6))

def main():
    counts=Counter(); hist=Counter(); singular=0; faces=0; zeros=[]; positives=[]
    for tid,bits,H,B in patterns():
        counts[tid]+=1
        minval=None
        for mask in range(1,64):
            ids=[i for i in range(6) if mask>>i&1];h=len(ids)
            A=[[B[i][j] for j in ids]+[-1] for i in ids]+[[1]*h+[0]]
            x=solve(A,[0]*h+[1]);faces+=1
            if x is None:singular+=1;continue
            if min(x[:-1])<=0:continue
            lam=x[-1]
            if minval is None or lam<minval:minval=lam
        assert minval is not None and minval>=0
        hist[minval]+=1
        if minval==0:zeros.append((tid,bits,sorted(H)))
        else:positives.append((minval,tid,bits,B))
    print('patterns by tree:',dict(counts),'faces',faces,'singular',singular)
    print('zero patterns',zeros)
    delta=min(v[0] for v in positives)
    print('minimum positive:',delta,'patterns',len(positives),'histogram',sorted(hist.items()))
    limit=0
    while delta*(limit+1)**2<5:limit+=1
    checks=0
    for m,tid,bits,B in positives:
        for r in range(1,limit+1,2):
            if m*r*r>=5:continue
            for x in comps(r,6):
                assert form(B,x)>=5,(tid,bits,r,x,form(B,x))
                checks+=1
    print('odd small r up to',limit,'integer checks',checks)
    assert zeros==[(2,6,[(2,5),(3,4)]),(2,9,[(2,4),(3,5)]),(2,15,[(2,4),(2,5),(3,4),(3,5)])]
    print('PASS')
if __name__=='__main__':main()
