"""Generate and exactly check a four-machine upper bound certificate.
Only search decisions use floating-point LP. Every leaf is discharged by
an exact integer linear combination and every internal branch is exhaustive.
"""
from fractions import Fraction as F
from itertools import permutations,combinations
from math import lcm
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
import json,gzip,sys,time,argparse
m=4;n=16
E=np.eye(n,dtype=int);R=E.reshape((m,m,n)).sum(axis=1);C=E.reshape((m,m,n)).sum(axis=0)
D=[]
for i,j in combinations(range(m),2):
    g=R[i]-R[j]
    for maski in range(1,2**m):
        for maskj in range(2**m-1):
            di=sum((E[m*i+k] for k in range(m) if maski>>k&1),start=np.zeros(n,dtype=int))-sum((E[m*j+k] for k in range(m) if maskj>>k&1),start=np.zeros(n,dtype=int))
            if tuple(di)<=tuple(g-di):D.append((di,g-di))
D0=np.array([d[0] for d in D]);D1=np.array([d[1] for d in D]);c=R[0]

def integer_row(a,b):
    vals=[F(z) for z in a]+[F(b)];d=lcm(*(q.denominator for q in vals));return np.array([int(q*d) for q in vals[:-1]],dtype=np.int64),int(vals[-1]*d)

def base(p,cross,target):
    u,v,w,z=p
    A=[*-E,*C,*[R[i+1]-R[i] for i in range(m-1)],*[E[i+1]-E[i] for i in range(m-1)],-C[u],C[v]-C[u],C[w]-C[v],C[z]-C[w],2*R[0]-C[v]+C[z],(R[0]+R[1]-C[u]-C[v] if cross==0 else C[z]-R[3])];b=[0]*n+[1]*m+[0]*(2*(m-1))+[-1,0,0,0,2,0]
    a,bb=integer_row(-R[0],-target);A.append(a);b.append(bb)
    q=C[v]-C[z];q1=C[v]-C[w];p0=C[u]-C[v];ar=R[0]
    # For threshold target>=10/9, a/(q+a)>=1/10; use this constant.
    xr=q.astype(object)-2*ar-F(1,10)*(q1+3*p0).astype(object);yr=q+ar;xc=2;yc=-1
    a,bb=integer_row(-xr,xc);A.append(a);b.append(bb)
    for l1,l2 in [(F(1),F(1,2)),(F(1,2),F(1)),(F(17,20),F(17,20)),(F(9,10),F(7,10)),(F(7,10),F(9,10))]:
        assert l1*l1-l1*l2+l2*l2<=F(3,4)
        zr=l1*(R[1]-R[2]).astype(object)+l2*(R[2]-R[3]).astype(object)
        for lam in [F(1,4),F(1,2),F(1),F(2),F(4),F(8),F(16),F(32),F(64),F(128)]:
            a,bb=integer_row(2*zr-lam*xr-yr.astype(object)/lam,lam*xc+F(yc)/lam);A.append(a);b.append(bb)
    return np.array(A,dtype=np.int64),np.array(b,dtype=np.int64)

def dom_rows(inds,groups):
    assert tuple(sorted(inds))==tuple(inds) and len(inds) in (3,4) and len(set(inds))==len(inds) and all(0<=i<m for i in inds)
    assert len(groups)==len(inds) and sorted(j for g in groups for j in g)==[m*i+j for i in inds for j in range(m)]
    t=len(inds);alt=[E[g].sum(axis=0) if g else np.zeros(n,dtype=int) for g in groups]
    return [R[list(inds[:k])].sum(axis=0)-np.array([alt[j] for j in js]).sum(axis=0) for k in range(1,t) for js in combinations(range(t),k)]

def find_dom(x,inds):
    old=(R@x)[list(inds)];t=len(inds);caps=np.cumsum(old)[:-1]-1e-8
    jobs=sorted([m*i+j for i in inds for j in range(m)],key=lambda k:(-x[k],k));pos=[k for k in jobs if x[k]>1e-9];zero=[k for k in jobs if x[k]<=1e-9]
    L=[0.0]*t;groups=[[] for _ in range(t)];nodes=0
    def rec(k):
        nonlocal nodes
        nodes+=1
        if nodes>5000:return False
        if k==len(pos):return all(np.cumsum(sorted(L,reverse=True))[:-1]<caps+1e-10)
        j=pos[k];w=x[j];seen=[]
        for b in sorted(range(t),key=lambda b:L[b]):
            if any(abs(L[b]-a)<1e-10 for a in seen):continue
            seen.append(L[b]);L[b]+=w;groups[b].append(j)
            if all(np.cumsum(sorted(L,reverse=True))[:-1]<caps+1e-10) and rec(k+1):return True
            groups[b].pop();L[b]-=w
        return False
    if not rec(0):return None
    groups[0]+=zero
    return groups

def exact_support(mat,vec,ys):
    ids=[i for i,y in enumerate(ys) if y>1e-11]
    # Row reduction of exact equations for the basic support.
    B=[[F(int(mat[i,j])) for j in ids]+[F(int(vec[i]))] for i in range(len(vec))]
    row=0;piv=[]
    for j in range(len(ids)):
        k=next((k for k in range(row,len(B)) if B[k][j]),None)
        if k is None:continue
        B[row],B[k]=B[k],B[row];q=B[row][j];B[row]=[z/q for z in B[row]]
        for k in range(len(B)):
            if k!=row and B[k][j]:
                q=B[k][j];B[k]=[u-q*v for u,v in zip(B[k],B[row])]
        piv.append(j);row+=1
    if any(not any(r[:-1]) and r[-1] for r in B):raise ValueError('inconsistent support')
    sol=[F(float(ys[i])).limit_denominator(10**8) if j not in piv else F(0) for j,i in enumerate(ids)]
    for i,j in reversed(list(enumerate(piv))):sol[j]=B[i][-1]-sum(B[i][k]*sol[k] for k in range(len(ids)) if k!=j)
    out=[F(0)]*len(ys)
    for i,q in zip(ids,sol):out[i]=q
    return out

def exact_dual(A,b,ys,wanted,target,infeas=False):
    mat=np.vstack((A.T,b)) if infeas else A.T;vec=np.r_[wanted,-1] if infeas else wanted
    def finish(qs):
        if min(qs)<0:return None
        den=lcm(*(q.denominator for q in qs));z=[int(q*den) for q in qs]
        v=np.array(z,dtype=object)@A.astype(object);cost=int(np.array(z,dtype=object)@b.astype(object))
        if not np.array_equal(v,den*wanted.astype(object)):return None
        if infeas:
            if cost>=0:return None
        elif cost*target.denominator>target.numerator*den:return None
        return ['I' if infeas else 'U',den,*[v for i,k in enumerate(z) if k for v in (i,k)]]
    for lim in (10000,10000000):
        z=finish([F(float(y)).limit_denominator(lim) for y in ys])
        if z is not None:return z
    z=finish(exact_support(mat,vec,ys))
    if z is None:raise ValueError('cannot certify exact dual')
    return z

def check_leaf(t,A,b,target):
    tag,den,*data=t
    assert tag in ('I','U') and type(den) is int and den>0 and len(data)%2==0
    v=np.zeros(n,dtype=object);cost=0;seen=set()
    for i,k in zip(data[::2],data[1::2]):
        assert type(i) is int and type(k) is int and 0<=i<len(A) and i not in seen and k>0
        seen.add(i);v+=k*A[i].astype(object);cost+=k*int(b[i])
    if tag=='I':assert not any(v) and cost<0
    else:assert np.array_equal(v,den*c.astype(object)) and cost*target.denominator<=target.numerator*den

def verify(t,A,b,target):
    if type(t[0]) is str and t[0] in ('I','U'):
        check_leaf(t,A,b,target);return (1,0)
    if type(t[0]) is int:
        k,l,r=t;assert 0<=k<len(D);children=[l,r];branches=D[k]
    else:
        tag,inds,groups,children=t;assert tag=='D';branches=dom_rows(inds,groups);assert len(children)==len(branches)
    rs=[verify(ch,np.vstack((A,br)),np.r_[b,0],target) for ch,br in zip(children,branches)]
    return sum(a for a,d in rs),1+max(d for a,d in rs)

class Search:
    def __init__(self,target):self.target=target;self.nodes=0;self.leaves=0;self.infeas=0;self.dom=0;self.start=time.time()
    def tree(self,A,b,depth=0):
        self.nodes+=1
        res=linprog(-c,A_ub=A,b_ub=b,bounds=(None,None),method='highs')
        if res.status==2:
            self.infeas+=1;self.leaves+=1
            y=linprog(np.zeros(len(b)),A_eq=np.vstack((A.T,b)),b_eq=np.r_[np.zeros(n),-1],bounds=(0,None),method='highs');assert y.success
            return exact_dual(A,b,y.x,np.zeros(n,dtype=int),self.target,True)
        assert res.success
        if -res.fun<=float(self.target)+1e-8:
            self.leaves+=1;return exact_dual(A,b,-res.ineqlin.marginals,c,self.target)
        v=np.minimum(D0@res.x,D1@res.x);k=int(np.argmax(v))
        if v[k]>1e-8:return [k,*[self.tree(np.vstack((A,br)),np.r_[b,0],depth+1) for br in D[k]]]
        for inds in [*combinations(range(m),3),tuple(range(m))]:
            groups=find_dom(res.x,inds)
            if groups is not None:
                self.dom+=1;branches=dom_rows(inds,groups)
                assert min(br@res.x for br in branches)>1e-9
                return ['D',list(inds),groups,[self.tree(np.vstack((A,br)),np.r_[b,0],depth+1) for br in branches]]
        raise RuntimeError(('relaxation survivor',-res.fun,res.x.tolist(),(R@res.x).tolist(),(C@res.x).tolist()))

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--start',type=int,default=0);ap.add_argument('--end',type=int,default=24);ap.add_argument('--target',default='7/6');ap.add_argument('--out',default='/tmp/ratio4_parts');ap.add_argument('--verify-only',action='store_true');args=ap.parse_args();target=F(args.target);assert target>=F(10,9);out=Path(args.out);out.mkdir(exist_ok=True)
    for i,p in enumerate(permutations(range(m))):
        if not args.start<=i<args.end:continue
        path=out/f'{i:02}.json.gz'
        if path.exists():
            with gzip.open(path,'rt') as f:ts=json.load(f)
        else:
            assert not args.verify_only;s=Search(target);ts=[s.tree(*base(p,k,target)) for k in range(2)]
            raw=json.dumps(ts,separators=(',',':')).encode();path.write_bytes(gzip.compress(raw,mtime=0));print('generated',i,p,'nodes',s.nodes,'leaves',s.leaves,'infeas',s.infeas,'dom',s.dom,'seconds',round(time.time()-s.start,2),flush=True)
        rs=[verify(t,*base(p,k,target),target) for k,t in enumerate(ts)];print('verified',i,p,rs,flush=True)
