#!/usr/bin/env python3
"""Exact certificate generator and integer-only replay, one exceptional core column."""
import itertools as it
from math import comb, prod
import argparse, json, time

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def grid(s):return it.product(*(range(n+1) for n in s))
def binprod(s,t):return prod(C(n,k) for n,k in zip(s,t))
def power(a,b):
    p=[0]*(a+b+1)
    for i in range(b+1):p[a+i]=C(b,i)
    for j in range(len(p)-1,3,-1):
        p[j-2]-=3*p[j];p[j-4]-=p[j]
    return (p+[0]*4)[:4]
class Model:
    def __init__(self):self.groups=[];self.eq=[];self.ub=[];self.n=0
    def group(self,states,pop):
        d={s:i+self.n for i,s in enumerate(states)};self.n+=len(d)
        assert d
        self.groups.append((d,pop));return d
    def row(self,d,rhs=0,eq=False):
        d={i:int(v) for i,v in d.items() if v}
        if d or rhs: (self.eq if eq else self.ub).append((d,int(rhs)))
    def solve(self):
        import numpy as np
        from scipy.sparse import coo_matrix
        from scipy.optimize import linprog
        rows=self.eq+[(dict.fromkeys(d.values(),1),p) for d,p in self.groups]
        def sp(rows,extra=False):
            I=[];J=[];V=[];rhs=[]
            for k,(d,b) in enumerate(rows):
                rhs.append(b)
                for i,v in d.items():I.append(k);J.append(i);V.append(v)
                if extra and k<4:I.extend((k,k));J.extend((self.n+k,self.n+4+k));V.extend((1,-1))
            return coo_matrix((V,(I,J)),shape=(len(rows),self.n+8)).tocsr(),np.array(rhs)
        A,b=sp(rows,True); U,v=sp(self.ub)
        c=np.r_[np.zeros(self.n),np.ones(8)]
        t=time.time();res=linprog(c,A_eq=A,b_eq=b,A_ub=U,b_ub=v,bounds=(0,None),method='highs-ipm',options={'time_limit':120})
        print('LP',self.n,len(self.eq),len(self.ub),res.status,res.fun,'seconds',round(time.time()-t,2),flush=True)
        if not res.success or res.fun<1e-8:return None
        for scale in [10**4,10**6,10**8,10**10]:
            al=[round(x*scale) for x in res.eqlin.marginals[:len(self.eq)]]
            be=[min(0,round(x*scale)) for x in res.ineqlin.marginals]
            margin=self.verify(al,be)
            if margin>0:
                return {'eq':[[i,x] for i,x in enumerate(al) if x], 'ub':[[i,x] for i,x in enumerate(be) if x], 'margin':margin}
        return None
    def verify(self,al,be):
        assert len(al)==len(self.eq) and len(be)==len(self.ub) and all(type(x) is int for x in al+be) and all(x<=0 for x in be)
        w=[0]*self.n;L=0
        for mult, (d,b) in zip(al+be,self.eq+self.ub):
            if mult:
                L+=mult*b
                for i,v in d.items():w[i]+=mult*v
        return L-sum(p*max(w[i] for i in d.values()) for d,p in self.groups)
    def replay(self,cert):
        def dense(rows,n):
            a=[0]*n;seen=set()
            for i,v in rows:
                assert type(i) is int and type(v) is int and 0<=i<n and i not in seen
                seen.add(i);a[i]=v
            return a
        margin=self.verify(dense(cert['eq'],len(self.eq)),dense(cert['ub'],len(self.ub)))
        assert margin==cert['margin'] and margin>0,margin
        return margin

def make(q,b,z1,degree=None,forced=None,max_b=None):
    assert q in (7,8) and b==q+1 and 0<z1<11-q
    z=11-q; sizes=(b,1,11-b,z-z1,z1);m=Model(); X=[];Y={};states=list(grid(sizes))
    for a in range(q+1):
        def good(s):
            B,E,Cc,Z0,Z1=s
            if a==0:return s==sizes
            if a+B+E+Cc>12:return False
            if max_b is not None and B>max_b:return False
            if Z0 and (a+1+B>12 or a==q):return False
            if Z1 and (a+1+B+E>12 or a==q):return False
            if forced and a+B+E+Cc==12:return False
            return True
        X.append(m.group([s for s in states if good(s)],C(q,a)))
    for s in states:
        B,E,Cc,Z0,Z1=s
        def good(d):
            if sum(s)==0:return d==q
            if Z0+Z1==0 and d+B+E+Cc>12:return False
            if Z0+Z1>0 and d==q:return False
            if Z0 and d+B+1>12:return False
            if Z1 and d+B+E+1>12:return False
            if degree is not None and E and d>degree:return False
            if degree is not None and s==(0,1,0,0,0) and d!=degree:return False
            return True
        Y[s]=m.group([d for d in range(q+1) if good(d)],binprod(sizes,s))
    coeffs={}
    for a,da in enumerate(X):
        for (B,E,Cc,Z0,Z1),i in da.items():
            coeffs[i]=[u+Z0*v+Z1*w for u,v,w in zip(power(a,B+E+Cc),power(a+1,B),power(a+1,B+E))]
    for j in range(4):m.row({i:v[j] for i,v in coeffs.items()},eq=True)
    for s in states:
        for a,da in enumerate(X):
            if a==0:continue
            row={i:binprod(t,s) for t,i in da.items() if all(x>=y for x,y in zip(t,s))}
            row.update({i:-C(d,a) for d,i in Y[s].items() if d>=a})
            m.row(row,eq=True)
    for a in range(1,q):
        for s in states[1:]:
            if sum(s)>4:continue
            row={i:-C(q,a+1) for t,i in X[a].items() if all(x>=y for x,y in zip(t,s))}
            row.update({i:C(q,a) for t,i in X[a+1].items() if all(x>=y for x,y in zip(t,s))})
            m.row(row)
    for s in states:
        for j,n in enumerate(sizes):
            if s[j]==n:continue
            t=s[:j]+(s[j]+1,)+s[j+1:]
            for d0 in range(1,min(3,q)+1):
                row={i:-(n-s[j]) for d,i in Y[s].items() if d>=d0}
                row.update({i:s[j]+1 for d,i in Y[t].items() if d>=d0})
                m.row(row)
    return m

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('q',type=int,choices=[7,8])
    p.add_argument('z1',type=int)
    p.add_argument('--max-b',type=int,default=6)
    p.add_argument('--degree',type=int)
    p.add_argument('--forced',action='store_true')
    p.add_argument('--certificate',default='certificate.json')
    p.add_argument('--verify',action='store_true')
    a=p.parse_args()
    m=make(a.q,a.q+1,a.z1,a.degree,a.forced,a.max_b)
    if a.verify:
        with open(a.certificate) as f:cert=json.load(f)
    else:
        cert=m.solve()
        if cert is None:raise SystemExit('No strict integer certificate found; not an exclusion.')
        with open(a.certificate,'w') as f:json.dump(cert,f,separators=(',',':'))
    print('EXACT CERTIFICATE VERIFIED:',a.q,a.z1,m.replay(cert),flush=True)
