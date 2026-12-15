#!/usr/bin/env python3
"""Complete long-count refinement of the four sparse mass-240 residual cores.
All pruning uses exact integer arithmetic or outward dyadic bounds.
A budget exhaustion, undecoded partial, or retained pair is a failure, never an exclusion.
"""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'near240-agent22'))
from closure240 import *
from math import comb

def boxes(v,Y,Z):
    """Cover every point at which the minimum of the four valuations is repeated."""
    a,b,c,d=v;l,h=Y;r,s=Z
    out=[]
    def put(y,z,tag):
        y=(max(y[0],l),min(y[1],h));z=(max(z[0],r),min(z[1],s))
        if y[0]<=y[1] and z[0]<=z[1]:out.append((y,z,tag))
    put((l,min(h,c-a,d-b)),(b-a,b-a),'AB')
    put((c-a,c-a),(r,min(s,b-a,d-c)),'AC')
    D=d-a;hh=min(h,c-a);ss=min(s,b-a)
    ll=max(l,D-ss);hh=min(hh,D-r)
    if ll<=hh:put((ll,hh),(D-hh,D-ll),'AD')
    delta=b-c;ll=max(l,r-delta,b-a-delta);hh=min(h,s-delta,d-b)
    if ll<=hh:put((ll,hh),(ll+delta,hh+delta),'BC')
    put((d-b,d-b),(max(r,b-a,b-c+d-b),s),'BD')
    put((max(l,c-a,c-b+d-c),h),(d-c,d-c),'CD')
    assert bool(out)==can_tie(v,Y,Z),(v,Y,Z,out)
    return out

@lru_cache(None)
def legal(w):
    # Fine P=5 has no counted internal cut; in P=6 the max prefix121
    # consumes the unique possible internal cut. A light prefix 242-w is forbidden.
    return tuple(s for s in OTH if s!=242-w)

def bounded(w,k,L):
    """Monotonicity and log-concavity: fixed mandatory prefix, Jensen on others.
    For 8/9 retain only k-1 of the optional factors, all omitted factors <1.
    """
    t,rr=FACT[w];fixed=imul(t,rr[121]);choices=legal(w);n=k-1
    H=L[1]-121-k*w
    if sum(choices[:n])>H:return None
    original,_=cr(w,k)
    if not n:return original
    p=min(A-1,(H+n-1)//n)
    hi=up(fixed[1],*([rr[p][1]]*n))
    if k%2:return max(original[0],-hi),original[1]
    return original[0],min(original[1],hi)

def meet(a,b):
    if a is None or b is None:return None
    x=(max(a[0],b[0]),min(a[1],b[1]))
    return x if x[0]<=x[1] else None

def isolate(cs,Y,Z):
    # F=(c0+c1*z)+(c2+c3*z)*y; repeat after restricting y.
    if Y is None or Z is None:return None
    if Y[0]>Y[1] or Z[0]>Z[1]:return None
    for _ in range(2):
        a=iadd(cs[0],imul(cs[1],Z));b=iadd(cs[2],imul(cs[3],Z))
        if not has0(b):
            Y=meet(Y,idiv(iscale(a,-1),b))
            if Y is None:return None
        a=iadd(cs[0],imul(cs[2],Y));b=iadd(cs[1],imul(cs[3],Y))
        if not has0(b):
            Z=meet(Z,idiv(iscale(a,-1),b))
            if Z is None:return None
    return (Y,Z) if has0(corners(cs,Y,Z)) else None

def variants(w,k,L):
    ch=legal(w)
    ks=[k] if k<=K else range(k,len(ch)+2,2)
    for kk in ks:
        n=kk-1;lo=L[0]-121-kk*w;hi=L[1]-121-kk*w
        if n>len(ch) or sum(ch[:n])>hi:break
        if n and sum(ch[-n:])<lo:continue
        if n==0 and not lo<=0<=hi:continue
        yield n,lo,hi

def cost(w,k,L):
    ch=legal(w);ans=0
    for n,lo,hi in variants(w,k,L):
        if not n:ans+=1;continue
        largest=hi-sum(ch[:n-1]);j=bisect_right(ch,largest)
        ans+=comb(j,n) if j>=n else 0
    return ans

class Budget(Exception):pass

def shapes(w,k,L,Y,limit):
    # Y is a signed interval, convert to magnitude.
    if k%2:Y=iscale(Y,-1)
    Y=meet(Y,(0,maxabs(Y)))
    if Y is None:return
    ch=legal(w);t,rr=FACT[w];fixed=imul(t,rr[121])
    prefix=[0]
    for x in ch:prefix.append(prefix[-1]+x)
    size=len(ch);nodes=0
    def rec(start,n,lo,hi,current,S):
        nonlocal nodes
        nodes+=1
        if nodes>limit:raise Budget
        if not n:
            if lo<=0<=hi and meet(current,Y):yield tuple(sorted((121,*S)))
            return
        if start+n>size or prefix[start+n]-prefix[start]>hi or prefix[size]-prefix[size-n]<lo:return
        # The remaining distinct positions have sum <=hi. Their geometric
        # mean factor is <=r(ceil(hi/n)); also each is >=r(ch[start]).
        p=min(ch[-1],(hi+n-1)//n)
        if up(current[1],*([rr[p][1]]*n))<Y[0]:return
        if current[0]*rr[ch[start]][0]**n>Y[1]*P0**n:return
        for i in range(start,size-n+1):
            s=ch[i]
            if prefix[i+n]-prefix[i]>hi:break
            if s+prefix[size]-prefix[size-n+1]<lo:continue
            yield from rec(i+1,n-1,lo-s,hi-s,imul(current,rr[s]),S+(s,))
    for n,lo,hi in variants(w,k,L):
        yield from rec(0,n,lo,hi,fixed,())

def solve(core,limit):
    S=core[0];F=combine(core);tx=arm(121,S);ct=Counter();res=[]
    for y in range(2,118):
      for z in range(2,120-y):
        if 121-y-z<2:continue
        vs,arr=getvs(F,y,z,S);ct['weight_rows']+=1
        if not all(vs):res.append(('coef',y,z));continue
        v=[x[0] for x in vs]
        cs=[iadd(icoef(arr[j]),imul(tx,icoef(arr[j+4]))) for j in range(4)]
        for k,l in product(range(4,10),repeat=2):
          Y,p=cr(y,k);Z,q=cr(z,l)
          if not can_tie(v,p,q) or not has0(corners(cs,Y,Z)):continue
          ct['old_long']+=1
          bad=False
          for P,Q,tag in boxes(v,p,q):
            Y1=bounded(y,k,P);Z1=bounded(z,l,Q)
            pair=isolate(cs,Y1,Z1)
            if pair is None:ct['real_box']+=1;continue
            Y1,Z1=pair;ct['surviving_box']+=1
            side=int(cost(y,k,P)>cost(z,l,Q))
            w,u,kk,ll,LL,UU,YY,ZZ=(y,z,k,l,P,Q,Y1,Z1) if not side else (z,y,l,k,Q,P,Z1,Y1)
            try:
              for U in shapes(w,kk,LL,YY,limit):
                ct['shapes']+=1;LU=sum(w+s for s in U)
                if not can_tie(v,(LU,LU) if not side else P,Q if not side else (LU,LU)):continue
                t=arm(w,U)
                if not has0(corners(cs,t,ZZ) if not side else corners(cs,ZZ,t)):continue
                why,T=reconstruct(vs,w,u,U,side,ll);ct[why]+=1
                if why=='decoded':
                    if 242-u in T or not UU[0]<=sum(u+s for s in T)<=UU[1]:continue
                    tt=arm(u,T)
                    if not has0(corners(cs,t,tt) if not side else corners(cs,tt,t)):continue
                    res.append(('pair',y,z,k,l,tag,side,U,T));bad=True
                elif why=='partial':
                    if UU[0]<=T[0]<=UU[1]:
                        res.append((why,y,z,k,l,tag,side,U,T));bad=True
                elif why=='unknown':
                    res.append((why,y,z,k,l,tag,side,U,T));bad=True
            except Budget:
                ct['budget']+=1;res.append(('budget',y,z,k,l,tag,P,Q,side,cost(w,kk,LL)));bad=True
          if bad:ct['unresolved_classes']+=1
    return ct,res
if __name__=='__main__':
    ap=ArgumentParser();ap.add_argument('core',type=int);ap.add_argument('--limit',type=int,default=2000000);a=ap.parse_args()
    base=Path(__file__).resolve().parent.parent/'near240-agent22'
    core=json.load(open(base/'expected-cores.json'))[a.core]
    st=time();ct,res=solve(core,a.limit)
    print('CORE',a.core,'seconds',round(time()-st,2),'counts',dict(ct),'residuals',len(res),'examples',res[:20],flush=True)
    assert ct['old_long']=={2:410,9:183,11:221,28:14}[a.core],ct
    assert not res,(a.core,len(res),res[:10])
