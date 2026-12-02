from itertools import product
from random import Random

def check(ns, us, cs, d, k):
    n=sum(ns); bounds=[k*u for u in us]; blocks=[]; s=0
    for z in ns:
        blocks.append(tuple(range(s,s+z))); s+=z
    gs=[a for a in product(*(range(b+1) for b in bounds))
        if sum(a)==k*d and all(sum(a[j] for j in block)<=k*c
                               for block,c in zip(blocks,cs))]
    assert gs
    gset=set(gs); best=0
    for a in gs:
        cnt=0
        for i in range(n):
            for j in range(i+1,n):
                if a[j]>0:
                    b=list(a); b[i]+=1; b[j]-=1
                    if tuple(b) in gset:
                        cnt+=1; break
        best=max(best,cnt)
    depth=n-best-1
    U=[sum(us[j] for j in block) for block in blocks]
    target=max(0,k*d-1-sum(min(k*u-z,k*c-1) for u,z,c in zip(U,ns,cs)))
    assert depth==target,(ns,us,cs,d,k,depth,target)
    return len(gs)

if __name__=="__main__":
    r=Random(46); total=0
    for _ in range(250):
        n=r.randrange(1,7); nblocks=r.randrange(1,n+1)
        cuts=sorted(r.sample(range(1,n),nblocks-1))
        ns=tuple(b-a for a,b in zip([0]+cuts,cuts+[n]))
        us=tuple(r.randint(1,2) for _ in range(n))
        U=[]; s=0
        for z in ns:
            U.append(sum(us[s:s+z])); s+=z
        cs=tuple(r.randint(1,u) for u in U)
        d=r.randint(1,sum(cs)); k=r.randint(1,3)
        total+=check(ns,us,cs,d,k)
    print("PASS 250 random cases,",total,"generators checked")
