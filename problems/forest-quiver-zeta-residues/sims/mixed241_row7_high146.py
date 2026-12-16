#!/usr/bin/env python3
"""Exact high-support row-7 exclusion; imports the earlier signed interval checker."""
from collections import Counter
from itertools import product
import json
import mixed241_agent146 as q
M,A,N=q.M,q.A,q.N
BITS=list(product(range(2),repeat=3))

def terms(y,z,bits):
    def arm(w,i):
        u=-A if i else -M-w-A;s=1 if i else -1
        return ((0,0,s),(u,u,-s))
    def leaf(w):
        e=-M-w;return ((0,0,1),(e,e,-1))
    t=Counter()
    for ax,ay,az,lx,ly in product(arm(121,bits[0]),arm(y,bits[1]),arm(z,bits[2]),leaf(121-y-z),leaf(121)):
        x=2*M-1+ax[0]+lx[0];v=2*M-1+ay[0]+ly[0];w=-1+az[0]
        e=ax[1]+ay[1]+az[1]+lx[1]+ly[1];c=ax[2]*ay[2]*az[2]*lx[2]*ly[2]
        ds=[x,v,x+v+w];assert all(ds)
        for d in ds:
            if d<0:e-=d;c=-c
        t[e,tuple(sorted(map(abs,ds)))]+=c
    return {k:v for k,v in t.items() if v}

def bounds(p):
    R={};L={};U={};mass={}
    for w in range(1,122):
        base=q.div(q.sub(p[M+w+A],q.ONE),q.sub(p[A],q.ONE))
        r={s:q.div(q.sub(q.ONE,p[-w-s]),q.sub(p[M-s],q.ONE)) for s in range(1,A)}
        assert all(0<a<=b<q.SCALE for a,b in r.values())
        assert [x[0] for x in r.values()]==sorted(x[0] for x in r.values())
        assert [x[1] for x in r.values()]==sorted(x[1] for x in r.values())
        v=base
        for s in range(240,233,-1):v=q.mul(v,r[s])
        R[w]=v[1]
        ss=[s for s in range(1,A) if s!=121];low=high=q.mul(base,r[121])
        for k in range(1,10):
            if k>1:low=q.mul(low,r[ss[k-2]]);high=q.mul(high,r[ss[-(k-1)]])
            L[w,k]=0 if k>=8 else low[0];U[w,k]=high[1]
            lo=(k-1)*w+121+sum(ss[:k-1]);hi=(k-1)*w+121+(sum(ss[-(k-1):]) if k>1 else 0)
            if k>=8:hi=239*w+sum(range(1,241))
            mass[w,k]=(lo,hi)
    return R,L,U,mass

def evaluate(C,ix,iy,iz):
    ret=(0,0)
    for c,b in zip(C,BITS):
        for bit,t in zip(b,(ix,iy,iz)):
            if bit:c=q.mul(c,t)
        ret=q.add(ret,c)
    return ret

def possible(y,z,ky,kz,mass):
    pl,pu=mass[y,ky];ql,qu=mass[z,kz]
    return (max(pl,ql-363-y)<=min(pu,qu-363-y,725-y),ql<=1089<=qu and pu>=727-y,pl<=726-y<=pu and qu>=1090)

def decode(y,z,S,V):
    Y=sum(y+s for s in S);(va,qa),(vb,qb),(vc,qc),(vd,qd)=V[4],V[6],V[5],V[7]
    assert vb-Y<va and vc<vd-Y
    vn,qn,pn=q.add_series(va,q.prod(qa,[241]),vb-Y,q.prod(qb,[y+s for s in S]))
    ve,qe,pe=q.add_series(vc,q.prod(qc,[241]),vd-Y,q.prod(qd,[y+s for s in S]))
    K=ve-vn;Q=K-z
    assert K==Y+363+z and Q<1089 and 1118-Q>=z+241
    assert min(pn,pe)>=z+241
    return q.decode(q.prod(qn,[241]),qe,z,K)[0]

def run():
    p,inv=q.prep();R,L,U,mass=bounds(p);ct=Counter();dec=Counter();pairs=set();n=0
    for y in range(1,120):
      for z in range(1,121-y):
        ts=[terms(y,z,b) for b in BITS];V=[q.norm(t) for t in ts]
        assert [x[0] for x in V]==[-4111-y-z,-3869,-4232-z,-3869,-4111,-3869+y+z,-4232+y,-3143+y+z]
        C=[q.realcoef(t,p,inv) for t in ts];ix=(-R[121],R[121]);ks=set()
        for ky in range(1,10):
          for kz in range(1,10):
            cases=possible(y,z,ky,kz,mass)
            if not any(cases):continue
            iy=(L[y,ky],U[y,ky]) if ky%2==0 else (-U[y,ky],-L[y,ky])
            iz=(L[z,kz],U[z,kz]) if kz%2==0 else (-U[z,kz],-L[z,kz])
            a,b=evaluate(C,ix,iy,iz)
            if a<=0<=b:
                for j,test in enumerate(cases):
                    if test:
                        ct[ky,kz,j]+=1
                        assert j==0 and (ky==1 and y==118 and z<=2 or ky==2 and y<=11 and z>=109)
                        ks.add(ky)
        for ky in sorted(ks):
            pairs.add((y,z,ky))
            sets=[(121,)] if ky==1 else [(121,s) for s in range(1,A) if s!=121]
            for S in sets:
                ans=decode(y,z,S,V);assert ans!='candidate',(y,z,S)
                dec[ans]+=1
        n+=1
    print(json.dumps({'pairs':n,'class_counts':[[list(k),v] for k,v in sorted(ct.items())],'weight_short_classes':len(pairs),'decodes':dict(dec),'total_decodes':sum(dec.values())},sort_keys=True))
if __name__=='__main__':run()
