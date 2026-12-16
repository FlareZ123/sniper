#!/usr/bin/env python3
"""Exact rational checks for the quadratic boundary cardinality trichotomy."""
from collections import defaultdict
from fractions import Fraction as F
import argparse

PARAMETERS=(
    (F(-5,13),F(12,13),F(4,5),F(3,5)),
    (F(5,13),F(12,13),F(4,5),F(3,5)),
    (F(3,5),F(4,5),F(1),F(0)),
    (F(-5,13),F(12,13),F(4,5),F(-3,5)),
)

def add(*terms):
    out=defaultdict(F)
    for t in terms:
        for i,v in t.items():out[i]+=v
    return {i:v for i,v in out.items() if v}
def sc(c,x):return {i:c*v for i,v in x.items() if c*v}
def S(x,n=1):return {(s,j+n):v for (s,j),v in x.items()}
def sym(s):return {(s,0):F(1)}

def parameters(sb,cb,st,ct):
    assert sb*sb+cb*cb==st*st+ct*ct==1
    sa,sg=sb*ct+cb*st,sb*ct-cb*st
    ca,cg=cb*ct-sb*st,cb*ct+sb*st
    assert sa>0 and sg<0 and sb!=0 and st>0
    k=-sa/sg
    u,v=-sb/st,sa/st
    assert u*u+v*v/k==1 and 2*k*u*ct==(1-k)*v
    assert u*ca+v*cb==1 and v*cb-k*u*cg==k
    d0,d1,x,y,z=map(sym,("d0","d1","x","y","z"))
    e=add(d0,sc(-ca,x),sc(-cb,y),sc(-cg,z))
    f=add(d1,sc(-ca,S(x)),sc(-cb,y),sc(-cg,S(z,-1)))
    g=add(sc(sa,x),sc(sb,y),sc(sg,z))
    j=add(sc(sa,S(x)),sc(sb,y),sc(sg,S(z,-1)))
    P=lambda a:add(a,sc(k,S(a)))
    Q=lambda a:add(sc(k,a),S(a))
    c=-st/sb
    R=add(P(d1),sc(-1,Q(d0)))
    rhs=add(P(f),sc(-1,Q(e)),
            sc(cb/sb,add(P(j),sc(-1,Q(g)))),
            sc(-c/sg,add(j,S(j),sc(-1,g),sc(-1,S(g)))))
    assert R==rhs
    return k,u,v,ct,ca,cb,cg

def mass(k,w,l,r):
    if k==1:return int(r==0)
    nu=(1-k)/(1+k);d=nu.denominator
    return max(0,(d*w)**2-(d*r-nu.numerator*l)**2)**6

def p_q(k,w,l):
    c=((1-k)*l/(1+k)).__floor__()
    rs=range(c-w-4,c+w+5)
    p={r:mass(k,w,l,r)+k*mass(k,w,l,r-1) for r in rs}
    q={r:k*mass(k,w,l-1,r)+mass(k,w,l-1,r-1) for r in rs}
    return ({r:v for r,v in p.items() if v},{r:v for r,v in q.items() if v})

def contraction(par,w,l):
    k,u,v,ct,*_=par
    p,_=p_q(k,w,l);_,q=p_q(k,w,l+1)
    R=defaultdict(F)
    for r,val in q.items():R[r,r]=val
    for r,val in p.items():
        a,b=mass(k,w,l,r),mass(k,w,l,r-1)
        n={r-1:-k*u*b,r:v*(a+b),r+1:u*a}
        d=k*u*u*a*b/val
        assert d>=0
        for j,c in n.items():
            if c: assert q.get(j,0)>0
            for i,e in n.items():R[j,i]-=c*e/val
        js={r-1:F(1),r:-2*ct,r+1:F(1)}
        for j,c in js.items():
            if d*c:assert q.get(j,0)>0
            for i,e in js.items():R[j,i]-=d*c*e
    assert all(v==0 for v in R.values())
    assert sum(p.values())==sum(q.values())
    return len(p)

def profile(k,w,l):
    p,q=p_q(k,w,l);keys=p.keys()|q.keys()
    D=sum(p.values())
    H=sum(((p.get(r,0)-q.get(r,0))**2/(p.get(r,0)+q.get(r,0))
           for r in keys),F(0))
    return D,H,len(keys)

def certificate(par,w,L,lam):
    k,u,v,ct,ca,cb,cg=par
    period=((1-k)/(1+k)).denominator
    ps=[profile(k,w,l) for l in range(period)]
    rows=sum(contraction(par,w,l) for l in range(period))
    h=lambda l:(l+1)*(L+1-l)
    W=sum(ps[l%period][0]*h(l)**2 for l in range(L+1))
    K=sum((ps[l%period][0]+ps[(l+1)%period][0]-ps[(l+1)%period][1])
          *h(l)*h(l+1)/2 for l in range(L))
    n=sum(ps[l%period][2] for l in range(L+1))
    assert 0<K<=W and lam*K>W
    assert all(abs(lam*c/2)<F(1,2) for c in (ca,cb,cg))
    print(f"PASS boundary=({ca/2},{cb/2},{cg/2}) kappa={k} "
          f"scale={lam} indices={n} local_rows={rows}")
    return n

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--case",type=int,choices=range(1,len(PARAMETERS)+1))
    args=parser.parse_args()
    for i,angles in enumerate(PARAMETERS,1):
        if args.case is not None and i!=args.case:continue
        par=parameters(*angles)
        if par[0]==1:
            certificate(par,2,3000,F(1000001,1000000))
        else:
            certificate(par,8,200,F(1001,1000))
            certificate(par,40,5000,F(1000001,1000000))
if __name__=="__main__":
    main()
