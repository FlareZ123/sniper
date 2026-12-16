#!/usr/bin/env python3
"""Exhaustive exact parameter-cell certificate; no numerical sampling."""
from fractions import Fraction as F
from math import gcd
from collections import Counter
from argparse import ArgumentParser

def floor(x): return x.numerator//x.denominator
def dedup(poly):
    out=[]
    for x in poly:
        if not out or x!=out[-1]: out.append(x)
    if len(out)>1 and out[0]==out[-1]: out.pop()
    return out

def clip(poly,L):
    if not poly: return []
    A,B,C=L
    def v(x): return A*x[0]+B*x[1]+C
    out=[]
    prev=poly[-1];vp=v(prev)
    for cur in poly:
        vc=v(cur)
        if (vp<0)!=(vc<0):
            s=vp/(vp-vc)
            out.append((prev[0]+s*(cur[0]-prev[0]),prev[1]+s*(cur[1]-prev[1])))
        if vc>=0: out.append(cur)
        prev,vp=cur,vc
    return dedup(out)

def eval_poly(P,x):
    c,a,b,d=P;t,p=x
    return c+a*t+b*p+d*t*p

def bilinear_max(P,poly):
    assert poly
    best=max((eval_poly(P,x),x) for x in poly)
    c,a,b,d=P
    for u,v in zip(poly,poly[1:]+poly[:1]):
        dt,dp=v[0]-u[0],v[1]-u[1]
        qa=d*dt*dp
        qb=a*dt+b*dp+d*(u[0]*dp+u[1]*dt)
        if qa<0:
            lam=-qb/(2*qa)
            if 0<lam<1:
                x=(u[0]+lam*dt,u[1]+lam*dp)
                best=max(best,(eval_poly(P,x),x))
    return best

def dist_table(m,p,n):
    A={(j*p)%m for j in range(n+1)}
    return tuple(min((ell-k)%m for k in A) for ell in range(m))

def phase_slabs(K):
    cuts=sorted({F(i,j) for j in range(1,K+1) for i in range(j+1)})
    for i,lo in enumerate(cuts[:-1]):
        yield lo,lo,lo
        hi=cuts[i+1]
        yield lo,hi,(lo+hi)/2

def region_routes(q,m,p,z,K,phi):
    fl=[floor(k*phi) for k in range(K+1)]
    phases=[k*phi-fl[k] for k in range(K+1)]
    af={F(0):(0,0),F(1):(0,1)}
    for k,s in enumerate(phases): af.setdefault(s,(k,-fl[k]))
    vals=sorted(af)
    ds=[dist_table(m,p,n) for n in range(q)]
    d1=[dist_table(m,p,n+q) for n in range(q)]
    rows=[]
    for s0,s1 in zip(vals,vals[1:]):
        assert s0<s1
        s=(s0+s1)/2
        for n in range(q):
            for ell in range(m):
                choices=[]
                for k in range(K+1):
                    I=int(s<phases[k]);base=fl[k]+I
                    if k==0: d=ds[n][ell]
                    elif k==1: d=d1[n][(ell-z-base)%m]
                    else: d=0
                    choices.append((k,base+d))
                rows.append((n,ell,af[s0],af[s1],choices))
    return fl,rows

def t_intervals(rows,lo,hi):
    cuts={lo,hi}
    for _,_,_,_,choices in rows:
        for i,(k,c) in enumerate(choices):
            for l,b in choices[i+1:]:
                if k!=l:
                    t=F(b-c,k-l)
                    if lo<t<hi: cuts.add(t)
    cuts=sorted(cuts)
    if len(cuts)==1: yield cuts[0],cuts[0],cuts[0]
    for l,r in zip(cuts,cuts[1:]): yield l,r,(l+r)/2

def mean_diameter(q,m,rows,t):
    c=F(1,2);a=b=F(q-1,2*q);d=F(0)
    dom={}
    for n,ell,lo,hi,choices in rows:
        k,C=min(choices,key=lambda v:v[0]*t+v[1])
        L=hi[0]-lo[0];I=hi[1]-lo[1]
        a+=F(k*I,q*m);b+=F(C*L,q*m)
        c+=F(C*I,q*m);d+=F(k*L,q*m)
        A=F(k)+F(n,q);B=F(hi[0])+F(n,q);C=F(C+hi[1])
        if (A,B) not in dom or C>dom[A,B]: dom[A,B]=C
    return (c,a,b,d),[(A,B,C) for (A,B),C in dom.items()]

def prove(q,m,active,verbose=False,ratio=None):
    assert q+2<=m<=2*q+1
    K=7 if active else 2
    R=ratio if ratio is not None else F(2,3)-F(1,6*q*q)
    stats=Counter();worst=None
    for p in range(1,m):
        if gcd(p,m)!=1: continue
        for z in range(m):
            for pl,pr,pm in phase_slabs(K):
                fl,rows=region_routes(q,m,p,z,K,pm)
                if active:
                    tl=min(-F(fl[j],j) for j in range(1,7));tr=F(0)
                    if tl==tr: continue
                else: tl=F(0);tr=F(m)
                for a,b,mid in t_intervals(rows,tl,tr):
                    poly=dedup([(a,pl),(b,pl),(b,pr),(a,pr)])
                    poly=clip(clip(poly,(1,1,0)),(-1,-1,m))
                    if not poly: continue
                    mu,forms=mean_diameter(q,m,rows,mid)
                    stats['rectangles']+=1
                    vals={form:tuple(form[0]*x[0]+form[1]*x[1]+form[2] for x in poly) for form in forms}
                    keep=[]
                    for form,v in vals.items():
                        if any(all(x<=y for x,y in zip(v,w)) and (v!=w or form<other)
                               for other,w in vals.items() if form!=other): continue
                        keep.append(form)
                    assert keep
                    for form in keep:
                        A,B,C=form;part=poly
                        for a1,b1,c1 in keep:
                            part=clip(part,(A-a1,B-b1,C-c1))
                            if not part: break
                        if not part: continue
                        stats['diameter_regions']+=1
                        Q=(mu[0]-R*C,mu[1]-R*A,mu[2]-R*B,mu[3])
                        val,x=bilinear_max(Q,part)
                        rec=(val,p,z,x,pl,pr,mid,form)
                        if worst is None or rec>worst: worst=rec
                        if val>0: raise AssertionError(('positive maximum',q,m,active,rec,mu,part))
            if verbose: print('p,z',p,z,'stats',dict(stats),'worst',worst,flush=True)
    assert worst is not None
    print(f'PASS q={q} m={m} active={active} K={K} R={R} stats={dict(stats)} worst={worst}',flush=True)
    return stats,worst

def witness(m,u,p):
    from heapq import heappush,heappop
    q=2;L=8;a=F(1,4);size=q*m*L
    dist=[10**9]*size;dist[0]=0;heap=[(0,0)]
    steps=[(0,1,1),(1,int(u*L),int(a*L)),(1,int((u+p)*L),int(a*L))]
    while heap:
        d,i=heappop(heap)
        if d!=dist[i]: continue
        n,k=divmod(i,m*L)
        for dn,dk,c in steps:
            j=((n+dn)%q)*m*L+(k+dk)%(m*L)
            if d+c<dist[j]:
                dist[j]=d+c;heappush(heap,(d+c,j))
    mu=F(sum(dist),size*L)+F(1,2*L);D=F(max(dist)+1,L)
    return mu,D,mu/D

def suite():
    for m,R in [(4,F(115,192)),(5,F(51,80))]:
        prove(2,m,False,ratio=min(R,F(5,8)))
        prove(2,m,True,ratio=R)
    for m in range(5,8): prove(3,m,False)
    print("Sharp witnesses:",witness(4,F(3,8),1),witness(5,F(7,8),1))
    assert witness(4,F(3,8),1)==(F(115,128),F(3,2),F(115,192))
    assert witness(5,F(7,8),1)==(F(153,160),F(3,2),F(51,80))

if __name__=='__main__':
    ap=ArgumentParser()
    ap.add_argument('--q',type=int,default=2)
    ap.add_argument('--m',type=int)
    ap.add_argument('--active',action='store_true')
    ap.add_argument('--verbose',action='store_true')
    ap.add_argument('--ratio',type=F)
    ap.add_argument('--suite',action='store_true')
    a=ap.parse_args()
    if a.suite: suite()
    else:
        for m in ([a.m] if a.m else range(a.q+2,2*a.q+2)):
            prove(a.q,m,a.active,a.verbose,a.ratio)
