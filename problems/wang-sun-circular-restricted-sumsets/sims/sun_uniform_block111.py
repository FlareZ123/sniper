#!/usr/bin/env python3
"""Three-site syzygies and direct four-cycle minors for r=2,3."""
import sympy as S, itertools, math, sys, time
from math import prod
from functools import reduce, lru_cache
from sun_uniform_common111 import T,t,z,comp,product
from sun_uniform_pair111 import strip_poly,strip_int
sys.set_int_max_str_digits(0)

def rows(r,l):
    out=[]
    for a in comp(r,l):
        A=[T(t-x) for x in a]; U=product(A).applyfunc(S.expand); W=S.zeros(2)
        for i,x in enumerate(a):
            if x==r:continue
            ratio=prod(t+r-j for j in range(x))*prod(t-j for j in range(x,r-1))
            B=A.copy();B[i]=T(t-x+r)
            W+=z**(r*i)*ratio*product(B)
        out.append((a,U,W.applyfunc(S.expand)))
    return out

def append(out,p,r,info):
    p=strip_poly(p,r,(t,z))
    if p.is_zero:return
    if p.LC()<0:p=-p
    if p not in out:
        out.append(p)
        print('equation',len(out)-1,info,'degrees',p.degree(t),p.degree(z),flush=True)

def block_eqs(r,l,limit=20):
    R=rows(r,l); B=list(T(t)**l); out=[]
    @lru_cache(None)
    def determinant(inds):
        U=S.Matrix([list(R[i][1]) for i in inds])
        return S.Poly(U.det(method='domain-ge'),t,z)
    for inds in itertools.combinations(range(len(R)),5):
        cs=[(-1)**i*determinant(inds[:i]+inds[i+1:]) for i in range(5)]
        g=reduce(S.gcd,cs)
        if g.is_zero:continue
        cs=[c.exquo(g).as_expr() for c in cs]
        for j in range(4):assert S.expand(sum(c*R[i][1][j] for c,i in zip(cs,inds)))==0
        W=[S.expand(sum(c*R[i][2][j] for c,i in zip(cs,inds))) for j in range(4)]
        for i,j in [(1,2),(1,3),(0,1),(0,2),(0,3),(2,3)]:
            append(out,S.expand(W[i]*B[j]-B[i]*W[j]),r,(inds,i,j))
            if len(out)>=limit:return out
    return out

def n4_eqs(r,limit=24):
    def Q(M):return S.expand(M[0]+z**4*M[3])
    top=strip_poly(Q(T(t)**4),r,(t,z)); out=[top]
    print('top',top,flush=True)
    R=rows(r,4)
    R.sort(key=lambda e:(sum(x!=0 for x in e[0]),sum(x*x for x in e[0])*-1,e[0]))
    R=[(a,Q(U),Q(W)) for a,U,W in R]
    for (a,A,B),(b,C,D) in itertools.combinations(R,2):
        append(out,S.expand(A*D-B*C),r,(a,b))
        if len(out)>=limit:return out
    return out

def check(r,kind):
    start=time.time();es=block_eqs(r,3) if kind=='block' else n4_eqs(r)
    if kind=='block':es.sort(key=lambda p:(p.degree(t)+p.degree(z),len(p.terms())))
    rs=[]; G=0; gp=None
    for i,j in itertools.combinations(range(len(es)),2):
        h=S.resultant(es[i].as_expr(),es[j].as_expr(),t)
        if h==0:continue
        p=strip_poly(h,r,(z,))
        if p.LC()<0:p=-p
        if p.degree()==0:
            assert strip_int(p.LC(),4*r)==1
            print('PASS',kind,r,'constant projection',i,j,'seconds',time.time()-start,flush=True);return
        if p in rs:continue
        gp=p if gp is None else S.gcd(gp,p)
        print('projection',len(rs),i,j,'degree',p.degree(),'poly gcd degree',gp.degree(),flush=True)
        for idx,q in enumerate(rs):
            h2=int(p.resultant(q))
            if h2:
                G=math.gcd(G,abs(h2));rem=strip_int(G,4*r)
                print('integer resultant',len(rs),idx,'gcd remainder digits',len(str(rem)),flush=True)
                if rem==1:
                    print('PASS',kind,r,'seconds',time.time()-start,'gcd',G,flush=True);return
        rs.append(p)
    print('FAIL',kind,r,'common polynomial',gp,'remaining integer gcd',strip_int(G,4*r),flush=True)
    raise SystemExit(1)

if __name__=='__main__':check(int(sys.argv[1]),sys.argv[2])
