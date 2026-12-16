"""Small exact-count diagnostic for the singleton-rank classical theorem."""
from collections import Counter
from math import comb

def compositions(n,g):
    if g==1:
        yield (n,); return
    for k in range(n+1):
        for tail in compositions(n-k,g-1):
            yield (k,)+tail

def count_subseq(w,p):
    dp=[1]+[0]*len(p)
    for x in w:
        for j in range(len(p)-1,-1,-1):
            if p[j]==x: dp[j+1]+=dp[j]
    return dp[-1]

def check(p,r,s,M,i):
    k=len(p); q=p.count(s)
    original=comb(M-i+k-2,k-2) if M>=i else 0
    vpat=tuple(x for x in p if x not in (r,s)); h=len(vpat)
    gaps=h+1; rpos=next(j for j,x in enumerate(p) if x==r)
    rgap=sum(x not in (r,s) for x in p[:rpos]); other=Counter()
    for rg in compositions(q,gaps):
        if rg[rgap]==0: continue
        v=tuple(x for j in range(gaps) for x in
                ((r,)*rg[j]+((vpat[j],) if j<h else ())))
        for sg in compositions(M,len(v)+1):
            w=tuple(x for j in range(len(v)+1) for x in
                    ((s,)*sg[j]+((v[j],) if j<len(v) else ())))
            occ=count_subseq(w,p)
            if occ<=i: other[occ]+=1
    return original,other[i]

if __name__=="__main__":
    patterns=[(0,1,0),(0,0,1),(0,0,1,2),(1,0,0,2),
              (0,0,1,2,2),(0,0,1,2,3),(0,1,0,2,2),
              (0,0,0,1,2),(0,0,0,1,2,3)]
    for p in patterns:
        r=next(x for x in p if p.count(x)==1)
        s=next(x for x in p if p.count(x)>1)
        for i in [2,3,4,6]:
            M=max(12,2*i+4)
            x,y=check(p,r,s,M,i)
            assert x!=y
            print(p,i,M,x,y,flush=True)
