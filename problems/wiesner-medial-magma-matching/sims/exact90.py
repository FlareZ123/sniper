"""Exact integer endpoint verifier for Agent90 disintegrated profile tests."""
from fractions import Fraction as F
from math import lcm,isqrt
import json,sys,base64,gzip
from pathlib import Path

GRID=1536
TS0=[25,29,33,36,41,43,44,47,48,56,58,60,61,62,64,68,69,71,72,73,77,80,82,84,86]
TS=sorted(set([8*t for t in TS0]+[383,511,639,767]));N=len(TS)

def profiles(ts,cap):
    if not ts:
        yield ()
    else:
        for k in range(cap//ts[0]+1):
            for tail in profiles(ts[1:],cap-k*ts[0]):yield (k,)+tail

def sqrt_up(x,S=10**10):
    assert x>=0
    z=isqrt((x.numerator*S*S)//x.denominator)
    if z*z*x.denominator<x.numerator*S*S:z+=1
    return F(z,S)

def palette_cap(d,y,v):
    assert 2<d<8 and F(1,2)<v<1 and 2<=y<=F(12,5)
    assert d*(1-v)**2<=1
    assert 1-(1-v)*y>0
    g=1-(1-v)*sqrt_up(d*v)
    assert g>0 and v*g*g>1-2/y
    for i in range(1000):
        a=2+(y-2)*i/1000;b=2+(y-2)*(i+1)/1000
        z=1-(1-v)*b
        assert z>0 and a**4*z*z/(d*d*v)>1-2/b,(d,y,v,a,b)

def check_test(t):
    ts=t['ts'];n=len(ts);den=t['den'];a=t['a'];c=t['c'];kap=t['kappa'];features=t['features'];V=t['vscale']
    if isinstance(kap,int):kap=[kap]+[0]*n
    eta=t.get('eta',[0]*n);theta=t.get('theta',[0]*n)
    assert len(kap)==n+1 and len(eta)==len(theta)==n
    zcap=F(*t['zcap']);ymax=F(*t['ymax']);dmax=F(*t['dmax']);vbound=F(*t['vbound'])
    assert ts==sorted(set(ts)) and all(x in TS for x in ts) and all(0<x<GRID//2 for x in ts)
    assert isinstance(den,int) and den>0 and isinstance(V,int) and V>0 and len(a)==n and len(c)==n+1
    assert all(isinstance(x,int) and x>=0 for x in a+c+kap+eta+theta) and sum(a)==den
    assert 2<=ymax<=F(12,5) and 0<zcap<=1 and 2<dmax<8
    assert not t.get('tightened')
    if vbound<1:palette_cap(dmax,ymax,vbound)
    else:assert vbound==1
    assert zcap*zcap>vbound*(1-2/ymax)
    p0=t['p0'];assert isinstance(p0,int) and 0<=p0<=n
    if p0:
        th=F(ts[p0-1],GRID)
        assert th<1/ymax and th+1/(ymax*ymax*th)>1
    b=[F(x,den) for x in c]
    fs=[]
    for g,k,vs,w,r,lam in features:
        assert all(isinstance(x,int) and x>=0 for x in (g,k,w,r,lam)) and k in (0,1) and 0<=g<=n
        assert vs==sorted(vs) and len({i for i,v in vs})==len(vs)
        assert all(isinstance(i,int) and isinstance(v,int) and max(0,g-1)<=i<n and v>0 for i,v in vs)
        assert vs or w>0
        if k:assert w==0
        else:b[g]+=F(lam*r*r,den*V*V)
        sv=0;qs=[]
        for i,v in vs:
            qs.append((i,2*sv*v+v*v));sv+=v
        fs.append((g,k,vs,qs,w,r,lam))
    L=lcm(GRID,zcap.denominator);U=V*L;U2=U*U;D0=U2*L;zc=int(zcap*L)
    cnt=0
    for X in profiles(ts,GRID-1):
        N1=[0]*n;s=0
        for i in range(n-1,-1,-1):s+=X[i];N1[i]=s
        pmin=max(p0,max((i+1 for i,x in enumerate(X) if x),default=0))
        cost=sum(x*y for x,y in zip(ts,X));zmax=min(zc,(GRID-cost)*(L//GRID))
        lhs0=(sum(a[i] for i,x in enumerate(N1) if x)+sum(v*x for v,x in zip(eta,N1)))*D0
        ltheta=sum(v*x for v,x in zip(theta,N1))
        fv=[]
        for g,k,vs,qs,w,r,lam in fs:
            Sv=L*sum(v*N1[i] for i,v in vs);Q=L*L*sum(v*N1[i] for i,v in qs)
            fv.append((g,k,Sv,Q,w,r*L,lam))
        for z in (0,zmax):
            lhs=lhs0+ltheta*z*U2;rhs=[cc*D0-kk*z*U2 for cc,kk in zip(c,kap)]
            for g,k,Sv,Q,w,r,lam in fv:
                x=Sv+w*z;val=2*r*x-x*x+Q
                if k:rhs[g]+=lam*z*(val-r*r)
                else:rhs[g]+=lam*L*val
            acc=0
            for p,ss in enumerate(rhs):
                acc+=ss
                if p>=pmin:
                    assert lhs<=acc,('invalid profile',X,p,z,lhs-acc)
                    cnt+=1
    ar=dict(zip(ts,[F(x,den) for x in a]));br=dict(zip(ts,b[1:]));row=([ar.get(x,F(0)) for x in TS],[br.get(x,F(0)) for x in TS],b[0],F(kap[0],den),ymax,dmax)
    return row,cnt

def read_b64(path):
    return json.loads(gzip.decompress(base64.b64decode(path.read_text().strip(),validate=True)))

if __name__=='__main__':
    data=read_b64(Path(__file__).with_name('mixed90_tests.b64'))
    cnt=0
    for name,t in data.items():
        row,c=check_test(t);cnt+=c;print('PASS',name,c,'exact endpoint-gate comparisons',flush=True)
    print('PASS all',cnt,flush=True)
