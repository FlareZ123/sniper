#!/usr/bin/env python3
"""Exact localized nine-hit (d/n<=1/9) density dual.

Agent104 adaptation of Agent82's direct_nine_dual82.py, exact source blob
90542b524c8822e0291b8c74f011cf5e13f4ad2c. The arrangement enumeration and
quadrature are unchanged. Only the charged class is restricted to A-nine.
SciPy discovers coefficients; integer vertex replay is the accepting step.
"""
import argparse,json,math,time
from fractions import Fraction as Q
from pathlib import Path

def vertices(N,k):
    seen=set()
    for q in range(1,k+2):
        for a in range((N*q+k)//(k+1),N*q//(k-1)+1):
            if math.gcd(a,q)!=1:continue
            low=max(0,N*q-k*a);high=min(a,N*q-(k-1)*a)
            if low>high:continue
            if q<=k-1:
                for r in {(-j*a)%q for j in range(k-q)}:
                    b=low+(r-low)%q
                    while b<=high:seen.add((a,b,q));b+=q
            for b in {low,high}:
                active=sum((b+j*a)%q==0 for j in range(k))
                boundary=sum((b==0,b==a,b+k*a==N*q,b+(k-1)*a==N*q))
                if active>=1 or boundary>=2:seen.add((a,b,q))
    return sorted(seen)

def coefficients(N,k,a,b,q,side=None):
    out={}
    for j in range(k):
        value=b+j*a;i,r=divmod(value,q)
        assert 0<=value<=N*q
        v=min(i,N-i);out[v]=out.get(v,0)+q-r
        if r:v=min(i+1,N-i-1);out[v]=out.get(v,0)+r
    split=N//9;off=N//2+1;f0=N//10
    if side is None:side='A' if k==9 and a<=split*q else 'B'
    if side=='B':off+=split-N//10+1;f0=split
    i,r=divmod(a,q);v=off+i-f0;out[v]=out.get(v,0)-(q-r)
    if r:v+=1;out[v]=out.get(v,0)-r
    return {i:v for i,v in out.items() if v}

def allrows(N):
    for k in range(4,10):
        for a,b,q in vertices(N,k):
            for side in (['A','B'] if k==9 and a*9==N*q else [None]):
                yield k,a,b,q,side

def charge(N,k,a,b,q,side=None):
    if k!=9:return 0
    if side is None:side='A' if 9*a<=N*q else 'B'
    assert side in ('A','B')
    return int(side=='A')

def verify(data):
    assert data.get('objective')=='localized-nine-A'

    N=data['N'];S=data['scale'];w=data['W'];f=data['F'];z=w+f
    assert N%90==0 and N>0 and S>0 and all(type(x)is int for x in z)
    assert len(w)==N//2+1 and len(f)==N//3-N//10+2 and min(f)>=0
    mx=None;worst=None
    for k,a,b,q,side in allrows(N):
        ex=sum(z[i]*v for i,v in coefficients(N,k,a,b,q,side).items())-q*S*charge(N,k,a,b,q,side)
        assert ex<=0,(k,a,b,q,ex)
        v=Q(ex,q)
        if mx is None or v>mx:mx=v;worst=(k,a,b,q)
    W=[w[min(i,N-i)] for i in range(N+1)]
    na=N//9-N//10+1;fa=f[:na];fb=f[na:]
    iw=Q(2*sum(W)-W[0]-W[-1],2*N*S)
    jf=Q(2*sum(f)-fa[0]-fa[-1]-fb[0]-fb[-1],2*N*S)
    vw=Q(N*sum(max(0,W[i+1]-2*W[i]+W[i-1]) for i in range(1,N)),S)
    def curv(F):return sum(max(0,F[i+1]-2*F[i]+F[i-1]) for i in range(1,len(F)-1))+max(0,F[1]-F[0])+max(0,F[-2]-F[-1])
    vf=Q(N*(curv(fa)+curv(fb)),S)
    A=Q(2*fa[0],5*S)+Q(fa[-1],2*S)+Q(7*fb[0],18*S)+Q(fb[-1],2*S)
    B=(vw+vf)/8
    counts=[len(vertices(N,k)) for k in range(4,10)]
    assert counts==data['vertex_counts']
    return {'I_W':str(iw),'I_F':str(jf),'gap':str(iw-jf),'gap_float':float(iw-jf),
            'A':str(A),'B':str(B),'vertices':counts,'max_excess':str(mx),'worst':worst,
            'n2000_bound':str((iw-jf)*2000-A-B/2000),
            'localized_point_density_lower':str(9*(iw-jf)),
            'cost_scope':'k=9 and 1/10<t<=1/9'}

def discover(N=180,S=1000000,cutting=False):
    import numpy as np
    from scipy.sparse import coo_array
    from scipy.optimize import linprog
    assert N%90==0
    nw=N//2+1;na=N//9-N//10+1;nf=N//3-N//10+2;nv=nw+nf
    ii=[];jj=[];dd=[];rhs=[];meta=[];start=time.time()
    for k,a,b,q,side in allrows(N):
        row=len(rhs);rhs.append(charge(N,k,a,b,q,side));meta.append((k,a,b,q,side))
        for i,v in coefficients(N,k,a,b,q,side).items():ii.append(row);jj.append(i);dd.append(v/q)
    mat=coo_array((dd,(ii,jj)),shape=(len(rhs),nv)).tocsr()
    del ii,jj,dd
    rhs=np.array(rhs);c=np.zeros(nv)
    for i in range(N+1):c[min(i,N-i)]-=(.5 if i in (0,N) else 1)/N
    c[nw:]=1/N
    for i in [nw,nw+na-1,nw+na,nv-1]:c[i]*=.5
    active=np.array([i for i,(k,a,b,q,s) in enumerate(meta) if q==1],dtype=np.int32) if cutting else np.arange(len(rhs),dtype=np.int32)
    for iteration in range(100):
        res=linprog(c,A_ub=mat[active],b_ub=rhs[active],
              bounds=[((-100,100) if cutting else (None,None))]*nw+[(0,None)]*nf,
              method='highs',options={'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8})
        assert res.success,res.message
        violation=mat@res.x-rhs;bad=np.flatnonzero(violation>2e-8)
        if not len(bad):break
        if len(bad)>4000:bad=bad[np.argpartition(violation[bad],-4000)[-4000:]]
        active=np.union1d(active,bad)
    else:raise AssertionError('cut generation incomplete')
    z=np.rint(res.x*S).astype(np.int64).tolist();extra=0
    for k,a,b,q,side in meta:
        ex=sum(z[i]*v for i,v in coefficients(N,k,a,b,q,side).items())-q*S*charge(N,k,a,b,q,side)
        if ex>q*extra:extra=(ex+q-1)//q
    for i in range(nw,nv):z[i]+=extra
    data={'objective':'localized-nine-A','N':N,'scale':S,'W':z[:nw],'F':z[nw:],'rounding_repair':extra,
          'vertex_counts':[len(vertices(N,k)) for k in range(4,10)]}
    return data,verify(data)

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--N',type=int,default=180);p.add_argument('--scale',type=int,default=1000000)
    p.add_argument('--cutting',action='store_true');p.add_argument('--replay');p.add_argument('--output')
    a=p.parse_args()
    if a.replay:print(json.dumps(verify(json.loads(Path(a.replay).read_text())),indent=2))
    else:
        data,receipt=discover(a.N,a.scale,a.cutting)
        if a.output:Path(a.output).write_text(json.dumps(data,indent=2)+'\n')
        print(json.dumps({'certificate':data,'receipt':receipt},indent=2))
