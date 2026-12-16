
#!/usr/bin/env python3
"""Exact rational ideal-consequence checker for S5 (i=j=1,k=2,n=7).

Uses SymPy for factor/remainder discovery, but all factor products and all
multivariate polynomial divisions used in the ideal proof are checked exactly.
No assumption of Groebner basis completeness is needed: every returned row
is explicitly obtained from earlier ideal rows by ideal-preserving operations.
See the companion manuscript for the determinant and case-reduction bridges.
"""
import itertools as it
import math
import sys
import time
from collections import Counter
import sympy as sp
from sympy.polys.rings import ring

counts=Counter()

def esym(values):
    e=[sp.S(1)]
    for x in values:
        e=[e[0]]+[e[j]+x*e[j-1] for j in range(1,len(e))]+[x*e[-1]]
    return e

def delta6(values):
    assert len(values)==6
    _,a,b,c,d,e,f=esym(values)
    return 12*a**3*f**2-4*a*a*b*e*f+a*a*c*e*e-4*a*d*e*e+12*e**3

def factor_checked(p,vs):
    c,fs=sp.factor_list(p,*vs)
    assert c!=0
    assert sp.Poly(p-c*sp.prod(f**k for f,k in fs),*vs).is_zero
    return c,fs

def partition_factors(mm):
    vs=sp.symbols('a:'+str(len(mm)-1))
    rr=(sp.S(1),)+vs
    ls=sum(([t]*m for t,m in zip(rr,mm)),[])
    if not vs:
        return rr,[[sp.Integer(delta6(ls[1:]))]]
    fs=[]
    for r in rr:
        v=ls[:]
        v.remove(r)
        _,fac=factor_checked(delta6(v),vs)
        fs.append([f for f,k in fac if f not in vs])
    return rr,fs

def guard(vs):
    return sp.prod(vs)*sp.prod(v-1 for v in vs)*sp.prod(v-w for v,w in it.combinations(vs,2))

def checked_rem(p,divisors):
    ds=list(divisors)
    if not ds or not p:
        return p
    qs,r=p.div(ds)
    assert len(qs)==len(ds)
    assert p==r+sum((q*d for q,d in zip(qs,ds)),p.ring.zero)
    counts['checked polynomial divisions']+=1
    return r

def checked_monic(p):
    q=p.monic()
    assert p==q*p.LC and p.LC!=0
    return q

def consequence_basis(polys,R):
    """Buchberger-style ideal-consequence generation, using standard
    leading-monomial pair pruning. Only ideal membership (not Groebner
    completeness) is used by the final certificate.
    """
    order=R.order
    lcm=R.monomial_lcm
    div=R.monomial_div
    mul=R.monomial_mul
    f=[p for p in polys if p]
    while True:
        old=f
        f=[]
        for i,p in enumerate(old):
            r=checked_rem(p,old[:i])
            if r:
                r=checked_monic(r)
                if r==R.one:return [R.one]
                f.append(r)
        if f==old:break
    I={p:i for i,p in enumerate(f)}
    # Deduplicate before indexing.
    f=list(I)
    I={p:i for i,p in enumerate(f)}
    G=set(); CP=set()
    def update(G,CP,ih):
        mh=f[ih].LM
        C=G.copy()
        D=set()
        while C:
            ig=C.pop(); mg=f[ig].LM; L=lcm(mh,mg)
            def divides(ip): return div(L,lcm(mh,f[ip].LM))
            if mul(mh,mg)==L or (
                not any(divides(ip) for ip in C) and
                not any(divides(q[1]) for q in D)):
                D.add((ih,ig))
        E={(i,j) for i,j in D if mul(mh,f[j].LM)!=lcm(mh,f[j].LM)}
        Bnew=set()
        for i,j in CP:
            mi,mj=f[i].LM,f[j].LM; L=lcm(mi,mj)
            if div(L,mh) is None or lcm(mi,mh)==L or lcm(mj,mh)==L:
                Bnew.add((i,j))
        Gnew={i for i in G if div(f[i].LM,mh) is None}
        Gnew.add(ih)
        return Gnew,Bnew|E
    F=set(range(len(f)))
    while F:
        i=min(F,key=lambda j:(order(f[j].LM),j))
        F.remove(i)
        G,CP=update(G,CP,i)
    while CP:
        i,j=min(CP,key=lambda p:(order(lcm(f[p[0]].LM,f[p[1]].LM)),p))
        CP.remove((i,j))
        L=lcm(f[i].LM,f[j].LM)
        # Both rows are monic. This S-polynomial is literally their
        # monomial-multiple difference, hence in the original ideal.
        h=f[i].mul_monom(div(L,f[i].LM))-f[j].mul_monom(div(L,f[j].LM))
        ids=sorted(G,key=lambda j:(order(f[j].LM),j))
        r=checked_rem(h,[f[k] for k in ids])
        if not r:continue
        r=checked_monic(r)
        if r==R.one:return [R.one]
        if r not in I:
            I[r]=len(f)
            f.append(r)
        G,CP=update(G,CP,I[r])
    # Each reduced row still belongs to the original ideal.
    out=[]
    for i in sorted(G):
        r=checked_rem(f[i],[f[j] for j in sorted(G-{i})])
        if r:
            r=checked_monic(r)
            if r==R.one:return [R.one]
            out.append(r)
    return sorted(set(out),key=lambda p:order(p.LM),reverse=True)

def ring_polys(expressions,vs):
    R,*_=ring(vs,sp.QQ,order='grevlex')
    return R,[R.from_expr(sp.expand(p)) for p in expressions]

def prove_no_zero(eqs,vs,sat):
    # If guard is identically zero the proposed distinct/full-support
    # case is impossible. Otherwise use exact ideal consequences.
    if sp.Poly(sat,*vs).is_zero:
        counts['guard identically zero']+=1
        return
    R,polys=ring_polys(eqs,vs)
    G=consequence_basis(polys,R)
    if R.one in G:
        counts['unit branches']+=1
        return
    ss=R.from_expr(sp.expand(sat))
    # If a power of sat is in the ideal, any common zero violates sat!=0.
    # Each squared residue has exactly the same evaluations at common zeros.
    s=checked_rem(ss,G)
    for k in range(10):
        if not s:
            counts['guard-power branches']+=1
            return
        # Avoid huge residues when a positive-dimensional branch survives.
        if len(s)>400 or s.total_degree()>40:break
        s=checked_rem(s*s,G)
    z=sp.Symbol('zz')
    assert z not in vs
    R,polys=ring_polys(list(eqs)+[z*sat-1],(z,)+tuple(vs))
    G=consequence_basis(polys,R)
    assert R.one in G,('unresolved',vs,eqs,sat,G)
    counts['saturated branches']+=1

def ordinary(mm):
    rr,fs=partition_factors(mm)
    vs=rr[1:]
    if not vs:
        assert fs[0][0]!=0
        counts['all-equal']+=1
        return 1
    sat=guard(vs)
    n=0
    for eq in it.product(*fs):
        prove_no_zero(eq,vs,sat)
        n+=1
    return n

def sym_checked(p,variables,syms):
    q,r,mp=sp.symmetrize(p,variables,formal=True)
    assert r==0
    assert sp.Poly(p-q.subs(dict(mp),simultaneous=True),*variables).is_zero
    return q.subs(dict(zip([t[0] for t in mp],syms)),simultaneous=True)

def num(p):
    return sp.fraction(sp.cancel(p))[0]

def strip_guard(p,vs,sat):
    # Every discarded factor is verified by an exact quotient/remainder identity.
    if p==0:return p
    _,fs=factor_checked(p,vs)
    kept=[]
    for f,k in fs:
        q,r=sp.div(sat,f,*vs)
        assert sp.Poly(sat-q*f-r,*vs).is_zero
        if not sp.Poly(r,*vs).is_zero:
            kept.append(f**k)
    return sp.prod(kept)

def twice_pair_case():
    rr,fs=partition_factors((2,2,1,1,1))
    a,b,c,d=rr[1:]
    assert list(map(len,fs))==[2,2,4,4,4]
    x,y=sp.symbols('x y')
    C=a*(a*a+4*a+1); D=2*(a+1)*(a*a+a+1)
    E=a*D; F=4*(a*a-1)**2
    H=lambda x,y:C*(x+y)**2+D*(x+y)*x*y+E*(x+y)+F*x*y
    pair=lambda x,y:[x+y,2*x*y+x+y+2,2*a*a+a*x+a*y+2*x*y,H(x,y)]
    # Canonically align all four factors, independent of factor list order.
    for i,(r,s) in enumerate([(c,d),(b,d),(b,c)],2):
        ps=pair(r,s)
        assert all(any(sp.expand(p-f)==0 or sp.expand(p+f)==0 for f in fs[i]) for p in ps)
        fs[i]=ps
    U,V,W,t=sp.symbols('U V W t')
    rep=[[sym_checked(f,[b,c,d],[U,V,W]) for f in row] for row in fs[:2]]
    # All repeat factors are individually symmetric in the singleton labels.
    # Thus only nondecreasing triples of pair types are needed.
    sat=guard(rr[1:])
    n=0
    for i,j in it.product(range(2),repeat=2):
        for p,q,r in it.combinations_with_replacement(range(4),3):
            if q>=3:continue
            prove_no_zero([fs[0][i],fs[1][j],fs[2][p],fs[3][q],fs[4][r]],rr[1:],sat)
            n+=1
    # Exactly one low pair type: the two high equations H(b,c)=H(b,d)=0
    # give s=c+d=-h1/h2, p=cd=h0/h2. The manuscript proves h2!=0.
    h2=C+D*b
    h1=2*C*b+D*b*b+E+F*b
    h0=C*b*b+E*b
    assert sp.expand(H(b,t)-(h2*t*t+h1*t+h0))==0
    assert sp.gcd(C,D)==1
    s=-h1/h2; p=h0/h2
    su={U:b+s,V:b*s+p,W:b*p}
    low=[h1,2*h0-h1+2*h2,2*h0-a*h1+2*a*a*h2]
    sg=a*b*(a-1)*(b-1)*(a-b)*h2*h0*num(s*s-4*p)
    for v0 in [sp.S(1),a,b]:
        sg*=num(v0*v0-s*v0+p)
    _,fac=factor_checked(sg,(a,b))
    sg=sp.prod(f for f,k in fac)
    nr=[[num(f.subs(su,simultaneous=True)) for f in row] for row in rep]
    for k,i,j in it.product(range(3),range(2),range(2)):
        eq=[strip_guard(f,(a,b),sg) for f in [low[k],nr[0][i],nr[1][j]]]
        prove_no_zero(eq,(a,b),sg)
        n+=1
    # All three high: pair sum/product complementary to a singleton t.
    Q=t**3-U*t*t+V*t-W
    s=U-t; p=V-U*t+t*t
    rem=sp.Poly(sp.rem(C*s*s+D*s*p+E*s+F*p,Q,t),t)
    eq2=rem.nth(2)
    assert sp.expand(eq2-(D*U+4*a**4+a**3-4*a*a+a+4))==0
    const=4*a**4+a**3-4*a*a+a+4
    assert sp.gcd(D,const)==1
    uval=-const/D
    pa=a**4-28*a**3-54*a*a-28*a+1
    assert sp.cancel(rem.nth(1).subs(U,uval)-a*a*pa/D)==0
    wval=sp.solve(sp.together(rem.nth(0).subs(U,uval)),W)[0]
    assert sp.cancel(rem.nth(0).subs({U:uval,W:wval},simultaneous=True))==0
    def modfrac(f):
        n,d=sp.fraction(sp.cancel(f))
        inv=sp.invert(sp.rem(d,pa,a),pa,a)
        assert sp.rem(d*inv-1,pa,a)==0
        return sp.rem(n*inv,pa,a)
    ur=modfrac(uval); wr=modfrac(wval)
    assert sp.expand(wr-V*(11*a**3-319*a*a-277*a+9)/36)==0
    for i,j in it.product(range(2),repeat=2):
        f,g=[sp.rem(sp.expand(z.subs({U:ur,W:wr})),pa,a) for z in [rep[0][i],rep[1][j]]]
        # W=coefficient(a)*V and W=product(b,c,d)!=0, so V!=0.
        prove_no_zero([pa,f,g],(a,V),V)
        n+=1
    assert n==80
    return n

def six_seven():
    A,B,C,D,E,F,G,x,J=sp.symbols('A B C D E F G x J')
    P=x**7-A*x**6+B*x**5-C*x**4+D*x**3-E*x*x+F*x-G
    N=12*(A-x)**3*G**2*x**5-4*(A-x)**2*(B-A*x+x*x)*(F*x-G)*G*x**4+(A-x)**2*(C-B*x+A*x*x-x**3)*(F*x-G)**2*x**3-4*(A-x)*(E*x*x-F*x+G)*(F*x-G)**2+12*(F*x-G)**3*x
    q,r=sp.div(N,P,x)
    assert sp.expand(N-q*P-r)==0
    R=sp.Poly(r,x)
    assert R.degree()==6
    assert sp.expand(R.nth(0)+2*A*G*G*(A*F-7*G))==0
    assert sp.expand(R.nth(1)-G*(A*A*F*F-2*A*F*G-17*G*G))==0
    rn=sp.cancel(r.subs(F,J*G)/G**2)
    c=-2*A*(A*J-7)
    H=G+(G-F)*x+(G-F+E)*x**2+(G-F+E-D)*x**3+(G-F+E-D+C)*x**4+(G-F+E-D+C-B)*x**5+x**6
    assert sp.expand(P-(x-1)*H-P.subs(x,1)*x**6)==0
    assert sp.expand(sp.Poly(rn,x).nth(1)-c*(G-J*G)-G*(2*A*(A*J-7)-((A*J)**2-12*A*J+17)))==0
    quart=A**4-2*A**3-12*A*A+14*A+17
    eq=[sp.rem(sp.expand(z.subs(J,A)),quart,A) for z in sp.Poly(rn-c*H.subs(F,J*G),x).all_coeffs()+[P.subs(x,1).subs(F,J*G),sp.diff(P,x).subs(x,1).subs(F,J*G)]]
    eq=[e for e in eq if e!=0]
    M,b=sp.linear_eq_to_matrix(eq,[B,C,D,E,G])
    assert M.shape==(6,5)
    M=M.row_join(b)
    # Exact determinant modulo the quartic; 6! terms.
    out=0
    for p in it.permutations(range(6)):
        z=1
        for i,j in enumerate(p):
            z=sp.rem(z*M[i,j],quart,A)
        out=sp.rem(out+(-1)**sum(p[i]>p[j] for i in range(6) for j in range(i+1,6))*z,quart,A)
    assert sp.expand(out-(-2592*A**3+299052*A*A-296784*A-419580))==0
    s,t,g=sp.gcdex(out,quart,A)
    assert sp.expand(s*out+t*quart-g)==0 and g==1
    print('six/seven distinct scalar certificates PASS',flush=True)

if __name__=='__main__':
    six_seven()
    patterns=[(7,),(6,1),(5,2),(4,3),(5,1,1),(4,2,1),(3,3,1),(3,2,2),(4,1,1,1),(3,2,1,1),(2,2,2,1),(3,1,1,1,1)]
    start=time.time()
    for mm in patterns:
        t=time.time()
        n=ordinary(mm)
        print('PASS',mm,'branches',n,'sec',round(time.time()-t,3),flush=True)
    t=time.time()
    n=twice_pair_case()
    print('PASS',(2,2,1,1,1),'symmetry representatives',n,'sec',round(time.time()-t,3),flush=True)
    print('PASS ALL',dict(counts),'seconds',round(time.time()-start,3),flush=True)
