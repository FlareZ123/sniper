#!/usr/bin/env python3
"""Complete p=13 obstruction down to the A44 census boundary.
Run from sims: python phase30030_wide17.py /tmp/phase30030-wide
--cached reuses branches.json made by phase30030_exclusion17.py (or this script).
--prepare-only emits the exact aggregate table but does not prove exclusion.
Floating LP is only a source of integer dual proposals; every exclusion is checked.
"""
import argparse, json, math, re, subprocess
from fractions import Fraction
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
import phase30030_exclusion17 as E
A=E.A;N=E.N;M=E.M;P=E.P;F=E.F;J=E.J;C=Fraction(401651,410);HERE=Path(__file__).resolve().parent
def upper(k,rhs,ul,uh):
    """Exact bound for C on the branch and closed offset interval [ul,uh]."""
    ss=M+2*J+N*k;bb=np.stack((ss,ss,2*N-ss,2*N-ss),axis=1).ravel()
    r=linprog(A.obj,A_ub=A.Aub,b_ub=bb,A_eq=A.Aeq,b_eq=rhs,
              bounds=[(-N,N)]*M+[(float(ul),float(uh)),(0,N)],method='highs-ds')
    if not r.success:return None  # numerical failure never excludes
    D=10**8
    la=np.maximum(0,np.rint(-r.ineqlin.marginals*D)).astype(np.int64)
    mu=np.rint(-r.eqlin.marginals*D).astype(np.int64)
    assert np.all(la>=0) and sum(abs(int(x)) for x in la)+sum(abs(int(x)) for x in mu)+D<2**62
    rr=np.r_[np.zeros(M+1,dtype=np.int64),D]-A.Aub.T@la-A.Aeq.T@mu
    up=sum(int(x)*int(y) for x,y in zip(la,bb))+sum(int(x)*int(y) for x,y in zip(mu,rhs))
    up+=N*sum(abs(int(x)) for x in rr[:M])+max(int(rr[M])*ul,int(rr[M])*uh)+max(0,int(rr[M+1])*N)
    return Fraction(up,D)
def prepare(B,work):
    E.check_branches(B);B=[(np.array(k,dtype=np.int64),np.array(rhs,dtype=np.int64)) for k,rhs in B]
    ids=[]
    for b,(k,h) in enumerate(B):
        v=upper(k,h,Fraction(0),Fraction(1))
        if v is None or v>=C:ids.append(b)
    assert ids==[4,9,13,14,20,30,32],ids
    print('GLOBAL CANDIDATES',ids,flush=True)
    S=math.lcm(C.denominator,P);D=2*N*S;T=[]
    for i in range(P):
        u=Fraction(N*i,P);t=math.floor(u+Fraction(1,2));r=u-t
        ul,uh=sorted((2*abs(r),2*abs(r+Fraction(1,2*P))));a=[]
        for b in ids:
            v=upper(*B[b],ul,uh)
            if v is not None and v<C:continue
            x=E.transform(*B[b],i,C,S)
            if x is not None:a.append((b,*x))
        T.append(a);print('SLICE',i,[x[0] for x in a],flush=True)
    assert all(T)
    rho=(2*S*P*E.EVEN)%D;FR=F@rho;base=sum(t[0][3] for t in T)-FR
    assert np.all(base%D==0);base=base//D
    with open(work/'wide.txt','w') as f:
        print(D,file=f);print(*rho,file=f);print(*base,file=f)
        for t in T:
            print(len(t),file=f);ref=t[0][3]
            for b,l,h,r in t:
                assert np.all((r-ref)%D==0);d=(r-ref)//D
                print(b,file=f);print(*l,file=f);print(*h,file=f);print(*d,file=f)
    total=math.prod(map(len,T));assert total==693633024
    print('PRODUCT',total,'S',S,'D',D,flush=True)
    return total
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('work',type=Path);ap.add_argument('--cached',action='store_true');ap.add_argument('--prepare-only',action='store_true');args=ap.parse_args()
    work=args.work.resolve();work.mkdir(parents=True,exist_ok=True);p=work/'branches.json'
    if args.cached:B=json.loads(p.read_text())
    else:B=E.census(work);p.write_text(json.dumps(B,separators=(',',':')))
    total=prepare(B,work)
    if not args.prepare_only:
        subprocess.run(['g++','-std=c++17','-O3','-fopenmp',str(HERE/'phase30030_meet17.cpp'),'-o',str(work/'meet13')],check=True)
        r=subprocess.run([str(work/'meet13'),str(work/'wide.txt'),str(work/'wide-survivors')],check=True,capture_output=True,text=True)
        print(r.stderr,end='',flush=True)
        m=re.search(r'tested (\d+) interval-survivors (\d+) propagated-survivors (\d+)',r.stderr)
        assert m and tuple(map(int,m.groups()))==(total,1,0)
        print('EXCLUDED every offset at C=401651/410; Q(30030,unit)<401651/1894200',flush=True)
