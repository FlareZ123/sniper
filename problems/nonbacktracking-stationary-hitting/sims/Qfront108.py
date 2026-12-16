#!/usr/bin/env python3
"""Third-layer exact variational/label relaxation. Float proposes only.
This module is independent of the previous search until run() imports it.
"""
from fractions import Fraction as F
from itertools import combinations
from math import gcd,lcm
from collections import Counter
from Qvar108 import prune,specs,row,edge
import numpy as np
import sympy as sp
from scipy.optimize import linprog

class ExactLP:
    def __init__(self,n):self.n=n;self.A=[];self.b=[]
    def le(self,terms,rhs):
        a=[F(0)]*self.n
        for i,v in terms:a[i]+=F(v)
        z=lcm(*(x.denominator for x in a),F(rhs).denominator)
        a=[int(x*z) for x in a];b=int(F(rhs)*z);g=gcd(*a,b) or 1
        self.A.append([x//g for x in a]);self.b.append(b//g)
    def eq(self,terms,rhs):
        terms=list(terms);self.le(terms,rhs);self.le([(i,-v) for i,v in terms],-rhs)
    def bounds(self,i,lo,hi):self.le([(i,-1)],-lo);self.le([(i,1)],hi)
    def scaled(self):
        d=[max(1,abs(b),*(abs(x) for x in a)) for a,b in zip(self.A,self.b)]
        return np.array([[float(F(x,z)) for x in a] for a,z in zip(self.A,d)]),np.array([float(F(b,z)) for b,z in zip(self.b,d)]),d
    def solve(self):
        A,b,_=self.scaled()
        return linprog(np.zeros(self.n),A_ub=A,b_ub=b,bounds=[(None,None)]*self.n,method='highs')
    def verify(self,cert):
        return (all(0<=i<len(self.b) and x>=0 for i,x in cert)
                and all(sum(x*self.A[i][j] for i,x in cert)==0 for j in range(self.n))
                and sum(x*self.b[i] for i,x in cert)<0)
    def farkas(self):
        A,b,d=self.scaled()
        r=linprog(b,A_eq=np.concatenate((A.T,np.ones((1,len(b)))),axis=0),b_eq=np.r_[np.zeros(self.n),1],bounds=(0,None),method='highs')
        if r.status!=0 or r.fun>=-1e-10:return None
        inds=[i for i,v in enumerate(r.x) if v>1e-10]
        if not inds:return None
        # Work with exact scaled rows so the numeric dual weights and free
        # coordinates are comparable, even for enormous original integers.
        B=sp.Matrix([[sp.Rational(self.A[i][j],d[i]) for i in inds] for j in range(self.n)])
        R,piv=B.rref();free=[j for j in range(len(inds)) if j not in piv]
        if not free:return None
        def certificate(vals):
            if all(x<=0 for x in vals):vals=[-x for x in vals]
            if any(x<0 for x in vals):return None
            c=[F(int(x.p),int(x.q))/d[i] for x,i in zip(vals,inds)]
            if sum(x*self.b[i] for x,i in zip(c,inds))>=0:return None
            den=lcm(*(x.denominator for x in c));num=[int(x*den) for x in c];g=gcd(*num) or 1
            out=[(i,x//g) for i,x in zip(inds,num) if x]
            assert self.verify(out);return out
        # First reproduce the old basis-vector check; then reconstruct a
        # general positive null vector with rationalized free coordinates.
        for k in free:
            vals=[sp.Rational(0)]*len(inds);vals[k]=sp.Rational(1)
            for i,j in enumerate(piv):vals[j]=-R[i,k]
            cert=certificate(vals)
            if cert:return cert
        for den in (10**5,10**8,10**12):
            vals=[sp.Rational(0)]*len(inds)
            for k in free:
                x=F(float(r.x[inds[k]])).limit_denominator(den);vals[k]=sp.Rational(x.numerator,x.denominator)
            for i,j in enumerate(piv):vals[j]=-sum(R[i,k]*vals[k] for k in free)
            cert=certificate(vals)
            if cert:return cert
        return None


def build(G,m,front,s,info,exact,H=None,extras=None,budget=None,dmax=None):
    """Mask+label variants for girth>=5, exact sums and conditional pair bounds."""
    masks=info['masks'];domains=info['domains'];geo=info['geo']
    variants=[(ns,ls) for ns in masks for ls in info['support'][ns]]
    nv=len(variants);labelidx={e:nv+j for j,e in enumerate(sorted(domains))}
    lp=ExactLP(nv+len(labelidx));nslist=[ns for ns,_ in variants]
    for j,(ns,ls) in enumerate(variants):lp.bounds(j,0,min(s[i] for i in ns))
    for e,i in labelidx.items():lp.bounds(i,min(domains[e]),max(domains[e]))
    for i,v in enumerate(front):
        js=[(j,ns.index(i)) for j,(ns,_) in enumerate(variants) if i in ns]
        lp.eq([(j,1) for j,_ in js],s[i])
        lp.eq([(j,variants[j][1][k]) for j,k in js]+[(labelidx[v,-1-k],-1) for k in range(s[i])],0)
    for i,j in combinations(range(len(front)),2):
        inds=[(k,1) for k,(ns,_) in enumerate(variants) if i in ns and j in ns]
        if inds:lp.le(inds,1)
    if dmax is not None:
        lp.le([(j,1) for j in range(nv)],dmax)
        # Every actual partition exposes at most d deep vertices. Known edge
        # and stub labels sum L, unexposed edge count (3d-sum(s))/2.
        lp.le([(j,3) for j in range(nv)]+[(j,2) for j in labelidx.values()],2*m+sum(s))
        lp.le([(j,-1) for j in labelidx.values()],3*dmax-sum(s)-m)
    if extras is not None:
        for i,b in enumerate(budget):lp.le([(j,extras[ns][i]) for j,(ns,_) in enumerate(variants)],b)
    for i,b in enumerate(info['caps']):lp.le([(j,info['costs'][ns][i]) for j,(ns,_) in enumerate(variants)],b)
    # Each affine pair target has T = constant - sum(weight * variable).
    # Known exact pairs also impose equalities on the discrete labels.
    targets=[]
    for a,b,t,terms in specs(G,m,domains,exact):
        tt=tuple((labelidx[e],w) for e,w in terms)
        targets.append((a,b,t,tt))
        if terms and edge(a,b) in exact:lp.eq(tt,t-exact[edge(a,b)])
    # If two frontier vertices share a newly exposed neighbor, its local
    # identity supplies a conditional upper bound. Pair uniqueness permits
    # an exact affine bound using the free-graph resistance as baseline.
    for i,j in combinations(range(len(front)),2):
        a,b=front[i],front[j];rf=geo.pair(a,b)[1];terms=[]
        for k,(ns,ls) in enumerate(variants):
            if i not in ns or j not in ns:continue
            u,v=ns.index(i),ns.index(j)
            third=ls[3-u-v] if len(ns)==3 else 2
            T=1-F(2*ls[u]+2*ls[v]-third,m)
            if T<rf:terms.append((k,rf-T))
        if terms:targets.append((a,b,rf,tuple(terms)))
    return lp,variants,labelidx,targets


def separate(G,front,variants,targets,lp,H=None,maxiter=30):
    """Exact cuts proposed by numerical inverse/PSD directions.
    A failure to find an exact Farkas certificate is always retained.
    """
    n=len(G);q=len(front);nv=len(variants);nslist=[ns for ns,_ in variants]
    A=np.array([[3*int(i==j)-int(j in G[i]) for j in range(n)] for i in range(n)],dtype=float)
    costs=np.zeros((nv,n,n));small=np.zeros((nv,q,q))
    for k,ns in enumerate(nslist):
        f=np.array([int(i in ns) for i in range(q)]);c=np.outer(f,f)/(6-len(ns));small[k]=c
        for i in ns:
            for j in ns:costs[k,front[i],front[j]]=c[i,j]
    Hf=np.array(H,dtype=float) if H is not None else None
    seen=set();st=Counter()
    def hcut(y):
        y=tuple(int(x) for x in y);g=gcd(*y)
        if not g:return False
        y=tuple(x//g for x in y)
        if next(x for x in y if x)<0:y=tuple(-x for x in y)
        key=('H',y)
        if key in seen:return False
        seen.add(key)
        lp.le([(j,F(sum(y[i] for i in ns)**2,6-len(ns))) for j,ns in enumerate(nslist)],sum(y[i]*H[i][j]*y[j] for i in range(q) for j in range(q)))
        st['response_cuts']+=1;return True
    if H is not None:
        for i in range(q):hcut([int(j==i) for j in range(q)])
        for i,j in combinations(range(q),2):
            for sg in (-1,1):hcut([int(k==i)+sg*int(k==j) for k in range(q)])
    def vcut(k,y):
        # Clip only the proposal, not mathematical decisions. Every integer
        # potential divided by 10000 defines a universally valid exact row.
        y=tuple(int(x) for x in np.rint(np.clip(y,-20,20)*10000))
        key=(k,y)
        if key in seen:return False
        seen.add(key)
        spec=targets[k]
        cs,terms,b=row(G,front,nslist,spec,[F(x,10000) for x in y])
        lp.le(list(enumerate(cs))+list(terms),b)
        st['pair_cuts']+=1;return True
    for it in range(maxiter):
        st['iterations']+=1;r=lp.solve()
        if r.status==2:
            cert=lp.farkas()
            return ('cert' if cert else 'unknown'),cert,dict(st)
        if r.status!=0:return 'unknown',None,dict(st)
        new=0
        if Hf is not None:
            D=Hf-np.einsum('t,tij->ij',r.x[:nv],small)
            ev,U=np.linalg.eigh((D+D.T)/2)
            for k,e in enumerate(ev):
                if e>=-1e-8:break
                new+=hcut(np.rint(U[:,k]*10000))
        D=A-np.einsum('t,tij->ij',r.x[:nv],costs)
        # For an actual mask partition D dominates the true exposed
        # Laplacian. If singular, the zero-sum injections still have a
        # finite grounded maximum; pseudoinverse is just a proposal.
        K=np.linalg.pinv((D+D.T)/2,hermitian=True,rcond=1e-12)
        bad=[]
        for k,(a,b,t,terms) in enumerate(targets):
            T=float(t)-sum(float(w)*r.x[j] for j,w in terms)
            val=K[a,a]+K[b,b]-2*K[a,b]
            if val>T+1e-7:bad.append((val-T,k,a,b))
        for _,k,a,b in sorted(bad,reverse=True)[:32]:new+=vcut(k,K[:,a]-K[:,b])
        if not new:return 'relax',None,dict(st)
    return 'limit',None,dict(st)


def initial(m,g,S):
    import Qdeep108 as d
    from Qmask108 import mask_setup
    setup=mask_setup(m,g,S)
    if setup is None:return 'entrywise',None,{},None
    _,_,H,s,cs,budget=setup
    G,ps=d.known_graph(g,[]);G=[set(v) for v in G]
    ps=d.pentagons(G)
    if ps is None:return 'pentagon',None,{},None
    if not any(s):
        ctx=d.base.Search(m,S,1)
        return ('witness' if d.base.exact_complete(G,ctx) else 'closed'),None,{},None
    ctx=d.base.Search(m,S,1);ds=d.base.possible_n(G,s,0,ctx,ps)
    if not ds:return 'size',None,{},None
    front=list(range(10,20));assert len(G)==20
    fixed={}
    def fix(e,l):
        if e in fixed and fixed[e]!=l:raise ValueError('inconsistent pentagon labels')
        fixed[e]=l
    for p in ps:
        P=set(p)
        for i,v in enumerate(p):
            fix(edge(v,p[(i+1)%5]),2)
            for w in G[v]:
                if w not in P:fix(edge(v,w),1)
            for k in range(3-len(G[v])):fix((v,-1-k),1)
    _,PP,VP=d.data((1,)*5,m);DD=d.dmat((2,)*5,(1,)*5)
    RC=[[F(0) if i==j else (F(2,3) if (i-j)%5 in (1,4) else F(1))-F(DD[i][j],m) for j in range(5)] for i in range(5)]
    exact={(i,j):RC[i][j] if j<5 else PP[i-5][j-5] if i>=5 else VP[i][j-5] for i,j in combinations(range(10),2)}
    why,info,counts=prune(G,m,front,s,tuple(c[0] for c in cs),fixed,exact)
    st={'candidate_counts':counts}
    if why:return 'pair_'+why,None,st,None
    extras={c[0]:c[1] for c in cs}
    lp,variants,labels,targets=build(G,m,front,s,info,exact,H,extras,budget,max(ds))
    st.update({'variants':len(variants),'labels':len(labels),'targets':len(targets)})
    tag,cert,s2=separate(G,front,variants,targets,lp,H)
    st.update(s2)
    # The certificate and its exact integer rows can be independently replayed.
    proof=None if cert is None else {'cert':cert,'rows':[[i,lp.A[i],lp.b[i]] for i,_ in cert]}
    return tag,proof,st,info


def run(path,lo,hi,output):
    import json
    import Qdeep108 as d
    source=json.load(open(path));out=[];ret=[];st=Counter()
    rows=[(idx,r) for idx,r in enumerate(source) if lo<=r[0]<=hi]
    if (lo,hi)==(65,75):assert len(rows)==147
    for k,(idx,(m,g,c,reason)) in enumerate(rows):
        ed=tuple((x,y) for x in range(10) for y in g[x] if x<y)
        S,_,_=d.data((1,)*5,m)
        tag,proof,detail,info=initial(m,g,S)
        st[tag]+=1;out.append([idx,m,ed,tag,detail,proof])
        if tag in ('unknown','relax','limit','witness'):
            ret.append([m,g,c,reason])
        print('FRONT',idx,m,ed,tag,detail,flush=True)
        if output:
            with open(output,'w') as f:json.dump({'complete':k+1==len(rows),'expected':len(rows),'stats':dict(st),'rows':out,'retained':ret+[r for _,r in rows[k+1:]]},f,separators=(',',':'))
    print('FINAL FRONT',lo,hi,dict(st),'retained',len(ret),'total',len(out),flush=True)
    return ret

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('source');p.add_argument('lo',type=int);p.add_argument('hi',type=int);p.add_argument('--output')
    a=p.parse_args();run(a.source,a.lo,a.hi,a.output)
