#!/usr/bin/env python3
"""Exact rational certificate coupling four-gap permutation packing and edges.
Replay requires only stdlib and cycle-rank-frontier-agent26.py. SciPy only generates duals.
"""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache
from pathlib import Path
import runpy,sys,json,base64,gzip
BASE=runpy.run_path(str(Path(__file__).with_name('cycle-rank-frontier-agent26.py')))
C,Hrows,shadow=BASE['C'],BASE['Hrows'],BASE['shadow']
SCALE=10**16

class LP:
    def __init__(self):self.c=[];self.bounds=[];self.eq=[];self.le=[]
    def var(self,c=0,lo=0,hi=None):
        assert hi is not None and lo<=hi
        i=len(self.c);self.c.append(Q(c));self.bounds.append((Q(lo),Q(hi)));return i
    def add(self,terms,rhs=0,eq=False):
        d={}
        for i,a in terms:
            if a:d[i]=d.get(i,0)+Q(a)
        (self.eq if eq else self.le).append(({i:a for i,a in d.items() if a},Q(rhs)))
    def lower(self,dual):
        # For min c*x, negative multipliers on <= rows, free on equalities.
        z=self.c.copy();b=Q(0)
        assert len(dual)==2
        for rs,ds,eq in [(self.le,dual[0],False),(self.eq,dual[1],True)]:
            prev=-1
            for i,a in ds:
                assert prev<i<len(rs) and isinstance(a,int) and (eq or a<=0);prev=i
                y=Q(a,SCALE);r,rhs=rs[i];b+=y*rhs
                for j,v in r.items():z[j]-=y*v
        return b+sum(min(a*l,a*u) for a,(l,u) in zip(z,self.bounds))
    def generate(self):
        import numpy as np
        from scipy.optimize import linprog
        from scipy.sparse import lil_matrix
        def mat(rs):
            a=lil_matrix((len(rs),len(self.c)),dtype=float)
            for i,(r,b) in enumerate(rs):
                for j,v in r.items():a[i,j]=float(v)
            return a.tocsr(),np.array([float(b) for _,b in rs])
        A,b=mat(self.le);E,f=mat(self.eq)
        res=linprog(np.array(self.c,float),A_ub=A,b_ub=b,A_eq=E,b_eq=f,bounds=[(float(l),float(u))for l,u in self.bounds],method='highs')
        assert res.success,res.message
        dual=[[[i,int(round(float(a)*SCALE))] for i,a in enumerate(z) if round(float(a)*SCALE)] for z in [res.ineqlin.marginals,res.eqlin.marginals]]
        return dual,self.lower(dual),res.fun

@lru_cache(None)
def min_support(a,r):return next(z for z in range(r+1) if C(z,2)>=a)


def local(n,k,m,lam):
    N=C(n,k);h=n-2*k;v=n-k;L=LP();assert h==4
    d=C(v,k);dd=C(v-1,k);R=k+2;Jmax=C(R,k)
    elo=max(m-1,(m*d-C(n-1,k))//2+1);ehi=m*m//4
    if elo>ehi:return None
    E=L.var(c=-Q(2,d)-lam,lo=elo,hi=ehi);degmax=m-1
    D={a:L.var(hi=m) for a in range(1,degmax+1)}
    L.add([(i,1) for i in D.values()],m,True)
    L.add([(i,a) for a,i in D.items()]+[(E,-2)],0,True)
    J={j:L.var(hi=min(m*(m-1),m*C(k,j)*C(v,k-j))) for j in range(k)}
    L.add([(J[0],1),(E,-2)],0,True);L.add([(i,1) for i in J.values()],m*(m-1),True)
    for H in Hrows(n,k)[1:]:L.add([(J[j],-H[j]) for j in J],m)
    W={j:L.var(hi=m*degmax*(degmax-1)) for j in range(max(1,k-h),k)}
    L.add([(i,1) for i in W.values()]+[(i,-a*(a-1)) for a,i in D.items()],0,True)
    for j,i in W.items():L.add([(i,1),(J[j],-min(degmax,C(h+j,k)))])
    for H in Hrows(v,h)[1:]:L.add([(W[j],-H[j-k+h]) for j in W]+[(E,-2)])
    # At level k+1 use ordered profiles. The central level is symmetric under
    # complementation: canonicalize a<=b and average mirrored moments. Support
    # sizes enter linearly, so use the four corners of their allowed rectangle.
    X1={};nc=C(n,k+1)
    for a in range(min(m,k+1)+1):
        for b in range(min(m-a,dd)+1):
            if not(a or b) or (a*b and (max(a,b)>degmax or a*b>ehi)):continue
            cost=Q(2*N,nc)*Q(k+1-a,k+1)*Q(dd-b,dd) if a*b else 0
            X1[a,b]=L.var(c=cost,hi=nc)
    def t1(f):return [(i,f(a,b)) for (a,b),i in X1.items()]
    L.add(t1(lambda a,b:1),nc)
    L.add(t1(lambda a,b:a),m*C(v,1),True);L.add(t1(lambda a,b:b),m*C(v,3),True)
    L.add(t1(lambda a,b:a*(a-1))+[(J[j],-C(h+j,k+1-2*k+j)) for j in J],0,True)
    L.add(t1(lambda a,b:b*(b-1))+[(J[j],-C(h+j,k+3-2*k+j)) for j in J],0,True)
    L.add(t1(lambda a,b:a*b)+[(E,-2*C(h,1))],0,True)
    L.add(t1(lambda a,b:a*(a-1)*b)+[(W[j],-C(n-3*k+j,k+1-2*k+j)) for j in W],0,True)
    L.add(t1(lambda a,b:a*b*(b-1))+[(W[j],-C(n-3*k+j,k+3-2*k+j)) for j in W],0,True)
    L.add(t1(lambda a,b:-a if a*b else 0)+[(i,shadow(a,v,h,1)) for a,i in D.items()])
    L.add(t1(lambda a,b:-b if a*b else 0)+[(i,shadow(a,v,h,3)) for a,i in D.items()])
    X2={};nc=C(n,R)
    for a in range(min(m,Jmax)+1):
        for b in range(a,min(m-a,Jmax)+1):
            if not(a or b) or (a*b and (max(a,b)>degmax or a*b>ehi)):continue
            us=sorted({min_support(a,R),min(R,2*a)}) if a*b else [0]
            vs=sorted({min_support(b,R),min(R,2*b)}) if a*b else [0]
            for u in us:
                for vv in vs:
                    cost=Q(N,nc)*(1-Q(a*b,Jmax*Jmax)-Q(u,R)*(1-Q(b,Jmax))-Q(vv,R)*(1-Q(a,Jmax))) if a*b else 0
                    X2[a,b,u,vv]=L.var(c=cost,hi=nc)
    def t2(f):return [(i,f(a,b,u,vv)) for (a,b,u,vv),i in X2.items()]
    L.add(t2(lambda a,b,u,vv:1),nc)
    L.add(t2(lambda a,b,u,vv:Q(a+b,2)),m*C(v,2),True)
    L.add(t2(lambda a,b,u,vv:Q(a*(a-1)+b*(b-1),2))+[(J[j],-C(h+j,R-2*k+j)) for j in J],0,True)
    L.add(t2(lambda a,b,u,vv:a*b)+[(E,-2*C(h,2))],0,True)
    L.add(t2(lambda a,b,u,vv:Q(a*b*(a+b-2),2))+[(W[j],-C(n-3*k+j,R-2*k+j)) for j in W],0,True)
    L.add(t2(lambda a,b,u,vv:-Q(a+b,2) if a*b else 0)+[(i,shadow(a,v,h,2)) for a,i in D.items()])
    L.add(t2(lambda a,b,u,vv:Q(b*u+a*vv,2) if a*b else 0)+t1(lambda a,b:-3*b if a*b else 0),0,True)
    L.add(t2(lambda a,b,u,vv:Q(u+vv,2) if a*b else 0)+t1(lambda a,b:-min(v-1,3*b) if a*b else 0))
    L.add(t2(lambda a,b,u,vv:-Q(u+vv,2) if a*b else 0)+t1(lambda a,b:shadow(b,v-1,3,1) if a*b else 0))
    return L


def harmonic_gap(n,k,A,B):
    N=C(n,k);alpha=C(n-1,k-1);p=Q(alpha+1,N);q=Q(k*(n-k),n*(n-1));d=C(n-k,k);r=Q(k,n-k);v=p*(1-p)
    h=[Q(C(n-k-i,k-i),d) for i in range(k+1)]
    U=[]
    for m in range(1,n):
        rem=alpha+1;total=0
        for j in range(min(m,k),-1,-1):
            take=min(rem,C(m,j)*C(n-m,k-j));total+=j*take;rem-=take
        assert rem==0
        U.append(min((Q(total,N)-p*Q(m*k,n))/q,m*B,(n-m)*A))
    L=LP();g=[L.var(hi=A+B) for _ in range(n-1)]
    z=L.var(hi=n*v/q);w={i:L.var(c=r+(-1)**i*h[i],hi=v) for i in range(2,k+1)}
    for l,u in enumerate(U,1):L.add([(j,Q(min(l,m))-Q(l*m,n)) for m,j in enumerate(g,1)],u)
    L.add([(j,-n*u) for j,u in zip(g,U)]+[(z,1)])
    L.add([(j,m*(n-m)) for m,j in enumerate(g,1)]+[(z,-1)]+[(j,-Q(i*(n-i+1))/q) for i,j in w.items()])
    L.add([(z,q/n)]+[(j,1) for j in w.values()],v,True)
    return L,p,d,r,v


def replay(rec):
    n,k=rec['n'],rec['k'];lam=Q(rec['lam']);A,B=Q(rec['A']),Q(rec['B']);L=BASE['shore_cap'](n,k)
    margins=[];assert len(rec['local'])==L-1
    for m,dual in zip(range(2,L+1),rec['local']):
        lp=local(n,k,m,lam)
        if lp is None:assert dual is None;continue
        bound=lp.lower(dual);assert bound>0,(m,bound);margins.append((bound,m))
    lb,m=min(margins);print('local envelope margin >',float(lb),'at order',m,flush=True)
    lp,p,d,r,v=harmonic_gap(n,k,A,B);bound=lp.lower(rec['gap'])
    Elow=(bound+p*p-r*v)*d/p
    Ehigh=Q(2*(C(n,k)-2*(C(n-1,k-1)+1)),C(n-1,k-1)+1)/lam
    assert Elow>Ehigh,(Elow,Ehigh)
    print('global average upper',Ehigh,'lower >',float(Elow),'margin >',float(Elow-Ehigh),flush=True)


def main():
    path=Path(__file__).with_name('four-gap-degree-agent26.b64')
    if len(sys.argv)>1 and sys.argv[1]=='generate':
        n,k=18,7;lam=Q(53,1000);A=Q(299,1000);B=Q(3,5);L=BASE['shore_cap'](n,k);ls=[]
        for m in range(2,L+1):
            lp=local(n,k,m,lam)
            if lp is None:ls.append(None);continue
            dual,bound,num=lp.generate();assert bound>0,(m,bound,num);ls.append(dual)
            print('PASS local',m,'bound',float(bound),'proposed',num,'multipliers',sum(map(len,dual)),flush=True)
        lp,p,d,r,v=harmonic_gap(n,k,A,B);dual,lb,num=lp.generate();rec=dict(n=n,k=k,lam=str(lam),A=str(A),B=str(B),local=ls,gap=dual)
        path.write_text(base64.b64encode(gzip.compress(json.dumps(rec,separators=(',',':')).encode(),mtime=0)).decode()+'\n')
    rec=json.loads(gzip.decompress(base64.b64decode(path.read_text())))
    replay(rec)

if __name__=='__main__':main()
