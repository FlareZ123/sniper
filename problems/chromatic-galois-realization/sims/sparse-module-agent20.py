#!/usr/bin/env python3
"""Exact compressed witnesses for sparse module and six-type biclique theorems.
Floating-point poles propose rational templates; all acceptance conditions,
interpolation, lattice repair, graph multiplicities and polynomial checks use
integer/rational arithmetic. Requires sympy.
"""
from itertools import product
from math import lcm, tan, pi
import sympy as sp
import random

X,Z,M=sp.symbols('X Z M')

def coeffvec(poly, mons, var=X):
    p=sp.Poly(poly,var) if not isinstance(poly,sp.Poly) else poly
    return sp.Matrix([p.coeff_monomial(mon) for mon in mons])

def nearest(x):return int(sp.floor(x+sp.Rational(1,2)))

def template(d):
    D=d-1; delta=D%2; m=D//2
    for denom in (100,10000,1000000,100000000):
        angles=[pi*(d+2*k)/d for k in range(d)]
        cs=sorted({sp.Rational(round(denom*tan(t/2)**2),denom)
                   for t in angles if 1e-10 < (t%(2*pi)) < pi-1e-10})
        assert len(cs)==m, (d,cs)
        q=[Z**2+c for c in cs]+([Z] if delta else [])
        Q=sp.prod(q); H=sp.Rational(5,4)
        cols=[col for j in range(m) for col in (Z*sp.div(Q,q[j],Z)[0],sp.div(Q,q[j],Z)[0])]
        if delta:cols.append(sp.div(Q,Z,Z)[0])
        mons=[Z**k for k in range(D)]
        mat=sp.Matrix.hstack(*(coeffvec(p,mons,Z) for p in cols))
        rhs=coeffvec(sp.expand((1+Z)**d-(Z+d)*Q),mons,Z)
        uv=mat.inv()*rhs
        if not (all(c>0 for c in cs) and len(set(cs))==m):continue
        w={};good=True
        for j,c in enumerate(cs):
            u,v=uv[2*j:2*j+2]; h=H
            if not (u>abs(v)/h and (u+abs(v)/h)/2<c+h*h<u):good=False;break
            wb=min(u-c-h*h,(u-abs(v)/h)/2)/4
            wp=(u-2*wb+v/h)/2;wm=(u-2*wb-v/h)/2
            for s,weight in enumerate((wp,wm,wb),1):w[(j,s)]=weight
        if delta:
            if uv[-1]<=0:good=False
            w[(m,1)]=uv[-1]
        if good:return cs,delta,w
    raise ValueError('pole approximation too coarse')

def patterns_and_basis(cs,delta):
    m=len(cs);D=2*m+delta;J=D*(D+1)//2
    h=sp.Rational(5,4);factors=[]
    for c in cs:
        q=X**2+c*M**2
        factors.append([q,q+X+h*M,q+X-h*M-1,q+2*X+1])
    if delta:factors.append([X,X+1])
    base=sp.prod(f[0] for f in factors)
    patterns=[p for p in product(*(range(len(f)) for f in factors)) if any(p)]
    mods=[]
    for drop in range(1,D+1):
        t=drop;p=[]
        for j in range(m):
            e=min(t,2);t-=e;p.append([0,1,2][e])
        if delta:p.append(t);t=0
        assert not t
        mods.append(tuple(p))
    assert len(set(mods))==D
    singles=[]
    for j,f in enumerate(factors):
        for state in range(1,len(f)):
            p=[0]*len(factors);p[j]=state;singles.append(tuple(p))
    order=mods+[p for p in singles if p not in mods]+[p for p in patterns if p not in mods and p not in singles]
    mons=[(k,l) for k in range(D) for l in range(D-k)]
    def poly(p):return sp.Poly(sp.prod(f[s] for f,s in zip(factors,p))-base,X,M)
    selected=[];columns=[];phi={};echelon={}
    for p in order:
        f=poly(p); vec=[f.coeff_monomial(X**k*M**l) for k,l in mons]
        w=list(vec)
        for pivot,row in sorted(echelon.items()):
            if w[pivot]:
                a=w[pivot];w=[a1-a*a2 for a1,a2 in zip(w,row)]
        if any(w):
            pivot=next(i for i,a in enumerate(w) if a);a=w[pivot]
            echelon[pivot]=[x/a for x in w]
            selected.append(p);columns.append(vec);phi[p]=f
        if len(selected)==J:break
    assert len(selected)==J and selected[:D]==mods
    mat=sp.Matrix.hstack(*(sp.Matrix(v) for v in columns)); inv=mat.inv()
    B=lcm(*(int(v.q) for v in inv)); W=inv*B
    assert all(v.q==1 for v in W) and mat*W==B*sp.eye(J)
    modmat=sp.Matrix.hstack(*(coeffvec(phi[p].as_expr().subs(M,0),[X**k for k in range(D)]) for p in mods))
    assert abs(modmat.det())==1
    support=list(dict.fromkeys(selected+singles))
    assert len(support)==J
    for p in support:
        if p not in phi:phi[p]=poly(p)
    return base,phi,selected,mods,support,singles,mons,W,B,modmat

def incl_excl(d,edges,allowed,N,b,coeffs):
    partition_weight={}
    for mask in range(1<<len(edges)):
        blocks=[1<<i for i in range(d)]
        for e,(i,j) in enumerate(edges):
            if mask>>e&1:
                x=next(k for k in blocks if k>>i&1);y=next(k for k in blocks if k>>j&1)
                if x!=y:blocks.remove(x);blocks.remove(y);blocks.append(x|y)
        key=tuple(sorted(blocks));partition_weight[key]=partition_weight.get(key,0)+(-1 if mask.bit_count()%2 else 1)
    a={mask:sum(n for S,n in allowed.items() if S&mask==mask) for mask in range(1,1<<d)}
    for q in range(d+1):
        y=q+1;target=0
        for c in coeffs:target=target*(N+y-b)+int(c)
        answer=0
        for blocks,w in partition_weight.items():
            if w:
                z=w
                for mask in blocks:z*=y+a[mask]
                answer+=z
        assert answer==target,(d,q,answer,target)

def sparse_witness(coeffs):
    d=len(coeffs)-1;D=d-1
    cs,delta,marg=template(d);m=len(cs)
    base,phi,selected,mods,support,singles,mons,W,B,modmat=patterns_and_basis(cs,delta)
    eta=min(marg.values())/(2*len(support)+2)
    w={p:eta for p in support if sum(bool(s) for s in p)>=2}
    for p in singles:
        j=next(j for j,s in enumerate(p) if s);s=p[j]
        w[p]=marg[j,s]-sum(a for u,a in w.items() if u[j]==s and sum(bool(t) for t in u)>=2)
    assert all(a>0 for a in w.values()) and set(w)==set(support)
    den=lcm(4,*(int(c.q) for c in cs),*(int(a.q) for a in w.values()))
    step=B*den
    P=sp.Poly.from_list(coeffs,X).as_expr();a=coeffs[1]
    interp=[p for p in singles if max(p)<3]
    assert len(interp)==D
    for iteration in range(12):
        mm=step*(10**iteration);h=5*mm//4;A=-d*mm-a
        ps={p:sp.Poly(f.as_expr().subs(M,mm),X) for p,f in phi.items()}
        E=sp.Poly(P.subs(X,X+mm)-(X-A)*base.subs(M,mm),X)
        n={p:w[p]*mm**2 for p in support if p not in interp}
        monx=[X**k for k in range(D)]
        rhs=coeffvec(E-sum((ps[p]*v for p,v in n.items()),sp.Poly(0,X)),monx)
        mat=sp.Matrix.hstack(*(coeffvec(ps[p],monx) for p in interp))
        if mat.det()==0:continue
        n.update(dict(zip(interp,mat.inv()*rhs)))
        n={p:nearest(v) for p,v in n.items()}
        E=E-sum((ps[p]*v for p,v in n.items()),sp.Poly(0,X))
        kvec=modmat.inv()*coeffvec(E,monx)
        assert all(v.q==1 for v in kvec)
        for p,v in zip(mods,kvec):
            v=int(v)%B;n[p]+=v;E-=v*ps[p]
        assert all(int(c)%B==0 for c in E.all_coeffs())
        digits={}
        for k in range(D):
            v=int(E.coeff_monomial(X**k))//B
            sign=1 if v>=0 else -1;v=abs(v)
            for l in range(D-1-k):
                digits[k,l]=sign*(v%mm);v//=mm
            digits[k,D-1-k]=sign*v
        change=W*sp.Matrix([digits[k,l] for k,l in mons])
        assert all(v.q==1 for v in change)
        for p,v in zip(selected,change):n[p]+=int(v)
        assert E==sum((ps[p]*int(v) for p,v in zip(selected,change)),sp.Poly(0,X))
        allowed={};edges=[];N=0
        def add(S,v):
            nonlocal N
            allowed[S]=allowed.get(S,0)+int(v);N+=int(v)
        if min(n.values())<=0:continue
        for p,v in n.items():
            S=(1<<d)-1
            for j,state in enumerate(p[:m]):
                if state&1:S^=1<<(1+2*j)
                if state&2:S^=1<<(2+2*j)
            if delta and p[m]:S^=1<<(d-1)
            add(S,v)
        c0=N
        for j,c in enumerate(cs):
            n1,n2,nb=[sum(v for p,v in n.items() if p[j]==s) for s in (1,2,3)]
            z1=-h;z2=1+h;z12=-h*h-h-int(c*mm*mm)
            x,y,z=A+1+z12+n1+n2+nb,z1-z12-n2,z2-z12-n1
            if min(x,y,z)<=0:break
            u,v=1+2*j,2+2*j
            add((1<<u)|(1<<v),x);add(1<<u,y);add(1<<v,z);edges.append((u,v))
        else:
            if delta:
                v=A+1+sum(v for p,v in n.items() if p[m])
                if v<=0:continue
                add(1<<(d-1),v)
            b=N-(c0+A)-mm
            if b<=0:continue
            edges.extend((0,i) for i in range(1,d))
            assert len(allowed)+1<=min(2**d,D*(D+1)//2+3*m+delta+1)
            incl_excl(d,edges,allowed,N,b,coeffs)
            assert N>=b and sp.Poly(P,X).eval(N-b)>0
            return N,b,len(allowed),len(selected),len(support)
    raise AssertionError('increase iteration limit')

def cubic(coeffs):
    _,a,c,q=coeffs;d=3
    for L in (2**k for k in range(4,80)):
        u2=L;u3=L+1;u1=a+2-2*L
        if a==3*L:continue
        K0=u1*u2+u1*u3+u2*u3-a-1-c
        C0=q-u1*u2*u3+K0*u2+2*u2
        u23=nearest(sp.Rational(-5*L*L//4-C0,a-3*L))
        K=K0-u23;u12=C0+(a-3*L)*u23;u13=K-u12
        u123=u12+u23-u2;M0=-u123;N=2*M0;b=M0
        if M0<=0:continue
        aC=[N]+[M0+u for u in (u1,u2,u12,u3,u13,u23,u123)]
        n={S:sum((-1)**((T^S).bit_count())*aC[T] for T in range(8) if T&S==S) for S in range(8)}
        assert n[2]==n[7]==0 and sum(n.values())==N
        if min(v for S,v in n.items() if S not in (2,7))<=0:continue
        n.pop(2);n.pop(7)
        incl_excl(3,[(0,1),(0,2),(1,2)],n,N,b,coeffs)
        return N,b,n
    raise AssertionError('no cubic witness')

def quadratic(coeffs):
    _,c,q=coeffs
    for L in (2**k for k in range(4,80)):
        u1=L;u2=c+1-L;u12=u1*u2-q
        b=-2*u12+abs(c)+2;N=b-u12
        n={1:u1-u12,2:u2-u12,0:b+u12-c-1}
        if min(n.values())<=0 or b<=0:continue
        assert sum(n.values())==N
        incl_excl(2,[(0,1)],n,N,b,coeffs)
        return N,b,n
    raise AssertionError('no quadratic witness')

if __name__=='__main__':
    import sys
    rng=random.Random(653)
    for d,func in [(2,quadratic),(3,cubic)]:
        for t in range(80):
            R=10**(t%7);coeffs=[1]+[rng.randint(-R**k,R**k) for k in range(1,d+1)]
            N,b,n=func(coeffs)
            assert N<=10000*(R+1)**2,(d,R,N)
        print('degree',d,'80 exact witnesses; sample',N,b,n,flush=True)
    for d in map(int,sys.argv[1:] or [2,3,4,5,6,7,8]):
        coeffs=[1]+[rng.randint(-10,10) for k in range(d)]
        N,b,n,J,s=sparse_witness(coeffs)
        print('sparse module degree',d,'digits N',len(str(N)),'types',n,'basis',J,'nonzero patterns',s,flush=True)
