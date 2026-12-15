#!/usr/bin/env python3
"""Order-20 minimum 4/6-cut, separated-shore envelope (Agent 87).
Existing independently audited missing-shore catalogs are INPUTS. No full
20-vertex score inverses or crossing matrices are used by this first stage.
Float proposes local inverse; all bounds and decisions use exact integers.
A residual is explicitly NOT a proof.
"""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from pathlib import Path
import argparse, json, time, sys
import numpy as np
sys.path.insert(0,str(Path(__file__).parent/'cap20_agent57'))
import lowcut19 as q
import cap20_catalog as catalog

Q=1<<36
N=19
SLOPES=(F(3,5),F(13,20),F(1,2),F(7,10),F(11,20),F(3,4),F(2,5),F(4,5))
ALPHAS=(F(4,5),F(3,4),F(2,3),F(3,5),F(1,2),F(2,5),F(1,3),F(1,4),F(1,6),F(0))
CUTS={2:(5,5,7),4:(5,6,6),6:(4,5,7)}

def ceildiv(a,b):
    assert b>0
    return -((-a)//b)
def up(x):
    return ceildiv(x.numerator*Q,x.denominator)
def down(x):
    return x.numerator*Q//x.denominator
def target(k):
    return 3*(19*F(1674427,8769900)-F(k,2)*F(4172173,26309700))
def floor_edge(d,e):
    return down(F(d+e-2,d*e-1))
def prob(c,mu):
    # One cut eigenvalue is exactly 1; AM-GM on the other c-1.
    mu=max(Q,mu)
    assert mu<=c*Q
    return ceildiv(Q*(c*Q-mu)**(c-1),((c-1)*Q)**(c-1))
def leaf(d,mu):
    return ceildiv((14-d)*prob(d,mu),7*d)
def chord(l,h,s):
    assert 0<=l<=h<=Q
    a,b=s.numerator,s.denominator
    return ceildiv(max(b*l*l-a*Q*l,b*h*h-a*Q*h),b*Q)
def cutadd(k):
    a,b,c=CUTS[k]
    return up(F(N,7)+F(a,20)+F(b,30)+F(c,42))

def cert_inverse(L,b,t):
    """H=L+t(diag b-bb^T/K)+11^T/n. |Q H^-1-A| <= err.
    Connected unit shore: for mean-zero x, path Cauchy and range yield
    ||x||^2 <= n(n-1) x^T L x; constants have H-eigenvalue 1.
    Thus ||H^-1||_2<=n^2 and entry error <= n^3 max|M A-D Q I|/D.
    """
    n=len(b); K=int(sum(b)); D=n*K*t.denominator
    M=D*L+(n*t.numerator)*(K*np.diag(b)-np.outer(b,b))+K*t.denominator*np.ones((n,n),dtype=np.int64)
    V=np.linalg.inv(M.astype(float)/D)
    proposal=Q*(V+V.T)/2
    assert np.isfinite(proposal).all()
    assert np.all(proposal>=-n*n*Q) and np.all(proposal<=n*n*Q)
    A=np.rint(proposal).astype(np.int64)
    assert np.all(A>=-n*n*Q) and np.all(A<=n*n*Q)
    am=int(np.max(np.abs(A))); mm=int(np.max(np.abs(M)))
    assert n*am*mm+D*Q < (1<<62)
    R=M@A-D*Q*np.eye(n,dtype=np.int64)
    err=ceildiv(n**3*int(np.max(np.abs(R))),D)
    assert err<Q//100
    return A,err

def r_interval(A,err,i,j):
    r=int(A[i,i])+int(A[j,j])-2*int(A[i,j])
    return max(0,r-4*err),min(Q,r+4*err)
def gram(A,err,b):
    # All entries of W^T H^-1 W, W_i=e_i-b/K, scaled by Q.
    K=int(sum(b)); n=len(b)
    W=K*np.eye(n,dtype=np.int64)-b[:,None]
    assert n*n*int(np.max(np.abs(A)))*K*K < (1<<62)
    G=W.T@A@W
    lo=[];hi=[]
    for i in range(n):
        lo.append(max(0,int(G[i,i])//(K*K)-4*err))
        hi.append(ceildiv(int(G[i,i]),K*K)+4*err)
    # Gershgorin on K x K port-slot Gram, centered automatically.
    lam=max(sum(int(b[j])*(ceildiv(abs(int(G[i,j])),K*K)+4*err)
                for j in range(n)) for i in range(n) if b[i])
    return tuple(lo),tuple(hi),lam

class Shore:
    def __init__(self,n,k,K,missing,b):
        self.n=n;self.k=k;self.K=K;self.b=tuple(map(int,b))
        self.D=(k,)+(8,)*(n-1) if k else (8,)*n
        self.missing=tuple(tuple(map(int,x)) for x in missing)
        M=set(self.missing)
        assert len(M)==len(self.missing) and all(0<=i<j<n for i,j in M)
        assert len(self.b)==n and min(self.b)>=0
        self.edges=tuple(e for e in combinations(range(n),2) if e not in M)
        self.ports=tuple(i for i,x in enumerate(self.b) if x)
        L=np.zeros((n,n),dtype=np.int64)
        for i,j in self.edges:
            L[i,i]+=1;L[j,j]+=1;L[i,j]-=1;L[j,i]-=1
        assert tuple(int(L[i,i])+self.b[i] for i in range(n))==self.D and sum(self.b)==K
        self.L=L
        self.ba=np.array(self.b,dtype=np.int64)
        # Disconnected shores cannot be a globally minimum nonsingleton cut:
        # every component has positive boundary; any ordinary singleton needs 8>K.
        self.skip=None
        if not q.connected(n,self.edges):
            self.skip='disconnected';return
        self.low=[]
        eset=set(self.edges)
        for t in (1,2):
            if n-t<9:continue
            for X in combinations(range(n),t):
                c=K+sum(self.D[i]-2*self.b[i] for i in X)-2*(len(X)==2 and X in eset)
                # If balanced minimum is chosen, there must be no minimum 9-shore.
                if c<K or (n==10 and c==K):
                    self.skip='smaller_or_preferred_cut';return
                if c<=6:self.low.append((X,c))
        self.U0,self.e0=cert_inverse(L,self.ba,F(0))
        U1,e1=cert_inverse(L,self.ba,F(1))
        U2,e2=cert_inverse(L,self.ba,F(2))
        _,self.Ehi,self.lam=gram(self.U0,self.e0,self.ba)
        self.Elo,_,_=gram(U2,e2,self.ba)
        self.lo=[]
        self.trace=[0]*n
        for i,j in self.edges:
            l=max(floor_edge(self.D[i],self.D[j]),r_interval(U1,e1,i,j)[0])
            self.lo.append(l);self.trace[i]+=l;self.trace[j]+=l
        self.low=[(X,c,sum(l for (i,j),l in zip(self.edges,self.lo) if (i in X)!=(j in X)))
                  for X,c in self.low]
        self.cache={}
    def internals(self,alpha):
        if alpha not in self.cache:
            if alpha==0:A,e=self.U0,self.e0
            else:A,e=cert_inverse(self.L,self.ba,alpha)
            hi=[max(l,r_interval(A,e,i,j)[1]) for (i,j),l in zip(self.edges,self.lo)]
            self.cache[alpha]=tuple(sum(chord(l,h,s) for l,h in zip(self.lo,hi)) for s in SLOPES)
        return self.cache[alpha]
    def data(self):
        return dict(n=self.n,k=self.k,missing=self.missing,b=self.b)

def alpha(lam):
    # t <= 1/(1+lambda), exact comparison.
    return next(t for t in ALPHAS if t.numerator*(Q+lam)<=t.denominator*Q)
def feasible(a,b):
    x=sorted((a.b[i] for i in a.ports),reverse=True)
    y=[b.b[j] for j in b.ports]
    return all(sum(x[:t])<=sum(min(t,z) for z in y) for t in range(1,len(x)+1))

def low_bound(a,ct):
    # In a fundamental-cut family at most one size-n-t subset of a shore
    # (n-t>=9, n<=11) can occur, since two distinct such cuts cross.
    ans=0
    for t in (1,2):
        terms=[]
        for X,c,inttrace in a.low:
            if len(X)!=t:continue
            mu=inttrace+sum(ct[i] for i in range(a.n) if i not in X)
            pp=prob(c,mu)
            coeff=F(2,c)-F(1,4)
            terms.append((ceildiv(pp*coeff.numerator,coeff.denominator),up(coeff)))
        if terms:ans+=min(sum(z[0] for z in terms),max(z[1] for z in terms))
    return ans

def bound_pair(a,b,k,K):
    # Simultaneous lower voltage envelope and alternative flow upper envelope.
    intervals=[]
    for i in a.ports:
        row=[]
        for j in b.ports:
            l=max(floor_edge(a.D[i],b.D[j]),Q//K+a.Elo[i]+b.Elo[j])
            H=(K-1)*Q+K*K*(a.Ehi[i]+b.Ehi[j])
            h=max(l,ceildiv(Q*H,(K-1)**2*Q+H))
            assert 0<=l<=h<=Q
            row.append((l,h))
        intervals.append(row)
    ca=[0]*a.n;cb=[0]*b.n
    for u,i in enumerate(a.ports):
        ca[i]=sum(sorted(z[0] for z in intervals[u])[:a.b[i]])
    for v,j in enumerate(b.ports):
        cb[j]=sum(sorted(row[v][0] for row in intervals)[:b.b[j]])
    ll=sum(leaf(d,m+c) for d,m,c in zip(a.D,a.trace,ca))+sum(leaf(d,m+c) for d,m,c in zip(b.D,b.trace,cb))
    p=prob(K,max(sum(ca),sum(cb)))
    coeff=F(2,K)-F(1,4)
    low=ceildiv(p*coeff.numerator,coeff.denominator)+low_bound(a,ca)+low_bound(b,cb)
    base=cutadd(k)+ll+low
    aa=a.internals(alpha(b.lam));bb=b.internals(alpha(a.lam))
    best=None
    for ii,s in enumerate(SLOPES):
        ch=[[chord(l,h,s) for l,h in row] for row in intervals]
        # Simple crossing edges have distinct endpoints in each row/column.
        row=sum(sum(sorted(ch[u],reverse=True)[:a.b[i]]) for u,i in enumerate(a.ports))
        col=sum(sum(sorted((z[v] for z in ch),reverse=True)[:b.b[j]]) for v,j in enumerate(b.ports))
        z=base+up(N*s)+aa[ii]+bb[ii]+min(row,col)
        best=z if best is None else min(best,z)
        if z*target(k).denominator<target(k).numerator*Q:
            return z,(ll,low,base,ii)
    return best,(ll,low,base,-1)

def catalog_for(n,k,K):
    if n==11:
        return catalog.rooted_eleven(k,K) if k else catalog.free_eleven(K)
    return q.rooted_missing(n,k,K) if k else q.free_missing(n,K)

def run(K,k,nr):
    start=time.time();counts={};ss=[]
    for n,kr in ((nr,k),(20-nr,0)):
        a=[];c={}
        for m,b in catalog_for(n,kr,K):
            z=Shore(n,kr,K,m,b)
            c[z.skip or 'kept']=c.get(z.skip or 'kept',0)+1
            if z.skip is None:a.append(z)
        counts[str(n)+('root' if kr else 'free')]=c
        ss.append(a)
        print('CATALOG',K,k,nr,n,kr,c,'sec',round(time.time()-start,1),flush=True)
    total=0;good=0;bad=0;worst=None;worstpass=None;residual=[]
    t=target(k)
    for a in ss[0]:
        for b in ss[1]:
            if not feasible(a,b):continue
            total+=1
            z,detail=bound_pair(a,b,k,K)
            gap=t-F(z,Q)
            if worst is None or gap<worst:worst=gap
            if gap>0:
                good+=1
                if worstpass is None or gap<worstpass:worstpass=gap
            else:
                bad+=1
                residual.append(dict(root=a.data(),free=b.data(),gap=str(gap),detail=detail))
    out=dict(K=K,k=k,nr=nr,catalog=counts,pairs=total,passed=good,residual_count=bad,
             worst_gap=str(worst),worst_passing_gap=str(worstpass),complete_envelope=(bad==0),
             residual=residual,seconds=time.time()-start)
    path=Path(f'cap20-separated-{K}-{k}-{nr}.json')
    path.write_text(json.dumps(out,separators=(',',':'))+'\n')
    print('RESULT',json.dumps({key:val for key,val in out.items() if key!='residual'}),flush=True)
    if bad:print('FIRST_RESIDUAL',json.dumps(residual[:1]),flush=True)
    return bad

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--K',type=int,choices=(4,6),required=True)
    p.add_argument('--k',type=int,choices=(2,4,6),required=True)
    p.add_argument('--nr',type=int,choices=(9,10,11),required=True)
    a=p.parse_args()
    run(a.K,a.k,a.nr)
