"""Exact rational checker for Agent35 merge-tree anchoring example.
No external packages. Analytic proof handles every real parameter.
"""
from fractions import Fraction as Q
from itertools import product, combinations
from collections import Counter

M = ((6,11,18,22),(11,1,18,22),(18,18,1,22),(22,22,22,0))
N = ((1,9,7),(9,2,9),(7,9,1))
n,m=4,3
def cost(s,t):
    return max(0,
        *(N[s[i]][s[j]]-M[i][j] for i in range(n) for j in range(n)),
        *(M[t[i]][t[j]]-N[i][j] for i in range(m) for j in range(m)),
        *(Q(M[i][t[s[i]]]-M[i][i],2) for i in range(n)),
        *(Q(N[j][s[t[j]]]-N[j][j],2) for j in range(m)))
def max_leaves(s,t,L):
    # A and B-L are intercepts of the two opposite slopes.
    p=n+m
    d=[M[i][i] for i in range(n)]+[N[j][j]+L for j in range(m)]
    eps=[1]*n+[-1]*m
    pairs={}
    cuts={Q(0),L}
    for i,j in combinations(range(p),2):
        a=M[i if i<n else t[i-n]][j if j<n else t[j-n]]
        b=N[s[i] if i<n else i-n][s[j] if j<n else j-n]
        for u in (i,j):
            if u<n: b=max(b,d[u]+L)
            else: a=max(a,d[u])
        b-=L
        pairs[i,j]=a,b
        for u in (i,j):
            cuts.add(Q(a-d[u],2) if eps[u]==1 else Q(d[u]-b,2))
        if eps[i]!=eps[j]: cuts.add(Q(d[i]-d[j],eps[j]-eps[i]))
    cuts=sorted(c for c in cuts if 0<=c<=L)
    samples=sorted(set(cuts)|{(a+b)/2 for a,b in zip(cuts,cuts[1:])})
    mx=0
    for z in samples:
        h=[d[i]+eps[i]*z for i in range(p)]
        dominated=set()
        for (i,j),(a,b) in pairs.items():
            if max(a-z,b+z)==max(h[i],h[j]):
                dominated.add(max((i,j),key=lambda u:(h[u],u)))
        mx=max(mx,p-len(dominated))
    return mx
def main():
    for A in (M,N):
        for i,j,k in product(range(len(A)),repeat=3):
            assert A[i][j]==A[j][i] and A[i][j]>=max(A[i][i],A[j][j])
            assert A[i][j]<=max(A[i][k],A[k][j])
            if i!=j: assert A[i][j]>max(A[i][i],A[j][j])
    expected={
        Q(21,2):{(True,5):81},
        Q(11):{(False,4):1458,(False,5):729,(True,5):81},
        Q(23,2):{(False,4):2187,(True,4):81}}
    for L,counts in expected.items():
        c=Counter()
        for s in product(range(m),repeat=n):
            for t in product(range(n),repeat=m):
                if cost(s,t)<=L:
                    c[t[s[3]]==3,max_leaves(s,t,L)]+=1
        assert c==counts,(L,c)
        print(L,sorted(c.items()))
    assert cost((0,0,0,0),(0,0,2))==11
    assert max_leaves((0,0,0,0),(0,0,2),Q(11))==4
    print("PASS")
if __name__=="__main__": main()
