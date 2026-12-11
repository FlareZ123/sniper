#!/usr/bin/env python3
"""Necessary marked rank model for odd two-repeated four-primary layers.
Requires Python3 and libz3; compressed ranks b,c retain witnesses, not exponents.
"""
import argparse,ctypes,ctypes.util,itertools as it,time, functools

def solve(smt,names=None):
 z=ctypes.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
 z.Z3_mk_config.restype=ctypes.c_void_p
 z.Z3_mk_context.argtypes=[ctypes.c_void_p];z.Z3_mk_context.restype=ctypes.c_void_p
 z.Z3_del_context.argtypes=[ctypes.c_void_p];z.Z3_del_config.argtypes=[ctypes.c_void_p]
 z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p];z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
 c=z.Z3_mk_config();ctx=z.Z3_mk_context(c);z.Z3_del_config(c)
 try:
  ans=z.Z3_eval_smtlib2_string(ctx,smt.encode()).decode()
  if names and ans.strip()=='sat':
   print(z.Z3_eval_smtlib2_string(ctx,('(get-value ('+' '.join(names)+'))').encode()).decode(),flush=True)
  return ans
 finally:z.Z3_del_context(ctx)
def And(*xs):
 xs=[x for x in xs if x!='true'];return 'false' if 'false' in xs else 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def Or(*xs):
 xs=[x for x in xs if x!='false'];return 'true' if 'true' in xs else 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def Not(x):return f'(not {x})'
def Imp(a,b):return f'(=> {a} {b})'
def Eq(a,b):return f'(= {a} {b})'
def Ne(a,b):return Not(Eq(a,b))
def Ite(a,b,c):return f'(ite {a} {b} {c})'
def Pair(a,b,c,d):return Or(And(Eq(a,c),Eq(b,d)),And(Eq(a,d),Eq(b,c)))
def targets(a,b):return it.product(*(range(x+1) if x==y else [max(x,y)] for x,y in zip(a,b)))
@functools.lru_cache(None)
def words(d):
 """Minimal support sets, loose=necessary, robust=guaranteed for actual zeros."""
 req={(kind,t,z,k):set() for kind in range(2) for t in range(16) for z in range(4) if not t&z for k in range(d+1)}
 for k in range(d+1):
  for w in it.combinations_with_replacement(range(15),k):
   c=[sum((m>>i)&1 for m in w) for i in range(4)]
   bits=sum(1<<m for m in set(w));paired=all(w.count(m)>=2 for m in set(w))
   for t in range(16):
    if all(c[i]>0 if (t>>i)&1 else c[i]!=1 for i in range(4)):
     for z in range(4):
      if z&t:continue
      req[0,t,z,k].add(bits)
      if all((t>>i)&1 or c[i]>=2 or (z>>i)&1 and c[i]==0 and paired for i in range(2)):
       req[1,t,z,k].add(bits)
 for kind,t,z,k in list(req):
  if k: req[kind,t,z,k].update(req[kind,t,z,k-1])
 for key,vals in req.items():
  keep=[]
  for v in sorted(vals,key=lambda x:(x.bit_count(),x)):
   if not any(w&v==w for w in keep):keep.append(v)
  req[key]=[tuple(m for m in range(15) if (v>>m)&1) for v in keep]
 return req

def build(b,c,d,timeout=30000,virtual=True,products=True,axis_types='??',slab=True,exact_trace=False,strengthened=False):
 exps=(b,c,1,1);z=(0,0,0,0);cells=list(it.product(*(range(e+1) for e in exps)));nz=cells[1:];idx={x:i for i,x in enumerate(cells)}
 mask=lambda x:sum(1<<i for i in range(4) if x[i]==exps[i]);axis=lambda i,j:tuple(j if k==i else 0 for k in range(4));ua=[axis(i,exps[i]) for i in range(4)]
 wd=4;tw=5;B=lambda j:f'(_ bv{j} {wd})';Le=lambda x,y:f'(bvule {x} {y})';Lt=lambda x,y:f'(bvult {x} {y})';Add=lambda x,j:f'(bvadd {x} {B(j)})';Sum=lambda x,y:f'(bvadd {x} {y})'
 lines=['(set-logic QF_BV)',f'(set-option :timeout {timeout})','(set-option :produce-models true)']
 def decl(n,w=wd):lines.append(f'(declare-fun {n} () (_ BitVec {w}))');return n
 def boolean(n):lines.append(f'(declare-fun {n} () Bool)');return n
 def df(n,e,s=None):lines.append(f'(define-fun {n} () {s or f"(_ BitVec {wd})"} {e})');return n
 def ass(x):lines.append('(assert '+x+')')
 sigma=decl('sigma');ass(Or(Eq(sigma,B(1)),Eq(sigma,B(2))))
 X={};Y={};L={};H={};PL={};PR={};F={};D={};M={};masks={};act={}
 def state(m,name,t,active='true'):
  x=decl('x'+name);y=decl('y'+name);h=decl('h'+name);X[m]=x;Y[m]=y;H[m]=h;masks[m]=t;act[m]=active
  l=df('l'+name,Ite(Le(x,y),x,y));L[m]=l
  ass(And(Le(B(1),x),Le(x,B(d)),Le(B(1),y),Le(y,B(d)),Le(h,B(d))))
  ass(Imp(Eq(x,y),And(Le(x,h),Le(h,Add(x,1 if t else 2)))))
  if not t:ass(Imp(And(Eq(x,y),Eq(sigma,B(1))),Le(h,Add(x,1))))
  ass(Imp(Lt(x,y),Eq(h,y)));ass(Imp(Lt(y,x),Eq(h,x)))
  PL[m]=df('pl'+name,Ite(Lt(x,y),x,h));PR[m]=df('pr'+name,Ite(Lt(y,x),y,h))
  F[m]=df('first'+name,Eq(l,B(1)),'Bool');D[m]=df('diag'+name,Or(Ne(x,y),Eq(l,h)),'Bool');M[m]=df('mix'+name,And(Eq(x,y),Lt(l,h)),'Bool')
  # Analytic two-repeated gap-two theorem.
  if strengthened:ass(Imp(And(M[m],Eq(h,Add(l,2))),Le(l,B(2))))
 for m in nz:state(m,str(idx[m]),mask(m))
 ass(Not(F[tuple(exps)]))
 # Select the compressed ranks minimally: zero, top, one terminal
 # coordinate, and (if needed) one non-scalar axis witness.
 terminals=[]
 for m in nz:
  cond=[Eq(H[m],B(d))]
  for i in range(2):
   e=exps[i];at=ua[i];scalar=Eq(L[at],H[at])
   if e==2 and m[i]!=1:cond.append(scalar)
   if e==3:
    if m[i] not in (1,2):cond=['false'];break
    other=axis(i,3-m[i]);cond.extend((scalar,Ne(L[other],H[other])))
  terminals.append(And(*cond))
 ass(Or(*terminals))
 for i in range(4):
  for j in range(1,exps[i]+1):
   v=axis(i,j);ass(And(Le(X[v],B(2)),Le(Y[v],B(2)),Le(H[v],B(3))))
  ass(Or(*(Ne(L[axis(i,j)],H[axis(i,j)]) for j in range(1,exps[i]+1))))
 for i,t in enumerate(axis_types):
  if t!='?':
   v=ua[i];xx,yy,hh={'A':(2,2,3),'C':(2,2,2),'M':(1,1,2),'L':(1,2,2),'R':(2,1,2),'S':(1,1,1)}[t]
   ass(And(Eq(X[v],B(xx)),Eq(Y[v],B(yy)),Eq(H[v],B(hh))))
 pure=[[boolean(f'P{s}_{t}') for t in range(15)] for s in range(2)];mix=[boolean(f'M_{t}') for t in range(15)]
 proj=[[df(f'F{s}_{t}',Or(pure[s][t],mix[t]),'Bool') for t in range(15)] for s in range(2)]
 # A global flag records an actual nonzero frequency, never the origin.
 for s in range(2):
  for i in range(4):ass(Or(*(proj[s][t] for t in range(15) if t>>i&1)))
 # At both repeated top ranks, thin coordinates determine a unique orbit.
 for t in range(15):
  if t&3==3:
   m=tuple(exps[i] if t>>i&1 else 0 for i in range(4))
   for s,p in enumerate((PL,PR)):ass(Eq(pure[s][t],Eq(p[m],B(1))))
   ass(Eq(mix[t],And(F[m],M[m])))
 # Each first witness has a full virtual low/top rank square. A low
 # rank's location is even for a retained rank, odd for an omitted interval.
 # The unknown actual rank is shared throughout the group.
 vedges=[];groups=[];vary={};pair_witnesses={};zero_tests={};gpos={};first_witnesses=[]
 def group(name,fixed,active):
  pos={i:decl(f'loc{name}_{i}') for i in range(2) if not fixed>>i&1}
  for i,q in pos.items():ass(Lt(q,B(2*exps[i])))
  g={}
  for t in range(16):
   if t&fixed!=fixed:continue
   if t&3==3:g[t]=tuple(exps[i] if t>>i&1 else 0 for i in range(4));continue
   m=('g',name,t);g[t]=m
   nzcond=Or(*(Ne(q,B(0)) for q in pos.values())) if not t else 'true'
   on=And(active,nzcond);state(m,name+'_'+str(t),t,on);gpos[m]=pos
   zero_tests[m]={i:Eq(q,B(0)) for i,q in pos.items() if not t>>i&1}
   # If the actual lower rank(s) are retained, identify the block exactly.
   for u in nz:
    if mask(u)!=t:continue
    cond=And(on,*(Eq(pos[i],B(2*u[i])) for i in pos if not t>>i&1))
    ass(Imp(cond,And(Eq(X[m],X[u]),Eq(Y[m],Y[u]),Eq(H[m],H[u]))))
  for i in range(4):
   if fixed>>i&1:continue
   for t in g:
    if t>>i&1:continue
    u,v=g[t],g[t|1<<i];vedges.append((i,u,v,And(active,act[u],act[v])))
  groups.append((g,active));return g
 if virtual:
  for t in range(15):
   if t&3==3:continue
   for ty,flag in enumerate((pure[0][t],pure[1][t],mix[t])):
    g=group(f'v{t}_{ty}',t&3,flag);m=g[t]
    w=(Eq(PL[m],B(1)),Eq(PR[m],B(1)),And(F[m],M[m]))[ty]
    ass(Imp(flag,And(act[m],w)));first_witnesses.append((t,ty,m,flag))
  if slab:
   for i in range(4):
    for j in range(4):
     if i==j:continue
     flag=boolean(f'vary{i}_{j}');vary[i,j]=flag
     g=group(f'w{i}_{j}',1<<i if i<2 else 0,flag)
     pair_witnesses[i,j]=[(g[t],g[t|1<<j]) for t in g if t>>i&1 and not t>>j&1]
    ass(Or(*(vary[i,j] for j in range(4) if j!=i)))
 # Global projection / marked pure bounds, using exact count test at both repeated tops.
 req=words(d);reach={};preach={}
 for s in range(2):
  for t in range(16):
   for zz in range(4):
    if zz&t:continue
    for k in range(1,d+1):
     for kind in range(2):
      reqs=req[kind,t,zz,k]
      reach[s,kind,t,zz,k]=df(f'R{s}_{kind}_{t}_{zz}_{k}',Or(*(And(*(proj[s][m] for m in w)) for w in reqs)),'Bool')
     pre=Or(*(And(*(proj[s][m] for m in w),Or(*(pure[s][m] for m in w))) for w in req[1,t,zz,k]))
     preach[s,t,zz,k]=df(f'Q{s}_{t}_{zz}_{k}',pre,'Bool')
 for m,t in masks.items():
  active=act[m]
  if t==15:ass(Imp(active,Not(F[m])))
  else:
   for s,(g,p) in enumerate(((X,PL),(Y,PR))):
    ass(Imp(And(active,Eq(g[m],B(1))),proj[s][t]));ass(Imp(And(active,Eq(p[m],B(1))),pure[s][t]))
   ass(Imp(And(active,F[m],M[m]),mix[t]))
  if m in idx:zzopts=[(sum(1<<i for i in range(2) if m[i]==0),'true')]
  else:
   zzopts=[]
   for zz in range(4):
    if zz&t:continue
    test=And(*(cond if zz>>i&1 else Not(cond) for i,cond in zero_tests[m].items()))
    zzopts.append((zz,test))
  for s,(g,p) in enumerate(((X,PL),(Y,PR))):
   for k in range(1,d):
    ass(Imp(And(active,Le(g[m],B(k))),reach[s,0,t,0,k]))
    for zz,zc in zzopts:
     ass(Imp(And(active,zc,reach[s,1,t,zz,k]),And(Le(g[m],B(k)),Le(p[m],B(k+1)))))
     ass(Imp(And(active,zc,preach[s,t,zz,k]),Le(p[m],B(k))))
 # The independent exact robust-shortest terminal certificate excludes
 # M_(d-1) wherever a robust <=d-1 word exists on either sheet.
 def term(m):return And(M[m],Eq(L[m],B(d-1)),Eq(H[m],B(d)))
 for m,t in masks.items():
  # Exact actual-shortest-word theorem: no repeated unit factor.
  if strengthened and t&3:ass(Imp(act[m],Not(term(m))))
  for side in range(2):
   ass(Imp(And(act[m],term(m)),Not(reach[side,1,t,0,d-1])))
 # If all ranks of a relevant mask are retained (both top), same flags and exact word test are already imposed.
 # A pure unit-containing witness purifies every rank of its axis by grade 2.
 for s,p in enumerate((PL,PR)):
  for i in range(4):
   cond=Or(*(pure[s][t] for t in range(15) if t>>i&1))
   for j in range(1,exps[i]+1):ass(Imp(cond,Le(p[axis(i,j)],B(2))))
 # First-orbit rank thresholds for deficient axis blocks.
 for i in range(4):
  for j in range(1,exps[i]+1):
   v=axis(i,j);deficient=Eq(H[v],B(3))
   for m in nz:
    if m[i]>=j:ass(Imp(And(deficient,F[m]),M[m]))
 # Multiplication on all retained real ranks. No constraints on omitted sums.
 if products:
  for a,u in enumerate(nz):
   for v in nz[a:]:
    for m in targets(u,v):
     if m==z:continue
     for g,p in ((X,PL),(Y,PR)):
      if m!=u and m!=v:ass(Le(g[m],Sum(g[u],g[v])))
      if m!=u:ass(Le(p[m],Sum(p[u],g[v])))
      if m!=v and u!=v:ass(Le(p[m],Sum(g[u],p[v])))
      if strengthened and masks[u]&3:ass(Imp(And(term(m),Eq(g[u],B(1))),Le(B(d-1),g[v])))
      if strengthened and masks[v]&3:ass(Imp(And(term(m),Eq(g[v],B(1))),Le(B(d-1),g[u])))
 # Rank-sensitive one-letter edges from each actual first witness,
 # including witnesses at omitted ranks. Only exact even codes can
 # equal a retained rank; odd codes are intervals, not numeric ranks.
 if virtual and products:
  for t,ty,m,flag in first_witnesses:
   pos=gpos[m]
   for k,a in enumerate(nz):
    for b0 in nz[k+1:]:
     tests=[];ok=True
     for i in range(4):
      x,y=2*a[i],2*b0[i]
      if i>=2 or t>>i&1:
       w=2*exps[i] if t>>i&1 else 0
       if not (y==max(x,w) if x!=w else y<=x):ok=False;break
      else:
       vs=[w for w in range(2*exps[i]) if (y==max(x,w) if x!=w else y<=x)]
       if not vs:ok=False;break
       if len(vs)!=2*exps[i]:tests.append(Or(*(Eq(pos[i],B(w)) for w in vs)))
     if not ok:continue
     cond=And(flag,*tests)
     for side in ((0,1) if ty==2 else (ty,)):
      g,p=((X,PL),(Y,PR))[side]
      ass(Imp(cond,And(Le(g[a],Add(g[b0],1)),Le(g[b0],Add(g[a],1)),Le(p[a],Add(p[b0],1)),Le(p[b0],Add(p[a],1)))))
      if ty!=2:ass(Imp(cond,And(Le(p[a],Add(g[b0],1)),Le(p[b0],Add(g[a],1)))))
      if strengthened and t:ass(Imp(cond,And(Le(p[a],Add(g[b0],2)),Le(p[b0],Add(g[a],2)))))
      if strengthened and t&3:ass(Imp(cond,And(Imp(term(a),Le(B(d-1),g[b0])),Imp(term(b0),Le(B(d-1),g[a])))))
 # Only first-flag witness products, not arbitrary virtual products.
 if virtual and products:
  binary={t:tuple(exps[i] if t>>i&1 else 0 for i in range(4)) for t in range(1,16)}
  def prod(u,v,w,active):
   if u==w or v==w:return
   for g,p in ((X,PL),(Y,PR)):
    ass(Imp(active,And(Le(g[w],Sum(g[u],g[v])),Le(p[w],Sum(p[u],g[v])),Le(p[w],Sum(g[u],p[v])))))
  for g,active in groups:
   # For each group, all real axis products (a first flag is enough to
   # realize stronger one-letter bounds). Self-products hit the binary cube.
   for a,u in g.items():
    for t,w in binary.items():
     if t&~a:continue
     prod(u,u,w,And(active,act[u],F[u]))
    for b,v in binary.items():
     if b.bit_count()!=1:continue
     cond=And(active,act[u])
     for t,w in g.items():
      if (a^b)&~t or t&~(a|b):continue
      prod(u,v,w,And(cond,act[w]))
 # Downward rank change of one coordinate costs <=1 by duplicating its unique maximum letter, if needed.
 for m in nz:
  for i in range(2):
   for j in range(m[i]):
    v=tuple(j if k==i else m[k] for k in range(4))
    if v!=z:
     for g in (X,Y):ass(Le(g[v],Add(g[m],1)))
 # Residue partitions on principal and nonprincipal grades, canonical class names.
 fs=[];rl=[];rh=[];rx=[];ry=[]
 for i in range(4):
  f=[decl(f'f{i}_{j}') for j in range(d+1)];fs.append(f);ass(Eq(f[0],B(0)))
  for j in range(1,d+1):
   ass(Le(f[j],B(j)))
   for k in range(j):ass(Imp(Eq(f[j],B(k)),Eq(f[k],B(k))))
  def lookup(g):
   s=f[d]
   for j in range(d-1,-1,-1):s=Ite(Eq(g,B(j)),f[j],s)
   return s
  lo={z:f[0]};hi={z:df(f'rs{i}',lookup(sigma))};left={};right={}
  for m in masks:
   k=X[m][1:];lo[m]=df(f'rl{i}_{k}',lookup(L[m]));hi[m]=df(f'rh{i}_{k}',lookup(H[m]));left[m]=df(f'rx{i}_{k}',lookup(X[m]));right[m]=df(f'ry{i}_{k}',lookup(Y[m]))
  rl.append(lo);rh.append(hi);rx.append(left);ry.append(right)
  for m in cells:
   if m[i]:continue
   fib=[tuple(j if k==i else m[k] for k in range(4)) for j in range(exps[i]+1)]
   for v in fib[1:]:ass(Pair(lo[m],hi[m],lo[v],hi[v]))
   for u,v in it.combinations([t for t in fib if t!=z],2):ass(Imp(And(D[u],D[v]),And(Eq(left[u],left[v]),Eq(right[u],right[v]))))
  for j in range(1,exps[i]+1):
   v=axis(i,j);ass(Imp(D[v],Eq(left[v],right[v])))
  for ii,u,v,flag in vedges:
   if ii==i:
    ass(Imp(flag,Pair(lo[u],hi[u],lo[v],hi[v])))
    ass(Imp(And(flag,D[u],D[v]),And(Eq(left[u],left[v]),Eq(right[u],right[v]))))
 # If the unit slab varies in direction j, its witness can compare a
 # nonunit j-rank to the unit rank; if no variation, actual traces agree.
 for (i,j),flag in vary.items():
  ps=pair_witnesses[i,j]
  ass(Imp(flag,Or(*(Not(Pair(rl[i][u],rh[i][u],rl[i][v],rh[i][v])) for u,v in ps))))
 # Exact trace colors: equalities imply distinct label restrictions.
 prs=[(x,y) for x in range(1,d+1) for y in range(x,d+1)];tc={p:decl(f't{p[0]}_{p[1]}',tw) for p in prs}
 for u,v in it.combinations(prs,2):
  if set(u)&set(v) or u[0]==u[1] and v[0]==v[1]:ass(Ne(tc[u],tc[v]))
 tm={}
 for m in masks:
  t=tc[prs[-1]]
  for x,y in reversed(prs[:-1]):t=Ite(And(Eq(L[m],B(x)),Eq(H[m],B(y))),tc[x,y],t)
  tm[m]=df('trace'+X[m][1:],t,f'(_ BitVec {tw})')
 coarsens={}
 for i in range(4):
  for j in range(4):
   if i==j:continue
   coarsens[i,j]=df(f'coarse{i}_{j}',And(*(Imp(Eq(fs[j][u],fs[j][v]),Eq(fs[i][u],fs[i][v])) for u,v in it.combinations(range(1,d+1),2))),'Bool')
   edges=[(m,tuple(k if z==j else m[z] for z in range(4))) for m in nz if m[i]==exps[i] and not m[j] for k in range(1,exps[j]+1)]
   ass(Imp(coarsens[i,j],And(*(Eq(tm[u],tm[v]) for u,v in edges))))
   for jj,u,v,flag in vedges:
    if jj==j and masks[u]>>i&1:ass(Imp(And(coarsens[i,j],flag),Eq(tm[u],tm[v])))
  ass(Or(*(Not(coarsens[i,j]) for j in range(4) if j!=i)))
 # A false global variation flag is a mathematical condition on the
 # whole real slab, not an inference from its retained sample.
 for (i,j),flag in vary.items():
  edges=[(m,tuple(k if z==j else m[z] for z in range(4))) for m in nz if m[i]==exps[i] and not m[j] for k in range(1,exps[j]+1)]
  for u,v in edges:ass(Imp(Not(flag),And(Pair(rl[i][u],rh[i][u],rl[i][v],rh[i][v]),Eq(tm[u],tm[v]))))
  for jj,u,v,on in vedges:
   if jj==j and masks[u]>>i&1:ass(Imp(And(Not(flag),on),And(Pair(rl[i][u],rh[i][u],rl[i][v],rh[i][v]),Eq(tm[u],tm[v]))))
 names=[sigma]+[X[m] for m in nz]+[Y[m] for m in nz]+[H[m] for m in nz]+[f for p in fs for f in p]+[f for p in pure for f in p]+mix+[X[m] for m in masks if m not in idx]+[Y[m] for m in masks if m not in idx]+[H[m] for m in masks if m not in idx]+list(vary.values())+[q for pp in gpos.values() for q in pp.values()]
 return '\n'.join(lines+['(check-sat)'])+'\n',names

def main():
 ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('b',type=int);ap.add_argument('c',type=int);ap.add_argument('d',type=int);ap.add_argument('--timeout',type=int,default=30000);ap.add_argument('--axes',default='??');ap.add_argument('--novirtual',action='store_true');ap.add_argument('--noproducts',action='store_true');ap.add_argument('--model',action='store_true');ap.add_argument('--dump');ap.add_argument('--strengthened',action='store_true');args=ap.parse_args()
 t=time.monotonic();s,names=build(args.b,args.c,args.d,args.timeout,not args.novirtual,not args.noproducts,args.axes,strengthened=args.strengthened)
 if args.dump:open(args.dump,'w').write(s)
 print('SMT bytes',len(s),'build',round(time.monotonic()-t,3),flush=True)
 ans=solve(s,names if args.model else None).strip();print(args.b,args.c,args.d,args.axes,ans,'seconds',round(time.monotonic()-t,3),flush=True)
if __name__=='__main__':main()
