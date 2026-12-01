#!/usr/bin/env python3
"""Exact compressed witnesses for sparse unscaled factors (Agent 35).
Requires sympy. Floating point only proposes rational pole locations; all
acceptance, rank, repairs, palette counts, and coloring tests are exact.
"""
import math
from functools import reduce
from sympy import Matrix, Poly, Rational as Q, symbols, ilcm
X,M,Z=symbols('X M Z')

def coeffvec(p,mons):
    p=Poly(p,X,M)
    return Matrix([p.coeff_monomial(X**i*M**j) for i,j in mons])

def univec(p,n):
    p=Poly(p,Z)
    return Matrix([p.nth(i) for i in range(n)])

def lcmden(seq):
    return reduce(ilcm,(int(v.q) for v in seq),1)

def private_weights(w,c,m,delta,h):
    # w maps forbidden endpoint masks to positive weights.
    a=[]
    for j in range(m):
        xp=sum(v for s,v in w.items() if ((s>>(2*j))&3)==1)
        xm=sum(v for s,v in w.items() if ((s>>(2*j))&3)==2)
        xb=sum(v for s,v in w.items() if ((s>>(2*j))&3)==3)
        a.extend([xp+xm+xb-c[j]-h*h,c[j]+h*h-xm,c[j]+h*h-xp])
    if delta:
        a.append(sum(v for s,v in w.items() if s&(1<<(2*m))))
    return a

def template(d):
    D=d-1; delta=int(d%2==0); m=(D-delta)//2; h=Q(3,4)
    ideal=[math.tan(math.pi*(j+1 if delta else j+0.5)/d)**2 for j in range(m)]
    for scale in [10**k for k in range(2,12)]:
        c=[Q(math.floor(v*scale)-1,scale) for v in ideal]
        if any(v<=0 for v in c) or len(set(c))!=m: continue
        q=[Z**2+v for v in c]+([Z] if delta else [])
        den=math.prod(q)
        cols=[]
        for j in range(m):
            base=Poly(den,Z).exquo(Poly(q[j],Z)).as_expr()
            cols.extend([univec((Z+h)*base,D),univec((Z-h)*base,D)])
        if delta: cols.append(univec(Poly(den,Z).exquo(Poly(Z,Z)).as_expr(),D))
        rhs=univec((1+Z)**d-(Z+d)*den,D)
        mat=Matrix.hstack(*cols)
        w=list(mat.inv()*rhs)
        if min(w)<=0 or len(set(w))!=D or any(w[2*j]<=w[2*j+1] for j in range(m)):continue
        order=sorted(range(D),key=lambda j:w[j],reverse=True)
        chain=[]; mask=0; weights={}
        for k,j in enumerate(order):
            mask|=1<<j; chain.append(mask)
            weights[mask]=w[j]-(w[order[k+1]] if k+1<D else 0)
        if min(private_weights(weights,c,m,delta,h))<=0:continue
        return c,h,chain,weights
    raise RuntimeError('no rational template')

def outside_count(d,m,delta,y,types):
    # The center has index d-1; all others are module endpoints.
    edges=[(d-1,j) for j in range(d-1)]+[(2*j,2*j+1) for j in range(m)]
    ans=0
    for mask in range(1<<len(edges)):
        parent=list(range(d))
        def root(i):
            while parent[i]!=i:i=parent[i]
            return i
        for k,(i,j) in enumerate(edges):
            if mask>>k&1:parent[root(i)]=root(j)
        comps={}
        for i in range(d):
            r=root(i);comps[r]=comps.get(r,0)|(1<<i)
        ways=1
        for block in comps.values():
            ways*=y+sum(v for a,v in types.items() if a&block==block)
        ans+=(-1)**mask.bit_count()*ways
    return ans

def run(d):
    D=d-1; delta=int(d%2==0); m=(D-delta)//2
    c,h,chain,w0=template(d)
    q=[X**2+v*M**2 for v in c]+([X] if delta else [])
    den=math.prod(q)
    def F(s):
        fac=[]
        for j in range(m):
            t=(s>>(2*j))&3
            fac.append(q[j]+[0,X+h*M,X-h*M-1,2*X+1][t])
        if delta:fac.append(X+((s>>(2*m))&1))
        return math.prod(fac)
    mons=[(i,p-i) for p in range(D) for i in range(p+1)]
    masks=chain+[s for s in range(1,1<<D) if s not in chain]
    pol={s:Poly(F(s)-den,X,M) for s in masks}
    vectors=Matrix.hstack(*(coeffvec(pol[s].as_expr(),mons) for s in masks))
    _,pivot=vectors.rref(); J=D*(D+1)//2
    assert len(pivot)==J and list(pivot[:D])==list(range(D))
    basis=[masks[k] for k in pivot]
    mat=vectors[:,list(pivot)]; inv=mat.inv(); B=lcmden(inv)
    leads=mat[-D:,:]; L=leads[:,:D]; Linv=L.inv()
    eta=Matrix([w0[s] for s in chain])
    # Insert the remaining basis types with tiny, exact positive mass.
    for k in range(1,80):
        eps=Q(1,2**k)
        ww=eta-Linv*(leads[:,D:]*Matrix([eps]*(J-D))) if J>D else eta
        weights=dict(zip(basis,list(ww)+[eps]*(J-D)))
        if min(weights.values())>0 and min(private_weights(weights,c,m,delta,h))>0:break
    else: raise RuntimeError('no slack')
    divisor=B*lcmden([h,*c])
    # Use a nontrivial monic P of each degree.
    P=Poly((X*X+1)**(d//2)*(X-2 if d%2 else 1)+3*X+2,X)
    a=P.nth(d-1)
    for mult in [1,10,100,1000,10000,100000,1000000,10000000]:
        MM=int(divisor*mult); HH=h*MM; C=[z*MM*MM for z in c]
        assert HH.q==1 and all(z.q==1 for z in C)
        A=-d*MM-a
        QQ=Poly(den.subs(M,MM),X)
        E=Poly(P.as_expr().subs(X,X+MM)-(X-A)*QQ.as_expr(),X)
        vals={s:Poly(pol[s].as_expr().subs(M,MM),X) for s in basis}
        realmat=Matrix.hstack(*(Matrix([vals[s].nth(i) for i in range(D)]) for s in chain))
        extra={s:MM*MM*weights[s] for s in basis[D:]}
        residual=Matrix([E.nth(i) for i in range(D)])-sum((extra[s]*Matrix([vals[s].nth(i) for i in range(D)]) for s in extra),Matrix.zeros(D,1))
        solution=realmat.inv()*residual
        counts={s:int(v+Q(1,2)) for s,v in {**extra,**dict(zip(chain,solution))}.items()}
        err=E-sum((v*vals[s] for s,v in counts.items()),Poly(0,X))
        # Unimodular chain residue basis, checked directly at M=0.
        U=Matrix.hstack(*(Matrix([Poly(pol[s].as_expr().subs(M,0),X).nth(i) for i in range(D)]) for s in chain))
        assert abs(U.det())==1
        fix=[int(v%B) for v in U.inv()*Matrix([err.nth(i) for i in range(D)])]
        for s,v in zip(chain,fix):counts[s]+=v;err-=v*vals[s]
        assert all(err.nth(i)%B==0 for i in range(D))
        # Exact signed base-M digits, represented by the rational basis.
        target=[0]*J
        for i in range(D):
            z=int(err.nth(i)//B);sgn=1 if z>=0 else -1;z=abs(z)
            for k in range(D-i):
                if k==D-i-1:dig=z;z=0
                else:z,dig=divmod(z,MM)
                target[mons.index((i,k))]=B*sgn*dig
        corr=inv*Matrix(target)
        assert all(v.q==1 for v in corr)
        for s,v in zip(basis,corr):counts[s]+=int(v)
        assert sum((v*vals[s] for s,v in counts.items()),Poly(0,X))==E
        c0=sum(counts.values());T=c0+A
        # Convert into actual allowed sets of the d outside vertices.
        allmask=(1<<d)-1
        types={allmask^s:n for s,n in counts.items()}
        for j in range(m):
            xp=sum(v for s,v in counts.items() if (s>>(2*j))&3==1)
            xm=sum(v for s,v in counts.items() if (s>>(2*j))&3==2)
            xb=sum(v for s,v in counts.items() if (s>>(2*j))&3==3)
            z1=-HH;z2=1+HH;z12=-HH*HH-HH-C[j]
            eb=A+1+z12+xp+xm+xb;e1=z1-z12-xm;e2=z2-z12-xp
            types[(3<<(2*j))]=int(eb);types[1<<(2*j)]=int(e1);types[2<<(2*j)]=int(e2)
        if delta:types[1<<(2*m)]=int(A+1+sum(v for s,v in counts.items() if s&(1<<(2*m))))
        if min(types.values())>0:break
    else:raise RuntimeError('positive counts not found')
    N=sum(types.values());b=N-T-MM
    assert b>0 and len(types)<=J+3*m+delta
    for y in range(d+1):
        assert outside_count(d,m,delta,y,types)==P.eval(N+y-b)
    # Join one universal vertex: initial empty-allowed class and all shifts.
    types[0]=1;N+=1;b+=1
    assert len(types)<=J+3*m+delta+1
    assert outside_count(d,m,delta,0,types)==P.eval(N-b)
    print('d',d,'basis',J,'palette classes',len(types),'M digits',len(str(MM)),'PASS',flush=True)

if __name__=='__main__':
    for d in range(2,9):run(d)
