"""Exact integer checker of A20 shifted-Walsh and quadratic Gauss certificates.
No solver or nonstdlib dependency needed for replay. Uses A80 base model.
"""
from rank10_joint80 import model as base_model,C
from math import comb
from pathlib import Path
import gzip,json
G=1024

def model(N,M,cs,h,shift=True):
    S=(N,M);samples,A,b,U,c=base_model(10,N,M); L=len(samples)
    names=[('x',o,v,e) for o,v,e in samples]; index={a:j for j,a in enumerate(names)}
    eq=[({j:x for j,x in enumerate(r) if x},y) for r,y in zip(A,b)]
    ub=[({j:x for j,x in enumerate(r) if x},y) for r,y in zip(U,c)]
    def addvar(n):
        if n not in index:index[n]=len(names);names.append(n)
        return index[n]
    def term(kind,o,f):return {j:f(v,e) for j,(k,i,v,e) in enumerate(names) if k==kind and i==o and f(v,e)}
    def combine(*rs):
        d={}
        for r in rs:
            for i,v in r.items():d[i]=d.get(i,0)+v
        return {i:v for i,v in d.items() if v}
    def mul(a,k):return {i:k*v for i,v in a.items() if k*v}
    def E(r,v):eq.append((r,v))
    def U(r,v):ub.append((r,v))
    def eps(o,v):return (-1)**((S[o]-v)//2)
    def moment(o,j,sel=None):return term('x',o,lambda v,e:eps(o,v)*v**j*(sel is None or sel(e)))
    for o,s in enumerate(S):
        t=S[1-o]; case=cs[o]; d=1-o; p=cs[d]
        if case==0:
            E(moment(o,0),G-1)
            continue
        E(moment(o,0),-1)
        E(moment(o,1),G*(case==1)-s)
        E(moment(o,2),2*G*(case<=2)-s*s)
        if case==1:E(moment(o,3),G*(3*s-2)-s**3)
        else:
            U(moment(o,3),6*G*(s//3 if case==2 else (s-1)//3)-s**3)
            U(mul(moment(o,3),-1),s**3-6*G*(case==2))
        repeated=(12*s-16)*(case<=2)
        U(moment(o,4),G*(repeated+24*C(s-2 if case<=2 else s,2)//6)-s**4)
        U(mul(moment(o,4),-1),s**4-G*repeated)
        ecase={1:1,2:2,3:0}[case]
        vals=[(v,e) for i,v,e in samples if i==d and e==ecase and eps(d,v)==(-1)**h]
        for v,e in vals:
            l=addvar(('l',o,v,e));x=index['x',d,v,e]
            U({l:1,x:-1},0)
        def lam(j):return term('l',o,lambda v,e:v**j)
        E(lam(0),1)
        E(combine(moment(o,0,lambda e:e==1),mul(lam(1),-1)),-1)
        E(combine(mul(moment(o,0,lambda e:e!=0),2),mul(lam(2),-1)),-t)
        if not shift:continue
        for i,v,e in samples:
            if i!=d:continue
            x=index['x',d,v,e];z=addvar(('z',o,v,e));zz=addvar(('zz',o,v,e));l=index.get(('l',o,v,e))
            U({z:1,x:-1},0)
            U(combine({zz:1,x:-1},{} if l is None else {l:1}),0)
            U(combine({z:1,zz:-1},{} if l is None else {l:-1}),0)
            if l is not None:U({l:1,z:-1},0)
        z=lambda j,sel=None:term('z',o,lambda v,e:v**j*(sel is None or sel(e)))
        zz=lambda j,sel=None:term('zz',o,lambda v,e:v**j*(sel is None or sel(e)))
        delta=(case==1);delta2=(case<=2)
        E(z(0),s-delta)
        E(z(0,lambda e:e==1),1 if case==1 else 2 if case==2 else 0)
        if case==1:E(z(0,lambda e:e==0),0)
        E(combine(mul(moment(o,1,lambda e:e!=0),2),mul(z(2),-1)),delta*t*t-t*s)
        E(combine(moment(o,1,lambda e:e==1),mul(z(1),-1)),delta*t-s)
        E(combine(term('z',o,lambda v,e:eps(d,v)),mul(moment(d,0,lambda e:e==1),-(-1)**h)),(-1)**h-delta)
        E(zz(0),C(s,2)-delta2)
        if case==1:E(zz(0,lambda e:e==1),s-2)
        else:E(combine(mul(zz(0,lambda e:e==1),2*G),mul(moment(o,3),-1)),s**3-2*G*(case==2))
        E(combine(mul(zz(0,lambda e:e!=0),4*G),mul(moment(o,4),-1)),s**4-4*G*s*delta2)
        E(combine(mul(moment(o,2,lambda e:e!=0),2),mul(lam(2),-s),mul(zz(2),-2)),2*delta2*t*t-t*s*s)
        E(combine(moment(o,2,lambda e:e==1),mul(lam(1),-s),mul(zz(1),-2)),2*delta2*t-s*s)
        E(combine(term('zz',o,lambda v,e:eps(d,v)),mul(moment(d,0,lambda e:e!=0),-(-1)**h)),-delta2)
    return names,eq,ub

def gauss_model(N,M,cs,h):
    names,E,U=model(N,M,cs,h)
    assert M==32 and cs[1]==0
    U.append(({j:(-1)**(((M-v)//2)//2) for j,(k,o,v,e) in enumerate(names) if k=='x' and o==1},511))
    return names,E,U

def cases(N,M):
    for a in range(4):
        for b in range(4):
            if N==M and a>b:continue
            for h in range(2 if a and b else 1):yield a,b,h

def bound(N,M,cs):
    return 2*1023+sum(1+s-(c==1)+comb(s,2)-(c<=2) for s,c in zip((N,M),cs) if c)

def check(N,M,cs,h,cert,gauss=False):
    names,E,U=(gauss_model if gauss else model)(N,M,cs,h)
    rows=E+U;n=len(names);m=len(rows)
    y={int(k):int(v) for k,v in cert.items()};col=[0]*n;rhs=0
    assert all(0<=j<m for j in y)
    for i,a in y.items():
        r,b=rows[i]
        if i>=len(E):assert a>=0
        for j,v in r.items():col[j]+=a*v
        rhs+=a*b
    # All variables nonnegative and total sum is bound(N,M,cs) by equalities.
    lower=min(0,min(col))*bound(N,M,cs)
    assert rhs<lower,(N,M,cs,h,rhs,lower)
    return lower-rhs

def main():
    data=json.loads(gzip.open(Path(__file__).with_name('rank10_cert20.json.gz'),'rt').read())
    gauss_cases={(31,32,2,0,0),(31,32,3,0,0),(32,32,0,0,0)}
    total={(n,m,a,b,h) for n,m in [(25,28),(31,32),(32,32)] for a,b,h in cases(n,m)}
    have_shift={tuple(map(int,k.split(','))) for k in data['shift']}
    have_gauss={tuple(map(int,k.split(','))) for k in data['gauss']}
    assert have_shift==total-gauss_cases and have_gauss==gauss_cases
    for cat,d in data.items():
        for key,y in d.items():
            n,m,a,b,h=map(int,key.split(','));check(n,m,(a,b),h,y,gauss=cat=='gauss')
    # For 32-point doubly-even side, nonzero character values have |v|=8
    # since R4=64 R2 and v is divisible by 8.
    r2=1024*32-32**2;r4=1024*(3*32**2-2*32)-32**4
    assert r4==64*r2
    for H in (31,32):
        nz=(32**2*H*(H-11)+22*64-1)//(22*64)
        zeros=comb(H,2)-nz
        # Delete at most one vertex for each zero pair. J-I has binary rank >=k-1.
        assert H-zeros-1>11
        print('Gram exclusion',H,'x 32: at most',zeros,'zero pairs; binary rank >=',H-zeros-1)
    print('PASS: 63 shifted and 3 Gauss exact certificates; excluded (25,28),(31,32),(32,32)')
if __name__=='__main__':main()
