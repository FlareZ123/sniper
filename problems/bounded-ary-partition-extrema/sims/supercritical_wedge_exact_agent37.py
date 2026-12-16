"""Exact all-parameter diagonal invariant-hull certificate. Python 3 + SymPy."""
import sympy as S
from functools import lru_cache
T,R,G=S.symbols('t R G', nonnegative=True)
J=S.eye(5)[[2,1,0,4,3],:]

def coeffsign(p,vars=(R,G)):
    cs=S.Poly(S.expand(p),*vars).coeffs()
    if all(c>=0 for c in cs):return 1
    if all(c<=0 for c in cs):return -1
    return 0

def lo(a,b):
    c=coeffsign(a-b)
    if c==1:return b
    if c==-1:return a
    raise ValueError(f'not comparable: {a} vs {b}')

def hi(a,b):return -lo(-a,-b)

def cert_matrices(s,r0,g0,varr,varg):
    r=r0+(R if varr else 0);g=g0+(G if varg else 0)
    L=2*r+s+1+g;q=L+r+s
    groups=[(r,L),(-L+r,0),(-2*L+r,-L),(0,r),(-L,-L+r)]
    windows=[(0,q),(1,q),(2,q),(0,q+1),(1,q+1)]
    def mat(d):
        return S.Matrix([[S.expand(hi(0,lo(b,d-i+1)-hi(a,d-i-w+1)))
                          for a,b in groups] for i,w in windows])
    ends={S.Integer(0),S.expand(L-1)}
    for i,w in windows:
        for a,b in groups:
            for e in [a+i-1,b+i-1,a+i+w-1,b+i+w-1]:
                ends.add(S.expand(hi(0,lo(L-1,e))))
    ds=sorted(ends,key=lambda e:(e.subs({R:10,G:10}),str(e)))
    assert all(coeffsign(b-a)==1 for a,b in zip(ds,ds[1:])),ds
    return r,g,L,q,mat,ds

def candidate(s,r0,g0,varr,varg):
    r,g,L,q,mat,ds=cert_matrices(s,r0,g0,varr,varg)
    if s==-1:
        den=T**3-T+1
        a=S.Matrix([T*(T-1)*(T+1),den,(T-1)*(T*T+T-1),
                    T*T*(T+1),T*(T*T+T-1)])/den
        lsol=-(T+1)*(r*T*T+r*T-r-T**3)/den
    elif s==0:
        den=T*T-T+1
        a=S.Matrix([T*(T-1),den,T*(T-1),T*T,T*T])/den
        lsol=-(r*T*T+r*T-r-T**3+T*T-T)/den
    else:
        den=T**3+T*T-T+1
        a=S.Matrix([T*(T-1)*(T+2),den,T*(T*T+T-1),
                    T*T*(T+2),(T+1)*(T*T+T-1)])/den
        lsol=-(r*T**3+3*r*T*T+r*T-2*r-T**4+2*T*T-2*T)/den
    mod=None
    if varg:
        subs={G:lsol-2*r-s-1-g0}
    elif varr:
        subs={R:S.solve(lsol-L,R)[0]}
    else:
        subs={}
        mod=S.Poly(S.together(lsol-L).as_numer_denom()[0],T)
    @lru_cache(None)
    def simpl(z):
        z=S.cancel(z.subs(subs))
        if mod is not None:
            num,den=z.as_numer_denom()
            num=S.rem(num,mod.as_expr(),T)
            z=S.cancel(num/den)
        return z
    def mm(d,v):return (mat(d)*v/T).applyfunc(simpl)
    a=a.applyfunc(simpl);b=J*a
    if s==-1:
        c=mm(r-1,a);V=[a,b,c,J*c];per=[r,r-1]
        if r0==2 and not varr:
            e=mm(r+1,a);V.extend([e,J*e])
            if g0==0 and not varg:
                h=mm(r+1,c);V.extend([h,J*h])
    elif s==0:
        c=mm(r-1,a);V=[a,c,J*c];per=[r]
        if r0==1 and not varr and g0==0 and not varg:
            h=mm(r+1,c);V.extend([h,J*h])
    else:
        c=mm(r-1,a);d=mm(r+1,a);V=[a,b,c,d,J*d,J*c];per=[r,r+1]
        if r0==1 and not varr and g0==0 and not varg:
            h=mm(r-1,d);V.extend([h,J*h])
    v=a
    for j in per:v=mm(j,v)
    assert all(simpl(z)==0 for z in v-a),(s,r0,g0,v-a)
    z=S.symbols('z',nonnegative=True)
    bound=3*r+2*s+1+g0 if varg else S.Integer(3*r0+2*s+1+g0)
    @lru_cache(None)
    def sign(f):
        f=simpl(f)
        if f==0:return 1
        if mod is not None:
            ns,ds=f.as_numer_denom()
            for eps in [S.Rational(1,10)**i for i in (6,12,24,48)]:
                ivs=S.polys.polytools.intervals(mod,eps=eps)
                cand=[(lo,hi) for ((lo,hi),m) in ivs if lo>=q and hi<=q+1]
                if len(cand)!=1:continue
                lo,hi=cand[0]
                if all(S.Poly(p,T).count_roots(lo,hi)==0 for p in (ns,ds)):
                    return 1 if f.subs(T,(lo+hi)/2)>=0 else -1
            return 0
        ns,ds=f.as_numer_denom()
        ns=S.expand(ns.subs(T,bound+z));ds=S.expand(ds.subs(T,bound+z))
        a=coeffsign(ns,(R,z));b=coeffsign(ds,(R,z))
        return a*b if a and b else 0
    assert all(sign(x)==1 for v in V for x in v),('bad positive',s,r0,g0)
    table=[]
    for i,v in enumerate(V):
        row=[]
        for digit in ds:
            w=mm(digit,v)
            success=next((j for j,v0 in enumerate(V)
                          if all(sign(z)==1 for z in v0-w)),None)
            assert success is not None,('no dominating generator',s,r0,g0,i,digit)
            row.append(success)
        table.append(row)
    return table,ds

if __name__=='__main__':
    import sys,time
    ss=[int(sys.argv[1])] if len(sys.argv)>1 else [-1,0,1]
    for s in ss:
        for r0,varr in [(1,False),(2,False),(3,False),(4,True)]:
            if s==-1 and r0==1:continue
            for g0,varg in [(0,False),(1,False),(2,True)]:
                if len(sys.argv)>2 and r0!=int(sys.argv[2]):continue
                if len(sys.argv)>3 and g0!=int(sys.argv[3]):continue
                now=time.time();tb,ds=candidate(s,r0,g0,varr,varg)
                print('PASS',s,r0,g0,'seconds',round(time.time()-now,2),
                      'endpoints',len(ds),'generators',len(tb),flush=True)
