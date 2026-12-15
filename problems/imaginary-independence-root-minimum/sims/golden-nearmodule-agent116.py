#!/usr/bin/env python3
"""Exact colored-rectangle replay for exceptional-column mark interfaces."""
from math import comb,prod
from itertools import product
from functools import lru_cache
import argparse,json,time
from pathlib import Path

def ch(n,k):return comb(n,k) if 0<=k<=n else 0
R=[(1,0,0,0)]
for j in range(23):
    z=R[-1];R.append((-z[3],z[0],z[1]-3*z[3],z[2]))
@lru_cache(None)
def poly(a,b):return tuple(sum(ch(b,j)*R[a+j][i] for j in range(b+1)) for i in range(4))

def geometry(q,B,p,exceptions=1):
    z=11-q
    N=(12-B-exceptions,B,exceptions,p,z-p)
    forbidden=((0,3),(0,4),(2,4))
    keep=[i for i in range(len(N)) if N[i]]
    return tuple(N[i] for i in keep),tuple((keep.index(i),keep.index(j)) for i,j in forbidden if i in keep and j in keep),tuple(keep.index(i) for i in (3,4) if i in keep)

def model(q,N,forbid,marks):
    n=len(N);r=12
    C=list(product(*(range(v+1) for v in N)))
    support=lambda c:sum(1<<i for i,v in enumerate(c) if v)
    legal=lambda c:not any(c[i] and c[j] for i,j in forbid)
    T=[c for c in C[1:] if legal(c)]
    M=[m for m in range(1,1<<n) if all(not(m>>i&1 and m>>j&1) for i,j in forbid)]
    M=[m for m in M if not any(m!=s and m&s==m for s in M)]
    MZ=sum(1<<i for i in marks)
    ZM=sorted(set(m&MZ for m in M));ZM=[m for m in ZM if not any(m!=s and m&s==m for s in ZM)]
    def cap(c):
        d=lambda m:sum(c[i] for i in range(n) if m>>i&1)
        return min(r-max(map(d,M)),q-max(map(d,ZM)))
    if cap(N)<0:return None
    capC={c:cap(c) for c in C}
    xs={};ys={};xc={};yc={};labels=[];groups=[]
    for a in range(1,q+1):
        xc[a]=[c for c in C if capC[c]>=a]
        keys=[]
        for c in xc[a]:xs[a,c]=len(labels);keys.append(len(labels));labels.append(('x',a,c))
        groups.append((keys,ch(q,a)))
    for t in T:
        dmax=min(q,r-sum(t))
        if support(t)&MZ==support(t):dmax=min(dmax,q-sum(t))
        yc[t]=list(range(dmax+1));keys=[]
        for d in yc[t]:ys[t,d]=len(labels);keys.append(len(labels));labels.append(('y',t,d))
        groups.append((keys,prod(ch(a,b) for a,b in zip(N,t))))
    E=[];eb=[];U=[];ub=[]
    def eq(row,rhs):E.append(row);eb.append(rhs)
    def le(row,rhs=0):U.append(row);ub.append(rhs)
    for keys,rhs in groups:eq(dict.fromkeys(keys,1),rhs)
    contained={c:[(t,prod(ch(a,b) for a,b in zip(c,t))) for t in product(*(range(v+1) for v in c)) if any(t) and legal(t)] for c in C}
    for a in xc:
        rows={t:{} for t in T if sum(t)+a<=r}
        for c in xc[a]:
            v=xs[a,c]
            for t,k in contained[c]:
                if t in rows:rows[t][v]=k
        for t,row in rows.items():
            row.update({ys[t,d]:-ch(d,a) for d in yc[t] if d>=a})
            if row:eq(row,0)
    for a in range(1,q):
        right={};left={}
        for c in xc[a+1]:
            for p in product(*(range(v+1) for v in c)):
                if any(p):right.setdefault(p,[]).append(xs[a+1,c])
        for c in xc[a]:
            for p in product(*(range(v+1) for v in c)):
                if p in right:left.setdefault(p,[]).append(xs[a,c])
        for p in sorted(right):le({**dict.fromkeys(right[p],a+1),**dict.fromkeys(left[p],-(q-a))})
    for t in T:
        for i in range(n):
            s=tuple(v+(j==i) for j,v in enumerate(t))
            if s not in yc:continue
            for d in yc[s][1:]:le({**{ys[s,c]:t[i]+1 for c in yc[s] if c>=d},**{ys[t,c]:-(N[i]-t[i]) for c in yc[t] if c>=d}})
    coeff={}
    for mask in range(1,1<<len(M)):
        intersect=(1<<n)-1
        for i,m in enumerate(M):
            if mask>>i&1:intersect&=m
        coeff[intersect]=coeff.get(intersect,0)+(1 if mask.bit_count()%2 else -1)
    coeff={m:v for m,v in coeff.items() if v}
    def res(a,c):
        return tuple(sum(v*poly(a,sum(c[i] for i in range(n) if m>>i&1))[k] for m,v in coeff.items()) for k in range(4))
    const=res(0,N)
    rr={v:res(a,c) for (a,c),v in xs.items()}
    for i in range(4):eq({v:z[i] for v,z in rr.items() if z[i]},-const[i])
    return len(labels),groups,E,eb,U,ub

def verify(data,eq,ub):
    n,groups,E,eb,U,bb=data
    assert len(eq)==len(E) and len(ub)==len(U) and all(type(v) is int and v<=0 for v in ub) and all(type(v) is int for v in eq)
    coeff=[0]*n
    lo=sum(a*b for a,b in zip(eq,eb))+sum(a*b for a,b in zip(ub,bb))
    for rows,muls in ((E,eq),(U,ub)):
        for row,m in zip(rows,muls):
            if m:
                for k,v in row.items():coeff[k]+=v*m
    seen=set();hi=0
    for keys,rhs in groups:
        assert not seen.intersection(keys) and rhs>=0
        seen.update(keys);hi+=rhs*max(coeff[k] for k in keys)
    assert seen==set(range(n))
    return lo,hi,lo-hi

def generate(data):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    n,groups,E,eb,U,ub=data
    obj=np.zeros(n+8);obj[-8:]=1
    EE=E[:-4]+[row|{n+2*i:1,n+2*i+1:-1} for i,row in enumerate(E[-4:])]
    def mat(rows):
        aa,bb,dd=[],[],[]
        for i,row in enumerate(rows):
            for k,v in row.items():
                if v:aa.append(i);bb.append(k);dd.append(v)
        return coo_matrix((dd,(aa,bb)),shape=(len(rows),n+8)).tocsr()
    result=linprog(obj,A_eq=mat(EE),b_eq=eb,A_ub=mat(U),b_ub=ub,bounds=(0,None),method='highs',options={'time_limit':180})
    assert result.success and result.fun>1e-8,result.message
    for scale in (10**5,10**6,10**7,10**8,10**9,10**10):
        eq=[round(float(v)*scale) for v in result.eqlin.marginals]
        uu=[min(0,round(float(v)*scale)) for v in result.ineqlin.marginals]
        eq[:len(groups)]=[0]*len(groups)
        lo,hi,margin=verify(data,eq,uu)
        if margin>0:break
    assert margin>0
    return {'eq':[(i,v) for i,v in enumerate(eq) if v],'ub':[(i,v) for i,v in enumerate(uu) if v],'lo':lo,'hi':hi,'margin':margin,'scale':scale}

def expand(pairs,n):
    vals=[0]*n
    for i,v in pairs:
        assert type(i) is int and type(v) is int and 0<=i<n and v!=0 and vals[i]==0
        vals[i]=v
    return vals

def cases():
    return [(7,B,p,e) for B in (6,7,8) for p in (1,2,3) for e in range(1,13-B-p)]

def main():
    ap=argparse.ArgumentParser();ap.add_argument('certificate',type=Path);ap.add_argument('--generate',action='store_true');args=ap.parse_args()
    if args.generate:
        certs=[]
        for q,B,p,e in cases():
            data=model(q,*geometry(q,B,p,e));assert data is not None
            c=generate(data);certs.append({'case':[q,B,p,e],**c})
            print('generated',q,B,p,e,c['margin'],flush=True)
        args.certificate.write_text(json.dumps(certs,separators=(',',':')))
    certs=json.loads(args.certificate.read_text())
    assert [tuple(c['case']) for c in certs]==cases()
    for c in certs:
        q,B,p,e=c['case'];data=model(q,*geometry(q,B,p,e));n,groups,E,eb,U,ub=data
        lo,hi,margin=verify(data,expand(c['eq'],len(E)),expand(c['ub'],len(U)))
        assert (lo,hi,margin)==(c['lo'],c['hi'],c['margin']) and margin>0
        print(q,B,p,e,n,len(E),len(U),lo,hi,margin,flush=True)
    print('PASS: all 27 uniform exceptional-neighborhood interfaces')
if __name__=='__main__':main()
