"""Exact all-order finite-type certificate for all-positive five-spine PS4.
Requires Python 3 and SymPy 1.14.0. No bound on leaf counts or tree order.
Each type uses exact counts 1,...,m and 0 as a sentinel for counts >=m+1.
A true branch result is either an exact algebraic contradiction or isomorphism.
Unresolved branches are refined exhaustively, then the central-two lemma applies.
"""
from functools import lru_cache
from itertools import combinations, product
import itertools, collections, math
import sympy as s
N=11
I=(0,1,2,3,4)
a,b,c,d,e=syms=s.symbols('a b c d e')
A=syms; B=s.symbols('aa bb cc dd ee'); allvars=A+B
@lru_cache(None)
def power(i,colors,l,n):
    p=[1]+[0]*n
    if i==0:
        assert isinstance(l,int)
        t=[int(j in colors and j!=0) for j in range(n+1)]
        for _ in range(l):
            p=[sum(p[j]*t[k-j] for j in range(k+1)) for k in range(n+1)]
        return p
    js=[j for j in colors if j!=0 and j!=i]
    for k in range(1,n+1):
        for v in product(range(k+1),repeat=len(js)):
            if sum(vv*j for vv,j in zip(v,js))!=k:continue
            p[k]+=s.prod(l-j for j in range(sum(v)))/s.prod(s.factorial(vv) for vv in v)
        p[k]=s.expand(p[k])
    return p
@lru_cache(None)
def states(Z,K):
    out=[]
    for colors in combinations(range(4),K):
        if 0 not in colors:continue
        for cs in product(colors,repeat=5):
            if any(x==y for x,y in zip(cs,cs[1:])) or any((cs[i]==0)!=(i in Z) for i in I):continue
            sm=sum(cs)
            if sm<=N:out.append((colors,cs,sm))
    return out

def calc(Z,vals,K):
    L=dict(zip(I,syms));L.update(zip(Z,vals));R=[0]*(N+1)
    for colors,cs,sm in states(Z,K):
        if sm+sum(vals)>N:continue
        p=[1]+[0]*(N-sm)
        for i in I:
            pp=power(cs[i],colors,L[i],N-sm)
            p=[s.expand(sum(p[j]*pp[k-j] for j in range(k+1))) for k in range(N-sm+1)]
        for j in range(sm,N+1):R[j]+=p[j-sm]
    return [s.expand(x) for x in R]


# All positive leaf counts. Through q^11, palettes lacking zero contribute
# nothing: at least five disjoint spine-leaf edges force at least five
# vertices to have color >=2, and n>=10. Generate every possible zero set.
NAMES=('r5','r6','r7','r8','r9','r10','f8','f9','f10','f11')
TABLE={};allcases=set()
for k in range(4):
    for Z in combinations(I,k):
        ss=states(Z,4)
        if not ss:continue
        m=min(sm for _,_,sm in ss)
        for vals in product(range(1,N-m+1),repeat=k):
            if sum(vals)>N-m:continue
            R2,R3,R4=[calc(Z,vals,K) for K in (2,3,4)]
            F4=[R4[j]-R3[j]+R2[j] for j in range(N+1)]
            row={**{'r'+str(j):R3[j] for j in range(5,11) if R3[j]!=0},
                 **{'f'+str(j):F4[j] for j in range(8,12) if F4[j]!=0}}
            allcases.add((Z,vals))
            if row:TABLE[Z,vals]=row
# A type threshold m is valid only when no coefficient used has a zero-set
# contribution with a fixed count greater than m. Check this universally.
thresholds={'r5':3,'r6':3,'r7':3,'f8':3,'f9':3,'f10':3,
            'r8':4,'f11':4,'r9':5,'r10':6}
for (Z,vals),row in TABLE.items():
    for key in row:assert max(vals,default=0)<=thresholds[key],(Z,vals,key)
assert len(TABLE)==175
power.cache_clear();states.cache_clear()
print('PASS exact all-positive table:',len(allcases),'zero-set/count cases,',len(TABLE),'nonzero rows',flush=True)
counts=collections.Counter()
@lru_cache(None)
def expr_type(t,keys):
 vals=tuple(v if v else A[i] for i,v in enumerate(t));sub={A[i]:x for i,x in enumerate(vals) if x!=A[i]};out={k:s.S.Zero for k in keys}
 for (Z,v),row in TABLE.items():
  if all(t[i]==x for i,x in zip(Z,v)):
   for k in keys:
    if k in row:out[k]+=row[k].xreplace(sub)
 return vals,{k:s.expand(x) for k,x in out.items()}

def JL(t):
 a,b,c,d,e=t;X=a+e;return c*(X-1)+b*d+X+a*d+b*e,6*(X+a*d+b*e)-5*a*e

def data(threshold=3):
 alltypes=[t for t in itertools.product(range(threshold+1),repeat=5) if t<=t[::-1] and any(x in (1,2) for x in t)]
 keys=('r5','r6','r7','f8','f9')
 groups=collections.defaultdict(list)
 for t in alltypes:
  v,d=expr_type(t,keys);groups[(d['r5'],d['r6'],d['f8'])].append((t,v,d))
 print('types',len(alltypes),'groups',len(groups),'pairs',sum(len(g)*(len(g)+1)//2 for g in groups.values()),flush=True)
 return groups
LOWER=4;EXTRA=()
# Free symbols are always actual integer leaf counts >=LOWER.
def fastsub(x,sub):return s.expand(x.xreplace(sub))

def positivity(poly,vs):
 minval=LOWER
 # A polynomial with coefficients of one sign in variables shifted by minval-1
 # cannot vanish when all free variables are at least minval.
 z=poly.as_expr().xreplace({x:x+minval-1 for x in vs})
 co=s.Poly(z,*vs,domain='QQ').coeffs()
 return all(c>0 for c in co) or all(c<0 for c in co)

def linfeas(vals,vs):
 lower=LOWER
 # Fourier-Motzkin feasibility over rationals, dropping redundant proportional rows.
 # Inequality represented constant + dot(coeff,variables) >=0.
 if not vs:return all(v>=lower for v in vals)
 rows=set()
 for v in vals:
  pp=s.Poly(v-lower,*vs,domain='QQ');assert pp.total_degree()<=1;co=tuple(pp.coeff_monomial(x) for x in vs)+(pp.TC(),)
  if all(x==0 for x in co[:-1]):
   if co[-1]<0:return False
   continue
  first=next(x for x in co[:-1] if x);co=tuple(x/abs(first) for x in co);rows.add(co)
 while rows and len(next(iter(rows)))>1:
  n=len(next(iter(rows)))-1
  # eliminate variable minimizing pair product
  ix=min(range(n),key=lambda j:sum(int(bool(row[j]>0)) for row in rows)*sum(int(bool(row[j]<0)) for row in rows))
  plus=[r for r in rows if r[ix]>0];minus=[r for r in rows if r[ix]<0];zero=[r for r in rows if r[ix]==0]
  new=set()
  for r in zero:
   rr=r[:ix]+r[ix+1:]
   if all(x==0 for x in rr[:-1]):
    if rr[-1]<0:return False
   else:new.add(rr)
  if len(plus)*len(minus)>10000:return True # safe inconclusive
  for a in plus:
   for b in minus:
    rr=tuple(a[j]/a[ix]-b[j]/b[ix] for j in range(n+1) if j!=ix)
    if all(x==0 for x in rr[:-1]):
     if rr[-1]<0:return False
    else:
     first=next(x for x in rr[:-1] if x);new.add(tuple(x/abs(first) for x in rr))
  rows=new
 return True

def linear_reduce(eq,vs):
 if not eq:return {}
 if not vs:return {} if all(x==0 for x in eq) else None
 rows=[]
 for x in eq:
  p=s.Poly(x,*vs,domain='QQ'); assert p.total_degree()<=1
  row=[p.coeff_monomial(v) for v in vs]+[-p.TC()]
  if not any(row[:-1]):
   if row[-1]:return None
   continue
  # integer solvability check
  scale=s.ilcm(*[z.q for z in row]);rr=[int(z*scale) for z in row];g=math.gcd(*rr[:-1])
  if rr[-1]%g:return None
  rows.append(row)
 if not rows:return {}
 mat,piv=s.Matrix(rows).rref()
 if len(vs) in piv:return None
 free=[i for i in range(len(vs)) if i not in piv]
 return {vs[j]:s.expand(mat[i,-1]-sum(mat[i,k]*vs[k] for k in free)) for i,j in enumerate(piv)}

def prep(t,v,d,tp,vp,dp,swap):
 if any(d[k]!=dp[k] for k in ('r5','r6','f8')):counts['constant_impossible']+=1;return
 vp=tuple(s.sympify(x).xreplace(dict(zip(A,B))) for x in vp)
 dp={k:x.xreplace(dict(zip(A,B))) for k,x in dp.items()}
 v=tuple(map(s.sympify,v)); vs=tuple(x for x in allvars if x in v+vp)
 eq=[sum(v)-sum(vp),v[1]+v[3]-(vp[0]+vp[2]+vp[4]-1 if swap else vp[1]+vp[3]),d['r7']-dp['r7'],d['f9']-dp['f9']]
 sub=linear_reduce(eq,vs)
 if sub is None:counts['linear_impossible']+=1;return
 newvs=tuple(x for x in vs if x not in sub)
 v=tuple(fastsub(x,sub) for x in v);vp=tuple(fastsub(x,sub) for x in vp)
 if v==vp or v==vp[::-1]:counts['diagonal_linear']+=1;return
 bound=tuple(x for x,i in zip(v,t) if i==0)+tuple(x for x,i in zip(vp,tp) if i==0)
 if not linfeas(bound,newvs):counts['linear_bounds']+=1;return
 J,L=JL(v);Jp,Lp=JL(vp)
 # f10 is fully determined by the 1,2,3,>=4 pattern.
 keys=('f10',)+EXTRA
 _,f=expr_type(t,keys);_,fp=expr_type(tp,keys)
 polys=[s.expand(J-Jp),s.expand(L-Lp)]+[fastsub(f[k]-fp[k].xreplace(dict(zip(A,B))),sub) for k in keys]
 return v,vp,bound,newvs,polys

def solve(v,vp,bound,vs,eq,depth=0,gb=False):
 if v==vp or v==vp[::-1]:return True
 if not linfeas(bound,vs):return True
 ps=[];lin=[]
 for ex in eq:
  ex=s.expand(ex)
  if ex==0:continue
  if not ex.free_symbols:return True
  p=s.Poly(ex,*vs,domain='QQ')
  if p.total_degree()==1:lin.append(ex)
  else:ps.append(p)
 if lin:
  sub=linear_reduce(lin,vs)
  if sub is None:return True
  return solve(tuple(fastsub(x,sub) for x in v),tuple(fastsub(x,sub) for x in vp),tuple(fastsub(x,sub) for x in bound),tuple(x for x in vs if x not in sub),[fastsub(p.as_expr(),sub) for p in ps],depth+1,gb)
 # positivity and univariate roots
 for p in ps:
  if positivity(p,vs):return True
  fv=p.as_expr().free_symbols
  if len(fv)==1:
   x=next(iter(fv));roots=[z for z in s.Poly(p.as_expr(),x,domain='QQ').ground_roots() if z.q==1 and z>=LOWER]
   for z in roots:
    sub={x:z}
    if not solve(tuple(fastsub(x,sub) for x in v),tuple(fastsub(x,sub) for x in vp),tuple(fastsub(x,sub) for x in bound),tuple(y for y in vs if y!=x),[fastsub(q.as_expr(),sub) for q in ps],depth+1,gb):return False
   return True
 # factor branch
 for p in ps:
  factors=s.factor_list(p)[1]
  if len(factors)>1 or (factors and factors[0][1]>1):
   for f,_ in factors:
    if not solve(v,vp,bound,vs,[q.as_expr() for q in ps if q!=p]+[f.as_expr()],depth+1,gb):return False
   return True
 if gb and ps and len(vs)<=3:
  g=s.groebner([p.as_expr() for p in ps],*vs,domain='QQ',order='grevlex')
  new=[p.as_expr() for p in g.polys]
  if any(x!=0 and not x.free_symbols for x in new):return True
  if set(new)!=set(p.as_expr() for p in ps) and depth<10:
   return solve(v,vp,bound,vs,new,depth+1,False)
 return False


# First compare all canonical types with at least one leaf count 1 or 2.
# Types may be reversed before comparison; canonicalization of the type is
# sufficient even when the type is a palindrome. Both bipartition assignments
# are included. Every failed proof attempt remains a residual, never a pass.
def compare(t,v,d,tp,vp,dp,swap):
    case=prep(t,v,d,tp,vp,dp,swap)
    if case is None:return True
    if solve(*case,gb=True):counts['polynomial']+=1;return True
    counts['residual']+=1;return False

groups=data();res=[];n=0
for sig,group in sorted(groups.items(),key=lambda z:len(z[1])):
    for i,(t,v,d) in enumerate(group):
        for tp,vp,dp in group[i:]:
            for swap in (False,True):
                n+=1
                if not compare(t,v,d,tp,vp,dp,swap):res.append((t,tp,swap))
assert n==28372
print('PASS initial type pairs',n,'residual',len(res),dict(counts),flush=True)
# An unresolved high-count slot is split into the new exact count or a higher
# unbounded slot. Keep all child types, even if they are no longer canonical.
for level in (4,5,6):
    LOWER=level+1
    EXTRA=tuple(k for k,m in [('r8',4),('f11',4),('r9',5),('r10',6)] if m<=level)
    counts.clear();expr_type.cache_clear();s.core.cache.clear_cache();old=res;res=[];seen=set();n=0
    def refine(t):return product(*[(x,) if x else (0,level) for x in t])
    for t,tp,swap in old:
        for tt in refine(t):
            v,d=expr_type(tt,('r5','r6','r7','f8','f9'))
            for uu in refine(tp):
                key=(tt,uu,swap)
                if key in seen:continue
                seen.add(key);n+=1
                vp,dp=expr_type(uu,('r5','r6','r7','f8','f9'))
                if not compare(tt,v,d,uu,vp,dp,swap):res.append(key)
    print('PASS refined level',level,'pairs',n,'residual',len(res),dict(counts),flush=True)

# Any unresolved pair is in the central-two region. Prove the region with
# exact identities independent of the type-comparison algorithm.
for t,tp,swap in res:
    for v in (t,tp):
        assert v[2]==2 and all(v[i]==0 or v[i]>=4 for i in (0,4)) and all(v[i]==0 or v[i]>=5 for i in (1,3)),(t,tp,swap)
a,b,c,d,e=syms  # restore the symbolic counts after the type loops
X=a+e;Y=b+d;H=X+c;S=H+Y;P=a*e;Q=b*d;T=a*d+b*e
r10base=H*(H-1)/2+H*Y+Y*(Y-1)*(Y-2)/6+2*Y
f11base=(-4*P-2*Q+2*T+7*X**2/2+5*X*Y+5*X*c+33*X/2+Y**3/3+9*Y**2/2+6*Y*c+79*Y/6+4*c*c+18*c+12)
common=X*X+Y*Y-P-Q+T
cent={
    ((),()):(2*Y+12,r10base,f11base),
    ((2,),(2,)):(8,common+5*(X+Y)+8,2*(common+13*(X+Y)+32)),
    ((0,),(4,)):(0,2,6),((4,),(4,)):(0,2,6),
    ((1,),(5,)):(0,1,0),((3,),(5,)):(0,1,0),
    ((0,2),(4,2)):(0,2,0),((2,4),(2,4)):(0,2,0),
}
region=0;seen=set()
for Z,vals in sorted(allcases):
    if any((v!=2 if i==2 else v<(4 if i in (0,4) else 5)) for i,v in zip(Z,vals)):continue
    row=TABLE.get((Z,vals),{});want=cent.get((Z,vals),(0,0,0))
    got=tuple(row.get(k,s.S.Zero) for k in ('f9','r10','f11'))
    assert all(s.expand((s.sympify(x)-s.sympify(y)).subs(c,2))==0 for x,y in zip(got,want)),(Z,vals,got,want)
    seen.add((Z,vals));region+=1
assert set(cent)<=seen
print('PASS residual central-two identity cases',region,'and',len(res),'type pairs covered',flush=True)
# Algebra in the manuscript: equality of K=5P+6Q, r10 and f11 gives
# 5*dP+6*dQ=0, dP+2*dQ=4*dx+dy, 6*dP+8*dQ=6*dx.
# Thus dy=2*dx. The number y of inner fives is in {0,1,2}; equal Y and
# inner counts >=5 exclude y=0 versus y=2, so dy=dx=0 and dP=dQ=0.
dP,dQ,dx,dy=s.symbols('dP dQ dx dy')
assert s.solve([5*dP+6*dQ,dP+2*dQ-4*dx-dy,6*dP+8*dQ-6*dx],[dP,dQ,dy])=={dP:-9*dx,dQ:s.Rational(15,2)*dx,dy:2*dx}
print('PASS all-positive minimum-one/two all-order reconstruction',flush=True)
