#!/usr/bin/env python3
"""Exact replay of shared-core clique-mark exclusion (Agent 116)."""
import argparse
import base64
import gzip
import itertools as it
import json
from math import comb
from pathlib import Path

R=[(1,0,0,0)]
for j in range(23):
    z=R[-1]; R.append((-z[3],z[0],z[1]-3*z[3],z[2]))
def ch(n,k):return comb(n,k) if 0<=k<=n else 0
def bc(v,w):
    r=1
    for a,b in zip(v,w):r*=ch(a,b)
    return r
def poly(s,c):return tuple(sum(ch(c,j)*R[s+j][i] for j in range(c+1)) for i in range(4))
def resval(a,c):
    x,y,z=c
    return tuple(i+j-k for i,j,k in zip(poly(a,x+y),poly(a,y+z),poly(a,y)))

def model(q,B):
    r=12;h=11-q;sizes=(r-B,B,h)
    C=list(it.product(*(range(v+1) for v in sizes)))
    T=[t for t in C if sum(t) and not(t[0] and t[2])]
    xs={};ys={};labels=[];xc={};yc={}
    for a in range(1,q+1):
        xc[a]=[c for c in C if a+c[2]<=q and a+c[0]+c[1]<=r and a+c[1]+c[2]<=r]
        for c in xc[a]:xs[a,c]=len(labels);labels.append(('x',a,c))
    for t in T:
        dmax=min(q,r-sum(t),q-t[2]) if not(t[0] or t[1]) else min(q,r-sum(t))
        yc[t]=list(range(dmax+1))
        for d in yc[t]:ys[t,d]=len(labels);labels.append(('y',t,d))
    E=[];eb=[];U=[];ub=[];enames=[];unames=[]
    def eq(row,rhs,name):E.append(row);eb.append(rhs);enames.append(name)
    def le(row,rhs,name):U.append(row);ub.append(rhs);unames.append(name)
    for a in xc:eq({xs[a,c]:1 for c in xc[a]},ch(q,a),('xcount',a))
    for t in yc:eq({ys[t,d]:1 for d in yc[t]},bc(sizes,t),('ycount',t))
    for a in xc:
        for t in yc:
            if sum(t)+a>r:continue
            row={**{xs[a,c]:bc(c,t) for c in xc[a] if bc(c,t)},**{ys[t,d]:-ch(d,a) for d in yc[t] if d>=a}}
            if row:eq(row,0,('moment',a,t))
    for a in range(1,q):
        for p in C[1:]:
            def ge(c):return all(i>=j for i,j in zip(c,p))
            right=[c for c in xc[a+1] if ge(c)]
            if not right:continue
            left=[c for c in xc[a] if ge(c)]
            le({**{xs[a+1,c]:a+1 for c in right},**{xs[a,c]:-(q-a) for c in left}},0,('xtail',a,p))
    for t in yc:
        for i in range(3):
            s=tuple(x+(j==i) for j,x in enumerate(t))
            if s not in yc:continue
            for d in yc[s][1:]:
                le({**{ys[s,c]:t[i]+1 for c in yc[s] if c>=d},**{ys[t,c]:-(sizes[i]-t[i]) for c in yc[t] if c>=d}},0,('ytail',t,i,d))
    const=resval(0,sizes)
    resv={v:resval(a,c) for (a,c),v in xs.items()}
    for i in range(4):
        eq({v:z[i] for v,z in resv.items() if z[i]},-const[i],('res',i))
    return labels,E,eb,U,ub,enames,unames

def verify(data,eq,ub):
    labels,E,eb,U,bb,enames,unames=data
    assert len(eq)==len(E) and len(ub)==len(U) and all(v<=0 for v in ub)
    coeff=[0]*len(labels)
    lo=sum(a*b for a,b in zip(eq,eb))+sum(a*b for a,b in zip(ub,bb))
    for rows,muls in ((E,eq),(U,ub)):
        for row,m in zip(rows,muls):
            if m:
                for k,v in row.items():coeff[k]+=v*m
    seen=set();hi=0
    for row,rhs,name in zip(E,eb,enames):
        if name[0] not in ('xcount','ycount'):continue
        assert all(v==1 for v in row.values()) and not seen.intersection(row)
        seen.update(row);hi+=rhs*max(coeff[k] for k in row)
    assert seen==set(range(len(coeff)))
    return lo,hi,lo-hi

def expand(pairs,n):
    vals=[0]*n
    for i,v in pairs:
        assert type(i) is int and type(v) is int and 0<=i<n and v!=0 and vals[i]==0
        vals[i]=v
    return vals

def generate(q,B,data):
    # Optional numerical discovery only; every resulting integer certificate is checked.
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    labels,E,eb,U,ub,enames,unames=data
    n=len(labels);obj=np.zeros(n+8);obj[-8:]=1
    EE=[row.copy() for row in E]
    for i,row in enumerate(EE[-4:]):row[n+2*i]=1;row[n+2*i+1]=-1
    def mat(rows):
        aa,bb,dd=[],[],[]
        for i,row in enumerate(rows):
            for k,v in row.items():
                if v:aa.append(i);bb.append(k);dd.append(v)
        return coo_matrix((dd,(aa,bb)),shape=(len(rows),n+8)).tocsr()
    result=linprog(obj,A_eq=mat(EE),b_eq=eb,A_ub=mat(U),b_ub=ub,bounds=(0,None),method='highs')
    assert result.success and result.fun>0
    for scale in (10**5,10**6,10**7,10**8,10**9):
        eq=[round(float(v)*scale) for v in result.eqlin.marginals]
        uu=[min(0,round(float(v)*scale)) for v in result.ineqlin.marginals]
        for i,name in enumerate(enames):
            if name[0] in ('xcount','ycount'):eq[i]=0
        lo,hi,margin=verify(data,eq,uu)
        if margin>0:break
    assert margin>0
    return {'q':q,'B':B,'scale':scale,'eq':[(i,v) for i,v in enumerate(eq) if v],'ub':[(i,v) for i,v in enumerate(uu) if v],'margin':margin}

def main():
    p=argparse.ArgumentParser();p.add_argument('certificate',type=Path);p.add_argument('--generate',action='store_true');args=p.parse_args()
    if args.generate:
        certs=[generate(7,B,model(7,B)) for B in (6,7,8)]
        args.certificate.write_bytes(base64.b64encode(gzip.compress(json.dumps(certs,separators=(',',':')).encode(),mtime=0)))
    else:certs=json.loads(gzip.decompress(base64.b64decode(args.certificate.read_bytes(),validate=True)))
    assert [(c['q'],c['B']) for c in certs]==[(7,6),(7,7),(7,8)]
    for c in certs:
        q,B=c['q'],c['B'];data=model(q,B)
        eq=expand(c['eq'],len(data[1]));ub=expand(c['ub'],len(data[3]))
        lo,hi,margin=verify(data,eq,ub)
        assert margin==c['margin'] and margin>0
        print('q=%d B=%d equalities=%d inequalities=%d lower=%d upper=%d margin=%d'%(q,B,len(eq),len(ub),lo,hi,margin))
    print('PASS: all three shared-core branches excluded by exact integer replay')

if __name__=='__main__':main()
