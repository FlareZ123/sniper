#!/usr/bin/env python3
"""All-characteristic certificate for low first-moment adjacent-pair syzygies.
An exact common-root obstruction, with all removed factors accounted for.
"""
import sympy as S, itertools, math, sys, time
from math import prod
from functools import reduce
from sun_uniform_common111 import T,t,z
sys.set_int_max_str_digits(0)

def strip_int(a, b):
    a=abs(int(a))
    for i in range(2,b+1):
        while a and a%i==0:a//=i
    return a

def strip_poly(p,r,ringvars):
    p=S.Poly(p,*ringvars,domain=S.ZZ)
    if p.is_zero:return p
    # q>E>=4r, t>=r+1 and ord(z)>=p>E. Every stripped factor is a unit.
    content=p.content()
    assert strip_int(content,4*r)==1, ('content',r,content)
    p=p.primitive()[1]
    allowed=[z]+[S.cyclotomic_poly(j,z) for j in range(1,2*r+3)]
    if t in ringvars:allowed += [t+i for i in range(-r,r+1)]
    for f in allowed:
        f=S.Poly(f,*ringvars,domain=S.ZZ)
        while not p.is_zero:
            h,rem=S.div(p,f,domain=S.ZZ)
            if not rem.is_zero:break
            p=h
    return p

def rows(r):
    out=[]
    for a in range(r+1):
        b=r-a
        U=(T(t-a)*T(t-b)).applyfunc(S.expand)
        W=S.zeros(2)
        for i,x in enumerate((a,b)):
            if x==r:continue
            R=prod(t+r-j for j in range(x))*prod(t-j for j in range(x,r-1))
            W+=z**(r*i)*R*(T(t-a+r)*T(t-b) if i==0 else T(t-a)*T(t-b+r))
        out.append((U,W.applyfunc(S.expand)))
    return out

def equations(r,limit=12):
    R=rows(r); B=list(T(t)**2); out=[]
    for inds in itertools.combinations(range(r+1),4):
        U=S.Matrix([[R[i][0][j] for j in (1,2,3)] for i in inds])
        cs=[S.Poly((-1)**i*S.expand(U[[j for j in range(4) if j!=i],:].det()),t,z) for i in range(4)]
        g=reduce(S.gcd,cs)
        if g.is_zero:continue
        cs=[c.exquo(g).as_expr() for c in cs]
        for j in range(4):assert S.expand(sum(c*R[i][0][j] for c,i in zip(cs,inds)))==0
        W=[S.expand(sum(c*R[i][1][j] for c,i in zip(cs,inds))) for j in range(4)]
        for j in (2,3,0):
            p=strip_poly(S.expand(W[j]*B[1]-B[j]*W[1]),r,(t,z))
            if p.is_zero:continue
            if p.LC()<0:p=-p
            if p not in out:
                out.append(p)
                print('equation',len(out)-1,inds,j,'degrees',p.degree(t),p.degree(z),flush=True)
                if len(out)>=limit:return out
    return out

def check(r):
    started=time.time(); es=equations(r); rs=[]; G=0; gcdpoly=None
    for i,j in itertools.combinations(range(len(es)),2):
        h=S.resultant(es[i].as_expr(),es[j].as_expr(),t)
        if h==0:continue
        p=strip_poly(h,r,(z,))
        if p.LC()<0:p=-p
        if p.degree()==0:
            assert strip_int(p.LC(),4*r)==1
            print('PASS r',r,'constant projection',i,j,'seconds',time.time()-started,flush=True);return
        if p in rs:continue
        print('projection',len(rs),i,j,'degree',p.degree(),flush=True)
        gcdpoly=p if gcdpoly is None else S.gcd(gcdpoly,p)
        for idx,q in enumerate(rs):
            h2=int(p.resultant(q))
            if h2:
                G=math.gcd(G,abs(h2))
                rem=strip_int(G,4*r)
                print('integer resultant',len(rs),idx,'gcd remainder digits',len(str(rem)),flush=True)
                if rem==1:
                    print('PASS r',r,'seconds',time.time()-started,'gcd',G,flush=True);return
        rs.append(p)
    print('FAIL r',r,'common polynomial',gcdpoly,'remaining integer gcd',strip_int(G,4*r),flush=True)
    raise SystemExit(1)

if __name__=='__main__':check(int(sys.argv[1]))
