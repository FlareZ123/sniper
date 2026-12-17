#!/usr/bin/env python3
"""High common-core exclusion: exact outer shape, rectangle and whole-Q constraints."""
from itertools import product, permutations, combinations_with_replacement
from collections import defaultdict
from functools import lru_cache
from math import comb
from pathlib import Path
import argparse,json,time

@lru_cache(None)
def ch(n,k):return comb(n,k) if 0<=k<=n else 0
R=[(1,0,0,0)]
for j in range(31):
    z=R[-1];R.append((-z[3],z[0],z[1]-3*z[3],z[2]))
@lru_cache(None)
def yr(a,b):return tuple(sum(ch(b,j)*R[a+j][i] for j in range(b+1)) for i in range(4))
@lru_cache(None)
def signature(rows,d):
    c=len(rows); deg=[sum((m&s)==s for m in rows) for s in range(1<<d)]
    return tuple(sum(ch(deg[s],a) for s in range(1<<d) if s.bit_count()==b) for a in range(c+1) for b in range(d+1))

@lru_cache(None)
def outer(C,D,emin,emax):
    full=(1<<D)-1; P=list(permutations(range(D)))
    perm=[[sum(1<<p[j] for j in range(D) if mask>>j&1) for mask in range(1<<D)] for p in P]
    out=[]
    for rows in combinations_with_replacement(range(full),C):
        n=sum(m.bit_count() for m in rows)
        if not emin<=n<=emax:continue
        if any(tuple(sorted(p[m] for m in rows))<rows for p in perm):continue
        sig=signature(rows,D);om=max(a+b for a in range(C+1) for b in range(D+1) if sig[a*(D+1)+b])
        if om<=C:out.append((rows,sig))
    return out

def supports(C,D,emin,emax,exterior8,subset=None):
    out=outer(C,D,emin,emax)
    if subset is not None:out=[out[i] for i in subset]
    cap=defaultdict(dict);full=set();clcap={}
    for rows,sig in out:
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
        for b in range(1<<D):
            inds=[i for i in range(D) if b>>i&1];d=b.bit_count()
            rowproj=[sum(1<<j for j,i in enumerate(inds) if m>>i&1) for m in rows]
            for a in range(1<<C):
                m=a|(b<<C); c=a.bit_count()
                bound=8-max(om[m&v] for v in comp) if exterior8 else 12
                if cm[m]:clcap[c,d]=max(clcap.get((c,d),-1),bound)
                local=tuple(sorted(rowproj[k] for k in range(C) if a>>k&1));p=signature(local,d)
                key=(c,d,om[m],p);cap[key][sig]=max(cap[key].get(sig,-1),bound)
    return full,cap,clcap,len(out)

def model(q,B,emin,emax,exterior8=True,tail=True,support_rows=True,subset=None,bfull=None):
    r=12;C=12-B;D=11-q;N=(B,C,D)
    full,compat,clcap,outer_count=supports(C,D,emin,emax,exterior8,subset)
    if not full:return None
    ps=sorted(compat);T=[t for t in product(range(B+1),range(C+1),range(D+1)) if 0<sum(t)<=r]
    states=[];xs={};ys={};labels=[];xc={};yc={}
    for c,d,om,p in ps:
        for b in range(B+1):
            if b+om>r:continue
            res=tuple(sum(p[u*(d+1)+v]*yr(u+v,b)[k] for u in range(c+1) for v in range(d+1)) for k in range(4))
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
                le({**dict.fromkeys(group,1),**dict.fromkeys(supp,-ch(q,a))},0,('compat',a,supp))
    mt={t:[moment(s,t) for s in states] for t in yc}
    for t in yc:
        mv=mt[t]
        for a in xc:
            row={xs[a,i]:mv[i] for i in xc[a] if mv[i]}
            row.update({ys[t,d]:-ch(d,a) for d in yc[t] if d>=a})
            if row:eq(row,0,('moment',a,t))
    if tail:
        seen=set()
        for t in yc:
            v=mt[t];levels=sorted(set(v)-{0})
            for n in levels:
                ge=tuple(i for i,z in enumerate(v) if z>=n)
                if ge in seen:continue
                seen.add(ge);gs=set(ge)
                for a in range(q):
                    right=[i for i in xc[a+1] if i in gs]
                    if not right:continue
                    left=[i for i in xc[a] if i in gs]
                    le({**{xs[a+1,i]:a+1 for i in right},**{xs[a,i]:-(q-a) for i in left}},0,('xtail',a,t,n))
        for t in yc:
            for i in range(3):
                s=tuple(x+(j==i) for j,x in enumerate(t))
                if s not in yc:continue
                for d in yc[s][1:]:le({**{ys[s,c]:t[i]+1 for c in yc[s] if c>=d},**{ys[t,c]:-(N[i]-t[i]) for c in yc[t] if c>=d}},0,('ytail',t,i,d))
    if bfull is not None:
        assert all(states[i][1:3]==(0,0) for i in xc[q])
        assert sorted(states[i][0] for i in xc[q])==list(range(13-q))
        i,=[i for i in xc[q] if states[i][0]==bfull]
        eq({xs[q,i]:1},1,('fullq',bfull))
    def residue(a,s):
        b,c,d,om,p,_=s
        return tuple(sum(p[u*(d+1)+v]*yr(a+u+v,b)[k] for u in range(c+1) for v in range(d+1)) for k in range(4))
    rr={xs[a,j]:residue(a,states[j]) for a in xc for j in xc[a]}
    for i in range(4):eq({v:z[i] for v,z in rr.items() if z[i]},0,('res',i))
    return labels,E,eb,U,ub,enames,unames,states,xc,yc,xs,ys,outer_count

def check(data,eq,ub):
    labels,E,eb,U,bb,enames,unames,states,xc,yc,xs,ys,_=data
    assert len(eq)==len(E) and len(ub)==len(U) and all(type(v) is int and v<=0 for v in ub) and all(type(v) is int for v in eq)
    coeff=[0]*len(labels);lo=sum(a*b for a,b in zip(eq,eb))+sum(a*b for a,b in zip(ub,bb))
    for rows,muls in ((E,eq),(U,ub)):
        for row,m in zip(rows,muls):
            if m:
                for k,v in row.items():coeff[k]+=v*m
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

def generate(data,limit=300):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    labels,E,eb,U,ub,enames,unames,*_=data
    n=len(labels);obj=np.zeros(n+8);obj[-8:]=1
    EE=E[:-4]+[row|{n+2*i:1,n+2*i+1:-1} for i,row in enumerate(E[-4:])]
    def mat(rows):
        a,b,d=[],[],[]
        for i,row in enumerate(rows):
            for j,v in row.items():
                if v:a.append(i);b.append(j);d.append(v)
        return coo_matrix((d,(a,b)),shape=(len(rows),len(obj))).tocsr()
    res=linprog(obj,A_eq=mat(EE),b_eq=eb,A_ub=mat(U),b_ub=ub,bounds=(0,None),method='highs-ipm',options={'time_limit':limit})
    assert res.success and res.fun>1e-8,res.message
    for scale in (10**5,10**6,10**7,10**8,10**9,10**10):
        eq=[round(float(v)*scale) for v in res.eqlin.marginals]
        uu=[min(0,round(float(v)*scale)) for v in res.ineqlin.marginals]
        for i,name in enumerate(enames):
            if name[0]=='xcount':eq[i]=0
        lo,hi,margin=check(data,eq,uu)
        if margin>0:break
    assert margin>0
    return {'scale':scale,'eq':[(i,v) for i,v in enumerate(eq) if v],'ub':[(i,v) for i,v in enumerate(uu) if v],'lo':lo,'hi':hi,'margin':margin}

def expand(pairs,n):
    vals=[0]*n
    for i,v in pairs:
        assert type(i) is int and type(v) is int and 0<=i<n and v!=0 and vals[i]==0
        vals[i]=v
    return vals

G76=[[3,4,6,11,12,13,14,15],[16,17,18,28,29,20,21,22],[24,26,27,31,32,33,34,36],[37,38,39,40,41,42,43,44],[45,46,47,48,1,2,5,7],[9,10,19,23,25,30,35,0],[8]]
G89=[[0],[1],[2,3],[5],[6],[7],[8,11],[9,10],[12,13,14]]
def cases():
    assert sorted(i for g in G76 for i in g)==list(range(len(outer(5,4,6,6))))==list(range(49))
    assert sorted([4]+[i for g in G89 for i in g])==list(range(len(outer(3,3,0,6))))==list(range(15))
    assert outer(3,3,0,6)[4][0]==(0,1,2)
    assert sum(len(outer(5,4,i,i)) for i in range(16))==592
    r=[[7,7,0,3,None,None],[7,7,4,4,None,None],[7,7,5,5,None,None]]
    r += [[7,7,6,6,g,None] for g in G76]
    r += [[7,7,i,i,None,None] for i in range(7,16)]
    r += [[8,9,0,6,g,None] for g in G89]
    r += [[8,9,0,6,[4],b] for b in range(5)]
    return r
def build(case):
    q,B,l,h,subset,bfull=case
    return model(q,B,l,h,subset=subset,bfull=bfull)
def main():
    ap=argparse.ArgumentParser();ap.add_argument('certificate',type=Path);ap.add_argument('--generate',action='store_true');ap.add_argument('--shard',type=int,default=0);ap.add_argument('--shards',type=int,default=1);args=ap.parse_args()
    assert 0<=args.shard<args.shards
    required=cases()[args.shard::args.shards]
    if args.generate:
        certs=[]
        for case in required:
            t=time.monotonic();data=build(case);c=generate(data);certs.append({'case':case,**c})
            print('generated',case,c['margin'],round(time.monotonic()-t,2),flush=True)
            args.certificate.write_text(json.dumps(certs,separators=(',',':')))
    certs=json.loads(args.certificate.read_text())
    assert [c['case'] for c in certs]==required
    for c in certs:
        data=build(c['case']);lo,hi,margin=check(data,expand(c['eq'],len(data[1])),expand(c['ub'],len(data[3])))
        assert (lo,hi,margin)==(c['lo'],c['hi'],c['margin']) and margin>0
        print(c['case'],data[-1],len(data[0]),len(data[1]),len(data[3]),lo,hi,margin,flush=True)
    print('PASS: all',len(required),'required high-common-core certificates on shard',args.shard,flush=True)
if __name__=='__main__':main()
