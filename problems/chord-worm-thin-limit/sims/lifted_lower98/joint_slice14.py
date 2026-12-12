#!/usr/bin/env python3
"""Correlated robust chord-gap cuts. Exact Fraction verification; SciPy proposes.
A cut retains a common vertical endpoint pair across two horizontal slices.
"""
from fractions import Fraction as F
from itertools import product,combinations
from functools import lru_cache
import json,sys
from pathlib import Path
from vertical_slice108 import SliceLP,guaranteed_slices


def corners(box):
    a,b,c,d=box
    return tuple(product((a,b),(c,d)))


def ordinate(p,e):
    t,y=p;u,v=e
    return y+(1-t)*u+t*v


def ratio(g,z,pair,e):
    i,j=pair;ti,_=g[i];tj,_=g[j]
    yi=ordinate(g[i],e);yj=ordinate(g[j],e)
    if i==j:
        assert yi==z
        return ti,F(1)
    assert yi<=z<=yj and yi<yj
    return ti*(yj-yi)+(tj-ti)*(z-yi),yj-yi


def bracket(g,z,pair,box):
    i,j=pair
    for e in corners(box):
        yi=ordinate(g[i],e);yj=ordinate(g[j],e)
        if i==j:
            if yi!=z:return False
        elif not (yi<=z<=yj and yi<yj):return False
    return True


def quad_nonnegative(q0,qm,q1):
    # q(s)=a*s^2+b*s+c for 0<=s<=1
    if q0<0 or q1<0:return False
    a=2*(q0+q1-2*qm);b=q1-q0-a
    return not(a>0 and -2*a<b<0) or 4*a*q0>=b*b


def certify_gap(g,z,w,p,q,box,r):
    if not(bracket(g,z,p,box) and bracket(g,w,q,box)):return False
    a,b,c,d=box
    def value(e):
        n,D=ratio(g,z,p,e);m,E=ratio(g,w,q,e)
        return r*D*E-n*E+m*D
    for e,f in (((a,c),(a,d)),((b,c),(b,d)),((a,c),(b,c)),((a,d),(b,d))):
        h=tuple((u+v)/2 for u,v in zip(e,f))
        if not quad_nonnegative(value(e),value(h),value(f)):return False
    return True


def grid(box,k):
    a,b,c,d=box
    M=2**k
    for i,j in product(range(M),repeat=2):
        yield (a+(b-a)*i/M,a+(b-a)*(i+1)/M,c+(d-c)*j/M,c+(d-c)*(j+1)/M)


def gap_bound(g,z,w,p,q,box):
    """Produce an upper bound (exact corners if attained, otherwise rational bisection)."""
    xx=[];yy=[]
    for e in corners(box):
        n,D=ratio(g,z,p,e);m,E=ratio(g,w,q,e)
        xx.append(n/D);yy.append(m/E)
    lo=max(x-y for x,y in zip(xx,yy));hi=max(xx)-min(yy)
    if certify_gap(g,z,w,p,q,box,lo):return lo
    assert certify_gap(g,z,w,p,q,box,hi)
    # Upper bound to within 10^-7 (actual value need not be rational).
    while hi-lo>F(1,10**7):
        mid=(hi+lo)/2
        if certify_gap(g,z,w,p,q,box,mid):hi=mid
        else:lo=mid
    return hi


@lru_cache(maxsize=100000)
def options(g,z,box,side):
    # Choose the guaranteed chord with best individual range and a second
    # candidate with best center offset. No proof depends on these heuristics.
    es=corners(box);ts=[p[0] for p in g]
    ys=[tuple(ordinate(p,e) for p in g) for e in es]
    low=[min(v) for v in zip(*ys)];high=[max(v) for v in zip(*ys)]
    out=[]
    for i,j in product(range(len(ts)),repeat=2):
        if i==j:
            if low[i]==high[i]==z:out.append((ts[i],ts[i],(i,j)))
        elif high[i]<=z<=low[j] and all(y[i]<y[j] for y in ys):
            v=[ts[i]+(ts[j]-ts[i])*(z-y[i])/(y[j]-y[i]) for y in ys]
            out.append((min(v),max(v),(i,j)))
    if not out:return ()
    key=lambda x:(x[1],x[0],x[2]) if side==0 else (-x[0],-x[1],x[2])
    return tuple(x[2] for x in sorted(out,key=key)[:3])


def make_cut(g,z,w,box,k):
    rec=[];r=None
    for b in grid(box,k):
        ps=options(g,z,b,0);qs=options(g,w,b,1)
        if not ps or not qs:return None
        # First choose pair on corner gaps; exact bound checked below.
        best=None
        for p,q in product(ps,qs):
            cs=[];ds=[]
            for e in corners(b):
                n,D=ratio(g,z,p,e);m,E=ratio(g,w,q,e)
                cs.append(n/D);ds.append(m/E)
            item=(max(x-y for x,y in zip(cs,ds)),max(cs)-min(ds),p,q)
            if best is None or item<best:best=item
        p,q=best[2:];v=gap_bound(g,z,w,p,q,b)
        r=v if r is None else max(r,v)
        rec.append([list(p),list(q)])
    # Round upwards to a compact rational. Proof checks the rounded value.
    Q=10**8;r=F(-((-r*Q)//1),Q)
    assert all(certify_gap(g,z,w,p,q,b,r) for b,(p,q) in zip(grid(box,k),rec))
    return r,rec


def add_cut(lp,record):
    gi,zi,wi,k,r,ps=record
    assert type(gi) is int and 0<=gi<len(lp.graphs)
    assert type(zi) is int and type(wi) is int and 0<=zi<len(lp.z) and 0<=wi<len(lp.z)
    assert type(k) is int and 0<=k<=4 and len(ps)==4**k
    r=F(r);g=lp.graphs[gi];z=lp.z[zi];w=lp.z[wi];box=lp.boxes[gi]
    for b,pq in zip(grid(box,k),ps):
        assert len(pq)==2
        for p in pq:assert len(p)==2 and all(type(i) is int and 0<=i<len(g) for i in p)
        assert certify_gap(g,z,w,*pq,b,r)
    lp.rows.append((((zi,F(1)),(len(lp.z)+wi,F(-1))),r))


def instance(d):
    G=[tuple(tuple(map(F,p)) for p in g) for g in d['graphs']]
    for g in G:
        assert g[0]==(0,0) and g[-1]==(1,0)
        assert all(t<u for (t,_),(u,_) in zip(g,g[1:]))
        assert sum((v-y)**2/(u-t) for (t,y),(u,v) in zip(g,g[1:]))<=1
    if 'boxes' in d:B=[tuple(map(F,b)) for b in d['boxes']]
    else:
        r=F(d['radius']);Q=d['endpoint_denominator'];B=[(F(0),)*4]+[tuple(x for v in row for x in (F(v,Q)-r,F(v,Q)+r)) for row in d['endpoint_numerators'][1:]]
    S=[tuple(map(F,b)) for b in d['shifts']];D=F(d.get('spread',str(4*F(d['target'])-1)))
    return SliceLP(G,B,S,D)


def sample_gap(lp,M=5):
    """Float proposal only: sampled max of exact hull offset gaps."""
    import numpy as np
    z=np.array(lp.z,float);out=[]
    for g,box in zip(lp.graphs,lp.boxes):
        xy=np.array(g,float);t=xy[:,0];f=xy[:,1];a,b,c,d=map(float,box)
        maxgap=np.full((len(z),len(z)),-np.inf);valid=np.ones(len(z),bool)
        for u,v in product(np.linspace(a,b,M),np.linspace(c,d,M)):
            y=f+(1-t)*u+t*v
            lo=np.full(len(z),np.inf);hi=np.full(len(z),-np.inf)
            for i,j in combinations(range(len(t)),2):
                if abs(y[j]-y[i])<1e-13:
                    hit=abs(z-y[i])<1e-12
                    lo[hit]=np.minimum(lo[hit],min(t[i],t[j]));hi[hit]=np.maximum(hi[hit],max(t[i],t[j]))
                else:
                    h=(z-y[i])/(y[j]-y[i]);hit=(h>=-1e-12)&(h<=1+1e-12)
                    q=t[i]+(t[j]-t[i])*h[hit];lo[hit]=np.minimum(lo[hit],q);hi[hit]=np.maximum(hi[hit],q)
            valid &= np.isfinite(lo)&np.isfinite(hi)
            with np.errstate(invalid='ignore'):maxgap=np.maximum(maxgap,lo[:,None]-hi[None,:])
        maxgap[~valid,:]=np.inf;maxgap[:,~valid]=np.inf;out.append(maxgap)
    return out


def envelope(z,y,upper=False):
    p=[]
    for i in range(len(z)):
        while len(p)>1:
            j,k=p[-2:];s=(y[k]-y[j])*(z[i]-z[k]);t=(y[i]-y[k])*(z[k]-z[j]);
            if s<=t if not upper else s>=t:break
            p.pop()
        p.append(i)
    v=[None]*len(z)
    for j,k in zip(p,p[1:]):
        for i in range(j,k+1):v[i]=y[j]+(y[k]-y[j])*(z[i]-z[j])/(z[k]-z[j])
    return v

def exact_primal(lp,seed):
    Q=10**9;N=len(lp.z);D=lp.D
    assert len(seed)==lp.n and all(type(t) is int for t in seed)
    x=[F(t,Q) for t in seed]
    r=max(-D,max(a-D for a,b in lp.shifts),min(F(0),min(b for a,b in lp.shifts),x[-1]));L=x[:N];U=x[N:2*N]
    gs=[guaranteed_slices(g,b,lp.z) for g,b in zip(lp.graphs,lp.boxes)]
    for d,(a,b) in zip(gs,lp.shifts):
        lo=max([a,r]+[L[i]-d[z][1] for i,z in enumerate(lp.z) if z in d]);hi=min([b,r+D]+[U[i]-d[z][0] for i,z in enumerate(lp.z) if z in d])
        s=min(b,r+D,max(a,r,(lo+hi)/2));assert a<=s<=b and r<=s<=r+D
        for i,z in enumerate(lp.z):
            if z in d:L[i]=min(L[i],s+d[z][1]);U[i]=max(U[i],s+d[z][0])
    L=[max(-D,min(1+D,l,u)) for l,u in zip(L,U)];U=[max(-D,min(1+D,u)) for u in U]
    L=envelope(lp.z,L);U=envelope(lp.z,U,True);x=L+U+[r]
    assert all(a<=v<=b for v,(a,b) in zip(x,lp.bounds));assert all(sum(v*x[j] for j,v in d)<=b for d,b in lp.rows)
    return sum(a*b for a,b in zip(lp.c,x)),x


def propose(d,rounds=10,limit=20):
    import numpy as np,time
    lp=instance(d);N=len(lp.z);base=len(lp.rows);R,b,w=lp.solve();assert R.success
    print('BASE',N,base,float(b),flush=True);seed=[int(round(t*10**9)) for t in R.x];upper,_=exact_primal(lp,seed)
    estimates=sample_gap(lp);records=[];tested=set();t0=time.monotonic()
    for it in range(rounds):
        gap=R.x[:N,None]-R.x[None,N:2*N]
        scores=[]
        for gi,M in enumerate(estimates):
            D=gap-M
            for i,j in zip(*np.where(D>1e-7)):
                if (gi,int(i),int(j)) not in tested:scores.append((float(D[i,j]),gi,int(i),int(j)))
        scores.sort(reverse=True);n=0
        for score,gi,i,j in scores:
            tested.add((gi,i,j));g=lp.graphs[gi];box=lp.boxes[gi];z=lp.z[i];v=lp.z[j]
            if not(options(g,z,box,0) and options(g,v,box,1)):continue
            for k in range(3):
                q=make_cut(g,z,v,box,k)
                if q is None:continue
                r,ps=q
                if gap[i,j]>float(r)+1e-7:
                    rec=[gi,i,j,k,str(r),ps];add_cut(lp,rec);records.append(rec);n+=1;break
            if n>=limit:break
        if not n:break
        R,b,w=lp.solve();assert R.success
        print('ROUND',it,'cuts',n,'bound',float(b),'t',round(time.monotonic()-t0,2),flush=True)
    # Remove inactive added cuts and remap the final literal dual.
    keep={i-base for i,v in w if i>=base};remap={j:base+i for i,j in enumerate(sorted(keep))}
    Q=10**10
    return dict(cuts=[records[j] for j in sorted(keep)],weights=[[i if i<base else remap[i-base],int(v*Q)] for i,v in w],Q=Q,bound=str(b),levels=N,base_rows=base,primal_seed=seed,base_upper=str(upper))


def verify(d):
    lp=instance(d);assert len(lp.z)==d['levels'] and len(lp.rows)==d['base_rows']
    upper,_=exact_primal(lp,d['primal_seed']);assert upper==F(d['base_upper'])
    for record in d['cuts']:add_cut(lp,record)
    weights=d['weights'] if 'Q' not in d else [(i,F(w,d['Q'])) for i,w in d['weights']]
    b=lp.dual(weights);assert b==F(d['bound']) and b>upper
    print('PASS',len(lp.z),len(d['cuts']),len(weights),'baseline upper',float(upper),'coupled lower',float(b),'exact',b)

if __name__=='__main__':
    d=json.load(open(sys.argv[2]))
    if 'graphs' not in d:
        base=json.loads(Path(__file__).with_name('vertical_slice108_fixture.json').read_text())
        d={**base,**d}
    if sys.argv[1]=='generate':
        d=propose(d);json.dump(d,open(sys.argv[3],'w'),separators=(',',':'))
    elif sys.argv[1]=='verify':verify(d)
    else:raise SystemExit('generate INPUT OUTPUT or verify CERTIFICATE')
