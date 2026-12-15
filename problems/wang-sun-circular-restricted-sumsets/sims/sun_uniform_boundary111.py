#!/usr/bin/env python3
"""Local pair syzygy certificate for fixed boundary t=r or t=r-1."""
import sympy as S, itertools, math, sys,time
from math import prod
from functools import reduce
from sun_uniform_common111 import T,z
from sun_uniform_pair111 import strip_int
sys.set_int_max_str_digits(0)

def check(t,r):
    start=time.time();E=4*(t-1);R=[];B=list(T(t)**2)
    def strip(p):
        p=S.Poly(p,z,domain=S.ZZ)
        if p.is_zero:return p
        assert strip_int(p.content(),E)==1, ('content',t,r,p.content())
        p=p.primitive()[1]
        for f in [z]+[S.cyclotomic_poly(j,z) for j in range(1,E+1)]:
            f=S.Poly(f,z,domain=S.ZZ)
            while not p.is_zero:
                h,rem=S.div(p,f,domain=S.ZZ)
                if not rem.is_zero:break
                p=h
        return p if p.LC()>0 else -p
    for a in range(max(0,r-t),min(t,r)+1):
        b=r-a;U=(T(t-a)*T(t-b)).applyfunc(S.expand);W=S.zeros(2)
        for i,x in enumerate((a,b)):
            if x==r:continue
            ratio=prod(t+r-j for j in range(x))*prod(t-j for j in range(x,r-1))
            W+=z**(r*i)*ratio*(T(t-a+r)*T(t-b) if i==0 else T(t-a)*T(t-b+r))
        R.append((a,U,W.applyfunc(S.expand)))
    es=[];G=0;gp=None
    for inds in itertools.combinations(range(len(R)),4):
        U=S.Matrix([[R[i][1][j] for j in (1,2,3)] for i in inds])
        cs=[S.Poly((-1)**i*S.expand(U[[j for j in range(4) if j!=i],:].det()),z) for i in range(4)]
        g=reduce(S.gcd,cs)
        if g.is_zero:continue
        cs=[c.exquo(g).as_expr() for c in cs]
        for j in range(4):assert S.expand(sum(c*R[i][1][j] for c,i in zip(cs,inds)))==0
        W=[S.expand(sum(c*R[i][2][j] for c,i in zip(cs,inds))) for j in range(4)]
        for j in (2,3,0):
            p=strip(W[j]*B[1]-B[j]*W[1])
            if p.is_zero or p in es:continue
            if p.degree()==0:
                assert strip_int(p.LC(),E)==1
                print('PASS boundary',t,r,'constant',inds,j,time.time()-start,flush=True);return
            print('equation',len(es),inds,j,p.degree(),flush=True)
            gp=p if gp is None else S.gcd(gp,p)
            for i,q in enumerate(es):
                h2=int(p.resultant(q))
                if h2:
                    G=math.gcd(G,abs(h2));rem=strip_int(G,E)
                    print('resultant',len(es),i,'remainder digits',len(str(rem)),flush=True)
                    if rem==1:
                        print('PASS boundary',t,r,'seconds',time.time()-start,'gcd',G,flush=True);return
            es.append(p)
    print('FAIL boundary',t,r,gp,strip_int(G,E));raise SystemExit(1)

if __name__=='__main__':check(int(sys.argv[1]),int(sys.argv[2]))
