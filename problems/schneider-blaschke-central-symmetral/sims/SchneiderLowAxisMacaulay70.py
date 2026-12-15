"""Exact order-four rank obstructions for the low (1,3,5) axis.
All polynomial arithmetic is rational; modular rank only certifies nonzero minors.
"""
from functools import lru_cache, reduce
from sympy import QQ, Poly, symbols, factor, discriminant, CRootOf
from sympy.polys.rings import ring
import numpy as np
from math import prod

PRIME = 1000033
DEGREES = (2,2,3,3,4,4,2,2)

@lru_cache(None)
def arr(k,j,sgn):
    n,l=k+2*j,2*k
    return (n*(n-1),n-k*k,1-l*l-n,sgn*k*(n-1),sgn*l*n,-k*l)

def chart(s):
    d=4*(3*s-1)*(3*s+5)
    return -(207*s*s+666*s+511)/d, -(129*s*s+278*s+145)/d

def build(K,h,H,m,M,swap_pivots=False):
    # z=x+y, Z=x-y; u=t+v, U=t-v. Variables are formal, not real-conjugate.
    R,x,y,t,v,c,C,w=ring('x,y,t,v,c,C,w',K,order='lex')
    zero,one=R.zero,R.one
    h,H,m,M=map(R,(h,H,m,M))
    assert m and M
    z,Z=x+y,x-y
    u,U=t+v,t-v
    e2=(h*h-h-3*(H+3)*m)/2
    assert e2==(H*H-H-3*(h+3)*M)/2
    assert 2*H*h-8*(H+h)-18*M*m+16*e2-1==0
    E=[one,one/2,e2];a,A=[one,h],[one,H];b,B=[m,u],[M,U];f,F=[one,c],[one,C]
    def get(seq,j):return seq[j] if 0<=j<len(seq) else zero
    def clean(p):
        p.strip_zero()
        return p
    def raw(k,r,n,V,W,sgn=1):
        if n<0:return zero
        out=zero
        for j in range(n+1):
            if not get(W,j):continue
            for i in range(n-j+1):
                if not get(V,i):continue
                d=n-i-j;l,rr=arr(k,i,1),arr(r,j,sgn)
                g=(1-2*d)*(l[0]*rr[1]+l[1]*rr[0]+2*l[3]*rr[3])+2*d*(l[0]*rr[2]+l[2]*rr[0]+2*l[4]*rr[4])+2*d*(2*d-1)*(l[1]*rr[2]+l[2]*rr[1]-2*l[5]*rr[5])
                if g:out+=g*E[d]*get(V,i)*get(W,j)
        return clean(out)
    def det(n):
        if n<0:return zero
        return sum((2*(i+1)*(2*i+1)*2*(j+1)*(1-2*(n-i-j))*get(E,i+1)*get(E,j+1)*get(E,n-i-j) for i in range(n+1) for j in range(n-i+1)),zero)
    def solve(p,var=w,sl=None):
        co=clean(p.diff(var));assert co.is_ground and co and p.degree(var)==1
        if sl is not None:assert co==sl,(co,sl)
        return clean(-p.compose(var,zero)/co.const())
    def cons(n):return raw(1,1,n,a,A,-1)+raw(3,3,n-2,b,B,-1)+z*Z*raw(5,5,n-4,f,F,-1)+16*det(n-1)
    def eq4(n,sgn=1):
        if sgn==1:return raw(1,3,n,a,b)+z*raw(5,1,n-1,f,A,-1)
        return raw(1,3,n,A,B)+Z*raw(5,1,n-1,F,a,-1)
    def eq2(n,sgn=1):
        if sgn==1:return raw(1,1,n,a,a)+2*raw(3,1,n-1,b,A,-1)+2*z*raw(5,3,n-3,f,B,-1)
        return raw(1,1,n,A,A)+2*raw(3,1,n-1,B,a,-1)+2*Z*raw(5,3,n-3,F,b,-1)
    def eq6(n,sgn=1):
        if sgn==1:return raw(3,3,n,b,b)+2*z*raw(1,5,n,a,f)
        return raw(3,3,n,B,B)+2*Z*raw(1,5,n,A,F)
    a.append(w);a[-1]=solve(eq4(2),sl=-48*m)
    A.append(w);A[-1]=solve(eq4(2,-1),sl=-48*M)
    E.append(w);E[-1]=solve(cons(3),sl=R(288))
    p,q=eq2(3),eq2(3,-1)
    p,q=clean((p+q)/2),clean((p-q)/2)
    pt,pv,qt,qv=map(clean,(p.diff(t),p.diff(v),q.diff(t),q.diff(v)))
    assert all(r.is_ground for r in (pt,pv,qt,qv))
    D0=clean(pt*qv-pv*qt)
    if D0:
        rp=-p.compose([(t,zero),(v,zero)]);rq=-q.compose([(t,zero),(v,zero)])
        sub=[(t,clean((qv*rp-pv*rq)/D0.const())),(v,clean((pt*rq-qt*rp)/D0.const()))]
        free=(x,y,c,C)
    else:
        assert swap_pivots and h==H and m==M and not pv and not qt
        # At a vanishing symmetric/antisymmetric pivot, use the other variable.
        assert all(mn[1]==mn[3]==0 for mn in p.monoms())
        assert all(mn[0]==mn[2]==0 for mn in q.monoms())
        rp=t if pt else x;rq=v if qv else y
        sub=[(rp,solve(p,rp)),(rq,solve(q,rq))]
        free=(x if pt else t,y if qv else v,c,C)
    assert not clean(p.compose(sub)) and not clean(q.compose(sub))
    z,Z=clean(z.compose(sub)),clean(Z.compose(sub))
    for seq in (a,A,b,B,E):
        for i,val in enumerate(seq):seq[i]=clean(val.compose(sub))
    P=[]
    for n in range(2,5):
        if n>=4:E.append(w);E[-1]=solve(cons(n),sl=R(32*n*n))
        for seq in (f,F):seq.append(w);seq[-1]=solve(raw(5,5,n,seq,seq),sl=R(-160*n*(n-1)))
        for bseq,fseq in ((b,f),(B,F)):bseq.append(w);bseq[-1]=solve(raw(3,5,n,bseq,fseq),sl=R(-80*n*(n-1)))
        if n>=3:
            a.append(w);a[-1]=solve(eq4(n),sl=-24*n*(n-1)*m)
            A.append(w);A[-1]=solve(eq4(n,-1),sl=-24*n*(n-1)*M)
        P.extend((clean(eq6(n)),clean(eq6(n,-1))))
        p2,q2=clean(eq2(n)),clean(eq2(n,-1))
        if n<4:assert not p2 and not q2
        else:P.extend((p2,q2))
    idx=tuple(R.gens.index(g) for g in free)
    polys=[]
    for p,d in zip(P,DEGREES):
        assert all(sum(mn)<=d for mn in p.monoms())
        assert all(sum(mn[i] for i in range(7) if i not in idx)==0 for mn in p.monoms())
        polys.append({tuple(mn[i] for i in idx)+(d-sum(mn),):co for mn,co in p.items()})
    return polys,pt.const(),qv.const(),D0.const()

@lru_cache(None)
def mons(n,d):
    if n==1:return [(d,)]
    return [(i,)+m for i in range(d+1) for m in mons(n-1,d-i)]

def rational_mod(co,p=PRIME):
    return int(co.numerator)*pow(int(co.denominator),-1,p)%p

def rank(polys,mod=rational_mod,d=5,p=PRIME):
    columns=mons(5,d);idx={v:i for i,v in enumerate(columns)}
    rows=[];labels=[]
    for i,(pol,dd) in enumerate(zip(polys,DEGREES)):
        vals={mn:mod(co) for mn,co in pol.items()}
        for mu in mons(5,d-dd):
            v=np.zeros(len(columns),dtype=np.int64)
            for mn,co in vals.items():v[idx[tuple(a+b for a,b in zip(mn,mu))]]=co
            rows.append(v);labels.append((i,mu))
    mat=np.array(rows);r=0
    for j in range(len(columns)):
        nz=np.flatnonzero(mat[r:,j])
        if not len(nz):continue
        k=r+int(nz[0]);mat[[r,k]]=mat[[k,r]];labels[r],labels[k]=labels[k],labels[r]
        mat[r]=mat[r]*pow(int(mat[r,j]),-1,p)%p
        if r+1<len(rows):mat[r+1:]=(mat[r+1:]-mat[r+1:,j:j+1]*mat[r])%p
        r+=1
        if r==len(rows):break
    return r,len(columns),labels[:r]

def vanishes(polys,pt):
    return all(not sum((co*prod(v**e for v,e in zip(pt,mn)) for mn,co in pol.items()),0) for pol in polys)

def real_parameter(s):
    h,m=chart(s);return build(QQ,h,h,m,m)[0]

def degree_bound(K,P,at,allowed=None):
    R=K.field.ring
    bounds=[]
    for pol in P:
        den=reduce(lambda a,b:a.lcm(b),[v.denom for v in pol.values()],R.one)
        if allowed is not None:
            d=den
            for g in allowed:
                while not d.rem(g):d=d.exquo(g)
            assert d.is_ground
        num=[v.numer*den.exquo(v.denom) for v in pol.values()]
        bounds.append(max(q.degree() for q in num))
    def mod(co):
        n=sum(v*at**mn[0] for mn,v in co.numer.items())
        d=sum(v*at**mn[0] for mn,v in co.denom.items())
        return rational_mod(n/d)
    r,c,rows=rank(P,mod=mod);assert r==c==126
    return sum(bounds[i] for i,mu in rows),bounds

if __name__=='__main__':
    for s,expected in [(QQ(0),126),(QQ(-313,195),126),(QQ(-2,3),125)]:
        polys=real_parameter(s);r,c,_=rank(polys);print('rational parameter',s,'rank',r,'columns',c,flush=True);assert r==expected
        if r==125:assert vanishes(polys,(1,0,0,0,0))
    h,m=QQ(-23,4),QQ(-43,12)
    polys=build(QQ,h,h,m,m)[0];r,c,_=rank(polys);assert r==c==126
    print('infinity parameter',r,c,flush=True)
    K=QQ.frac_field('s');s=K.gens[0];h,m=chart(s)
    P,pt,qv,D0=build(K,h,h,m,m)
    lp=11745*s**4+686556*s**3+2606598*s*s+3347868*s+1426529
    lm=347409*s**4+1911276*s**3+3903318*s*s+3513228*s+1177825
    N=129*s*s+278*s+145;D=(3*s-1)*(3*s+5)*N
    assert pt==-16*lp/(3*D) and qv==-16*lm/D
    bound,bounds=degree_bound(K,P,QQ.zero,[(3*s-1).numer,(3*s+5).numer,N.numer,lp.numer,lm.numer])
    assert bound==3292
    print('conic row degrees',bounds,'minor degree bound',bound,flush=True)
    S=symbols('S');lps=lp.as_expr().subs(symbols('s'),S);lms=lm.as_expr().subs(symbols('s'),S)
    assert Poly(lps,S).is_irreducible and Poly(lms,S).is_irreducible
    for expr,root,which in [(lps,439615,0),(lms,978436,1)]:
        assert int(expr.subs(S,root))%PRIME==0
        assert int(expr.diff(S).subs(S,root))%PRIME!=0
        K=QQ.algebraic_field(CRootOf(expr,0));s=K.unit;h,m=chart(s)
        P,pt,qv,D0=build(K,h,h,m,m,swap_pivots=True)
        assert not D0 and ((not pt and qv) if which==0 else (pt and not qv))
        def mod(co):
            v=0
            for a in co.to_list():v=(v*root+rational_mod(a))%PRIME
            return v
        r,c,_=rank(P,mod=mod);assert r==c==126
        print('quartic pivot',which,'rank',r,'modular root',root,flush=True)
    K=QQ.frac_field('m');m=K.gens[0];h=K(-3)
    P,pt,qv,D0=build(K,h,h,m,K(161)/(18*m))
    Q=28746*m*m-566301*m+257117
    assert D0==1024*Q/(483*m)
    bound,bounds=degree_bound(K,P,QQ.one,[m.numer,Q.numer])
    assert bound==1203
    print('exceptional h=-3 row degrees',bounds,'minor degree bound',bound,flush=True)
    # The quadratic base equation is irreducible over C(h,H): the
    # discriminant is a polynomial and is nonsquare on H=h.
    h,H,m,M=symbols('h H m M')
    e2=(h*h-h-3*(H+3)*m)/2
    q=factor((h+3)*(2*H*h-8*(H+h)-18*M*m+16*e2-1).subs(M,(H*H-H-h*h+h+3*(H+3)*m)/(3*(h+3))))
    d=factor(discriminant(q,m));assert factor(d.subs(H,h))==72*(h+3)**2*(18*h*h+24*h+71)
    assert discriminant(18*h*h+24*h+71,h)!=0
    print('base discriminant specialization:',factor(d.subs(H,h)),flush=True)
    print('EXACT RANK OBSTRUCTIONS PASS')
