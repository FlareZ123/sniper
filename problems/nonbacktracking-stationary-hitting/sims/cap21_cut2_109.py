"""Order-21 minimum two-cut certificate by local polynomial transport.
No whole-graph inverse in the main certificate. Exhaustive missing-graph
catalogs use explicit prefix-neighborhood permutation orbits, not nauty.
All acceptance uses signed integer dyadic intervals; floats only propose
local inverse matrices, certified by integer residuals.
"""
from fractions import Fraction as F
from itertools import product, islice, combinations
from functools import lru_cache
from time import monotonic
import argparse, json
import numpy as np
from cap21_profiles109 import profiles,target3
from cap21_blocks109 import exact_cross,j0_exact
from cap21_prefix_catalog109 import complement_graphs

Q=2**24
LIMIT=2**61

def mag(a):
    a=np.asarray(a)
    return max(abs(int(a.min(initial=0))),abs(int(a.max(initial=0))))

def check(a,b=1):
    assert mag(a)*mag(b)<LIMIT

class I:
    """Closed interval endpoints in units of 1/Q, exact int64 arithmetic."""
    def __init__(self,l,h=None):
        self.l=np.asarray(l,dtype=np.int64);self.h=self.l if h is None else np.asarray(h,dtype=np.int64)
        assert np.all(self.l<=self.h)
    @staticmethod
    def c(v):
        if isinstance(v,I):return v
        return I(np.asarray(v,dtype=np.int64)*Q)
    def __add__(a,b):
        b=I.c(b);assert max(mag(a.l),mag(a.h))+max(mag(b.l),mag(b.h))<LIMIT
        return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-I.c(b)
    def __rsub__(a,b):return I.c(b)+-a
    def __mul__(a,b):
        if isinstance(b,int):
            assert max(mag(a.l),mag(a.h))*abs(b)<LIMIT
            return I(a.l*b,a.h*b) if b>=0 else I(a.h*b,a.l*b)
        b=I.c(b)
        assert max(mag(a.l),mag(a.h))*max(mag(b.l),mag(b.h))<LIMIT
        z=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        lo=np.minimum.reduce(z);hi=np.maximum.reduce(z)
        return I(lo//Q,-((-hi)//Q))
    __rmul__=__mul__
    def sq(a):
        assert max(mag(a.l),mag(a.h))**2<LIMIT
        x=a.l*a.l;y=a.h*a.h
        lo=np.where((a.l<=0)&(a.h>=0),0,np.minimum(x,y));hi=np.maximum(x,y)
        return I(lo//Q,-((-hi)//Q))
    def __truediv__(a,b):
        b=I.c(b);assert np.all(b.l>0) and max(mag(a.l),mag(a.h))*Q<LIMIT
        al=a.l*Q;ah=a.h*Q
        lo=np.minimum(al//b.l,al//b.h)
        hi=np.maximum(-((-ah)//b.l),-((-ah)//b.h))
        return I(lo,hi)
    def sum(a,axis):
        n=a.l.shape[axis] if isinstance(axis,int) else np.prod([a.l.shape[i] for i in axis])
        assert max(mag(a.l),mag(a.h))*int(n)<LIMIT
        return I(a.l.sum(axis=axis,dtype=np.int64),a.h.sum(axis=axis,dtype=np.int64))
    def mask(a,m):
        assert np.all((m==0)|(m==1))
        return I(a.l*m,a.h*m)
    def clip(a,lo,hi):return I(np.maximum(a.l,lo*Q),np.minimum(a.h,hi*Q))
    def __getitem__(a,i):return I(a.l[i],a.h[i])
    def transpose(a,axes):return I(a.l.transpose(axes),a.h.transpose(axes))
    def diag(a):return I(np.diagonal(a.l,axis1=-2,axis2=-1),np.diagonal(a.h,axis1=-2,axis2=-1))
    @staticmethod
    def concatenate(xs):return I(np.concatenate([x.l for x in xs]),np.concatenate([x.h for x in xs]))


def catalog(S):
    return complement_graphs(S.dc,tuple(zip(S.bs,S.flags)))

def batches(xs,n=256):
    xs=iter(xs)
    while True:
        a=list(islice(xs,n))
        if not a:return
        yield a

def portlist(S):
    p=tuple(i for i,b in enumerate(S.b) for _ in range(b));assert len(p)==2
    return p

def adjacency(S,missing):
    n=S.s;m=S.m
    A=np.zeros((len(missing),n,n),dtype=np.int64)
    A[:,:m,:m]=1-np.eye(m,dtype=np.int64)
    for i,es in enumerate(missing):
        for u,v in es:A[i,u,v]=A[i,v,u]=0
    if S.k:A[:,m,:m]=A[:,:m,m]=S.flags
    assert np.all(A.sum(axis=2)==np.asarray(S.D)-np.asarray(S.b))
    return A

def local_inverse(adj,ground):
    """Grounded inverse enclosure from exact integral residual."""
    n=adj.shape[1];m=n-1;idx=np.array([i for i in range(n) if i!=ground])
    L=-adj.copy();ii=np.arange(n);L[:,ii,ii]=adj.sum(axis=2)
    L=L[:,idx[:,None],idx]
    V=np.linalg.inv(L.astype(np.float64))*Q
    if not np.all(np.isfinite(V)) or np.max(np.abs(V))>m*Q+1:raise ValueError('bad inverse proposal')
    P=np.rint(V).astype(np.int64)
    assert m*mag(L)*mag(P)+Q<LIMIT
    R=L@P-Q*np.eye(m,dtype=np.int64)
    assert m*m*mag(R)<LIMIT
    eps=m*m*np.max(np.abs(R),axis=(1,2))
    assert int(eps.max())<Q//100  # no weak numerical proposals accepted
    lo=np.zeros((len(adj),n,n),dtype=np.int64);hi=lo.copy()
    lo[:,idx[:,None],idx]=P-eps[:,None,None]
    hi[:,idx[:,None],idx]=P+eps[:,None,None]
    return I(lo,hi)


def stats(S,missing,rooted,reverse=False):
    """Local coefficient intervals in the polynomial transport identity."""
    a,b=portlist(S)
    if reverse:a,b=b,a
    root=S.m if rooted else b
    adj=adjacency(S,missing);G=local_inverse(adj,root)
    p=(G.diag()[:,:,None]-G.transpose((0,2,1))).mask(adj).clip(0,1)
    if a==b:t=I(np.zeros((len(missing),S.s),dtype=np.int64))
    else:t=G[:,:,a]-G[:,:,b]
    q=(t[:,:,None]-t[:,None,:]).mask(adj).clip(-1,1)
    w=(p.sq().mask(adj)).sum((1,2))
    v=(p*q).mask(adj).sum(2)
    c=(q.sq().mask(adj)).sum(2)+np.asarray(S.b,dtype=np.int64)
    R=(t[:,a]-t[:,b]).clip(0,S.s-1)
    if rooted:
        return dict(R=R,h=t[:,b],a0=w,a1=(t*v).sum(1),a2=(t.sq()*c).sum(1))
    e=np.zeros(S.s,dtype=np.int64);e[b]=1;d=v+e
    return dict(R=R,b0=w+1,b1=d.sum(1),b2=(d*t).sum(1),b3=c.sum(1),b4=(c*t).sum(1),b5=(c*t.sq()).sum(1))

def combine(aa,bb):
    a={k:v[:,None] for k,v in aa.items()};b={k:v[None,:] for k,v in bb.items()}
    D=2+a['R']+b['R'];s=1-a['h']
    linear=a['a1']+s*b['b1']+b['b2']
    quad=a['a2']+s.sq()*b['b3']+2*s*b['b4']+b['b5']
    return a['a0']+b['b0']-2*linear/D+quad/D.sq()


def shore_edges(S,missing):
    missing=set(missing);e=[x for x in combinations(range(S.m),2) if x not in missing]
    if S.k:e.extend((i,S.m) for i,a in enumerate(S.flags) if a)
    return tuple(e)

def glued(A,B,ae,be,reverse):
    a=portlist(A);b=portlist(B)
    if reverse:b=b[::-1]
    n=A.s+B.s;root=A.m
    es=shore_edges(A,ae)+tuple((A.s+i,A.s+j) for i,j in shore_edges(B,be))+tuple((i,A.s+j) for i,j in zip(a,b))
    assert n==21 and len(es)==len(set(es))==80+A.k//2
    d=[0]*n
    for u,v in es:d[u]+=1;d[v]+=1
    assert d==[A.k if i==root else 8 for i in range(n)]
    return n,es,root

@lru_cache(maxsize=32)
def free_data(B):
    """Keep the free shore coefficients; the larger rooted shores stream."""
    ms=[];vals=[[],[]];rev=portlist(B)[0]!=portlist(B)[1]
    for batch in batches(catalog(B)):
        ms.extend(batch);vals[0].append(stats(B,batch,False))
        if rev:vals[1].append(stats(B,batch,False,True))
    assert ms
    ds=[{k:I.concatenate([x[k] for x in vv]) for k in vv[0]} for vv in vals if vv]
    return ms,ds


def test_formula():
    checked=0
    for k,nr in product((2,4,6),(9,10,11,12)):
        a=min(nr,21-nr)
        for A,B in product(profiles(nr,k,2,a),profiles(21-nr,0,2,a)):
            ap=portlist(A);bp=portlist(B)
            if ap[0]==ap[1] and bp[0]==bp[1]:continue
            ae=next(catalog(A));be=next(catalog(B))
            sa=stats(A,[ae],True)
            for rev in (False,True) if ap[0]!=ap[1] and bp[0]!=bp[1] else (False,):
                q=combine(sa,stats(B,[be],False,rev));z=j0_exact(*glued(A,B,ae,be,rev))
                assert F(int(q.l[0,0]),Q)<=z<=F(int(q.h[0,0]),Q),(A.data(),B.data(),rev,z,q.l,q.h)
                checked+=1
            break
    print('DIRECT_FORMULA_CHECKS',checked,flush=True)


def run(k,nr):
    nf=21-nr;a=min(nr,nf);target=target3(k)/3
    threshold=(target.numerator*Q-1)//target.denominator
    As=profiles(nr,k,2,a);Bs=profiles(nf,0,2,a)
    cnt=0;worst=F(0);fallback=0;failed=[];rooted_graphs=0;free_graphs=0
    for B in Bs:
        ms,bd=free_data(B);free_graphs+=len(ms)
    for A in As:
        ap=portlist(A);rcount=0
        for ae in batches(catalog(A)):
            rcount+=len(ae);sa=stats(A,ae,True)
            for B in Bs:
                bp=portlist(B)
                if ap[0]==ap[1] and bp[0]==bp[1]:continue
                ms,bd=free_data(B)
                nrev=2 if ap[0]!=ap[1] and bp[0]!=bp[1] else 1
                for rev in range(nrev):
                    z=combine(sa,bd[rev]);cnt+=z.h.size
                    good=z.h<=threshold
                    if good.any():worst=max(worst,F(int(z.h[good].max()),Q))
                    for i,j in np.argwhere(~good):
                        g=glued(A,B,ae[int(i)],ms[int(j)],bool(rev));fallback+=1
                        # First compute exact J0, then only necessary modified scores.
                        val=j0_exact(*g)
                        if val>=target:val=exact_cross(*g)
                        worst=max(worst,val)
                        if val>=target:failed.append({'graph':g,'score':str(val)})
            if rcount%16384==0:print('progress',k,nr,rcount,'pairs',cnt,'fallback',fallback,flush=True)
        rooted_graphs+=rcount
    return dict(k=k,nr=nr,rooted_graphs=rooted_graphs,free_graphs=free_graphs,pairs=cnt,fallback=fallback,margin=str(target-worst) if cnt else None,failed=failed)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--root',type=int,nargs='+',default=[2,4,6]);p.add_argument('--nr',type=int,nargs='+',default=[9,10,11,12]);p.add_argument('--output');p.add_argument('--skip-self-test',action='store_true');args=p.parse_args()
    if not args.skip_self_test:test_formula()
    t=monotonic();rs=[]
    for k,nr in product(args.root,args.nr):
        r=run(k,nr);rs.append(r);print(json.dumps({a:b for a,b in r.items() if a!='failed'}),flush=True)
        for g in r['failed'][:2]:print('FAIL',g,flush=True)
    print('TOTAL',sum(r['pairs'] for r in rs),'FALLBACK',sum(r['fallback'] for r in rs),'FAILURES',sum(len(r['failed']) for r in rs),'elapsed',monotonic()-t,flush=True)
    if args.output:
        with open(args.output,'w') as f:json.dump(rs,f,indent=2)
    assert not any(r['failed'] for r in rs)
    if args.root==[2,4,6] and args.nr==[9,10,11,12]:
        assert sum(r['pairs'] for r in rs)==804586
        assert sum(r['fallback'] for r in rs)==0
        assert min(F(r['margin']) for r in rs if r['margin'])==F(1596687965569,55175439974400)
