#!/usr/bin/env python3
"""Independent quotient-coordinate review and least-period certificate.
Only A60's candidate row formula generators and finite case lists are reused.
The original split-parity recurrence checker is not invoked.
Requires Python 3 and exact system libisl (tested libisl.so.23).
"""
import ctypes as C, ctypes.util, sys
import periodicity_sectors_agent60 as pos
import remaining_sectors_agent60 as rem
import odd_center_agent60 as odd
import small_seeds_agent60 as small
P=C.c_void_p
lib=C.CDLL(ctypes.util.find_library('isl'))
for n,ret,types in [
 ('isl_ctx_alloc',P,[]),('isl_set_read_from_str',P,[P,C.c_char_p]),
 ('isl_map_read_from_str',P,[P,C.c_char_p]),('isl_set_union',P,[P,P]),
 ('isl_set_intersect',P,[P,P]),('isl_set_subtract',P,[P,P]),
 ('isl_set_coalesce',P,[P]),('isl_set_is_empty',C.c_int,[P]),
 ('isl_set_copy',P,[P]),('isl_set_to_str',P,[P]),('isl_set_free',P,[P]),
 ('isl_ctx_free',None,[P]),('isl_set_n_basic_set',C.c_int,[P]),
 ('isl_set_flat_product',P,[P,P]),('isl_set_apply',P,[P,P]),
 ('isl_set_is_equal',C.c_int,[P,P]),('isl_set_lexmax',P,[P])]:
 fn=getattr(lib,n);fn.restype=ret;fn.argtypes=types
ctx=lib.isl_ctx_alloc()
def checked(p):
 if not p: raise RuntimeError('libisl NULL')
 return p
def cp(p): return checked(lib.isl_set_copy(p))
def free(*ps):
 for p in ps:lib.isl_set_free(p)
def co(p):return checked(lib.isl_set_coalesce(checked(p)))
def text(p):return C.string_at(checked(lib.isl_set_to_str(p))).decode()
def conj(*clauses): return ' and '.join('('+str(s)+')' for s in clauses)
def disj(*clauses): return ' or '.join('('+str(s)+')' for s in clauses)
def st(params,dims,clauses):
 return checked(lib.isl_set_read_from_str(ctx,(params+' -> { '+'; '.join(dims+' : '+x for x in clauses)+' }').encode()))
def mp(params,clauses):
 return checked(lib.isl_map_read_from_str(ctx,(params+' -> { '+'; '.join(clauses)+' }').encode()))
def inter(a,b):return checked(lib.isl_set_intersect(a,b))
def diff(a,b):return checked(lib.isl_set_subtract(a,b))
def union(a,b):return checked(lib.isl_set_union(a,b))
def apply(a,b):return checked(lib.isl_set_apply(a,b))
def prod(a,b):return checked(lib.isl_set_flat_product(a,b))
def assert_empty(p,label):
 e=lib.isl_set_is_empty(p)
 if e!=1: raise AssertionError((label,e,text(p) if e==0 else None))
 free(p)
def eq(a,b,label):
 if lib.isl_set_is_equal(a,b)!=1: raise AssertionError((label,text(diff(cp(a),cp(b))),text(diff(cp(b),cp(a)))))
 free(a,b)
V=[]
def collect(*args):V.append(args)
pos.certify=collect;pos.positive();pos.near()
rem.certify=collect
collect('far-negative','h>=1 and x>=2 and f>=2*x',(6,-1),'2*x-1','2*h','x',rem.far_rows())
collect('odd-boundary','h>=1 and x>=3 and f=2*x-1',(6,0),'0','2*h','x',rem.boundary_rows())
collect('even multiple','h>=1 and f>=5 and x=0',(6,-2),'f-1','2*h','0',rem.even_rows(0))
collect('even+1','h>=1 and f>=4 and x=1 and (h>=2 or f>=5)',(6,-1),'1','2*h','1',rem.even_rows(1))
rem.simple()
collect('odd center','h>=1 and f>=4 and x=0',(6,2),'f-1','2*h+1','0',odd.rows(0))
collect('odd center -1','h>=2 and f>=4 and x=1',(6,2),'f-3','2*h','f-1',odd.rows(-1))
small.certify=collect;small.f3mid()
# Independent O(N^2) straightforward greedy prefix; no bitset updates.
def naive(f,g,N):
 vals=[f,g]; bits=bytearray(N);bits[f]=bits[g]=1;bad={f+g}
 for n in range(g+1,N):
  if n not in bad:
   bits[n]=1
   bad.update(a+n for a in vals if a+n<N)
   vals.append(n)
 return bits

def intervals(xs):
 runs=[]
 for a in xs:
  if runs and a==runs[-1][-1]+1:runs[-1]=(runs[-1][0],a)
  else:runs.append((a,a))
 return runs

def fixed_table(f,G,D,A,B,H,J):
 # Recompute independently, and verify exact match to proposed tables.
 K=2*f; blocks=[]
 for h in range(H,H+3):
  m=A*h+B; s=naive(f,G*h+D,(J+4)*m)
  blocks.append([[intervals(i for i in range((m-k+K-1)//K) if s[j*m+K*i+k]) for k in range(K)] for j in range(J+1)])
 table=[]
 for j in range(J+1):
  for k in range(K):
   x,y,z=[a[j][k] for a in blocks]
   assert len(x)==len(y)==len(z)
   for (l,u),(l1,u1),(l2,u2) in zip(x,y,z):
    a,b=l1-l,u1-u;assert l2-l1==a and u2-u1==b
    table.append((j,k,a,l-a*H,b,u-b*H))
 assert table==small.infer(f,G,D,A,B,H,J,K)
 return table

# Coverage in seed quotient coordinates: g=q*f+r, 0<=r<f.
def coverage():
 p='[]';d='[f,q,r]';clauses=[]
 for name,dom,mq,mr,gq,gr,rows in V:
  # Need a fresh seed quotient name to distinguish it from row q.
  clauses.append('exists (h,x : '+conj(dom,f'q=({gq})',f'r=({gr})')+')')
 for name,f,G,D,A,B,H,J in small.CASES:
  clauses.append(conj(f'f={f}',f'0<=r<{f}',f'exists (h : h>={H} and {f}*q+r={G}*h+{D})'))
 clauses.append('f=1 and q>=3 and q%2=1 and r=0')
 for f,g,period,t in small.EXCEPTIONS: clauses.append(conj(f'f={f}',f'q={g//f}',f'r={g%f}'))
 allseeds=st(p,d,[conj('f>=1','q>=1','0<=r<f',disj('q>=2','r>=1'))])
 # Check both directions; also independently rule out overlap, except empty families.
 seen=st(p,d,['1=0'])
 for k,cl in enumerate(clauses):
  a=st(p,d,[cl]);assert_empty(inter(cp(seen),cp(a)),('overlap family',k));seen=union(seen,a)
 eq(seen,allseeds,'all seed pairs exactly once')
 print('COVERAGE PASS',len(clauses),'disjoint domains',flush=True)

# Generic verifier for a normalized coordinate system of residues.
# Full S has tuple [j,<residue>]. Subset E at j=0 consists of the seeds.
# The digit model has [q,r], the small-f model just [r].
def prove(p,dom,sdims,rdims,valid,after,seeds,S,sumclauses,J,tailmap,liftmap,shiftclauses,zero,label,recurrence=True):
 D=st(p,sdims,[conj(dom,'j>=0',valid,after)])
 E=st(p,sdims,[conj(dom,'j=0',valid,seeds)])
 eq(diff(cp(S),cp(D)),E,(label,'seed equality'))
 if recurrence:
  T=apply(prod(cp(S),cp(S)),mp(p,sumclauses))
  if sdims=='[j,q,r]': T=co(T)
  assert_empty(inter(cp(D),inter(cp(S),cp(T))),(label,'overlap'))
  assert_empty(diff(D,union(cp(S),T)),(label,'missing'))
  print('RECURRENCE PASS',label,flush=True)
 else:free(D)
 # Extract tail at J, lift to all j, verify exact stabilization.
 R=co(apply(cp(S),mp(p,[tailmap])))
 U=st(p,rdims,[conj(dom,valid)])
 assert_empty(diff(cp(R),cp(U)),(label,'tail domain'))
 W=co(apply(cp(R),mp(p,[liftmap])))
 H=st(p,sdims,[conj(dom,'j>=0',valid,f'j>=({J})')])
 eq(inter(cp(S),cp(H)),inter(cp(W),H),(label,'tail equality'))
 # All shifts sending an accepted residue to a rejected residue.
 bad=co(apply(prod(cp(R),diff(cp(U),cp(R))),mp(p,shiftclauses)))
 stabilizer=co(diff(U,bad))
 expected_shift='q%2=0 and r=0' if label in ('odd-boundary','f3 midpoint') else zero
 Z=st(p,rdims,[conj(dom,valid,expected_shift)])
 eq(cp(stabilizer),Z,(label,'exact modular stabilizer'))
 print('LEAST PASS',label,'p=2f' if label in ('odd-boundary','f3 midpoint') else 'p=m',flush=True)
 free(stabilizer,R)
 # Last mismatch in lexicographic normalized coordinates, on each parameter fibre.
 M=co(union(diff(cp(S),cp(W)),diff(W,S)))
 last=co(lib.isl_set_lexmax(M))
 print('LAST',label,text(last),flush=True)
 # Exact comparison to A60's concurrently published classification table.
 expected=last_formula(label,p,dom,sdims,valid)
 eq(last,expected,(label,'last mismatch table'))
 print('ONSET PASS',label,flush=True)

def last_formula(label,p,dom,sdims,valid):
 if sdims=='[j,r]':
  table={'f1 even':(0,'4*h+3'),'f2 g0':(2,'9'),'f2 g1':(0,'8*h+2'),'f2 g2':(0,'8*h+6'),'f2 g3':(2,'7'),'f3 g0':(2,'12*h+6'),'f3 g1':(1,'18*h-6'),'f3 g3':(0,'12*h+3'),'f3 g4':(2,'10'),'f3 g5':(2,'11'),'f4 g0':(5,'16*h-40')}
  j,r=table[label];return st(p,sdims,[conj(dom,valid,f'j={j}',f'r={r}')])
 # Rows are (guard, j, raw q, raw digit); normalize using a bounded carry.
 if label.startswith('positive h1'): rows=[('1=1','0','5','x')]
 elif label.startswith('positive broad'):rows=[('1=1','1','2*h+5','2*x-1')]
 elif label.startswith('positive one') or label.startswith('positive two'):rows=[('1=1','2','3','x')]
 elif label.startswith('positive h2one'):rows=[('1=1','0','9','1')]
 elif label.startswith('positive h2three'):rows=[('1=1','3','3','3')]
 else:
  table={
   'close seeds':[('1=1','0','2','x-1')],
   '3f-1':[('1=1','1','0','f-1')],
   'odd center':[('1=1','0','4*h+1','0')],
   'odd center -1':[('1=1','0','4*h+1','f-2')],
   'even multiple':[('h=1','0','2','f-1'),('h=2','1','0','f-1'),('3<=h<=4','3','4','f-3'),('h>=5','4','4','f-3')],
   'even+1':[('h=1','0','3','0'),('h=2','1','0','f-1'),('h>=3','2','2*h-2','f-2')],
   'far-negative':[('x=2 and h=1','0','3','1'),('x=2 and h=2','1','0','f-1'),('x=2 and h=3','1','2','f-1'),('x=2 and h=4','2','4','f-1'),('x=2 and h=5','3','2','f-1'),('x=2 and h>=6 and h%2=0','h-2','2*h-6','f-1'),('x=2 and h>=6 and h%2=1','h-2','2*h-8','f-1'),('x>=3 and h=1','2','1','1-x'),('x=3 and h=2','3','2','f-2'),('x=3 and h=3','4','4','f-2'),('x=3 and h>=4','2*h-2','2*h-4','f-2'),('x=4 and h=2','3','2','f-3'),('x=4 and h>=3','2*h-2','2*h-2','f-3'),('x>=5 and h>=2','2*h-1','2*h-2','f-4')],
   'odd-boundary':[('h<=3','h+2','2*h','x'),('h>=4 and x>=f-4','2*h-1','2*h-2','x'),('h>=4 and x<f-4','2*h-1','2*h-2','f-4')],
   'near-center negative':[('h<=2 or (h=3 and x<=3)','h','6*h+2','-3*x-1'),('h>=3 and x>=4','2*h-2','4*h+4','-2*x-5'),('h>=4 and x<=3','2*h-3','4*h+6','-3*x-1')],
   'f3 midpoint':[('h=1','1','2','2'),('h=2','2','6','2'),('h>=3','2*h-2','6*h-8','2')]}
  rows=table[label]
 return st(p,sdims,[conj(dom,valid,guard,f'j=({j})',f'q=({q})+{t}',f'r=({v})+{-t}*f') for guard,j,q,v in rows for t in range(-4,5)])

def variable(args,recurrence=True):
 name,dom,Mq,Mr,gq,gr,rows=args;p='[h,f,x]';m=f'({Mq[0]}*h+{Mq[1]})';r0=f'({Mr})'
 valid=conj('q>=0','0<=r<f',disj(f'q<{m}',conj(f'q={m}',f'r<{r0}')))
 sdims='[j,q,r]';rdims='[q,r]'; J='10*h+10*f+20'
 assert_empty(st(p,'[]',[conj(dom,disj('f<=0',f'{m}<=0',f'{r0}<0',f'{r0}>=f',f'({gq})<1',f'({gr})<0',f'({gr})>=f',conj(f'({gq})=1',f'({gr})=0'),f'({gq})>{m}',conj(f'({gq})={m}',f'({gr})>={r0}')))]),(name,'modulus validity'))
 clauses=[]
 for Q,L,U,C0 in rows:
  for t in range(-4,5):
   z=conj(f'q=({Q})+{t}',f'({L})<=v<=({U})',f'r=v+{-t}*f',C0)
   clauses.append(conj(dom,'j>=0',valid,f'exists (i,v : {z})'))
 S=co(st(p,sdims,clauses))
 after=disj('j>=1',conj('j=0',disj(f'q>({gq})',conj(f'q=({gq})',f'r>({gr})'))))
 seeds=disj(conj('q=1','r=0'),conj(f'q=({gq})',f'r=({gr})'))
 distinct=disj('j1<j2',conj('j1=j2','q1<q2'),conj('j1=j2','q1=q2','r1<r2'))
 sm=[];sh=[]
 for c in (0,1):
  for t in (-1,0,1):
   sm.append('[j1,q1,r1,j2,q2,r2] -> [j,q,r] : '+conj(distinct,f'j=j1+j2+{c}',f'q=q1+q2-{c}*{m}+{t}',f'r=r1+r2-{c}*{r0}+{-t}*f',valid))
   sh.append('[q1,r1,q2,r2] -> [q,r] : '+conj(f'q=q2-q1+{c}*{m}+{t}',f'r=r2-r1+{c}*{r0}+{-t}*f',valid))
 prove(p,dom,sdims,rdims,valid,after,seeds,S,sm,J,f'[j,q,r] -> [q,r] : j={J}','[q,r] -> [j,q,r] : j>=0',sh,'q=0 and r=0',name,recurrence)

def fixed(args,recurrence=True):
 name,f,G,D,A,B,H,J=args;p='[h]';dom=f'h>={H}';m=f'({A}*h+{B})';g=f'({G}*h+{D})';K=2*f
 valid=f'0<=r<{m}'
 assert_empty(st(p,'[]',[conj(dom,disj(f'{m}<=0',f'{g}<={f}',f'{g}>={m}'))]),(name,'fixed validity'))
 clauses=[]
 for j,k,a,c,b,d in fixed_table(f,G,D,A,B,H,J):
  clauses.append(conj(dom,'j>=0',valid,f'j={j}' if j<J else f'j>={J}',f'exists (u : r={K}*u+{k} and {a}*h+{c}<=u<={b}*h+{d})'))
 S=co(st(p,'[j,r]',clauses))
 after=disj('j>=1',conj('j=0',f'r>{g}'));seeds=disj(f'r={f}',f'r={g}')
 sm=['[j1,r1,j2,r2] -> [j,r] : '+conj(disj('j1<j2',conj('j1=j2','r1<r2')),f'j=j1+j2+{c}',f'r=r1+r2-{c}*{m}',valid) for c in (0,1)]
 sh=['[r1,r2] -> [r] : '+conj(f'r=r2-r1+{c}*{m}',valid) for c in (0,1)]
 prove(p,dom,'[j,r]','[r]',valid,after,seeds,S,sm,str(J),f'[j,r] -> [r] : j={J}','[r] -> [j,r] : j>=0',sh,'r=0',name,recurrence)

def finite_cases():
 for f,g,p,t in small.EXCEPTIONS:
  pref=naive(f,g,t+p); assert pref==small.greedy(f,g,t+p)
  R={n%p for n in range(t,t+p) if pref[n]}; F={n for n in range(t) if pref[n]}
  # Build two-sumset as finite exceptions + residue-specific first ray heads.
  rays={r:min(n for n in range(t,t+p) if n%p==r) for r in R};heads={}
  def ray(a):heads[a%p]=min(a,heads.get(a%p,a))
  vals=sorted(F);finite={a+b for i,a in enumerate(vals) for b in vals[i+1:]}
  for a in F:
   for b in rays.values():ray(a+b)
  v=sorted(rays.values())
  for i,a in enumerate(v):
   ray(2*a+p)
   for b in v[i+1:]:ray(a+b)
  S=lambda n:n in F if n<t else n%p in R
  T=lambda n:n in finite or n>=heads.get(n%p,10**18)
  cutoff=max([g+1,t,0]+[v+1 for v in finite]+list(heads.values()))
  assert {n for n in range(g+1) if S(n)}=={f,g}
  assert all(S(n)!=T(n) for n in range(g+1,cutoff+p))
  shifts=[d for d in range(p) if {(r+d)%p for r in R}==R]
  least=shifts[1] if len(shifts)>1 else p
  onset=max([-1]+[n for n in range(t) if S(n)!=(n%p in R)])+1
  gaps=sum(S(n) for n in range(onset));lp=sum(n in R for n in range(least))
  print('FINITE',f,g,'least',least,'onset',onset,'gap_period',lp,'gap_preperiod',gaps,flush=True)

if __name__=='__main__':
 coverage()
 if len(sys.argv)==1: names=range(len(V)+len(small.CASES))
 else:names=[int(x) for x in sys.argv[1:] if x!='--tail-only']
 for i in names:
  print('CASE',i,flush=True)
  if i<len(V):variable(V[i], '--tail-only' not in sys.argv)
  else:fixed(small.CASES[i-len(V)], '--tail-only' not in sys.argv)
 finite_cases()
 lib.isl_ctx_free(ctx)
