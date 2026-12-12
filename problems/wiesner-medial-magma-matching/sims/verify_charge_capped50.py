"""Exact rational checker for charge-capped coverage tests (Agent 50).
Only finite inequalities are checked here; see accompanying analytic theorem.
No external numerical libraries or floating-point operations are used.
"""
from fractions import Fraction as F
from math import lcm
from pathlib import Path
import json,sys

TS=[25,29,33,36,41,43,44,47,48,56,58,60,61,62,64,68,69,71,72,73,77,80,82,84,86]

def profiles(ts,cap):
    if not ts:
        yield ()
    else:
        for k in range(cap//ts[0]+1):
            for tail in profiles(ts[1:],cap-k*ts[0]):
                yield (k,)+tail

def check_test(t):
    ts=t['ts'];n=len(ts);den=t['den'];a=t['a'];c=t['c'];kap=t['kappa'];features=t['features'];zcap=F(*t['zcap']);ymax=F(*t['ymax'])
    assert ts==sorted(set(ts)) and all(x in TS for x in ts)
    assert den>0 and len(a)==n and len(c)==n+1 and all(isinstance(x,int) and x>=0 for x in a+c+[kap]) and sum(a)==den
    assert 2<=ymax<=F(23,10) and F(1,4)+4/ymax**2>1 and 0<zcap<=1 and zcap*zcap>1-2/ymax
    p0=sum(x<=48 for x in ts)
    b=[F(x,den) for x in c]
    for (i,j,vi,vj,r,w,g),lam in features:
        assert all(isinstance(x,int) for x in (i,j,vi,vj,r,w,g,lam)) and min(vi,vj,r,w,g,lam)>=0 and w<=2*r
        if i==-1: assert j==-1 and vi==vj==0 and 0<=g<=n
        else:
            assert 0<=i<n and vi>0 and 0<=g<=i+1
            assert (j==-1 and vj==0) or (i<j<n and vj>0)
        b[g]+=F(lam*r*r,den*256)
    L=lcm(192,zcap.denominator);U=16*L;U2=U*U;zc=int(zcap*L)
    cnt=0
    for X in profiles(ts,191):
        N=[0]*n;s=0
        for i in range(n-1,-1,-1):s+=X[i];N[i]=s
        p=max(p0,max((i+1 for i,x in enumerate(X) if x),default=0))
        cost=sum(x*y for x,y in zip(ts,X));zmax=min(zc,(192-cost)*(L//192))
        lhs0=sum(a[i] for i,x in enumerate(N) if x)*U2
        rhs0=sum(c[:p+1])*U2
        vdata=[]
        for (i,j,vi,vj,r,w,g),lam in features:
            if g>p:continue
            ni=N[i] if i>=0 else 0;nj=N[j] if j>=0 else 0
            S=(vi*ni+vj*nj)*4*L
            Q=(vi*vi*ni+(vj*vj+2*vi*vj)*nj)*(U2//16)
            vdata.append((S,r*L,w,Q,lam))
        for z in (0,zmax):
            lhs=lhs0+kap*z*(U2//L)
            rhs=rhs0
            for S,r,w,Q,lam in vdata:
                x=S+w*z;rhs+=lam*(2*r*x-x*x+Q)
            assert lhs<=rhs,('invalid finite inequality',X,z,lhs-rhs)
            cnt+=1
    ar={x:F(v,den) for x,v in zip(ts,a)};br={x:v for x,v in zip(ts,b[1:])}
    return ([ar.get(x,F(0)) for x in TS],[br.get(x,F(0)) for x in TS],b[0],F(kap,den),ymax),cnt

def load_tests(path):
    tests=json.load(open(path));out=[];total=0
    for i,t in enumerate(tests):
        row,cnt=check_test(t);out.append(row);total+=cnt
        print('PASS charged test',i,'endpoints',cnt,flush=True)
    print('PASS all',total,'exact charge/profile endpoints',flush=True)
    return out

if __name__=='__main__':
    load_tests(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('charged50_tests.json'))
