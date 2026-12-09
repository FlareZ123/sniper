#!/usr/bin/env python3
"""Find exact bounded-weight Runge polynomials via rational linear algebra.
No floating point. w=t^2, b is reduced modulo the chosen minimal polynomial.
"""
import argparse
import sympy as sp
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from sympy.polys.matrices import DomainMatrix

def calc(u,v,sign,branch,maxw):
    z,t,W=sp.symbols('b t w')
    facs=sp.factor_list((z+1)**u*z**v-sign,z)[1]
    lo,hi=(0,1) if branch=='positive' else (-2,-1)
    polys=[sp.Poly(p,z,domain=QQ) for p,_ in facs if sp.Poly(p,z,domain=QQ).count_roots(lo,hi)]
    assert len(polys)==1
    p=polys[0].monic();d=p.degree()
    U,B=ring('b',QQ);umod=U.from_expr(p.as_expr());R,b,w=ring('b,w',QQ)
    mod=R.from_expr(p.as_expr());zero,one=R.zero,R.one
    def mul(a,c): return (a*c)%mod
    def inv(a):
        c=U.from_expr(a.as_expr());s,_,g=c.gcdex(umod);assert g==U.one
        return R.from_expr((s%umod).as_expr())
    def conv(a,c,N):
        out=[zero]*(N+1)
        for i in range(min(len(a),N+1)):
            if not a[i]: continue
            for j in range(min(len(c),N+1-i)):
                if c[j]: out[i+j]+=a[i]*c[j]
        return [v%mod for v in out]
    def recip(a,N):
        a0=inv(a[0]);out=[a0]
        for n in range(1,N+1):
            v=sum((a[i]*out[n-i] for i in range(1,min(n+1,len(a)))),zero)
            out.append(-mul(a0,v%mod))
        return out
    coeff={}
    for pp in set([u,v,u+v]):
        arr=[zero]
        for j in range(1,(maxw+2)//2+1):
            exp=sp.expand((sp.bernoulli(2*j+1,(pp*t+1)/2)-sp.bernoulli(2*j+1,(1-pp*t)/2))/(2*j+1))
            terms=sp.Poly(exp/t,t,domain=QQ).terms()
            assert all(i%2==0 for (i,),c in terms)
            arr.append(R.from_expr(sum(-c*W**(i//2)/(2*j) for (i,),c in terms)))
        coeff[pp]=arr
    def residual(a,n,pp):
        ia=recip(a,n)
        l=sum((i*a[i]*ia[n-i] for i in range(1,min(n+1,len(a)))),zero)/n
        D=zero
        if n>=2:
            sq=conv(ia,ia,n-2);power=[one]
            for j in range(1,n//2+1):
                power=conv(power,sq,n-2*j)
                D+=coeff[pp][j]*power[n-2*j]
        return (pp*l+D)%mod
    deriv_inv=inv((u*inv(b+1)+v*inv(b))%mod)
    jet=[b]
    for n in range(1,maxw+3):
        bn=jet+[zero];an=bn.copy();an[0]+=one;an[1]-=one/2
        rhs=(residual(an,n,u)+residual(bn,n,v)-(coeff[u+v][n//2] if n%2==0 else zero))%mod
        jet.append(-mul(deriv_inv,rhs))
        assert all(2*h<=n for _,h in jet[-1].keys())
    powers=[[one]+[zero]*(maxw+2)]
    for i in range(1,maxw+1): powers.append(conv(powers[-1],jet,maxw+2))
    for wt in range(d,maxw+1):
        mons=[(i,n-i,h) for n in range(1,wt+1) for i in range(n+1) for h in range((wt-n)//2+1)]
        inds={(ell,j,h):i for i,(ell,j,h) in enumerate((ell,j,h) for ell in range(-wt,0) for j in range(d) for h in range((wt+ell)//2+1))}
        dod={}
        for col,(i,j,h) in enumerate(mons):
            for ell in range(-i-j,0):
                for (jj,hh),c in powers[i][ell+i+j].items():
                    row=inds[(ell,jj,hh+h)];dod.setdefault(row,{})[col]=c
        A=DomainMatrix.from_dod(dod,(len(inds),len(mons)),QQ)
        ker=A.nullspace()
        print(f'{u}:{v} {branch} d={d} W={wt} {A.shape} nullity={ker.shape[0]}',flush=True)
        for vec in ker.to_list():
            q=[R.from_expr(c)*w**h for c,(i,j,h) in zip(vec,mons)]
            coeffs=[]
            for ell in range(3):
                value=sum((qcol*powers[i][ell+i+j] for qcol,(i,j,h) in zip(q,mons) if qcol),zero)%mod
                coeffs.append(value)
            if any(j for (j,h),c in coeffs[0].items()):
                e=2*max(h for j,h in coeffs[0].keys());D=wt+1+(d-1)*e;case='irrational'
            else:
                ell=next((k for k in (1,2) if coeffs[k]),None)
                if ell is None:continue
                D=wt+ell+1;case=f'tail-{ell}'
            Q=sum(c*sp.Symbol('B')**i*sp.Symbol('C')**j*W**h for c,(i,j,h) in zip(vec,mons))
            Q=sp.Poly(Q,sp.Symbol('B'),sp.Symbol('C'),W,domain=QQ).clear_denoms()[1].primitive()[1]
            # Directly substitute the integral witness independently of the matrix.
            for ell in range(-wt,1):
                val=sum((R.from_expr(c)*w**h*powers[i][ell+i+j] for (i,j,h),c in Q.terms() if ell+i+j>=0),zero)%mod
                if ell<0: assert not val
                else:
                    if case=='irrational':
                        assert any(j for j,h in val.keys())
                        assert 2*max(h for j,h in val.keys())==e
            print('CERT',branch,'factor',p.as_expr(),'W',wt,'case',case,'D',D,'terms',len(Q.terms()),flush=True)
            return D
    raise RuntimeError('No certificate within maxw')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('u',type=int);p.add_argument('v',type=int);p.add_argument('--maxw',type=int,default=10)
    a=p.parse_args();u,v=a.u,a.v
    out=[]
    for branch,s in [('positive',1),('negative',(-1)**(u+v))]:out.append(calc(u,v,s,branch,a.maxw))
    print('MAX D',max(out),flush=True)
