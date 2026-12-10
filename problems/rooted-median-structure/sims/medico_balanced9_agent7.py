#!/usr/bin/env python3
"""Necessary CNFs for d=9 AM, NoBad, pair-viable families excluding zero.
All three normalized cases (k,r)=(3,2),(3,3),(4,3) cover possible families.
See balanced-conflict-escape-agent7.md.  Bits a,b,c,t=1,2,4,8,
with r fixed outside ones in the first r of five remaining coordinates.
"""
import argparse,itertools,os

def generate(k,r,out, *, lift=True, meet=True, boundary=True, upper_top=True):
 d=9;n=1<<d;bits=[1<<i for i in range(d)];full=n-1
 base=((1<<r)-1)<<4;outside=full^15;P=10
 V=lambda x:x+1
 H=lambda i,x:n+i*(n//2)+((x>>(i+1))<<i)+(x&((1<<i)-1))+1
 nv=n+d*n//2;nc=0
 T=set();F=set()
 def subs(m):
  a=m
  while 1:
   yield a
   if not a:break
   a=(a-1)&m
 for x in range(n):
  ctx=x&~15;y=x&15
  if x.bit_count()<k:F.add(V(x))
  if ctx==base:
   if (not y&8 and y&2) or (y&8 and not (y&1 and not y&4)):T.add(V(x))
   else:F.add(V(x))
  if not y&P and ((base&~ctx).bit_count()<2 or (ctx&~base).bit_count()<2):F.add(V(x))
 assert not (T&F)
 for i,b in enumerate(bits):
  for x in range(n):
   if x&b:continue
   h=H(i,x)
   if V(x) in F or V(x|b) in F:F.add(h)
   elif V(x) in T and V(x|b) in T:T.add(h)
 f=open(out+'.body','w',buffering=2**20)
 def emit(c):
  nonlocal nc
  f.write(' '.join(map(str,c))+' 0\n');nc+=1
 def add(*c):
  if any(v in T or -v in F for v in c):return
  c=[v for v in c if v not in F and -v not in T]
  emit(c)
 def new():
  nonlocal nv
  nv+=1;return nv
 for v in sorted(T):emit([v])
 for v in sorted(F):emit([-v])
 # Rank k is attained. Every pair of zero coordinates is viable.
 add(*(V(x) for x in range(n) if x.bit_count()==k))
 for a,b in itertools.combinations(bits,2):add(*(V(x) for x in subs(full^(a|b)) if x.bit_count()>=k))
 for i,b in enumerate(bits):
  for x in range(n):
   if x&b:continue
   h=H(i,x);add(-h,V(x));add(-h,V(x|b));add(h,-V(x),-V(x|b))
 for x in range(n):
  if V(x) in F:continue
  for y in range(n):
   if V(y) in F or (x^y).bit_count()<2:continue
   add(-V(x),-V(y),*(V(x^b) for b in bits if b&(x^y)))
 for i,b in enumerate(bits):
  labels=[x for x in range(n) if not x&b and H(i,x) not in F]
  for x in labels:
   for y in labels:
    if (x^y).bit_count()<2:continue
    add(-H(i,x),-H(i,y),*(H(i,x^c) for c in bits if c&(x^y)))
 for ts in itertools.combinations(bits,3):
  t=sum(ts);free=list(subs(t))
  for x in subs(full^t):
   for z in (0,*ts):add(V(x|z),*(-V(x|q) for q in free if q!=z))
 print('base',nv,nc,flush=True)
 # E[A,B] iff no vertex contains A and omits B.
 E={}
 for A in range(n):
  for B in subs(full^A):E[A,B]=new()
 for (A,B),e in E.items():
  U=full^(A|B)
  if not U:add(-e,-V(A));add(e,V(A))
  else:
   b=U&-U;lo=E[A,B|b];hi=E[A|b,B]
   add(-e,lo);add(-e,hi);add(e,-lo,-hi)
 # Proper-face theorem (all dimensions <=8 proved).
 for A,B in E:
  if V(A) in T or not (A or B):continue
  U=full^(A|B);u=[b for b in bits if b&U]
  if len(u)>=2:add(V(A),*(E[A,B|a|b] for a,b in itertools.combinations(u,2)))
 # Compact balanced escape for EVERY incomplete downward square.
 for a,b in itertools.combinations(bits,2):
  P=a|b;U=full^P
  for X in subs(U):
   if V(X) in T or any(V(X|j) in F for j in (a,b,P)):continue
   trigger=(-V(X|a),-V(X|b),-V(X|P),V(X))
   # Global pair viability rules out triggers with <2 context ones or zeros.
   if X.bit_count()<2 or (U^X).bit_count()<2:add(*trigger);continue
   for i in bits:
    if X&i:add(*trigger,E[X^i,P])
    elif U&i:add(*trigger,E[0,P|((U^X)^i)])
 print('balanced',nv,nc,flush=True)
 if meet:
  for x in range(n):
   if V(x) in F:continue
   for y in range(x+1,n):
    if V(y) in F:continue
    m=x&y
    if m==x or m==y or V(m) in T:continue
    add(-V(x),-V(y),V(m),E[0,full^m])
    for b in bits:
     if (x|y)&b:continue
     add(-V(x),-V(y),V(m),E[b,full^(m|b)])
 if boundary:
  for i,b in enumerate(bits):
   U=full^b
   for x in subs(U):
    if H(i,x) in F:continue
    for delta in subs(U^x):
     if delta.bit_count()<2:continue
     y=x|delta
     if H(i,y) in F:continue
     for t in subs(delta):
      if not t or t==delta:continue
      z=x|t
      add(-H(i,x),-H(i,y),-V(z|b),H(i,z))
 if upper_top:
  for i,b in enumerate(bits):
   for x in range(n):
    if x&b or H(i,x) in F:continue
    add(-H(i,x),*(-E[b|j,0] for j in bits if not (x|b)&j))
 print('refined',nv,nc,flush=True)
 if lift:
  # For every t there is a weak exceptional lift. k<=|B|+1 and 2<=|B|<=3.
  for t in bits:
   if t==8:continue # fixed explicitly above
   selectors=[]
   for a,b,c in itertools.permutations([j for j in bits if j!=t],3):
    free=a|b|c|t;U=full^free
    for B in subs(U):
     if not max(2,k-1)<=B.bit_count()<=3:continue
     good=[];bad=[]
     for y in subs(free):
      if (not y&t and y&b) or (y&t and not(y&a and not y&c)):good.append(V(B|y))
      else:bad.append(V(B|y))
     if any(v in F for v in good) or any(v in T for v in bad):continue
     s=new();selectors.append(s)
     for v in good:add(-s,v)
     for v in bad:add(-s,-v)
     # Direct consequences of applying balanced escape at 00 and 11.
     for i in bits:
      if B&i:add(-s,E[B^i,t|b])
      elif U&i:add(-s,E[0,t|b|((U^B)^i)])
   add(*selectors)
   print('lift',t,len(selectors),nv,nc,flush=True)
 f.close()
 with open(out,'wb') as g,open(out+'.body','rb') as f:
  g.write(f'p cnf {nv} {nc}\n'.encode())
  while 1:
   chunk=f.read(2**20)
   if not chunk:break
   g.write(chunk)
 os.remove(out+'.body');print(out,nv,nc,flush=True)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('r',type=int);p.add_argument('out');p.add_argument('--no-lift',action='store_true');p.add_argument('--no-meet',action='store_true');p.add_argument('--no-boundary',action='store_true');p.add_argument('--no-upper-top',action='store_true');a=p.parse_args();generate(a.k,a.r,a.out,lift=not a.no_lift,meet=not a.no_meet,boundary=not a.no_boundary,upper_top=not a.no_upper_top)
