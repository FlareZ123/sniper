"""Exact necessary algebraic search for seven fractional coefficients.
No bound on exponents; ordered homogeneous collision flats.
"""
from itertools import product,combinations
from functools import lru_cache
from math import gcd,lcm,comb
from fractions import Fraction as Q
from collections import Counter
import sympy as sp
import argparse,json,time

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def primitive(row):
    ds=lcm(*(x.denominator for x in row));vv=tuple(int(x*ds) for x in row)
    gg=gcd(*vv)
    return tuple(Q(x//gg) for x in vv) if gg else vv

def feasible(rows,dim):
    rows=set(primitive(tuple(map(Q,row))) for row in rows)
    for _ in range(dim):
        if any(r[0]<0 and not any(r[1:]) for r in rows):return False
        pos=[r for r in rows if r[-1]>0];neg=[r for r in rows if r[-1]<0]
        new={r[:-1] for r in rows if not r[-1]}
        for p in pos:
            for n in neg:new.add(primitive(tuple((-n[-1])*x+p[-1]*y for x,y in zip(p[:-1],n[:-1]))))
        if any(r[0]<0 and not any(r[1:]) for r in new):return False
        rows={r for r in new if any(r[1:])}
    return True

def echelon_add(rows,f):
    f=list(map(Q,f))
    for p,r in rows:
        v=f[p]
        if v:f=[x-v*y for x,y in zip(f,r)]
    if not any(f):return rows
    k=next(i for i,v in enumerate(f) if v);v=f[k];f=tuple(x/v for x in f)
    out=[]
    for p,r in rows:
        v=r[k];out.append((p,tuple(x-v*y for x,y in zip(r,f)) if v else r))
    return tuple(sorted(out+[(k,f)]))

def reduce(f,rows):
    f=list(map(Q,f))
    for p,r in rows:
        v=f[p]
        if v:f=[x-v*y for x,y in zip(f,r)]
    return tuple(f)

@lru_cache(None)
def geom(n,m):
    N=n+m-2; zero=(0,)*N
    basis=[tuple(int(i==j) for i in range(N)) for j in range(N)]
    A=[zero]+basis[:n-1]; B=[zero]+basis[n-1:]
    pairs=[((i,j),add(a,b)) for i,a in enumerate(A) for j,b in enumerate(B)]
    eqs=[(ij,kl,sub(s,t)) for (ij,s),(kl,t) in combinations(pairs,2) if ij[0]<kl[0] and ij[1]>kl[1]]
    order=[sub(j,i) for F in (A,B) for i,j in zip(F,F[1:])]
    seen=set(); masks=[]; work=[()]
    while work:
        rows=work.pop()
        if rows in seen:continue
        seen.add(rows)
        piv={p for p,r in rows};free=[i for i in range(N) if i not in piv]
        if not free:continue
        def restrict(f):
            v=reduce(f,rows);return tuple(v[i] for i in free)
        if not feasible([(-1,)+restrict(f) for f in order],len(free)):continue
        mask=tuple(int(not any(restrict(f))) for _,_,f in eqs)
        masks.append(mask)
        for (_,_,f),b in zip(eqs,mask):
            if not b:work.append(echelon_add(rows,f))
    return A,B,eqs,sorted(masks)

def group(n,m,eqs,mask):
    classes=[{(i,j)} for i in range(n) for j in range(m)]
    for (a,b,_),v in zip(eqs,mask):
        if not v:continue
        ca=next(c for c in classes if a in c); cb=next(c for c in classes if b in c)
        if ca is not cb:ca.update(cb);classes.remove(cb)
    return sorted(tuple(sorted(c)) for c in classes)

def allowed(n,m,G,A,B,rows):
    # Full syntactically forced forward and reciprocal overlap exclusions.
    A=[reduce(a,rows) for a in A];B=[reduce(b,rows) for b in B]
    shift=sub(B[-1],A[-1]);shiftedA={add(a,shift) for a in A};shiftedB={sub(b,shift) for b in B}
    i,j=G[0];T=add(A[i],B[j]);forbidA=set(A)|set(B)|shiftedB;forbidB=set(A)|set(B)|shiftedA
    a=[i for i in range(n) if sub(T,A[i]) not in forbidB]
    b=[j for j in range(m) if sub(T,B[j]) not in forbidA]
    return a,b

class Search:
 def __init__(self,n,m):
    self.n=n;self.m=m
    self.vars=sp.symbols(' '.join([f'a{i}' for i in range(n)]+[f'b{j}' for j in range(1,m-1)]))
    self.av=self.vars[:n];self.bv=(1-self.av[0],)+self.vars[n:]+(1-self.av[-1],)
    self.zero=sp.Poly(0,*self.vars,domain=sp.QQ)
    self.stats=Counter();self.leaves={};self.seen=set()
 def P(self,e):return sp.Poly(e,*self.vars,domain=sp.QQ)
 @lru_cache(maxsize=200000)
 def possible(self,p):
    if p.is_zero:return True
    if p.total_degree()==0:return False
    p=p.clear_denoms()[1].primitive()[1]
    const=int(p.TC()) if p.monoms()[-1]==(0,)*len(self.vars) else 0
    g=0
    for mon,c in p.terms():
        if any(mon):g=gcd(g,int(c))
    if g and const%g:return False
    supp=[i for i in range(len(self.vars)) if p.degree(self.vars[i])>0]
    if len(supp)==1 and abs(p.LC())!=1:
        if not any(abs(f.clear_denoms()[1].primitive()[1].LC())==1 for f,k in sp.factor_list(p)[1]):return False
    deg=tuple(p.degree(v) for v in self.vars)
    size=1
    for d in deg:size*=d+1
    if size>1000:return True
    pos=neg=False;terms=p.terms()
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
    if p.is_zero or p.total_degree()==0:return ()
    return tuple(f.monic() for f,k in sp.factor_list(p)[1] if self.possible(f))
 def init_choices(self,G):
    a,b=allowed(self.n,self.m,G,self.A,self.B,self.rows)
    vals=[self.av[i] for i in a]+[self.bv[j] for j in b]
    pp=sum(self.av[i]*self.bv[j] for i,j in G)-1
    opts=set()
    for mask in product((0,1),repeat=len(vals)):
        p=self.P(pp+sum(v for v,k in zip(vals,mask) if k))
        if p.is_zero:return (self.zero,)
        opts.update(self.factors(p))
    return tuple(sorted(opts,key=lambda p:(p.total_degree(),str(p.as_expr()))))
 def boundary_choices(self,reverse=False):
    A,B=self.A,self.B;n,m=self.n,self.m
    if reverse:
        va=self.av[-2];vb=self.bv[-2];a=self.av[-1]
        ga=sub(A[-1],A[-2]);gb=sub(B[-1],B[-2])
    else:
        va=self.av[1];vb=self.bv[1];a=self.av[0];ga=A[1];gb=B[1]
    # Strict order of gaps is tested over the exact ordered collision flat.
    piv={p for p,r in self.rows};free=[i for i in range(len(ga)) if i not in piv]
    def rest(f):
        x=reduce(f,self.rows);return tuple(x[i] for i in free)
    order=[rest(sub(y,x)) for F in (A,B) for x,y in zip(F,F[1:])]
    diff=rest(sub(ga,gb));opts=set();b=1-a;T=1-a*b
    if not any(diff):
        exprs=[va+vb-v for v in (1,a,b,T)]
    else:
        exprs=[]
        # Unselected collision means equality impossible in this stratum.
        if feasible([(-1,)+f for f in order+[tuple(-x for x in diff)]],len(free)):exprs.extend(va-v for v in (a,b,T))
        if feasible([(-1,)+f for f in order+[diff]],len(free)):exprs.extend(vb-v for v in (a,b,T))
    for e in exprs:
        p=self.P(e)
        if p.is_zero:return (self.zero,)
        opts.update(self.factors(p))
    return tuple(sorted(opts,key=lambda p:(p.total_degree(),str(p.as_expr()))))
 def gb(self,polys):return sp.groebner(polys,*self.vars,order='grevlex',domain=sp.QQ)
 def key(self,g):return tuple(p.as_expr() for p in g.polys)
 def reduce_opts(self,g,opts):
    candidates=set()
    for p in opts:
        pp=self.P(g.reduce(p.as_expr())[1]) if g.polys else p
        if pp.is_zero:return None
        candidates.update(self.factors(pp))
    return tuple(sorted(candidates,key=lambda p:(p.total_degree(),str(p.as_expr()))))
 def visit(self,g,remaining):
    self.stats['nodes']+=1
    k=(self.key(g),tuple(sorted(remaining)))
    if k in self.seen:self.stats['memo']+=1;return
    self.seen.add(k)
    if not all(self.possible(p) for p in g.polys):self.stats['basis reject']+=1;return
    todo=[]
    for i in remaining:
        opts=self.reduce_opts(g,self.choices[i])
        if opts is None:continue
        if not opts:self.stats['empty condition']+=1;return
        todo.append((len(opts),i,opts))
    if not todo:
        self.stats['leaves']+=1;self.leaves[self.key(g)]=True;return
    todo.sort(key=lambda t:(t[0],sum(p.total_degree() for p in t[2])))
    _,i,opts=todo[0];rem=tuple(j for _,j,_ in todo if j!=i)
    for p in opts:self.visit(self.gb([*g.polys,p]),rem)
 def run(self,Gs):
    self.choices=[self.boundary_choices(),self.boundary_choices(True)]+[self.init_choices(G) for G in Gs]
    self.visit(self.gb([]),tuple(range(len(Gs))))
    return self.leaves

def integral(v,h):
    x=h.gens[0];y=sp.Symbol('_y');r=sp.Poly(sp.resultant(h.as_expr(),y-v.as_expr(),x),y,domain=sp.QQ)
    return all(c.q==1 for c in r.all_coeffs())
def inside(v,h,iv):
    lo,hi=iv
    for _ in range(100):
        a=b=sp.Rational(0)
        for c in v.all_coeffs():
            z=[a*lo,a*hi,b*lo,b*hi];a=min(z)+c;b=max(z)+c
        if a>0 and b<1:return True
        if b<=0 or a>=1:return False
        if v.is_zero or v.as_expr()==1:return False
        lo,hi=sp.refine_root(h,lo,hi,eps=(hi-lo)/2)
    raise ValueError('root positivity unresolved')

def filter_leaf(G,vars):
    lex=sp.groebner(G,*vars,order='lex',domain=sp.QQ)
    if list(lex)==[1]:return 'unit',[]
    if not lex.is_zero_dimensional:
        sat=sp.Symbol('_sat');gg=sp.groebner([*G,sat*sp.prod(v*(1-v) for v in vars)-1],sat,*vars,order='lex',domain=sp.QQ)
        G=[p.as_expr() for p in gg.polys if not p.as_expr().has(sat)];lex=sp.groebner(G,*vars,order='lex',domain=sp.QQ)
        if list(lex)==[1]:return 'boundary only',[]
        if not lex.is_zero_dimensional:return 'UNRESOLVED positive-dimensional',[tuple(map(str,G))]
    t=vars[-1]; pol=next(p.as_expr() for p in reversed(lex.polys) if p.as_expr().free_symbols<={t})
    p=sp.Poly(pol,t,domain=sp.QQ)
    fs=[h.monic() for h,m in sp.factor_list(p)[1] if h.degree()>=2 and all(c.q==1 for c in h.monic().all_coeffs())]
    if not fs:return 'no integral primitive',[]
    ans=[]
    for h in fs:
        intervals=[i for i,m in sp.polys.polytools.intervals(h,inf=0,sup=1,eps=sp.Rational(1,10**20))]
        if not intervals:continue
        gg=sp.groebner([*G,h.as_expr()],*vars,order='lex',domain=sp.QQ);vals={t:t}
        for v in reversed(vars[:-1]):
            for p in gg.polys:
                expr=p.as_expr().subs(vals,simultaneous=True)
                if expr.free_symbols<={v,t} and sp.degree(expr,v)==1:
                    m=sp.Poly(expr,v);leading=sp.Poly(m.coeff_monomial(v),t,domain=sp.QQ).rem(h)
                    if leading.is_zero:continue
                    val=(-sp.Poly(m.coeff_monomial(1),t,domain=sp.QQ)*sp.invert(leading,h)).rem(h)
                    vals[v]=val.as_expr();break
        if len(vals)!=len(vars):return 'UNRESOLVED nonshape',[tuple(map(str,G))]
        if not all(sp.Poly(p.subs(vals,simultaneous=True),t,domain=sp.QQ).rem(h).is_zero for p in G):raise AssertionError(('bad shape',G,h,vals))
        vv=[sp.Poly(vals[v],t,domain=sp.QQ).rem(h) for v in vars]
        if not all(integral(v,h) for v in vv):continue
        for interval in intervals:
            if all(inside(v,h,interval) for v in vv):ans.append((str(h.as_expr()),tuple(str(v.as_expr()) for v in vv)))
    return ('integral positive' if ans else 'no integral positive'),ans

def classify(n,m,idx):
    A,B,eqs,masks=geom(n,m);s=Search(n,m);s.A=A;s.B=B;s.rows=()
    for (_,_,f),bit in zip(eqs,masks[idx]):
        if bit:s.rows=echelon_add(s.rows,f)
    leaves=s.run(group(n,m,eqs,masks[idx]));c=Counter();out=set();unknown=[]
    for G in leaves:
        k,rr=filter_leaf(G,s.vars);c[k]+=1
        if k.startswith('UNRESOLVED'):unknown+=rr
        else:out.update(rr)
    s.possible.cache_clear();s.factors.cache_clear()
    return {'index':idx,'mask':masks[idx],'groups':group(n,m,eqs,masks[idx]),'candidates':sorted(out),'unknown':unknown,'stats':dict(s.stats),'leaves':len(leaves),'types':dict(c)}

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('n',type=int);ap.add_argument('m',type=int);ap.add_argument('--index',type=int);ap.add_argument('--geometry',action='store_true');args=ap.parse_args();n,m=args.n,args.m
    A,B,eqs,masks=geom(n,m);print('geometry',n,m,len(masks),Counter(sum(x) for x in masks),flush=True)
    if not args.geometry:
        inds=[args.index] if args.index is not None else sorted(range(len(masks)),key=lambda i:-sum(masks[i]))
        for i in inds:
            t=time.monotonic();rec=classify(n,m,i);rec['seconds']=round(time.monotonic()-t,2);print(json.dumps(rec),flush=True)
