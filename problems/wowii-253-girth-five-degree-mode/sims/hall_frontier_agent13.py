#!/usr/bin/env python3
"""Full-selected-label necessary LP and exact integer infeasibility certificates.
The verifier is independent of NumPy/SciPy. Solver only discovers dual weights.
"""
from functools import lru_cache
from itertools import combinations
import json
from pathlib import Path
import sys


def bits(x):
    while x:
        b=x&-x
        yield b.bit_length()-1
        x^=b


def system(A,H,level=1):
    k=len(A); V=(1<<k)-1; t=H.bit_count(); L=V^H
    f=[a.bit_count() for a in A]; d=[k-x for x in f]
    B2=[]; B3=[]
    for i in range(k):
        b=(1<<i)|A[i]
        for a in bits(A[i]): b|=A[a]
        B2.append(b)
        for a in list(bits(b)): b|=A[a]
        B3.append(b)
    E=[V^b for b in B3]
    @lru_cache(None)
    def alpha(M):
        if not M: return 0
        a=max(bits(M),key=lambda i:(A[i]&M).bit_count())
        N=M^(1<<a)
        if not A[a]&N: return 1+alpha(N)
        return max(alpha(N),1+alpha(N&~A[a]))
    al=alpha(V); c=k-al; D0=[al-B2[a].bit_count()+f[a] for a in range(k)]; cap=[min(al,1+alpha(V^b)) for b in B2]
    priv=[not any(A[b]==1<<a for b in bits(A[a])) for a in range(k)]
    emin=[d[a] if H>>a&1 else int(priv[a]) for a in range(k)]
    R=[]
    def rec(M,R0,U,r):
        if R0:
            b=min(al,r+alpha(V^U));R.append((R0,U,r,b))
        while M:
            a=next(bits(M)); M^=1<<a
            rec(M&E[a],R0|(1<<a),U|B2[a],r+1)
    rec(V,0,0,0)
    # Row names are stable mathematical descriptors, and all coefficients are ints.
    rows=[]; rhs=[]
    def row(key,val):
        rows.append(key);rhs.append(val);return len(rows)-1
    deg={j:row(('degree',j),t-1) for j in range(1,k)}
    high={a:row(('high',a),-d[a]) for a in bits(H)}
    lc={a:(row(('low-choice+',a),1),row(('low-choice-',a),-1),row(('low-inc+',a),0),row(('low-inc-',a),0)) for a in bits(L)}
    pr={a:row(('private',a),-1) for a in range(k) if priv[a]}
    pairs={(a,b):row(('pair',a,b),1) for a in range(k) for b in bits(E[a]) if a<b}
    rr={a:row(('radius',a),0) for a in range(k)}
    sup={a:row(('supply',a),0) for a in bits(H)}
    pos={a:row(('positive-radius',a),0) for a in range(k)}
    cuts={(a,u):row(('radius-threshold',a,u),emin[a]*(D0[a]-u))
          for a in range(k) for u in range(1,D0[a]+1)}
    # Selected-label subsets used in transport and singleton band constraints.
    W={V,H,L}; W.update(1<<a for a in range(k));W.update(A);W.update(B2);W.update(V^x for x in B2)
    W.update(A[a]|1<<a for a in range(k));W.update(V^(A[a]|1<<a) for a in range(k));
    for j in range(1,al+1):
        J=sum(1<<a for a in range(k) if cap[a]>=j);W.update((J,V^J))
    # Every component and union of components, exact for small component counts.
    cc=[]; todo=V
    while todo:
        C=todo&-todo
        while True:
            D=C
            for a in bits(C):D|=A[a]
            if D==C:break
            C=D
        cc.append(C);todo^=C
    for M in range(1<<len(cc)):
        W.add(sum(cc[i] for i in bits(M)))
    W.discard(0)
    if level>=2:
        W.update((B2[a]|B2[b]) for a,b in combinations(range(k),2))
        W.update((V^(B2[a]|B2[b])) for a,b in combinations(range(k),2))
        W.discard(0)
    # For each a, co-label partners in E(a) form an independent set in F.
    # Include E(a) and all relevant neighborhoods/edges (deduplicated).
    part={}
    for a in range(k):
        ps={E[a]};ps.update(E[a]&w for w in W)
        ps.update(E[a]&((1<<b)|(1<<c)) for b in range(k) for c in bits(A[b]) if b<c)
        for P in sorted(ps):
            if P.bit_count()<2:continue
            v=alpha(P)
            if v==P.bit_count():continue
            part[a,P]=row(('partner',a,P),v)
    tr={w:row(('transport',w),0) for w in sorted(W)}
    # For any J, source x with A_x subset J forces singleton high-labelled
    # neighbors outside J.  Use a separate bound for each target label b.
    bands={J:row(('singleton-band',J),0) for J in sorted(W) if H&~J and J!=V}
    # High outside-incidence costs also imply the symmetric label-pair edge
    # budget with min(e_a,e_b).  For H-high pairs use arithmetic mean, for
    # high-low use low incidence count; low-low use arithmetic mean.
    # A transport form charging actual multiplicities is stronger at small t.
    if level>=2:
        # For each a, count pairwise length-three paths between a and all
        # eligible b using all full labels, rather than one representative.
        pass
    # Score Hall rows. Source sets can be restricted to actual candidate labels.
    score={M:sum(f[a]-1 for a in bits(M)) for M,U,r,b in R}
    hall=[]
    Jset=W if level>=2 else ({V,H,L}|{1<<a for a in range(k)}|
                              {sum(1<<a for a in range(k) if cap[a]>=j) for j in range(1,al+1)})
    for h in range(1,k+1):
        possible=[M for M,U,r,b in R if b>r and b+score[M]>=h]
        pool=0
        for M in possible:pool|=M
        for J in sorted({J&pool for J in Jset}-{0}):
            rho=max((M&J).bit_count() for M in possible)
            hall.append((row(('score-hall',h,J),0),h,J,1,False))
            if rho>1:hall.append((row(('score-hall-weight',h,J),0),h,J,rho,True))
    # Build columns.  Each x variable denotes an actual full label set R and degree j.
    columns=[]; names=[]
    for M,U,r,b in R:
        aa=list(bits(M)); q=M&H; n=q.bit_count()
        base=[]
        for a in aa:
            if H>>a&1:base.append((high[a],-1))
            else:base.extend([(lc[a][2],1),(lc[a][3],-1)])
        if r==1 and aa[0] in pr:base.append((pr[aa[0]],-1))
        for a,c in combinations(aa,2):base.append((pairs[a,c],1))
        for (a,P),i in part.items():
            if M>>a&1:
                z=(M&P).bit_count()
                if z:base.append((i,z))
        trans=[(i,(M&w).bit_count(),alpha(w&~U)) for w,i in tr.items()]
        # Supply from low labels for each high a counts full outside incidences.
        supply=[(i,a,(M&L&~B2[a]).bit_count(),(H&~B2[a]).bit_count()) for a,i in sup.items()]
        bs=[]
        for J,i in bands.items():
            if not M&~J:
                h=alpha(J&~U); l=alpha(L&~J&~U)
                bs.append((i,1,h+l))
            elif r==1 and q and not M&J:
                bs.append((i,-1,alpha(J&~U)))
        hs=[(i,h,(M&J).bit_count(),alpha(J&~U),rho,weighted) for i,h,J,rho,weighted in hall]
        for j in range(r,b+1):
            vals=base+[(deg[j],1)];o=j-r; sig=j+score[M]
            for a in aa:
                z=o+emin[a]*(r-1)-(k-B2[a].bit_count())
                if z:vals.append((rr[a],z))
                z=max(0,o-c+f[a])+emin[a]*(r-1)-D0[a]
                if z:vals.append((pos[a],z))
                for u in range(1,D0[a]+1):
                    z=u*int(o-c+f[a]>=u)+emin[a]*(r-1)-u
                    if z:vals.append((cuts[a,u],z))
            for i,h,v,bound,rho,weighted in hs:
                z=(v if weighted else int(v>0))*o if sig>=h else 0
                if sig<=k-h:z-=min(rho*o,bound)
                if z:vals.append((i,z))
            for i,a,low,nh in supply:
                z=-low
                if M>>a&1:z+=o+d[a]*(n-1)-nh
                if z:vals.append((i,z))
            for i,m,h in trans:
                z=m*o-h
                if z:vals.append((i,z))
            for i,typ,v in bs:
                z=max(0,o-(b-j)-v) if typ==1 else -v
                if z:vals.append((i,z))
            columns.append(vals);names.append(('outside',j,M))
    # Selected low-degree vertices have exactly one actual degree in 1..k-1.
    # Convexifying those choices is a relaxation, and their slots are counted.
    for a in bits(L):
        for j in range(f[a]+int(priv[a]),k):
            columns.append([(deg[j],1),(lc[a][0],1),(lc[a][1],-1),(lc[a][2],-(j-f[a])),(lc[a][3],j-f[a])]);names.append(('selected-low',a,j))
    return rows,rhs,columns,names,(k-1)*(t-1)


def verify(A,H,cert,level=1,sysdata=None):
    rows,b,cols,names,L=sysdata or system(A,H,level)
    y=[0]*len(b)
    for i,v in cert:
        assert 0<=i<len(y) and isinstance(v,int) and v>=0 and y[i]==0
        y[i]=v
    right=sum(u*v for u,v in zip(y,b))
    mn=min([0]+[sum(y[i]*v for i,v in col) for col in cols])
    assert right<mn*L, (right,mn,L)
    return right,mn,L


def discover(A,H,level=1,sysdata=None):
    import numpy as np
    from scipy.sparse import csc_matrix, hstack
    from scipy.optimize import linprog
    rows,b,cols,names,L=sysdata or system(A,H,level)
    rid=[];dat=[];ptr=[0]
    for col in cols:
        for i,v in col:rid.append(i);dat.append(v)
        ptr.append(len(rid))
    N=len(cols);M=len(b)
    mat=csc_matrix((np.array(dat,dtype=float),np.array(rid,dtype=np.int32),np.array(ptr,dtype=np.int32)),shape=(M,N))
    # Phase-I global slack, so there is always a feasible point and a dual.
    mat=hstack([mat,csc_matrix(-np.ones((M,1)))],format='csc')
    cost=np.zeros(N+1);cost[-1]=1
    res=linprog(cost,A_ub=mat,b_ub=np.asarray(b),bounds=(0,None),method='highs')
    if not res.success:raise RuntimeError(res.message)
    if res.fun<=1e-8:return None,res.fun,(M,N)
    y=-res.ineqlin.marginals
    for scale in [10**6,10**8,10**10,10**12]:
        cert=[[i,int(round(max(0,float(v))*scale))] for i,v in enumerate(y) if int(round(max(0,float(v))*scale))]
        try: q=verify(A,H,cert,level,sysdata=(rows,b,cols,names,L))
        except AssertionError:continue
        return cert,res.fun,(M,N,q)
    raise RuntimeError('No exact rounded certificate despite numerical infeasibility')


def main():
    mode=sys.argv[1]; paths=sys.argv[2:]
    if mode=='solve':
        out=paths[0];inputs=paths[1:];rows=[json.loads(line) for p in inputs for line in open(p)];n=0
        with open(out,'w') as f:
            for ix,(A,H) in enumerate(rows):
                C,val,info=discover(A,H,1)
                if C is None:
                    C,val,info=discover(A,H,2);level=2
                else:level=1
                if C is None:print('SURVIVOR',ix,A,H,info,flush=True)
                else:n+=1
                f.write(json.dumps({'A':A,'H':H,'level':level,'cert':C,'phase1':val,'info':info})+'\n');f.flush()
                if ix%10==0 or C is None:print('through',ix+1,'excluded',n,'of',len(rows),flush=True)
        print('DONE',n,'of',len(rows),flush=True)
    elif mode=='verify':
        n=0
        for p in paths:
            for line in open(p):
                z=json.loads(line)
                if z['cert'] is not None:verify(z['A'],z['H'],z['cert'],z['level']);n+=1
        print('PASS',n,'exact integer dual certificates')
    else:raise SystemExit('solve OUTPUT INPUT... or verify CERTS...')

if __name__=='__main__':main()
