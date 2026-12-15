#!/usr/bin/env python3
"""Exact deadline checks for category/count partial tangent projections."""
from itertools import product
import sys
def types(k,q):
    N=3*k+1
    assert 2<=q<=N
    return [(c,p) for c in range(4) for p in range(max(c.bit_count(),k-(N-q)),min(k,c.bit_count()+q-2)+1)]
def row_patterns(k,q):
    ts=types(k,q)
    out=[t for t in ts if t[0]==0]
    star=[t for t in ts if t[0]!=0]
    for e in out:
        if 3*e[1]<=q: yield ((e,3),)
        for s in star:
            if 2*e[1]+s[1]<=q: yield ((e,2),(s,1))
            if s[0]==2 and e[1]+2*s[1]<=q: yield ((e,1),(s,2))
        for a in star:
            if a[0]!=1: continue
            for b in star:
                if b[0]==2 and e[1]+a[1]+b[1]<=q: yield ((e,1),(a,1),(b,1))
def legal(q,row,slots):
    if slots[0]==3: return True
    s=q-sum(t[1]*m for t,m in row)
    assert s>=0 and all(0<=j<=2 for j in slots)
    return sum(m for (_,m),j in zip(row,slots) if j==0)<=s+1 and sum(m for (_,m),j in zip(row,slots) if j<=1)<=s+2
def verify(k,q,profile):
    ts=types(k,q)
    assert set(ts)==set(profile)
    assert all(0<=profile[t]<= (3 if t[0]==0 else 2) for t in ts)
    nr=0
    for row in row_patterns(k,q):
        assert legal(q,row,[profile[t] for t,m in row]), (k,q,row,profile)
        nr+=1
    return nr
def optimize(k,q,scores,limit=3):
    import numpy as np
    from scipy.optimize import milp, Bounds, LinearConstraint
    from scipy.sparse import coo_matrix
    ts=types(k,q)
    keys=[(t,j) for t in ts for j in range(4 if t[0]==0 else 3)]
    ids={key:i for i,key in enumerate(keys)}
    cost=np.array([scores.get((t,j),0) for t,j in keys],dtype=np.float64)
    ri=[];ci=[];lo=[];hi=[]
    def add(inds,l,h):
        ri.extend([len(lo)]*len(inds));ci.extend(inds);lo.append(l);hi.append(h)
    for t in ts: add([ids[t,j] for j in range(4 if t[0]==0 else 3)],1,1)
    for row in row_patterns(k,q):
        for sl in product(range(3),repeat=len(row)):
            if not legal(q,row,sl): add([ids[t,j] for (t,m),j in zip(row,sl)],-np.inf,len(row)-1)
    mat=coo_matrix((np.ones(len(ri)),(ri,ci)),shape=(len(lo),len(keys))).tocsc()
    fit=milp(-cost,integrality=np.ones(len(keys)),bounds=Bounds(0,1),constraints=LinearConstraint(mat,lo,hi),options={'time_limit':limit})
    fallback={t:2 for t in ts}
    if fit.x is None: return fallback,0,fit.message
    profile={t:max(range(4 if t[0]==0 else 3),key=lambda j:fit.x[ids[t,j]]) for t in ts}
    try: verify(k,q,profile)
    except AssertionError: return fallback,0,'invalid rounded candidate; fallback'
    return profile,sum(scores.get((t,j),0) for t,j in profile.items()),fit.message
def run(scorefile,outfile,k=8):
    arows={}
    for line in open(scorefile):
        a,c,p,*w=map(int,line.split())
        assert len(w)==3
        for j,v in enumerate(w): arows.setdefault(a,{})[((c,p),j)]=v
    with open(outfile,'w') as f:
        for a,sc in sorted(arows.items()):
            profile,val,msg=optimize(k,a-1,sc)
            nrows=verify(k,a-1,profile)
            old=sum(sc.get((t,0 if t[0]&1 else 1 if t[0]&2 else 2),0) for t in profile)
            latest=sum(sc.get((t,2),0) for t in profile)
            print(a,val,old,latest,nrows,sum(t[0]==0 and j!=3 for t,j in profile.items()),msg,flush=True)
            f.write(str(a)+' '+str(val)+' '+' '.join(str(profile[t]) for t in types(k,a-1))+'\n')
def checkfile(path,k=8):
    nrows=0
    seen=set()
    for line in open(path):
        a,score,*slots=map(int,line.split())
        assert a not in seen;seen.add(a)
        ts=types(k,a-1)
        assert len(slots)==len(ts)
        nrows+=verify(k,a-1,dict(zip(ts,slots)))
    assert seen==set(range(3,3*k+3))
    print('EXACT profiles',len(seen),'checked tight patterns',nrows)
if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='--check':checkfile(sys.argv[2])
    else:run(*sys.argv[1:])
