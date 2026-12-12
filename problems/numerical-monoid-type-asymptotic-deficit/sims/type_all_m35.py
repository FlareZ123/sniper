from heapq import heappush,heappop
from math import comb
from itertools import product

def choose_r(m,d):
    r=0
    while 16*(r+1)**d<=m:r+=1
    return r

def instance(m,d):
    r=choose_r(m,d)
    if r<2:return None
    M,delta=divmod(m,r)
    h=M//2
    c=m+1
    Q=[0]+[2*r**j for j in range(d-1)]
    G=[h*m+M+q for q in Q]
    assert M>=16*r**(d-1)
    assert r*max(Q)<=M//8
    dist=[None]*m;dist[0]=0; pq=[(0,0)]
    while pq:
        w,a=heappop(pq)
        if dist[a]!=w:continue
        for x in [c]+G:
            b=(a+x)%m; z=w+x
            if dist[b] is None or z<dist[b]:
                dist[b]=z;heappush(pq,(z,b))
    assert all(w is not None for w in dist)
    pred=[None]*m;witness=[]
    for k in range(r+1):
        lim=min(M,m-k*M)
        if lim<=0:break
        shifts=sorted(set(sum(a[i]*Q[i] for i in range(d)) for a in product(range(k+1),repeat=d) if sum(a)==k))
        if k<r:assert len(shifts)==comb(k+d-1,d-1)
        sh=[x for x in shifts if x<lim]
        for s,nxt in zip(sh,sh[1:]+[lim]):
            for u in range(s,nxt):
                pred[k*M+u]=k*(h*m+M)+u+m*(u-s)
            if k==r-1 and nxt-1>=delta:
                witness.append(k*M+nxt-1)
    assert pred==dist, (m,d,r,next((a,p,z) for a,(p,z) in enumerate(zip(pred,dist)) if p!=z))
    pf=[a for a in range(m) if all(dist[(a+x)%m]<dist[a]+x for x in [c]+G)]
    assert set(witness)<=set(pf), (m,d,r,set(witness)-set(pf))
    assert len(witness)>=comb(r+d-2,d-1)-(r//2), (m,d,r,delta,len(witness))
    return r,len(pf),len(witness)
if __name__=='__main__':
    n=0
    for d in range(2,7):
        a=16*2**d
        for m in list(range(a,a+min(300,a)))+[16*r**d+z for r in range(2,6) for z in range(0,r) if 16*r**d+z<20000]:
            ans=instance(m,d);n+=1
            if m==a:print(d,m,ans)
    print('PASS',n,'instances')
