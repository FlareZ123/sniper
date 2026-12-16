#!/usr/bin/env python3
"""A14 normalized horizontal grid: coupled parameter polygons and exact LP duals."""
from grid14_core import *
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
import time,json,sys

# Domain is [slo,shi] and literal cuts (x,t,sign) imposing sign*(W*x-s-t)<=0.
def clip(P,a,b,c):
    out=[]
    if not P:return out
    for p,q in zip(P,P[1:]+P[:1]):
        u=a*p[0]+b*p[1]-c;v=a*q[0]+b*q[1]-c
        if u<=0:out.append(p)
        if u*v<0:out.append(tuple((v*x-u*y)/(v-u) for x,y in zip(p,q)))
    return list(dict.fromkeys(out))

@lru_cache(maxsize=200000)
def polygon(w,d):
    a,b=w;l,u,cuts=d
    if a>b or l>u:return ()
    P=list(dict.fromkeys([(a,l),(b,l),(b,u),(a,u)]));P=clip(P,-1,1,-1)
    for x,t,sgn in cuts:P=clip(P,sgn*x,-sgn,sgn*t)
    return tuple(P)

@lru_cache(maxsize=200000)
def params(w,d,X):
    P=polygon(w,d)
    if not P:return (),()
    return P,tuple((min(x*q-s for q,s in P),max(x*q-s for q,s in P)) for x in X)

@lru_cache(maxsize=500000)
def extended(k,o,x,w,d,t,upper):
    # Valid concave lower extension of upper hull, convex upper extension of lower hull.
    if 0<=t<=1:return value(k,o,t,upper)
    if x==0 or x==1:raise ValueError('end sample outside graph')
    a,b=w;l,u,_=d
    slopes=chains(k,o)[0 if upper else 1];K0=max(abs(m) for m,c in slopes)
    if t<0:
        v=max(l,a*x);assert v>0
        K=max(K0,M/v if k==0 else 2*M+2*M/v)
        return K*t if upper else -K*t
    v=max(a-1-u,a*(1-x));assert v>0
    K=max(K0,M/v if k==0 else 2*M+2*M/v)
    return -K*(t-1) if upper else K*(t-1)

class PolyModel(Model):
    def __init__(self,w,selected,domains,m=16,extra=(),extension=True):
        self.w=w;self.selected=selected;self.domains=domains;self.m=m;self.extra=extra
        self.X=tuple(sorted(set(grid(m))|set(extra)));n=len(self.X);self.n=n
        self.wi=0;self.li=1;self.ui=1+n;self.H=1+2*n;self.al=self.H+1;self.be=self.H+2
        a,b=w;self.bounds=[w]+[(-M,M)]*(2*n)+[(F(1,2),HCAP),(-HCAP*b,HCAP*b),(-M-HCAP*b,M+HCAP*b)]
        self.rows=[];self.empty=False;self.si=[];self.bi=[];self.zi=[];self.lam=[];self.polys=[];self.ranges=[]
        for (k,o),d in zip(selected,domains):
            P,R=params(w,d,self.X)
            if not P:self.empty=True;return
            self.polys.append(P);self.ranges.append(R)
            sb=(min(s for q,s in P),max(s for q,s in P));self.si.append(len(self.bounds));self.bi.append(len(self.bounds)+1);self.zi.append(len(self.bounds)+2)
            self.bounds.extend([sb,(F(0),F(0)) if k==0 else (-M-2*M*D,M+2*M*D),(F(0),F(0)) if k==0 else (-2*M*b,2*M*b)])
            self.lam.append(tuple(range(len(self.bounds),len(self.bounds)+len(P))))
            self.bounds.extend([(F(0),F(1))]*len(P))
        self.c=[F(0)]*len(self.bounds);self.c[0]=T/(a*b);self.limit=T*(a+b)/(a*b)
        X=self.X
        for i,x in enumerate(X):
            q=((X[i+1]-x) if i+1<n else F(0))+((x-X[i-1]) if i else F(0));q/=2
            self.c[self.li+i]=-q;self.c[self.ui+i]=q
            self.add({self.li+i:1,self.ui+i:-1},-thick(x,b))
            self.add({self.ui+i:1,self.li+i:-1,self.H:-1},0)
            self.add({self.al:x,self.be:1,self.li+i:-1},0)
            self.add({self.ui+i:1,self.al:-x,self.be:-1,self.H:-1},0)
            if 0<i<n-1:
                u=x-X[i-1];v=X[i+1]-x;d={self.li+i:u+v,self.li+i-1:-v,self.li+i+1:-u};self.add(d,0);self.add({j+n:-q for j,q in d.items()},0)
        for i in [1,4,8,12,16,20]:
            a0=F(i,64)
            for j in [16,20,24,28,30]:
                b0=F(j,64)
                if b0<a0:continue
                f=lambda x:x-F(4,3)*x**3;c0=a0*(1-4*a0*a0)/2+f(b0)-f(a0)-(1-4*b0*b0)*b0/2
                self.add({0:a0/2,self.H:(1-4*b0*b0)/2},T-c0)
        self.graphrows=[]
        for j,((k,o),d,P,R,lam) in enumerate(zip(selected,domains,self.polys,self.ranges,self.lam)):
            si,bi,zi=self.si[j],self.bi[j],self.zi[j]
            self.eq({r:1 for r in lam},1)
            self.eq({0:-1,**{r:q for r,(q,s) in zip(lam,P)}},0)
            self.eq({si:-1,**{r:s for r,(q,s) in zip(lam,P)}},0)
            rr=[]
            for i,(x,(l,u)) in enumerate(zip(X,R)):
                if l<0 or u>1:
                    if not extension or x in (0,1) or u<=0 or l>=1:continue
                # Each actual parameter pair admits a common convex decomposition
                # into polygon vertices. Jensen yields both sample inequalities.
                if extension:
                    us=[extended(k,o,x,w,d,q*x-s,True) for q,s in P];ls=[extended(k,o,x,w,d,q*x-s,False) for q,s in P]
                else:
                    us=[value(k,o,q*x-s,True) for q,s in P];ls=[value(k,o,q*x-s,False) for q,s in P]
                rr.append((i,len(self.rows),len(self.rows)+1))
                self.add({bi:1,zi:x,self.ui+i:-1,**{r:v for r,v in zip(lam,us)}},0)
                self.add({bi:-1,zi:-x,self.li+i:1,**{r:-v for r,v in zip(lam,ls)}},0)
            self.graphrows.append(rr)
            for i,(l,p) in enumerate(selected[:j]):
                R=mix(l,p,k,o)
                if R is None:self.empty=True;return
                lo,hi=R;self.add({self.zi[j]:1,self.zi[i]:-1,0:-hi},0);self.add({self.zi[j]:-1,self.zi[i]:1,0:lo},0)
    def eq(self,d,b):self.add(d,b);self.add({i:-x for i,x in d.items()},-b)

# Note: choose only; every exclusion is checked in exact replay.
PROBES=[5,7,11,13,14,15,23,24,25,26,27,28,31,33,38,74]

def candidate_splits(md,R):
    import numpy as np
    W=R.x[0];X=np.array(md.X,float);n=md.n;L=R.x[md.li:md.li+n];U=R.x[md.ui:md.ui+n]
    margin=max(0.,float(md.limit)-R.fun);out=[]
    for j,((k,o),d,P,rs) in enumerate(zip(md.selected,md.domains,md.polys,md.ranges)):
        s,b,z=(R.x[i] for i in (md.si[j],md.bi[j],md.zi[j]));ts=W*X-s
        ii=(ts>=-1e-9)&(ts<=1+1e-9);t=np.clip(ts[ii],0,1);u,l=chains(k,o)
        a=np.array(u,float);v=np.array(l,float);yU=(a[:,0,None]*t+a[:,1,None]).min(0)+b+z*X[ii];yL=(v[:,0,None]*t+v[:,1,None]).max(0)+b+z*X[ii]
        err=np.maximum(yU-U[ii],L[ii]-yL);rowmap={i:(a,b) for i,a,b in md.graphrows[j]}
        knots=sorted(set(x for x,y in H[k][o]));
        for ix,e in zip(np.flatnonzero(ii),err):
            if e<=1e-8:continue
            lo,hi=rs[ix];opts=[t for t in knots if lo<t<hi]
            if not opts:continue
            # Break at the nearest active kink; endpoint crossings get priority.
            q=min(opts,key=lambda q:abs(float(q)-ts[ix]))
            dual=0.
            if ix in rowmap:dual=sum(max(0.,-R.ineqlin.marginals[r]) for r in rowmap[ix])
            # use geometric violation even where the current LP omitted a row.
            score=e*(.01+dual)
            out.append((score,e,j,md.X[ix],q))
    return sorted(out,reverse=True)


def choose2(md,R,depth):
    import numpy as np
    sel=md.selected;ds=md.domains;w=md.w;W=R.x[0];margin=max(0.,float(md.limit)-R.fun);splits=candidate_splits(md,R)
    if splits:
        v,e,j,x,t=splits[0]
        if e>max(.00008,margin*.3) or v>margin*.15:return ('cut',j,str(x),str(t))
    ids={k for k,o in sel};best=(-1.,None,None)
    # probe family first; check all remaining only if no strong candidate.
    priority=list(dict.fromkeys([k for k in PROBES if k<len(G)]+list(range(len(G)))))
    for k in priority:
        if k in ids:continue
        d=domain(k,sel)
        if not d:return ('empty-orbit',k)
        vals=[oracle(md,R,k,o)[0] for o in d];v=min(vals)
        if v>best[0]:best=(v,k,d)
        if v>max(.012,margin*2):return ('add',k)
        if v>.002 and len(sel)>=8 and k in PROBES:return ('add',k)
    if best[0]>max(.001,margin*.4):return ('add',best[1])
    if splits:
        v,e,j,x,t=splits[0];return ('cut',j,str(x),str(t))
    # Candidate LP's placements satisfy sampled constraints. If a selected
    # graph has an actual knot outside its inscribed polygon, add that x.
    X=np.array(md.X,float);n=md.n;L=R.x[md.li:md.li+n];U=R.x[md.ui:md.ui+n];bestx=None;err=0.
    for j,(k,o) in enumerate(sel):
        s,b,z=(R.x[i] for i in (md.si[j],md.bi[j],md.zi[j]));g=hull_float(k,o);xs=(s+g[:,0])/W;ys=g[:,1]+b+z*xs
        E=np.maximum(ys-np.interp(xs,X,U),np.interp(xs,X,L)-ys)
        for x,e in zip(xs,E):
            if e>err and 0<x<1:
                q=F(round(x*10**5),10**5)
                if min(abs(q-t) for t in md.X)>=F(1,100000):err=e;bestx=q
    if bestx is not None and err>1e-5:return ('sample',str(bestx))
    if best[0]>0:return ('add',best[1])
    if w[1]-w[0]>F(1,100000):return ('width',)
    if md.m<64:return ('grid',2*md.m)
    # Exact sampled polyhedral cell is unresolved at current threshold.
    return ('unresolved',)


def root2(part,parts,m=16):
    a=WMIN+(WMAX-WMIN)*F(part,parts);b=WMIN+(WMAX-WMIN)*F(part+1,parts)
    return (a,b),INITIAL,tuple((F(0),b-1,()) for _ in INITIAL),m,()

def children(node,rec):
    w,sel,ds,m,extra=node;kind=rec[0]
    if kind=='cut':
        j=rec[1];x=F(rec[2]);t=F(rec[3]);a,b,c=ds[j]
        assert 0<=j<len(ds) and 0<=x<=1 and 0<=t<=1
        for s in (1,-1):yield w,sel,ds[:j]+((a,b,c+((x,t,s),)),)+ds[j+1:],m,extra
    elif kind=='width':
        a,b=w;assert a<b;q=(a+b)/2
        for C in [(a,q),(q,b)]:yield C,sel,ds,m,extra
    elif kind=='add':
        k=rec[1];assert k not in {j for j,o in sel};d=domain(k,sel);assert d
        for o in d:yield w,sel+((k,o),),ds+((F(0),w[1]-1,()),),m,extra
    elif kind=='grid':
        n=rec[1];assert n>m;yield w,sel,ds,n,extra
    elif kind=='sample':
        x=F(rec[1]);assert 0<x<1 and x not in extra;yield w,sel,ds,m,tuple(sorted(extra+(x,)))
    elif kind=='tight':
        # Bounds are verified by caller before the unary child is constructed.
        w1=list(w);d1=list(ds)
        for j,side,v,ws in rec[1]:
            v=F(v)
            if j==-1:w1[side]=v
            else:
                a,b,c=d1[j];x=[a,b];x[side]=v;d1[j]=(x[0],x[1],c)
        yield tuple(w1),sel,tuple(d1),m,extra
    else:raise AssertionError(rec)


def tighten(md,R):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import vstack,csr_matrix
    # Add a necessary linear area-cap row, then exact bound duals.
    if float(md.limit)-R.fun>.009:return None
    A,B,bounds=md.arrays();row=tuple((i,v) for i,v in enumerate(md.c) if v)
    A=vstack((A,csr_matrix(np.array(md.c,float).reshape(1,-1))));B=np.r_[B,float(md.limit)]
    md.rows.append((row,md.limit));out=[];Q=10**7
    # Focus on wide placement ranges and width when meaningful.
    cand=[(-1,0)]+[(j,i) for j,i in enumerate(md.si)]
    for j,i in cand:
        a,b=md.bounds[i]
        if b-a<F(1,2000):continue
        for side in (0,1):
            sign=1 if side==0 else -1;c=[F(0)]*len(md.bounds);c[i]=F(sign)
            r=linprog(np.array(c,float),A_ub=A,b_ub=B,bounds=bounds,method='highs',options={'time_limit':0.3,'maxiter':8000})
            if not r.success:continue
            est=r.fun if side==0 else -r.fun
            gain=est-float(a) if side==0 else float(b)-est
            if gain<max(.00035,.18*float(b-a)):continue
            ws=weights(r);v=md.dual(ws,c)
            v=F((v*Q)//1,Q) if side==0 else F(-((v*Q)//1),Q)
            if side==0 and a<v<=b or side==1 and a<=v<b:out.append([j,side,str(v),[[i,str(q)] for i,q in ws]])
    md.rows.pop();return ('tight',out) if out else None


def verify_tight(md,rec):
    md.rows.append((tuple((i,v) for i,v in enumerate(md.c) if v),md.limit));seen=set()
    for j,side,v,ws in rec[1]:
        assert (j,side) not in seen;seen.add((j,side));assert side in (0,1) and -1<=j<len(md.si)
        i=0 if j==-1 else md.si[j];a,b=md.bounds[i];v=F(v);assert a<=v<=b
        c=[F(0)]*len(md.bounds);c[i]=F(1 if side==0 else -1)
        z=md.dual([(i,F(q)) for i,q in ws],c);assert z>=v if side==0 else z>=-v
    md.rows.pop()


def search_nodes(initial,f,part,maxnodes=100000):
    stack=list(initial);n=leaves=0;t0=time.monotonic();frontier=[];maxdepth=0
    while stack and n<maxnodes:
        node,dep=stack.pop();w,sel,ds,m0,extra=node;n+=1;maxdepth=max(maxdepth,dep)
        md=PolyModel(w,sel,ds,m0,extra)
        if md.empty:rec=('empty',)
        else:
            R,rec=md.solve()
            if rec is None:
                if R is None:print('UNRESOLVED LP',part,n,dep,flush=True);rec=('unresolved',)
                else:
                    rec=tighten(md,R) if dep%5==0 else None
                    if rec is None:rec=choose2(md,R,dep)
                    if rec[0] not in ('empty-orbit','unresolved'):
                        if rec[0]=='tight':verify_tight(md,rec)
                        stack.extend((v,dep+1) for v in reversed(list(children(node,rec))))
                    if n<20 or n%100==0:print('NODE',part,n,dep,'stack',len(stack),'graphs',len(sel),'grid',md.n,'obj',R.fun-float(md.limit),'action',rec[:1] if rec[0]=='tight' else rec,'sec',round(time.monotonic()-t0,1),flush=True)
        if rec[0] in ('dual','phase','empty','empty-orbit'):leaves+=1
        if rec[0]=='unresolved':frontier.append(node)
        f.write(json.dumps(rec,separators=(',',':'))+'\n');f.flush()
        if n%500==0:print('PROGRESS',part,n,'leaves',leaves,'stack',len(stack),'depth',maxdepth,'sec',round(time.monotonic()-t0,1),flush=True)
    # Any unfinished frontier is represented explicitly, never hidden.
    while stack:
        node,dep=stack.pop();frontier.append(node);f.write('["unresolved"]\n')
    f.flush();print('DONE',part,n,leaves,'unresolved',len(frontier),'depth',maxdepth,'sec',round(time.monotonic()-t0,1),flush=True)
    return len(frontier)

def run2(part,parts,maxnodes=100000,m=16):
    check_assumptions();path=f'gridpoly14-{part}-{parts}-m{m}.jsonl'
    with open(path,'w') as f:search_nodes([(root2(part,parts,m),0)],f,part,maxnodes)

def repair(part,parts,m,old,new,maxnodes=100000):
    check_assumptions();stack=[(root2(part,parts,m),0)];n=0;bad=0
    with open(old) as g,open(new,'w') as f:
        for ln in g:
            rec=json.loads(ln);node,dep=stack.pop();n+=1
            if rec[0]=='unresolved':bad+=search_nodes([(node,dep)],f,part,maxnodes)
            else:
                f.write(ln)
                if rec[0] not in ('dual','phase','empty','empty-orbit'):
                    stack.extend((v,dep+1) for v in reversed(list(children(node,rec))))
        if stack:bad+=search_nodes(stack,f,part,maxnodes)
    print('REPAIR',part,'old records',n,'unresolved',bad,flush=True)

def verify2(part,parts,m,path,partial=False):
    check_assumptions();stack=[root2(part,parts,m)];n=leaves=0;minv=None;unresolved=[]
    for ln in open(path):
        rec=json.loads(ln);node=stack.pop();w,sel,ds,m0,extra=node;n+=1
        md=PolyModel(w,sel,ds,m0,extra)
        if rec[0]=='empty':assert md.empty;leaves+=1
        elif rec[0]=='empty-orbit':assert rec[1] not in {k for k,o in sel} and not domain(rec[1],sel);leaves+=1
        elif rec[0] in ('dual','phase'):
            assert not md.empty;ws=[(i,F(v)) for i,v in rec[1]];assert len(set(i for i,v in ws))==len(ws)
            v=md.dual(ws,[F(0)]*len(md.bounds) if rec[0]=='phase' else None)-(md.limit if rec[0]=='dual' else 0)
            assert v==F(rec[2]) and (v>0 if rec[0]=='phase' else v>=0);leaves+=1;minv=v if minv is None else min(minv,v)
        elif rec[0]=='unresolved':assert partial;unresolved.append(node)
        else:
            if rec[0]=='tight':verify_tight(md,rec)
            stack.extend(reversed(list(children(node,rec))))
    print('VERIFY',part,n,leaves,'frontier',len(stack)+len(unresolved),'min',minv,flush=True)
    if not partial:assert not stack and not unresolved

if __name__=='__main__':
    if sys.argv[1]=='verify':verify2(int(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]),sys.argv[5],len(sys.argv)>6)
    elif sys.argv[1]=='repair':repair(int(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]),sys.argv[5],sys.argv[6],int(sys.argv[7]) if len(sys.argv)>7 else 100000)
    else:run2(int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]) if len(sys.argv)>4 else 16)
