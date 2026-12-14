#!/usr/bin/env python3
"""Exact replay of feature/anchor weighted packing, no optimizer or float."""
from collections import Counter
from functools import lru_cache
from itertools import permutations
from pathlib import Path
import base64,gzip,json,hashlib
import numpy as np

@lru_cache(None)
def parts(n,m,lo=0):
    if m==0:return ((),) if n==0 else ()
    if m==1:return ((n,),) if n>=lo else ()
    return tuple((x,)+s for x in range(lo,n//m+1) for s in parts(n-x,m-1,x))
@lru_cache(None)
def grp(t,q,minimum=0):
    return tuple((x,)+s for x in range(minimum,t+1) for s in parts(t-x,q-1))
def groups(n,m,b,k):
    p=m-b;a=n-m;K=b+k
    return [(name,num,[x+y for x in grp(n-mark,p,cmin) for y in grp(mark,b,dmin)])
            for name,num,mark,cmin,dmin in [('A0',a-k,0,0,0),('A1',k,K,0,0),('B0',p,0,m,0),('B1',b,K,p,b)] if num]
def canonical(x,blocks):
    y=list(x)
    for inds in blocks:
        for i,v in zip(inds,sorted(x[j] for j in inds)):y[i]=v
    return tuple(y)
def expand(x,blocks):
    out=[tuple(x)]
    for inds in blocks:
        new=[]
        for row in out:
            for vv in set(permutations(row[i] for i in inds)):
                r=list(row)
                for i,v in zip(inds,vv):r[i]=v
                new.append(tuple(r))
        out=new
    assert len(out)==len(set(out))
    return out

def weights(ws,blocks,t,m):
    d={}
    for u,v in ws:
        u=tuple(u);assert len(u)==m and min(u)>=0 and sum(u)==t and v>0 and isinstance(v,int)
        assert canonical(u,blocks)==u
        for x in expand(u,blocks):
            assert x not in d;d[x]=v
    # int64 arithmetic is exact: all intermediate sums bounded by total charge, below 2^50.
    assert sum(d.values())<2**50
    return np.array(list(d),dtype=np.int64).reshape(-1,m),np.array(list(d.values()),dtype=np.int64),sum(d.values())

def charge(hs,U,w):
    # Chunk to limit memory. All dot products are nonnegative and <= sum(w).
    out=[]
    for i in range(0,len(hs),256):
        a=np.array(hs[i:i+256],dtype=np.int64)
        out.extend(int(x) for x in np.all(a[:,None,:]>=U[None,:,:],axis=2)@w)
    return out

def minov(x,y,p):
    return min(x[0],y[0])+min(x[p],y[p])+sum(min(u,v)for u,v in zip(x[1:p],reversed(y[1:p])))+sum(min(u,v)for u,v in zip(x[p+1:],reversed(y[p+1:])))

def check_hall(cert,gs):
    n,m,k,h,Wclaimed,Dclaimed,ws,ys=cert;h=tuple(h);p=m-1;a=n-m;t=n//2+1;R=n//2
    assert (n,m,k)==(19,6,4) and h in next(g for name,s,g in gs if name=='B1')
    blocks=[(0,),(p,)]+[tuple(i for i in range(1,p) if h[i]==x) for x in sorted(set(h[1:p]))]
    full=[(0,),(p,),tuple(range(1,p))]
    U,w,W=weights(ws,blocks,t,m);D=charge([h],U,w)[0]
    mixed=list(h[:p]);mixed[0]-=p;assert min(mixed)>=0 and sum(mixed)==a-k
    yd={}
    for mask,v in ys:
        mask=tuple(mask);assert len(mask)==m and all(x in [0,1]for x in mask) and mask[-1]==0 and any(mask) and v>0 and isinstance(v,int)
        assert canonical(mask,blocks)==mask
        for q in expand(mask,blocks):
            assert q not in yd;yd[q]=v
            W+=v*(a-k-sum(x*y for x,y in zip(q,mixed)))
    assert W<2**50
    for name,num,g in gs:
        if name=='B1':continue
        G=sorted(set(canonical(x,blocks) for u in g for x in expand(u,full) if sum(min(y,z)for y,z in zip(x,h))<=R));assert G
        v=charge(G,U,w)
        if name=='A0':v=[c+sum(y for mask,y in yd.items()if not any(x[i] and mask[i]for i in range(p)))for x,c in zip(G,v)]
        D+=num*min(v)
    assert W==Wclaimed and D==Dclaimed and D>W, (h,D,W)
    return D-W

def main():
    raw=gzip.decompress(base64.b64decode(Path(__file__).with_name('stable-and-six67.b64').read_bytes()));assert hashlib.sha256(raw).hexdigest()=='60f5cae4d3d1fa7940e00c76439a08a06d6abe8afbee9e98715206958821cb5d'
    data,hall=json.loads(raw);assert {tuple(x[:3])for x in data}=={(n,6,b)for n in (19,21,23)for b in range(1,6)} and len(data)==15
    hd={tuple(x[3]):x for x in hall};assert len(hd)==len(hall)==14
    counts=Counter();used=set();mingap=10**100
    for n,m,b,ws in data:
        p=m-b;R=n//2;t=R+1
        blocks=[(0,),tuple(range(1,p)),(p,),tuple(range(p+1,m))];blocks=[x for x in blocks if x]
        allgroups={k:groups(n,m,b,k) for k in range(n-m+1)}
        H=sorted(set(x for gs in allgroups.values() for _,_,g in gs for x in g));ind={h:i for i,h in enumerate(H)}
        ch=[];W=[]
        for w in ws:
            U,v,tot=weights(w,blocks,t,m);ch.append(charge(H,U,v));W.append(tot)
        C=np.array(ch,dtype=np.int64)
        for k,gs in allgroups.items():
            D=sum(num*C[:,[ind[x]for x in g]].min(axis=1) for _,num,g in gs)
            gap=max(int(d)-w for d,w in zip(D,W))
            if gap>0:
                counts['direct']+=1;mingap=min(mingap,gap);continue
            assert (n,m,b,k) in [(19,6,1,3),(19,6,1,4)],(n,m,b,k,gap)
            for h in next(g for name,_,g in gs if name=='B1'):
                D=C[:,ind[h]].copy();empty=False
                for name,num,g in gs:
                    if name=='B1':num-=1
                    if not num:continue
                    G=[ind[x]for x in g if minov(x,h,p)<=R]
                    if not G:empty=True;break
                    D+=num*C[:,G].min(axis=1)
                if empty:counts['empty']+=1;continue
                gap=max(int(d)-w for d,w in zip(D,W))
                if gap>0:counts['anchor']+=1;mingap=min(mingap,gap);continue
                assert k==4 and h in hd and h not in used,(k,h,gap)
                mingap=min(mingap,check_hall(hd[h],gs));counts['hall']+=1;used.add(h)
            counts['anchored_profiles']+=1
        print(n,m,b,'checked all',n-m+1,'profiles',flush=True)
    assert used==set(hd)
    assert counts['direct']+counts['anchored_profiles']==240
    print('PASS',dict(counts),'min positive gap',mingap)
if __name__=='__main__':main()
