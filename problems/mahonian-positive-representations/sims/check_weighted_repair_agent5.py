"""Literal tests of weighted bad-left rank repair and full-band clipping.
Agent 5, 2026-12-06. All comparisons and weights are exact integers.
"""
from itertools import permutations
from random import Random

def repair(p, K, a=1, b=2):
    n=len(p); r=[]
    for j in range(n):
        loc={i:k for k,i in enumerate(r)}
        lo=max([loc[i]+1 for i in range(j) if p[i]<p[j]]+[0])
        hi=min([loc[i] for i in range(max(0,j-K),j) if p[i]>p[j]]+[j])
        assert lo<=hi
        if b>a:
            while True:
                blockers=[i for i in range(j-1) if p[i]>p[i+1]>p[j] and loc[i+1]<hi<=loc[i]]
                if not blockers:break
                hi=min(loc[i+1] for i in blockers)
                assert lo<=hi
        r.insert(hi,j)
    q=[0]*n
    for k,i in enumerate(r):q[i]=k
    return q

def weight(p,i,j,a=1,b=2):
    if i+1>=j or p[i]<p[i+1] or p[i]<p[j]:return 0
    return a if p[j]<p[i+1] else b

def edges(p,a=1,b=2):
    return [(i,j,weight(p,i,j,a,b)) for i in range(len(p)-2) if p[i]>p[i+1] for j in range(i+2,len(p)) if p[j]<p[i]]

def band_degrees(p,R):
    n=len(p);degree=[0]*n
    for i,j,w in edges(p):
        if j-i<=R:degree[i]+=1;degree[j]+=1
    return degree

def record_chain(p,q,K,D,i,j):
    """Recover the proof's exact record chain for one repaired positive edge.
    Called only when the original degree bound at both endpoints holds."""
    L=K*(D+1);R=D*L
    desc=[t for t in range(len(q)-1) if q[t]>q[t+1]]
    h=max((t for t in desc if t<=i),key=q.__getitem__)
    chain=[h]
    while True:
        cross=next((t for t in desc if h<t<=j-2 and q[t]>q[h]>q[t+1]),None)
        if cross is None:
            s=j
        else:
            s=cross+1
        # No earlier interval crosses the current record threshold.
        # Reconstruct the local-upper ancestry of s in the literal repair.
        path=[s]
        while path[-1]>h:
            x=path[-1]
            v=min((t for t in range(max(0,x-K),x) if p[t]>p[x]),key=q.__getitem__,default=None)
            assert v is not None and q[x]<q[v]<=q[h],(p,q,K,h,s,path,v)
            path.append(v)
        assert s-h<=L,(p,q,K,D,h,s,path)
        if cross is None:
            break
        hnew=max((t for t in desc if t<=cross),key=q.__getitem__)
        assert h<hnew<=h+L and q[hnew]>q[h]
        h=hnew;chain.append(h)
    assert all(t<=j-2 and q[t]>q[j] and p[t]>p[j] for t in chain)
    assert j-chain[-1]<=L
    assert j-i<=R,(p,q,K,D,i,j,chain)
    return chain

def verify(p,K,a=1,b=2,full=False):
    q=repair(p,K,a,b);n=len(p)
    assert sorted(q)==list(range(n))
    for i in range(n):
        for j in range(i+1,n):
            if p[i]<p[j]:assert q[i]<q[j]
            if j-i<=K:assert (q[i]<q[j])==(p[i]<p[j])
            if j>=i+2:assert weight(q,i,j,a,b)<=weight(p,i,j,a,b)
    es=edges(q,a,b);cert=0;clipped=0
    for D in (1,2,3,4,5):
        R=D*K*(D+1);deg=band_degrees(p,R)
        if max(deg,default=0)<D:
            for i,j,w in es:
                record_chain(p,q,K,D,i,j);cert+=1
        if full:
            high={i for i,d in enumerate(deg) if d>=D}
            runs=[];cur=[]
            for i,x in enumerate(p):
                if i in high:
                    if cur:runs.append(cur);cur=[]
                else:cur.append(x)
            if cur:runs.append(cur)
            B=sum(w for i,j,w in edges(p,a,b) if j-i<=R)
            allocated=sum(w for i,j,w in edges(p,a,b) if j-i<=R and (i in high or j in high))
            assert 2*allocated>=min(a,b)*D*len(high)
            rep=0
            for v in runs:
                rq=repair(v,K,a,b)
                assert max(band_degrees(v,R),default=0)<D
                for i,j,w in edges(rq,a,b):record_chain(v,rq,K,D,i,j);cert+=1
                rep+=sum(w for _,_,w in edges(rq,a,b))
            assert B>=allocated+rep
            clipped+=bool(high)
    return cert,clipped

def top_only_obstruction(m):
    p=[v for i in range(m) for v in (4*i+8,4*i+1,4*i+6)]+[0]
    assert len(set(p))==len(p)
    es=edges(p);top=[0]*len(p)
    for i,j,w in es:top[i]+=1
    assert max(top)==3
    q=repair(p,2)
    assert weight(q,0,len(p)-1)==1
    # The impossibility is analytic: every preserving repair must satisfy
    # z<t_(m-1), z<b_(m-1) (distance two), then b_(i+1)<t_i<u_i
    # (both distance two).  Nonincrease forces z<b_i recursively.
    return len(p),max(top),len(p)-1

def main():
    count=cert=clip=0
    for n in range(1,8):
        for p in permutations(range(n)):
            for K in (1,2,3):
                for a,b in ((1,2),(2,1),(3,7)):
                    c,h=verify(p,K,a,b);count+=1;cert+=c;clip+=h
    rng=Random(20261206)
    for t in range(3000):
        n=rng.randrange(12,101);K=rng.randrange(1,6);a,b=rng.choice(((1,2),(2,1),(3,7),(2,2)))
        # Deliberately include sparse, nearly monotone and block-local cases.
        p=list(range(n))
        if t%3==0:rng.shuffle(p)
        elif t%3==1:
            for i in range(0,n,rng.randrange(2,8)):
                v=p[i:i+4];rng.shuffle(v);p[i:i+4]=v
        else:
            for _ in range(rng.randrange(1,8)):
                i=rng.randrange(n);j=rng.randrange(n);p[i],p[j]=p[j],p[i]
        c,h=verify(p,K,a,b,True);count+=1;cert+=c;clip+=h
    for m in (3,10,50,100):top_only_obstruction(m)
    print('PASS',count,'literal repairs;',cert,'record-chain edge certificates;',clip,'nonempty-high clipping cases; 4 top-only obstructions')
if __name__=='__main__':main()
