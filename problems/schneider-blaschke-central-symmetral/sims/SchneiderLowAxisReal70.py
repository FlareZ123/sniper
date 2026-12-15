"""Exact exclusion of real normalized low-axis 1:3:5 initial jets.

All geometric coefficient equations are given in the accompanying proof.
The elimination uses characteristic-zero resultants with integer Bareiss
pivots. A single prime is used only to certify coprimality of already computed
exact univariate integer polynomials, with degrees checked after reduction.
"""
from functools import lru_cache, reduce
from math import gcd, lcm
from sympy import QQ, ZZ, GF, CRootOf, symbols, isprime, Poly
from sympy.polys.rings import ring

X = symbols('X')
PIVOT = 11745*X**4+686556*X**3+2606598*X**2+3347868*X+1426529

@lru_cache(None)
def arr(k,j,sgn):
    m,l=k+2*j,2*k
    return (m*(m-1),m-k*k,1-l*l-m,sgn*k*(m-1),sgn*l*m,-k*l)

def build(K,hh,mm):
    R,z,c,u,w=ring('z,c,u,w',K,order='lex')
    zero,one=R.zero,R.one
    h,m=R(hh),R(mm)
    def clean(p):
        p.strip_zero()
        return p
    assert m and not clean(18*m*m+24*(h+3)*m-10*h*h+24*h+1)
    e=[one,one/2,(h*h-h-3*(h+3)*m)/2]
    a,b,f=[one,h],[m,u],[one,c]
    def get(v,j):
        return v[j] if 0<=j<len(v) else zero
    def raw(k,r,n,V,W,sgn=1):
        if n<0:return zero
        out=zero
        for j in range(n+1):
            if not get(W,j):continue
            for i in range(n-j+1):
                if not get(V,i):continue
                d=n-i-j;v,ww=arr(k,i,1),arr(r,j,sgn)
                g=(1-2*d)*(v[0]*ww[1]+v[1]*ww[0]+2*v[3]*ww[3])
                g+=2*d*(v[0]*ww[2]+v[2]*ww[0]+2*v[4]*ww[4])
                g+=2*d*(2*d-1)*(v[1]*ww[2]+v[2]*ww[1]-2*v[5]*ww[5])
                if g:out+=g*e[d]*get(V,i)*get(W,j)
        return clean(out)
    def det(n):
        if n<0:return zero
        return clean(sum((2*(i+1)*(2*i+1)*2*(j+1)*(1-2*(n-i-j))
                          *get(e,i+1)*get(e,j+1)*get(e,n-i-j)
                          for i in range(n+1) for j in range(n-i+1)),zero))
    def solve(p,sl=None,v=w):
        p=clean(p);co=clean(p.diff(v))
        assert co.is_ground and co and p.degree(v)==1
        if sl is not None:assert co==sl,(co,sl)
        val=clean(-p.compose(v,zero)/co.const())
        assert not clean(p.compose(v,val))
        return val
    top=z
    def cons(n):
        return raw(1,1,n,a,a,-1)+raw(3,3,n-2,b,b,-1)+top*top*raw(5,5,n-4,f,f,-1)+16*det(n-1)
    def eq4(n):return raw(1,3,n,a,b)+top*raw(5,1,n-1,f,a,-1)
    def eq2(n):return raw(1,1,n,a,a)+2*raw(3,1,n-1,b,a,-1)+2*top*raw(5,3,n-3,f,b,-1)
    def eq6(n):return raw(3,3,n,b,b)+2*top*raw(1,5,n,a,f)
    # The first order-two frequency-four equation and order-three constant
    # and frequency-two equations eliminate u, except at the quartic pivot.
    a.append(w);a[-1]=solve(eq4(2),-48*m)
    e.append(w);e[-1]=solve(cons(3),R(288))
    p=clean(eq2(3));assert p.degree(u)<=1
    pivot=clean(p.diff(u))
    if pivot:
        var=u;val=solve(p,v=u);qpos=0
    else:
        var=z;val=solve(p,v=z);qpos=2
        assert val.is_ground and val
    for seq in (a,b,e):
        for i,v in enumerate(seq):seq[i]=clean(v.compose(var,val))
    if var==z:top=val
    # After division by the known nonzero top leading coefficient, highest
    # self and mixed equations have constant pivots. Solve frequency four
    # for the low jet using the known nonzero middle leading coefficient.
    P=[]
    for n in range(2,5):
        if n>=4:e.append(w);e[-1]=solve(cons(n),R(32*n*n))
        f.append(w);f[-1]=solve(raw(5,5,n,f,f),R(-160*n*(n-1)))
        b.append(w);b[-1]=solve(raw(3,5,n,b,f),R(-80*n*(n-1)))
        if n>=3:a.append(w);a[-1]=solve(eq4(n),-24*n*(n-1)*m)
        p6=clean(eq6(n));p2=clean(eq2(n))
        assert p6
        P.append(p6)
        if n<4:assert not p2
        else:assert p2;P.append(p2)
    assert len(P)==4
    assert all(all(mon[3]==0 and mon[2 if qpos==0 else 0]==0 for mon in p.monoms()) for p in P)
    return P,qpos,pivot

def chart(s):
    D=4*(3*s-1)*(3*s+5)
    return (-(207*s*s+666*s+511)/D,-(129*s*s+278*s+145)/D)

def special(K,h,m,name,expected_pivot):
    P,qpos,pivot=build(K,h,m)
    assert bool(pivot)==expected_pivot
    T,cv,qv=ring('c,q',K,order='lex')
    pol=[T.from_dict({(mon[1],mon[qpos]):co for mon,co in p.items()}) for p in P]
    res=[pol[0].resultant(p) for p in pol[1:]]
    assert all(res)
    g=reduce(lambda a,b:a.gcd(b),res)
    assert g and g.is_ground
    print('EXACT_SPECIAL_EXCLUSION',name,'resultant degrees',[p.degree() for p in res],flush=True)

def generic():
    K=QQ.frac_field('s');s=K.gens[0]
    P,qpos,pivot=build(K,*chart(s));assert qpos==0 and pivot
    # This identity also identifies every exceptional finite pivot root.
    pv=pivot.const()
    expected=-16*(11745*s**4+686556*s**3+2606598*s*s+3347868*s+1426529)/(3*(3*s-1)*(3*s+5)*(129*s*s+278*s+145))
    assert pv==expected
    assert [len(p) for p in P]==[6,10,15,6]
    U,zv,sv=ring('z,s',ZZ,order='lex');V,ss=ring('s',ZZ)
    factors=[3*ss-1,3*ss+5,129*ss*ss+278*ss+145,
             11745*ss**4+686556*ss**3+2606598*ss*ss+3347868*ss+1426529]
    def strip(p,fs):
        assert p
        counts=[]
        for f0 in fs:
            count=0
            while not p.rem(f0):p=p.exquo(f0);count+=1
            counts.append(count)
        return p,counts
    def lift(p):
        den=K.field.ring.one
        for co in p.values():den=den.lcm(co.denom)
        # Every denominator is supported on the already handled factors.
        dv=V.from_dict({j:int(v*den.clear_denoms()[0]) for j,v in den.items()})
        assert strip(dv,factors)[0].is_ground
        dl={}
        for mon,co in p.items():
            q=co.numer*den.exquo(co.denom)
            dl.setdefault(mon[1],{}).update({(mon[0],j):v for (j,),v in q.items()})
        d=lcm(*(int(v.denominator) for dd in dl.values() for v in dd.values()))
        g=gcd(*(int(v*d) for dd in dl.values() for v in dd.values()))
        return [U.from_dict({k:int(v*d)//g for k,v in dl.get(i,{}).items()}) for i in range(max(dl)+1)]
    def coeffs(p):
        d={}
        for (i,j),v in p.items():d.setdefault(i,V.zero.copy())[(j,)]=v
        return [d.get(i,V.zero) for i in range(max(d)+1)]
    def primitive_s(p):
        g=reduce(lambda a,b:a.gcd(b),coeffs(p))
        assert strip(g,factors)[0].is_ground
        return p.exquo(U.from_dict({(0,j):v for (j,),v in g.items()}))
    def res_quad(p,q):
        # P=A*c^2+B*c+C.  Pseudo-remainder A^(n-1)*Q mod P is U*c+V.
        # The resultant equals (C*U^2-B*U*V+A*V^2)/A^(n-1).
        C,B,A=p;n=len(q)-1;r=list(q)
        assert A and n>=2
        for i in range(n,1,-1):
            v=r[i];r=[A*f for f in r[:i]];r[i-1]-=B*v;r[i-2]-=C*v
        V0,U0=r
        return (C*U0*U0-B*U0*V0+A*V0*V0).exquo(A**(n-1))
    pol=[lift(p) for p in P]
    Q=[primitive_s(res_quad(pol[0],pol[i])) for i in (3,1,2)]
    assert [(p.degree(0),p.degree(1)) for p in Q]==[(4,42),(6,42),(8,64)]
    # Exact fraction-free determinant of the Sylvester matrix in z.
    def res_bareiss(P,Q):
        P,Q=coeffs(P),coeffs(Q);n,m=len(P)-1,len(Q)-1;N=n+m
        H=[[V.zero for j in range(N)] for i in range(N)]
        for i in range(m):H[i][i:i+n+1]=P[::-1]
        for i in range(n):H[m+i][i:i+m+1]=Q[::-1]
        sg=1;last=V.one
        for k in range(N-1):
            if not H[k][k]:
                j=next((i for i in range(k+1,N) if H[i][k]),None)
                if j is None:return V.zero
                H[k],H[j]=H[j],H[k];sg=-sg
            a=H[k][k]
            for i in range(k+1,N):
                for j in range(k+1,N):
                    H[i][j]=(a*H[i][j]-H[i][k]*H[k][j]).exquo(last)
                H[i][k]=V.zero
            last=a
        return sg*H[-1][-1]
    residues=[]
    for i,degree in ((1,420),(2,592)):
        r=res_bareiss(Q[0],Q[i]);assert r.degree()==degree
        rem,counts=strip(r,[3*ss+2]+factors)
        residues.append(rem.primitive()[1])
        print('exact univariate resultant',i,'degree',degree,'removed powers',counts,'remaining degree',rem.degree(),flush=True)
    # If two primitive integer polynomials have a common nonconstant factor
    # over Q and both degrees survive reduction, the factor survives too.
    # Thus degree-preserving modular coprimality is a rigorous Q certificate.
    prime=1000033;assert isprime(prime)
    W,ws=ring('s',GF(prime))
    rr=[W.from_dict({k:W.domain(v) for k,v in r.items() if W.domain(v)}) for r in residues]
    assert [p.degree() for p in rr]==[p.degree() for p in residues]
    assert rr[0].gcd(rr[1]).is_ground
    print('EXACT_GENERIC_EXCLUSION_OUTSIDE_LISTED_FACTORS',flush=True)

if __name__=='__main__':
    # All real conic points with m != 0 are finite chart points except infinity.
    special(QQ,QQ(53,12),QQ(17,36),'s=-2/3',True)
    special(QQ,QQ(-23,4),QQ(-43,12),'s=infinity',True)
    assert Poly(PIVOT,X,domain=QQ).is_irreducible
    K=QQ.algebraic_field(CRootOf(PIVOT,0))
    special(K,*chart(K.unit),'all quartic pivot roots',False)
    generic()
    print('EXACT_REAL_LOW_AXIS_EXCLUSION',flush=True)
