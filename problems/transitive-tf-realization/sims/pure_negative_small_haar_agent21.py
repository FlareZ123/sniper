"""Exact small Haar certificates used in the pure-negative odd classification.
Coordinate indices use lexicographic products of range(d)."""
from itertools import product
from math import prod
CASES=[
 ((9,),[0,1,3]),((11,),[0,1,3]),((13,),[0,1,3]),((15,),[0,1,10,12]),
 ((5,5),[0,2,3,5,6,12]),((9,3),[0,2,5,11,15,21]),
 ((3,3,3),[0,7,10,16,17,18,22,23]),
 ((7,7),[0,1,6,13,20,23,25,27,30,31,32,35,38,44,45,47]),
 ((11,11),[0,6,26,29,66,70,93,98,102,108,120]),
 ((13,13),[0,11,15,25,52,101,103,118,123,126,135,147,148,159,161]),
]
def verify(ds,S):
    p=list(product(*(range(x) for x in ds))); n=len(p); idx={x:i for i,x in enumerate(p)}
    assert len(set(S))==len(S) and all(0<=s<n for s in S)
    assert 3<=len(S) and 3*len(S)<=n
    if n>=15:assert 4<=len(S) and 3*len(S)<n
    adj=[[] for _ in range(2*n)]
    for i,x in enumerate(p):
        for s in S:
            y=p[s];j=idx[tuple((a+b)%d for a,b,d in zip(x,y,ds))]
            adj[i].append(n+j);adj[n+j].append(i)
    c=[2]+[1]*(n-1)+[0]*n
    while True:
        dic={}; d=[]
        for i in range(2*n):
            v=(c[i],tuple(sorted(c[j] for j in adj[i])))
            if v not in dic:dic[v]=len(dic)
            d.append(dic[v])
        if len(dic)==2*n:return True
        if len(dic)==len(set(c)):return False
        c=d
if __name__=='__main__':
    for ds,S in CASES:
        assert verify(ds,S),(ds,S)
        print(ds,len(S),'verified')
    print(len(CASES),'exact small Haar witnesses')
