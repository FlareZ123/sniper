#!/usr/bin/env python3
"""Exact shared-core and exceptional-column exclusion replay, Agent116."""
import itertools as it
from collections import defaultdict
import argparse,base64,gzip,json
from pathlib import Path
from math import comb
from functools import lru_cache

R=[(1,0,0,0)]
for j in range(31):
    z=R[-1];R.append((-z[3],z[0],z[1]-3*z[3],z[2]))
@lru_cache(None)
def ch(n,k):return comb(n,k) if 0<=k<=n else 0
def bc(v,w):
    r=1
    for a,b in zip(v,w):
        if b>a:return 0
        r*=ch(a,b)
    return r
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def mul(a,b):return tuple(sum(a[i]*b[j]*R[i+j][k] for i in range(4) for j in range(4)) for k in range(4))
@lru_cache(None)
def yr(n):return tuple(sum(ch(n,j)*R[j][k] for j in range(n+1)) for k in range(4))
@lru_cache(None)
def yn(n):return (yr(n)[0]-1,*yr(n)[1:])
def support(c):return sum(1<<i for i,x in enumerate(c) if x)

def solve(data,limit=20):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    labels,E,eb,U,ub,enames,unames=data
    n=len(labels);obj=np.zeros(n+8);obj[-8:]=1
    EE=[row.copy() for row in E]
    for i,row in enumerate(EE[-4:]):row[n+2*i]=1;row[n+2*i+1]=-1
    def mat(rows):
        a,b,d=[],[],[]
        for i,row in enumerate(rows):
            for j,v in row.items():
                if v:a.append(i);b.append(j);d.append(v)
        return coo_matrix((d,(a,b)),shape=(len(rows),len(obj))).tocsr()
    return linprog(obj,A_eq=mat(EE),b_eq=eb,A_ub=mat(U),b_ub=ub,bounds=(0,None),method='highs',options={'time_limit':limit})


def expand(pairs,n):
    vals=[0]*n
    for i,v in pairs:
        assert type(i) is int and type(v) is int and 0<=i<n and v!=0 and vals[i]==0
        vals[i]=v
    return vals


@lru_cache(None)
def signature(rows,d):
 c=len(rows); deg=[sum((m&s)==s for m in rows) for s in range(1<<d)]
 return tuple(sum(ch(deg[s],a) for s in range(1<<d) if s.bit_count()==b) for a in range(c+1) for b in range(d+1))

@lru_cache(None)
def all_outer(C,D,emin,emax):
    out=[];P=list(it.permutations(range(D)));full=(1<<D)-1
    perm=[[sum(1<<p[j] for j in range(D) if mask>>j&1) for mask in range(1<<D)] for p in P]
    for rows in it.combinations_with_replacement(range(full),C):
        n=sum(m.bit_count() for m in rows)
        if not emin<=n<=emax:continue
        if any(tuple(sorted(p[m] for m in rows))<rows for p in perm):continue
        sig=signature(rows,D);om=max(a+b for a in range(C+1) for b in range(D+1) if sig[a*(D+1)+b])
        if om>C:continue
        out.append((rows,sig))
    return out

def supports(C,D,emin=0,emax=100,exterior8=True):
    outer=all_outer(C,D,emin,emax);cap=defaultdict(dict);full=set();clcap={}
    for rows,sig in outer:
        full.add(sig);n=C+D;allmask=(1<<n)-1
        cm=[0]*(1<<n);om=[0]*(1<<n);maxcl=[]
        for a in range(1<<C):
            nbr=(1<<D)-1
            for i in range(C):
                if a>>i&1:nbr &= rows[i]
            for b in range(1<<D):
                m=a|(b<<C)
                if b&nbr==b:
                    cm[m]=1
                    if m.bit_count()==C:maxcl.append(m)
        for m in range(1<<n):
            if cm[m]:om[m]=m.bit_count()
            else:om[m]=max(om[m^(1<<i)] for i in range(n) if m>>i&1)
        comp=[allmask^m for m in maxcl]
        for a in range(1<<C):
            for b in range(1<<D):
                m=a|(b<<C); c=a.bit_count(); d=b.bit_count()
                bound=8-max(om[m&v] for v in comp) if exterior8 else 12
                if cm[m]:clcap[c,d]=max(clcap.get((c,d),-1),bound)
                inds=[i for i in range(D) if b>>i&1]
                local=tuple(sorted(sum(1<<j for j,i in enumerate(inds) if rows[k]>>i&1) for k in range(C) if a>>k&1))
                p=signature(local,d)
                key=(c,d,om[m],p)
                cap[key][sig]=max(cap[key].get(sig,-1),bound)
    return full,cap,clcap,len(outer)

def robust(q,B,tail=True,exterior8=False,threshold_limit=100000,emin=0,emax=100,support_rows=True):
    r=12;C=12-B;D=11-q;N=(B,C,D)
    full,compat,clcap,outer_count=supports(C,D,emin,emax,exterior8)
    ps=sorted(compat)
    T=list(it.product(range(B+1),range(C+1),range(D+1)))[1:]
    T=[t for t in T if sum(t)<=r]
    # t may represent a C-D clique, so its count can be 0.
    states=[];groups={};xs={};ys={};labels=[];xc={};yc={}
    for i,(c,d,om,p) in enumerate(ps):
      for b in range(B+1):
        if b+om>r:continue
        res=(0,0,0,0)
        for u in range(c+1):
          for v in range(d+1):
            n=p[u*(d+1)+v]
            if n:res=add(res,tuple(n*x for x in R[u+v]))
        res=mul(res,yr(b))
        states.append((b,c,d,om,p,res))
    def moment(s,t):
        b,c,d,om,p,res=s;i,j,k=t
        return ch(b,i)*p[j*(d+1)+k] if j<=c and k<=d else 0
    for a in range(q+1):
        xc[a]=[i for i,(b,c,d,om,p,z) in enumerate(states) if (a!=0 or (b,c,d)==N) and a+d<=q and a+b+om<=r and (a!=0 or p in full) and any(v>=a for v in compat[c,d,om,p].values())]
        for i in xc[a]:xs[a,i]=len(labels);labels.append(('x',a,i))
    for t in T:
        dmax=min(q-t[2],r-sum(t),clcap.get(t[1:],-1))
        if dmax<0:continue
        yc[t]=list(range(dmax+1))
        for d in yc[t]:ys[t,d]=len(labels);labels.append(('y',t,d))
    E=[];eb=[];U=[];ub=[];enames=[];unames=[]
    def eq(row,rhs,name):E.append(row);eb.append(rhs);enames.append(name)
    def le(row,rhs,name):U.append(row);ub.append(rhs);unames.append(name)
    for a in xc:eq({xs[a,i]:1 for i in xc[a]},ch(q,a),('xcount',a))
    if support_rows:
      global_idx={states[i][4]:xs[0,i] for i in xc[0]}
      for a in range(1,q+1):
        groups=defaultdict(list)
        for i in xc[a]:
          b,c,d,om,p,_=states[i]
          supp=tuple(sorted(global_idx[g] for g,v in compat[c,d,om,p].items() if v>=a))
          groups[supp].append(xs[a,i])
        for supp,group in groups.items():
          if len(supp)==len(global_idx):continue
          le({**{k:1 for k in group},**{k:-ch(q,a) for k in supp}},0,('compat',a,supp))
    # Moments include a=0, so Y populations are tied to the selected base profile.
    for t in yc:
        for a in xc:
            if a>max(yc[t]):continue
            row={xs[a,i]:v for i in xc[a] if (v:=moment(states[i],t))}
            row.update({ys[t,d]:-ch(d,a) for d in yc[t] if d>=a})
            if row:eq(row,0,('moment',a,t))
    if tail:
      # Monotone features of induced colored neighborhoods: all unweighted rectangle counts,
      # pure B/C/D vertex counts and B-weighted counts. Track one threshold at a time.
      seen=set()
      for t in yc:
        v=[moment(s,t) for s in states];levels=sorted(set(v)-{0})
        # Only distinct levels, each set includes all states with count >= threshold.
        for n in levels:
          ge=tuple(i for i,z in enumerate(v) if z>=n)
          if ge in seen:continue
          seen.add(ge)
          gs=set(ge)
          for a in range(q):
            right=[i for i in xc[a+1] if i in gs]
            if not right:continue
            left=[i for i in xc[a] if i in gs]
            le({**{xs[a+1,i]:a+1 for i in right},**{xs[a,i]:-(q-a) for i in left}},0,('xtail',a,t,n))
          if len(seen)>=threshold_limit:break
        if len(seen)>=threshold_limit:break
      for t in yc:
        for i in range(3):
          s=tuple(x+(j==i) for j,x in enumerate(t))
          if s not in yc:continue
          for d in yc[s][1:]:le({**{ys[s,c]:t[i]+1 for c in yc[s] if c>=d},**{ys[t,c]:-(N[i]-t[i]) for c in yc[t] if c>=d}},0,('ytail',t,i,d))
    for i in range(4):
        row={xs[a,j]:z for a in xc for j in xc[a] if (z:=mul(R[a],states[j][-1])[i])}
        eq(row,0,('res',i))
    return labels,E,eb,U,ub,enames,unames,states,xc,yc,xs,ys

def check_robust(data,eq,ub):
    labels,E,eb,U,bb,enames,unames,states,xc,yc,xs,ys=data
    assert len(eq)==len(E) and len(ub)==len(U) and all(v<=0 for v in ub)
    coeff=[0]*len(labels);lo=sum(a*b for a,b in zip(eq,eb))+sum(a*b for a,b in zip(ub,bb))
    for rows,muls in ((E,eq),(U,ub)):
        for row,m in zip(rows,muls):
            if m:
                for k,v in row.items():coeff[k]+=v*m
    # For each Y group, its count is the a=0 transpose moment, a nonnegative
    # linear function of the selected global X0 state. Fold its exact upper support
    # into the X0 coefficients, then bound all X groups by fixed populations.
    seen=set()
    for t,ds in yc.items():
        keys=[ys[t,d] for d in ds];assert not seen.intersection(keys);seen.update(keys)
        z=max(coeff[k] for k in keys)
        for i in xc[0]:
            b,c,d,om,p,res=states[i];j,k,l=t
            if k<=c and l<=d:coeff[xs[0,i]]+=z*ch(b,j)*p[k*(d+1)+l]
    hi=0
    for row,rhs,name in zip(E,eb,enames):
        if name[0]!='xcount':continue
        assert all(v==1 for v in row.values()) and not seen.intersection(row)
        seen.update(row);hi+=rhs*max(coeff[k] for k in row)
    assert seen==set(range(len(coeff)))
    return lo,hi,lo-hi

def robust_cert(data,res):
    assert res.success and res.fun>1e-8
    for scale in (10**5,10**6,10**7,10**8,10**9):
        eq=[round(float(v)*scale) for v in res.eqlin.marginals]
        uu=[min(0,round(float(v)*scale)) for v in res.ineqlin.marginals]
        for i,name in enumerate(data[5]):
            if name[0]=='xcount':eq[i]=0
        lo,hi,margin=check_robust(data,eq,uu)
        if margin>0:break
    assert margin>0
    return {'scale':scale,'eq':[(i,v) for i,v in enumerate(eq) if v],'ub':[(i,v) for i,v in enumerate(uu) if v],'margin':margin}


def cases():
    # The full edge-count range for four residual core vertices, four marks.
    for l,h in ((0,6),(7,9),(10,12)): yield ('robust',7,8,l,h)

def data_for(case):
    kind,q,B,*args=case
    assert kind=='robust'
    l,h=args;return robust(q,B,emin=l,emax=h,exterior8=True)

def main():
    p=argparse.ArgumentParser();p.add_argument('certificate',type=Path);p.add_argument('--generate',action='store_true');args=p.parse_args()
    cs=list(cases())
    if args.generate:
        out=[]
        for case in cs:
            data=data_for(case);res=solve(data[:7],limit=120)
            cert=robust_cert(data,res)
            cert['case']=list(case);out.append(cert);print(case,cert['margin'],flush=True)
        args.certificate.write_bytes(base64.b64encode(gzip.compress(json.dumps(out,separators=(',',':')).encode(),mtime=0)))
    certs=json.loads(gzip.decompress(base64.b64decode(args.certificate.read_bytes(),validate=True)))
    assert [tuple(c['case']) for c in certs]==cs
    for case,c in zip(cs,certs):
        data=data_for(case);eq=expand(c['eq'],len(data[1]));ub=expand(c['ub'],len(data[3]))
        lo,hi,margin=check_robust(data,eq,ub)
        assert margin==c['margin'] and margin>0
        print(case,'eq',len(eq),'ineq',len(ub),'lower',lo,'upper',hi,'margin',margin,flush=True)
    print('PASS: three universal shared-eight intervals')
if __name__=='__main__':main()
