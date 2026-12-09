#!/usr/bin/env python3
import argparse, itertools as it, concurrent.futures, time, sys, os
# Reuse the checked seven/eight-label SMT formatter and solver.
# Default nine-label run covers only support at most seven (indices 0..13).
# Equality mode: --r 7 --min-support 2 --equality --strict-through 5 0 ... 26.
# The all-unit case is checked separately by seven-label-equality-unit-agent39.py.
from pathlib import Path
ns={'__name__':'notmain'};exec(Path(__file__).with_name('seven-eight-packing-certificate-agent39.py').read_text(),ns)
add,sub,mul,le,lt,ge,eq,OR,AND,neg,q,solve=[ns[x] for x in ('add','sub','mul','le','lt','ge','eq','OR','AND','neg','q','solve')]
def parts(total,mx=None):
 if total==0: yield ();return
 for k in range(min(total,mx or total),0,-1):
  for p in parts(total-k,k):yield (k,)+p
def cases(r,min_support=6):
 for w in parts(r):
  if len(w)<min_support:continue
  unique=set()
  for i,j in it.combinations(range(len(w)),2):
   x,y=w[i],w[j]; rest=tuple(w[k] for k in range(len(w)) if k not in (i,j));unique.add((x,y)+rest)
  for w0 in sorted(unique,reverse=True):yield w0

def instance(weights,timeout=20000,equality=False,strict_through=7,stability=False,deficit=0,maxc=0,multi=False,triples=False,root_size=0,allrect=True):
 n=len(weights);V=tuple(range(n));edges=list(it.combinations(V,2));labels=tuple(i for i in V for _ in range(weights[i]));r=len(labels);m=r*r//4
 out=['(set-logic QF_LIA)',f'(set-option :timeout {timeout})']
 def ass(x):out.append('(assert '+x+')')
 def dec(x):out.append('(declare-const '+x+' Int)');return x
 M=dec('M');c=dec('c');ass(ge(M,1));ass(ge(c,1));ass(ge(sub(M,c),1))
 if deficit:ass(eq(c,deficit))
 if maxc:ass(le(c,maxc))
 for i,j in edges:
  x=dec(q(i,j));ass(ge(x,1));ass(le(x,sub(M,c)))
 ass(eq(q(0,1),sub(M,c)))
 for ww in sorted(set(weights[2:])):
  R=[i for i in V if i>1 and weights[i]==ww]
  for i,j in zip(R,R[1:]):ass(OR([lt(q(0,i),q(0,j)),AND([eq(q(0,i),q(0,j)),le(q(1,i),q(1,j))])]))
 if weights[0]==weights[1]:ass(le(add(*(q(0,i) for i in V if i>1)),add(*(q(1,i) for i in V if i>1))))
 for i,j,k in it.combinations(V,3):
  xs=[q(i,j),q(i,k),q(j,k)];ass(le(add(*xs),mul(2,M)))
  for t in range(3):ass(le(xs[t],add(1,*(xs[s] for s in range(3) if s!=t))))
 F=add(*(mul(weights[i]*weights[j],q(i,j)) for i,j in edges));ass(ge(F,add(mul(m,M),0 if equality else 1)))
 # All already proved smaller label bounds. Odd strictness yields even deficit >=2.
 for size in range(5,r):
  ms=size*size//4; odd=size if size%2 else size-1;loss=(1 if size%2 else 2) if odd<=strict_through else 0
  for I in it.combinations(range(r),size):
   S=[labels[i] for i in I]; W=add(*(q(i,j) for i,j in it.combinations(S,2)));delta=sub(mul(ms,M),W);ass(ge(delta,loss))
   if stability and size == 5:
    const=1
    # c_S=M-max q_S <= 6 delta + const for positive delta.
    ass(OR(ge(q(i,j),sub(M,add(mul(6,delta),const))) for i,j in it.combinations(S,2)))
 loss=1 if r-2<=strict_through else 0
 for a,b in it.combinations(range(r),2):
  i,j=labels[a],labels[b];S=[labels[t] for t in range(r) if t not in (a,b)]
  ass(ge(add(q(i,j),*(q(i,k) for k in S),*(q(j,k) for k in S)),add(mul(r-1,M),loss+(0 if equality else 1))))
 for i,j in edges:
  d=sub(M,q(i,j));R=[v for v in V if v not in (i,j)];caps={}
  for v in R:
   E=sub(add(q(i,v),q(j,v)),q(i,j));p=dec(f'p{i}{j}_{v}');caps[v]=p;ass(ge(p,0));ass(le(p,d));ass(OR([AND([eq(p,0),le(E,1)]),AND([ge(p,1),le(mul(2,p),E),le(E,add(mul(2,p),1))])]))
  for v,w in it.combinations(R,2):ass(OR([le(add(caps[v],caps[w]),d),lt(q(v,w),d)]))
  if multi:
   for sz in range(3,len(R)+1):
    for S in it.combinations(R,sz):ass(OR([le(add(*(caps[v] for v in S)),d),*(lt(q(v,w),d) for v,w in it.combinations(S,2))]))
  if triples:
   t=add(d,1)
   for S in it.combinations(R,3):
    lowers=[]
    for v in S:
     w,z=[k for k in S if k!=v];ell=dec(f'l{i}{j}_'+''.join(map(str,S))+f'_{v}'); val=sub(d,q(w,z));ass(OR([AND([eq(ell,1),le(val,1)]),AND([eq(ell,val),ge(val,1)])]));lowers.append(ell)
    ass(OR([lt(add(*(caps[v] for v in S)),t),*(lt(caps[v],ell) for v,ell in zip(S,lowers)),ge(add(*lowers),add(t,1))]))
 if allrect:
  for a,b,c0,d0 in it.combinations(V,4):
   for (i,v),(j,w) in [((a,b),(c0,d0)),((a,c0),(b,d0)),((a,d0),(b,c0))]:
    left=add(q(i,v),q(j,w));D1=sub(mul(2,M),add(q(v,j),q(i,w)));D2=sub(mul(2,M),add(q(i,j),q(v,w)));C1=ge(add(q(i,j),q(v,w)),M);C2=ge(add(q(v,j),q(i,w)),M)
    ass(OR([neg(C1),le(left,add(D1,2))]));ass(OR([neg(C2),le(left,add(D2,2))]));ass(OR([neg(C1),neg(C2),le(left,add(D1,1)),le(left,add(D2,1))]))
 if root_size>=4:
  for i in V:
   R=tuple(v for v in V if v!=i)
   def f(j,k):return f'f{i}_{min(j,k)}{max(j,k)}'
   for j,k in it.combinations(R,2):
    z=dec(f(j,k));H=sub(add(q(i,j),q(i,k)),q(j,k));ass(le(mul(2,z),H));ass(le(H,add(mul(2,z),1)))
   def T(S):return '0' if len(S)<=1 else f't{i}_'+''.join(map(str,S))
   for sz in range(2,min(len(R),root_size-1)+1):
    for S in it.combinations(R,sz):
     z=dec(T(S));vals=[]
     for v in S[1:]:
      P=tuple(k for k in S if k!=v)
      for w in P:vals.append(add(T(P),f(v,w)))
     ass(OR(le(z,val) for val in vals));ass(ge(z,sub(add(*(q(i,v) for v in S)),M)))
 out.append('(check-sat)');return '\n'.join(out)+'\n'

def main():
 p=argparse.ArgumentParser();p.add_argument('--r',type=int,default=9);p.add_argument('--min-support',type=int,default=6);p.add_argument('--equality',action='store_true');p.add_argument('--strict-through',type=int,default=7);p.add_argument('--timeout',type=int,default=12000);p.add_argument('--stability',action='store_true');p.add_argument('--deficit',type=int,default=0);p.add_argument('--maxc',type=int,default=0);p.add_argument('--multi',action='store_true');p.add_argument('--triples',action='store_true');p.add_argument('--root-size',type=int,default=0);p.add_argument('--list',action='store_true');p.add_argument('--emit',type=int);p.add_argument('indices',nargs='*',type=int);a=p.parse_args();C=list(cases(a.r,a.min_support));
 if a.list:
  for i,w in enumerate(C):print(i,w)
  return
 def generate(w):return instance(w,a.timeout,a.equality,a.strict_through,a.stability,a.deficit,a.maxc,a.multi,a.triples,a.root_size)
 if a.emit is not None:print(generate(C[a.emit]),end='');return
 idxs=a.indices or (list(range(14)) if a.r==9 and a.min_support==6 and not a.equality else list(range(len(C))));print('cases',len(C),flush=True)
 def run(i):
  w=C[i];t=time.time();s=generate(w);r=solve(s);print(i,w,r,round(time.time()-t,2),flush=True)
  if r=='sat':Path(f'r{a.r}_sat_{i}.smt2').write_text(s+'(get-model)\n')
  return i,r
 with concurrent.futures.ThreadPoolExecutor(max_workers=4) as e:print(list(e.map(run,idxs)),flush=True)
if __name__=='__main__':main()
