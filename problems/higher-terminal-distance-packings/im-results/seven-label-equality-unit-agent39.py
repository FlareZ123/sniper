#!/usr/bin/env python3
import argparse,itertools,sys
p=argparse.ArgumentParser(description="Generate one exact seven-distinct-label equality obstruction.")
p.add_argument('--c',type=int,required=True,choices=range(1,26));p.add_argument('--timeout',type=int,default=20000)
a=p.parse_args();N=7;V=tuple(range(N));weights=[1]*N
a.double=-1;a.unbounded=True;a.fixed_M=0;a.triple_rays=False;a.mode='full';a.no_model=True
out=['(set-logic QF_LIA)',f'(set-option :timeout {a.timeout})','(set-option :produce-models true)']
def add(s):out.append('(assert '+s+')')
def decl(v):out.append('(declare-const '+v+' Int)');return v
def sm(*args):
 args=[str(x) for x in args if str(x)!='0'];return '0' if not args else args[0] if len(args)==1 else '(+ '+' '.join(args)+')'
def sub(x,y):return f'(- {x} {y})'
def mul(k,x):return x if k==1 else f'(* {k} {x})'
def OR(xs):
 xs=list(xs);return 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def AND(xs):
 xs=list(xs);return 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def le(x,y):return f'(<= {x} {y})'
def ge(x,y):return f'(>= {x} {y})'
def lt(x,y):return f'(< {x} {y})'
def eq(x,y):return f'(= {x} {y})'
def q(i,j):return '0' if i==j else f'q{min(i,j)}{max(i,j)}'
def f(i,j,k):return f'f{i}_{min(j,k)}{max(j,k)}'
def T(i,S):return '0' if len(S)<=1 else f't{i}_'+''.join(map(str,S))
M=decl('M'); c=decl('c');add(ge(M,1));add(ge(c,1));add(ge(sub(M,c),1))
if not a.unbounded:
 add(le(M,a.max_M));add(le(c,19));add(le(M,sm(mul(42,c),25)))
if a.c:add(eq(c,a.c))
if a.fixed_M:add(eq(M,a.fixed_M))
for i,j in itertools.combinations(V,2):
 x=decl(q(i,j));add(ge(x,1));add(le(x,sub(M,c)))
add(eq(q(0,1),sub(M,c)))
# Symmetry among vertices other than max-pair endpoints and doubled vertex.
rest=[i for i in V if i not in (0,1,a.double)]
for i,j in zip(rest,rest[1:]): add(OR([lt(q(0,i),q(0,j)),AND([eq(q(0,i),q(0,j)),le(q(1,i),q(1,j))])]))
if a.double not in (0,1):add(le(sm(*(q(0,i) for i in V if i>1)),sm(*(q(1,i) for i in V if i>1))))
for i,j,k in itertools.combinations(V,3):
 xs=[q(i,j),q(i,k),q(j,k)];add(le(sm(*xs),mul(2,M)))
 for t in range(3):add(le(xs[t],sm(1,*(xs[s] for s in range(3) if s!=t))))
full=sm(*(mul(weights[i]*weights[j],q(i,j)) for i,j in itertools.combinations(V,2)))
add(ge(full,mul(12,M)))
# Exact 5-label deficit bounds and six-label constraints (including duplicate).
labels=tuple(i for i in V for _ in range(weights[i]))
for I in itertools.combinations(range(7),5):
 S=[labels[i] for i in I]; F=sm(*(q(i,j) for i,j in itertools.combinations(S,2)))
 delta=sub(mul(6,M),F);add(ge(delta,1));add(le(c,sm(mul(6,delta),1)))
 # Stronger: max pair in subset must itself satisfy stability.
 add(OR(ge(q(i,j),sub(M,sm(mul(6,delta),1))) for i,j in itertools.combinations(S,2)))
for I in itertools.combinations(range(7),6):
 S=[labels[i] for i in I];F=sm(*(q(i,j) for i,j in itertools.combinations(S,2)));add(le(F,sub(mul(9,M),2)))
# Every pair of labels, including the double, must fail exact pair peeling.
# P >= 6M+1+delta; implied by five-label deficits, but useful directly.
for a0,b0 in itertools.combinations(range(7),2):
 i,j=labels[a0],labels[b0];rest=[labels[t] for t in range(7) if t not in (a0,b0)]
 add(ge(sm(q(i,j),*(q(i,k) for k in rest),*(q(j,k) for k in rest)),sm(mul(6,M),1)))
# Pair-based radial counts and two-root geodesic obstruction.
for i,j in itertools.combinations(V,2):
 d=sub(M,q(i,j)); R=[v for v in V if v not in (i,j)]; caps={}
 for v in R:
  E=sub(sm(q(i,v),q(j,v)),q(i,j)); cap=decl(f'p{i}{j}_{v}');caps[v]=cap
  add(ge(cap,0));add(le(cap,d));add(OR([AND([eq(cap,0),le(E,1)]),AND([ge(cap,1),le(mul(2,cap),E),le(E,sm(mul(2,cap),1))])]))
 for v,w in itertools.combinations(R,2):
  add(OR([le(sm(caps[v],caps[w]),d),lt(q(v,w),d)]))
 if a.triple_rays:
  t=sm(d,1)
  for v,w,z in itertools.combinations(R,3):
   vs=(v,w,z); lower=[]
   for vv in vs:
    ww,zz=[x for x in vs if x!=vv];ll=decl(f'l{i}{j}_{v}{w}{z}_{vv}'); val=sub(d,q(ww,zz));add(OR([AND([eq(ll,1),le(val,1)]),AND([eq(ll,val),ge(val,1)])]));lower.append(ll)
   add(OR([lt(sm(*(caps[vv] for vv in vs)),t),*(lt(caps[vv],ll) for vv,ll in zip(vs,lower)),ge(sm(*lower),sm(t,1))]))
# Universal rectangle inequality with additional residue slack when both diagonal inequalities apply.
for quad in itertools.combinations(V,4):
 a0,b0,c0,d0=quad
 for (i,v),(j,w) in [((a0,b0),(c0,d0)),((a0,c0),(b0,d0)),((a0,d0),(b0,c0))]:
  left=sm(q(i,v),q(j,w)); d1=sub(mul(2,M),sm(q(v,j),q(i,w)));d2=sub(mul(2,M),sm(q(i,j),q(v,w)))
  cond1=ge(sm(q(i,j),q(v,w)),M);cond2=ge(sm(q(v,j),q(i,w)),M)
  add(OR([f'(not {cond1})',le(left,sm(d1,2))]));add(OR([f'(not {cond2})',le(left,sm(d2,2))]));add(OR([f'(not {cond1})',f'(not {cond2})',le(left,sm(d1,1)),le(left,sm(d2,1))]))
# Balanced cluster exclusion: no 4+3 partition with all cross q>=ceil(M/2).
# no cluster exclusion
# Root count via exact max spanning tree weight subset DP.
if a.mode!='relax':
 for i in V:
  R=tuple(v for v in V if v!=i)
  for j,k in itertools.combinations(R,2):
   g=decl(f(i,j,k)); h=sub(sm(q(i,j),q(i,k)),q(j,k));add(le(mul(2,g),h));add(le(h,sm(mul(2,g),1)))
  for sz in range(2,len(R)+1):
   for S in itertools.combinations(R,sz):
    z=decl(T(i,S));vals=[]
    for v in S[1:]:
     P=tuple(k for k in S if k!=v)
     for w in P: vals.append(sm(T(i,P),f(i,v,w)))
    # z<=maximum, and if full mode z>=each candidate.
    add(OR(le(z,val) for val in vals))
    if a.mode=='full':
     for val in vals:add(ge(z,val))
    add(ge(z,sub(sm(*(q(i,v) for v in S)),M)))
  if a.mode=='full':
   # For six distinct nonroot labels use full rooted count equality; for a duplicated root or other label,
   # duplication adds zero to C, so equality still follows from seven-label centroid bound.
   z=T(i,R); add(eq(z,sub(sm(*(q(i,v) for v in R)),M)))
   if N==7:
    # Every possible maximum-tree leaf must have u=0. f<h_v is prohibited if the leaf extension is optimal.
    for v in R:
     P=tuple(k for k in R if k!=v)
     for w in P:
      add(OR([ge(f(i,v,w),q(i,v)),lt(sm(T(i,P),f(i,v,w)),z)]))
# Model output.
out.append('(check-sat)')
if not a.no_model:out.append('(get-value (M c '+' '.join(q(i,j) for i,j in itertools.combinations(V,2))+'))')
print('\n'.join(out))
