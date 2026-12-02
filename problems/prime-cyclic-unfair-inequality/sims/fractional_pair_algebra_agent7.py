"""Exact homogeneous exponent-collision patterns via rational elimination."""
from itertools import product,combinations
from functools import lru_cache
from math import gcd,lcm
from fractions import Fraction
import sympy as sp

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def primitive(row):
    ds=lcm(*(x.denominator for x in row));vv=tuple(int(x*ds) for x in row)
    gg=gcd(*vv)
    return tuple(Fraction(x//gg) for x in vv) if gg else vv

def feasible(rows,dim):
    """Rows (c0,c1,...,cd) represent c0+sum c_i*x_i >= 0."""
    rows=set(primitive(tuple(map(Fraction,row))) for row in rows)
    for _ in range(dim):
        pos=[r for r in rows if r[-1]>0];neg=[r for r in rows if r[-1]<0]
        new={r[:-1] for r in rows if not r[-1]}
        for p in pos:
            for n in neg:new.add(primitive(tuple((-n[-1])*x+p[-1]*y for x,y in zip(p[:-1],n[:-1]))))
        if any(r[0]<0 and not any(r[1:]) for r in new):return False
        rows={r for r in new if any(r[1:])}
    return True

@lru_cache(None)
def geom(n,m):
    N=n+m-2; zero=(0,)*N
    basis=[tuple(int(i==j) for i in range(N)) for j in range(N)]
    A=[zero]+basis[:n-1]; B=[zero]+basis[n-1:]
    pairs=[((i,j),add(a,b)) for i,a in enumerate(A) for j,b in enumerate(B)]
    eqs=[(ij,kl,sub(s,t)) for (ij,s),(kl,t) in combinations(pairs,2) if ij[0]<kl[0] and ij[1]>kl[1]]
    order=[sub(j,i) for F in (A,B) for i,j in zip(F,F[1:])]
    masks=[]
    for mask in product((0,1),repeat=len(eqs)):
        mat=sp.Matrix([f for (_,_,f),b in zip(eqs,mask) if b]) if any(mask) else sp.zeros(0,N)
        space=mat.nullspace()
        if not space:continue
        def restrict(f):return tuple(sum(f[i]*v[i] for i in range(N)) for v in space)
        # If a nonselected equality holds identically on the collision subspace, impossible.
        if any(not any(restrict(f)) for (_,_,f),b in zip(eqs,mask) if not b):continue
        # All strict order inequalities can be scaled simultaneously to >=1.
        # A nonempty relatively open subset of the subspace cannot be covered
        # by finitely many proper hyperplanes (the nonselected collisions).
        if feasible([(-1,)+restrict(f) for f in order],len(space)):masks.append(mask)
    return A,B,eqs,masks

def group(n,m,eqs,mask):
    classes=[{(i,j)} for i in range(n) for j in range(m)]
    for (a,b,_),v in zip(eqs,mask):
        if not v:continue
        ca=next(c for c in classes if a in c); cb=next(c for c in classes if b in c)
        if ca is not cb:ca.update(cb);classes.remove(cb)
    return sorted(tuple(sorted(c)) for c in classes)

def allowed(n,m,G):
    a={i for i in range(n)}-{i for i,j in G}
    b={j for j in range(m)}-{j for i,j in G}
    for i,j in G:
        if j==0:a.discard(0)
        if j==m-1:a.discard(n-1)
        if i==0:b.discard(0)
        if i==n-1:b.discard(m-1)
    return sorted(a),sorted(b)


from collections import Counter
from math import comb
from one_fraction_matrix4_agent7 import is_inside_unit, integral

class Search:
 def __init__(self,n,m):
    self.n=n;self.m=m
    self.vars=sp.symbols(' '.join([f'a{i}' for i in range(n)]+[f'b{j}' for j in range(1,m-1)]))
    self.av=self.vars[:n];self.bv=(1-self.av[0],)+self.vars[n:]+(1-self.av[-1],)
    self.zero=sp.Poly(0,*self.vars,domain=sp.QQ)
    self.one=sp.Poly(1,*self.vars,domain=sp.QQ)
    self.stats=Counter();self.leaves={};self.seen=set()
    
 def P(self,e):return sp.Poly(e,*self.vars,domain=sp.QQ)
 def mono(self,p):return p.monic()
 @lru_cache(maxsize=200000)
 def possible(self,p):
    """Necessary sign + algebraic-integrality checks, exact over QQ."""
    if p.is_zero:return True
    if p.total_degree()==0:return False
    p=p.clear_denoms()[1].primitive()[1]
    const=int(p.TC()) if p.monoms()[-1]==(0,)*len(self.vars) else 0
    g=0
    for mon,c in p.terms():
        if any(mon):g=gcd(g,int(c))
    if g and const%g:return False
    # If irreducible polynomial in a single variable, a root is integral iff monic.
    supp=[i for i in range(len(self.vars)) if p.degree(self.vars[i])>0]
    if len(supp)==1 and abs(p.LC())!=1:
        # Called on factors, but basis polynomials need not be irreducible.
        if not any(abs(f.clear_denoms()[1].primitive()[1].LC())==1 for f,k in sp.factor_list(p)[1]):return False
    deg=tuple(p.degree(v) for v in self.vars)
    # Strict sign in the open unit cube from Bernstein coefficients.
    # Avoid very large tensors; low-degree cases dominate.
    size=1
    for d in deg:size*=d+1
    if size>2000:return True
    pos=neg=False
    terms=p.terms()
    for k in product(*(range(d+1) for d in deg)):
        val=0
        for mon,c in terms:
            if any(j>l for j,l in zip(mon,k)):continue
            v=c
            for i,j in enumerate(mon):
                if j:v*=sp.Rational(comb(k[i],j),comb(deg[i],j))
            val+=v
        if val>0:pos=True
        if val<0:neg=True
        if pos and neg:return True
    return not (pos or neg)
 @lru_cache(maxsize=200000)
 def factors(self,p):
    if p.is_zero:return ()
    if p.total_degree()==0:return ()
    # Factoring over QQ and retaining necessary possibilities.
    return tuple(self.mono(f) for f,k in sp.factor_list(p)[1] if self.possible(f))
 def init_choices(self,G):
    a,b=allowed(self.n,self.m,G)
    vals=[self.av[i] for i in a]+[self.bv[j] for j in b]
    pp=sum(self.av[i]*self.bv[j] for i,j in G)-1
    opts=set()
    for mask in product((0,1),repeat=len(vals)):
        p=self.P(pp+sum(v for v,k in zip(vals,mask) if k))
        if p.is_zero:return (self.zero,)
        opts.update(self.factors(p))
    return tuple(sorted(opts,key=lambda p:(p.total_degree(),str(p.as_expr()))))
 def gb(self,polys):
    return sp.groebner(polys,*self.vars,order='grevlex',domain=sp.QQ)
 def basis_ok(self,g):
    for p in g.polys:
        if not self.possible(p):return False
    return True
 def key(self,g):return tuple(p.as_expr() for p in g.polys)
 def reduce_opts(self,g,opts):
    candidates=set()
    for p in opts:
        if g.polys:
            pp=self.P(g.reduce(p.as_expr())[1])
        else:pp=p
        if pp.is_zero:return None
        candidates.update(self.factors(pp))
    return tuple(sorted(candidates,key=lambda p:(p.total_degree(),str(p.as_expr()))))
 def visit(self,g,remaining,history):
    self.stats['nodes']+=1
    k=(self.key(g),tuple(sorted(remaining)))
    if k in self.seen:self.stats['memo']+=1;return
    self.seen.add(k)
    if not self.basis_ok(g):self.stats['basis reject']+=1;return
    todo=[]
    for i in remaining:
        opts=self.reduce_opts(g,self.choices[i])
        if opts is None:continue
        if not opts:self.stats['empty condition']+=1;return
        todo.append((len(opts),i,opts))
    if not todo:
        self.stats['leaves']+=1
        self.leaves[self.key(g)]=history
        return
    todo.sort(key=lambda t:(t[0],sum(p.total_degree() for p in t[2])))
    _,i,opts=todo[0];rem=tuple(j for _,j,_ in todo if j!=i)
    for p in opts:
        gg=self.gb([*g.polys,p])
        self.visit(gg,rem,history+[(i,p.as_expr())])
 def run(self,Gs):
    self.choices=[self.init_choices(G) for G in Gs]
    self.visit(self.gb([]),tuple(range(len(Gs))),[])
    return self.leaves

def filter_leaf(G,vars):
 # Saturate by product of all coordinate boundary factors; no interior root is lost.
 lex=sp.groebner(G,*vars,order='lex',domain=sp.QQ)
 if not lex.is_zero_dimensional:
    sat=sp.Symbol('_sat')
    gg=sp.groebner([*G,sat*sp.prod(v*(1-v) for v in vars)-1],sat,*vars,order='lex',domain=sp.QQ)
    G=[p.as_expr() for p in gg.polys if not p.as_expr().has(sat)]
    lex=sp.groebner(G,*vars,order='lex',domain=sp.QQ)
    if list(lex)==[1]:return 'boundary only',[]
    if not lex.is_zero_dimensional:
        raise AssertionError(('unresolved positive-dimensional interior ideal',list(lex)))
 # Split using elimination polynomial in last variable, then attempt shape.
 # All variable values must be algebraic integers.
 t=vars[-1]; pol=next(p.as_expr() for p in reversed(lex.polys) if p.as_expr().free_symbols<={t})
 p=sp.Poly(pol,t,domain=sp.QQ)
 fs=[h.monic() for h,m in sp.factor_list(p)[1] if h.degree()>=2 and all(c.q==1 for c in h.monic().all_coeffs())]
 if not fs:return 'no integral primitive',[]
 ans=[]
 for h in fs:
    intervals=[i for i,m in sp.polys.polytools.intervals(h,inf=0,sup=1,eps=sp.Rational(1,10**20))]
    if not intervals:continue
    gg=sp.groebner([*G,h.as_expr()],*vars,order='lex',domain=sp.QQ)
    vals={t:t}
    for v in reversed(vars[:-1]):
        match=[]
        for p in gg.polys:
            expr=p.as_expr().subs(vals,simultaneous=True)
            if expr.free_symbols<={v,t} and sp.degree(expr,v)==1:
                m=sp.Poly(expr,v)
                leading=sp.Poly(m.coeff_monomial(v),t,domain=sp.QQ).rem(h)
                if leading.is_zero:continue
                val=(-sp.Poly(m.coeff_monomial(1),t,domain=sp.QQ)*sp.invert(leading,h)).rem(h)
                match.append(val.as_expr())
        if match:vals[v]=match[0]
    if len(vals)!=len(vars):
        raise AssertionError(('unresolved nonshape ideal',h.as_expr(),list(gg)))
    if not all(sp.Poly(p.subs(vals,simultaneous=True),t,domain=sp.QQ).rem(h).is_zero for p in G):
        raise AssertionError(('bad shape',G,h,vals))
    vv=[sp.Poly(vals[v],t,domain=sp.QQ).rem(h) for v in vars]
    # Rename to x for imported exact arithmetic helper.
    x=sp.Symbol('x')
    hh=sp.Poly(h.as_expr().subs(t,x),x,domain=sp.QQ)
    xx=[sp.Poly(w.as_expr().subs(t,x),x,domain=sp.QQ) for w in vv]
    if not all(integral(v,hh) for v in xx):continue
    for interval in intervals:
        if all(is_inside_unit(v,hh,interval) for v in xx):
            record=(str(h.as_expr()),tuple(str(v.as_expr()) for v in vv))
            ans.append(record)
 return ('integral positive' if ans else 'no integral positive'),ans


def classify(n,m,idx):
    A,B,eqs,masks=geom(n,m)
    s=Search(n,m);leaves=s.run(group(n,m,eqs,masks[idx]));c=Counter();out=set()
    for G in leaves:
        k,rr=filter_leaf(G,s.vars);c[k]+=1
        out.update(rr)
    # Clear per-instance caches: long runs need not retain all branches.
    s.possible.cache_clear();s.factors.cache_clear()
    return sorted(out),dict(c),len(leaves)
