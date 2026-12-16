"""Exact localized polynomial contradictions for the eight generic
triangle classes remaining after the mean/generic exclusion.
Run with Python 3 and SymPy 1.14 (no random choices, no numerical arithmetic).
All inversions are checked to have numerator a unit in Z[1/6].
The script does not use a Groebner-basis black box: every remainder
is checked as a polynomial identity, and a final nonzero constant
is normalized to 1. See the companion proof for coverage.
"""
import itertools as I, sympy as s, collections, heapq
from sympy.polys.rings import ring
from sympy.polys.orderings import grevlex
edges=((0,1),(0,2),(1,2))
inc=tuple((a,b) for a,b in edges for a,b in ((a,b),(b,a)))
patterns=[]
for pat in I.product(range(3),repeat=6): # 0 M 1 D 2 G
 d=dict(zip(inc,pat))
 if any(d[a,b]==d[b,a]==2 for a,b in edges):continue
 if any(d[a,b]==d[a,c]!=2 for a in range(3) for b,c in [tuple(set(range(3))-{a})]):continue
 if pat != min(tuple(d[P[a],P[b]] for a,b in inc) for P in I.permutations(range(3))):continue
 patterns.append(pat)
assert len(patterns) == 33
assert collections.Counter(p.count(2) for p in patterns) == {0: 2, 1: 8, 2: 15, 3: 8}

def make(pat,signs):
    p=dict(zip(inc,pat)); sig=iter(signs); vv={};vars=[]
    def var(name):
        x=s.Symbol(name);vars.append(x);return x
    def axis(k,v):return (v,0) if k==0 else (0,v)
    for i,(a,b) in enumerate(edges):
        if p[a,b]==2: a,b=b,a
        k,l=p[a,b],p[b,a];vv[a,b]=axis(k,1)
        if l==2:
            x=var('x'+str(i));y=next(sig)*(1-x) if k==0 else var('y'+str(i));vv[b,a]=(x,y)
        elif k==l==0:vv[b,a]=(1,0)
        elif k!=l:vv[b,a]=axis(l,next(sig))
        else:vv[b,a]=axis(l,var('x'+str(i)))
    D=[]; W=[]; nz=[]
    for a in range(3):
        neig=sorted(set(range(3))-{a});e,f=[edges.index(tuple(sorted((a,b)))) for b in neig]
        (aa,bb),(cc,dd)=(vv[a,b] for b in neig)
        det=s.expand(aa*dd-bb*cc);D.append(det)
        if det==0:return None
        def vect(u,v):return tuple(u if i==e else v if i==f else 0 for i in range(3))
        W.append((vect(dd,-bb),vect(-cc,aa)))
        nz.extend([aa,bb,cc,dd,det])
    nz=[v for v in nz if v!=0 and not s.sympify(v).is_number]
    # three unknown pure cubes
    t={(i,i,i):var('t'+str(i)) for i in range(3)}; eq=[]
    for (b,c,d) in I.product(*[sorted(set(range(3))-{a}) for a in range(3)]):
        e,f,g=[edges.index(tuple(sorted((a,j)))) for a,j in enumerate((b,c,d))];key=tuple(sorted((e,f,g)))
        u,v,w=vv[0,b],vv[1,c],vv[2,d];val=s.expand(sum(u[i]*v[i]*w[i] for i in range(2)))
        if key in t:eq.append(val-t[key]);
        else:t[key]=val
    def T(u,v,w):
        return s.expand(sum(u[i]*v[j]*w[k]*t[tuple(sorted((i,j,k)))] for i,j,k in I.product(range(3),repeat=3) if u[i]!=0 and v[j]!=0 and w[k]!=0))
    for a,(u,v) in enumerate(W):eq.extend([T(u,u,u)-T(u,v,v)-2*D[a]**3,T(u,u,v)-T(v,v,v)])
    for a,b in edges:
        c=3-a-b;u,v=W[a];j,k=W[b];m,n=W[c]; da,db,dc=D[a],D[b],D[c]
        X=lambda u,v,w:db**2*T(u,v,w);Y=lambda u,v,w:da**2*T(u,v,w)
        eq.extend([X(u,u,m)+Y(j,j,m)-2*da**2*db**2*dc,X(u,v,m)-Y(j,k,n),X(v,v,m)+Y(k,k,m),X(v,v,n)+Y(j,j,n),X(u,v,n)-Y(j,k,m),X(u,u,n)+Y(k,k,n)])
    # factor eqs, remove known invertible factors (on saturation locus)
    nzf=set()
    for q in nz:
        coef,fac=s.factor_list(q)
        assert s.expand(coef*s.prod(f**k for f,k in fac)-q)==0
        for f,k in fac:nzf.add(f)
    clean=[]; contents=[]
    for e in eq:
        e=s.expand(e)
        if not e:continue
        coef,fac=s.factor_list(e)
        assert s.expand(coef*s.prod(f**k for f,k in fac)-e)==0
        contents.append(abs(int(coef)))
        q=s.expand(s.prod(f**k for f,k in fac if f not in nzf and -f not in nzf))
        if q not in clean and -q not in clean:clean.append(q)
    z=var('z');clean.append(z*s.prod(sorted(nzf,key=str))-1)
    return vars,clean,vv,t,contents

def sign_count(pat):
    p=dict(zip(inc,pat));n=0
    for a,b in edges:
        if p[a,b]==2:a,b=b,a
        k,l=p[a,b],p[b,a]
        if l<2 and k!=l or l==2 and k==0:n+=1
    return n

def localized_witness(v,eq):
    R,*V=ring(v,s.QQ,grevlex)
    basis=[];pairs=[];divs=[]
    def add(g):
        if not g:return False
        quot,h=g.div(basis)
        assert g==h+sum((q*f for q,f in zip(quot,basis)),R.zero)
        if not h:return False
        lc=h.LC
        divs.append(abs(int(lc.numerator)))
        old=h
        h=h.monic()
        assert old == h*lc
        if h==R.one:return True
        k=len(basis); lm=h.LM
        for i,b in enumerate(basis):
            lcm=R.monomial_lcm(lm,b.LM)
            if lcm==R.monomial_mul(lm,b.LM):continue
            heapq.heappush(pairs,(sum(lcm),grevlex(lcm),i,k))
        basis.append(h)
        return False
    inputps=sorted((R.from_expr(x) for x in eq),key=lambda p:(max((sum(m) for m in p),default=0),len(p)))
    for g in inputps:
        if add(g):return True,divs,len(basis)
    while pairs:
        _,_,i,j=heapq.heappop(pairs);g,h=basis[i],basis[j];lcm=R.monomial_lcm(g.LM,h.LM)
        p=g.mul_monom(R.monomial_div(lcm,g.LM))-h.mul_monom(R.monomial_div(lcm,h.LM))
        if add(p):return True,divs,len(basis)
    return False,divs,len(basis)

def localized_unit(n):
    assert n != 0
    n=abs(n)
    for k in (2,3):
        while n%k==0:n//=k
    return n==1

if __name__=='__main__':
    generic_cases = []
    branch_count = 0
    for p in patterns:
        if 2 not in p:continue
        if any({p[j],p[j+1]} == {0,2} for j in (0,2,4)):continue
        name=''.join('MDG'[x] for x in p)
        generic_cases.append(name)
        for signs in I.product((-1,1),repeat=sign_count(p)):
            a=make(p,signs)
            assert a is not None
            v,eq,vec,t,contents=a
            ok,divs,n=localized_witness(v,eq)
            assert ok,(name,signs,n)
            assert all(localized_unit(d) for d in divs+contents),(name,signs,divs,contents)
            branch_count += 1
            print(name,signs,'basis steps',n,'constant witness 1; only 2,3 inverted')
    assert generic_cases == ['MMDMDG','MMDMGD','MMDDDG','MMDGDG','MMDGGD','MDDMGD','MDDGGD','DGGDDG']
    assert branch_count == 14
    print('All',branch_count,'branches excluded over every field of characteristic different from 2 and 3.')
