#!/usr/bin/env python3
"""Necessary CNFs for d>=10 AM, NoBad, pair-viable families excluding zero.
Use only if all smaller dimensions are proved. All k>=3, r>=max(2,k-1), r<=d-6 cover possible families.
See balanced-conflict-escape-agent7.md.  Bits a,b,c,t=1,2,4,8,
with r fixed outside ones in the first r of d-4 remaining coordinates.
"""
import argparse,itertools,os

def generate(d,k,r,out, *, lift=True, meet=True, boundary=True, upper_top=True,facets=True,near=True,project2=False,sym=True,face_cross=True):
 n=1<<d;bits=[1<<i for i in range(d)];full=n-1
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
 for x in range(n) if not face_cross else []:
  if V(x) in F:continue
  for y in range(n):
   if V(y) in F or (x^y).bit_count()<2:continue
   add(-V(x),-V(y),*(V(x^b) for b in bits if b&(x^y)))
 for i,b in enumerate(bits) if not face_cross else []:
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
 if face_cross:
  # For every coordinate-fixed face, both nonempty sides imply a crossing
  # edge. This property is equivalent to Hamming isometry by distance
  # induction in the interval subcube between any two vertices.
  L={}
  for i,b in enumerate(bits):
   U=full^b
   for A in subs(U):
    for B in subs(U^A):L[i,A,B]=new()
   for A in subs(U):
    for B in subs(U^A):
     q=L[i,A,B];W=U^(A|B)
     if not W:
      h=H(i,A);add(-q,-h);add(q,h)
     else:
      c=W&-W;lo=L[i,A,B|c];hi=L[i,A|c,B]
      add(-q,lo);add(-q,hi);add(q,-lo,-hi)
     add(-q,E[A|b,B],E[A,B|b])
  print('edge crossing',nv,nc,flush=True)
  # Isometry of each edge boundary: both nonempty sides imply a square.
  # A single square-absence recursion is shared by the two boundaries.
  for i,j in itertools.combinations(range(d),2):
   a,b=bits[i],bits[j];P=a|b;U=full^P
   M={}
   for A in subs(U):
    for B in subs(U^A):M[A,B]=new()
   for (A,B),q in M.items():
    W=U^(A|B)
    if not W:
     h1=H(i,A);h2=H(i,A|b)
     add(q,h1);add(q,h2);add(-q,-h1,-h2)
    else:
     c=W&-W;lo=M[A,B|c];hi=M[A|c,B]
     add(-q,lo);add(-q,hi);add(q,-lo,-hi)
    add(-q,L[i,A|b,B],L[i,A,B|b])
    add(-q,L[j,A|a,B],L[j,A,B|a])
    # Redundant direct four-quadrant crossing implication.
    add(-q,E[A|P,B],E[A|a,B|b],E[A|b,B|a],E[A,B|P])
  print('square crossing',nv,nc,flush=True)
 # Proper-face theorem (all dimensions < d proved).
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
 if sym:
  # Lex leaders for permutations preserving the fixed exceptional lift.
  # For each transposition within B or its outside complement, the first
  # differing bit of the ordered membership vector must be zero.
  for group in ([b for b in bits if b&base],[b for b in bits if b&outside and not b&base]):
   for a,b in itertools.combinations(group,2):
    p=new();add(p)
    for x in range(n):
     if not x&a or x&b:continue
     y=x^a^b;q=new()
     add(-p,-V(x),V(y))
     add(-p,V(x),V(y),q)
     add(-p,-V(x),-V(y),q)
     p=q
  print('symmetry',nv,nc,flush=True)
 print('refined',nv,nc,flush=True)
 # All orientations of every facet (dimension d-1), plus arbitrary
 # candidates at distance <=2 from F in the full dimension. Exact
 # two-literal violation variables compress literal puncture witnesses.
 if facets or near:
  Q={}
  for ts in itertools.combinations(bits,3):
   t=sum(ts);free=list(subs(t));U=full^t
   for B in subs(U):
    for z in free:
     if z.bit_count()<2:continue
     m=V(B|z);ps=[V(B|s) for s in free if s!=z]
     if m in T or any(v in F for v in ps):continue
     p=new()
     add(-p,-m)
     for v in ps:add(-p,v)
     add(p,m,*(-v for v in ps))
     for a,b in itertools.combinations(ts,2):
      pair=a|b;A=z&pair;C=pair^A
      if near:Q.setdefault((0,0,A,C),[]).append(p)
      if facets:
       for i in bits:
        if U&i:Q.setdefault((B&i,i^(B&i),A,C),[]).append(p)
  for key,ps in list(Q.items()):
   q=new();Q[key]=q;add(-q,*ps)
   for p in ps:add(q,-p)
  def conditions(r,A,B):
   U=full^(A|B);cs=[]
   for i,j in itertools.combinations([b for b in bits if b&U],2):
    P=i|j;R=r&P;S=P^R
    cs.append(E[A|R,B|S])
    q=Q.get((A,B,R,S))
    if q is not None:cs.append(q)
   return cs
  if facets:
   for b in bits:
    for x in range(n):
     if V(x) in T:continue
     A=x&b;B=b^A
     add(V(x),*conditions(x,A,B))
  if near:
   for x in range(n):
    if V(x) in T:continue
    ys=[V(x^m) for m in bits+[i|j for i,j in itertools.combinations(bits,2)] if V(x^m) not in F]
    if not ys:continue
    # Each true nearby vertex forces an orientation obstruction or x itself.
    if any(v in T for v in ys):add(V(x),*conditions(x,0,0))
    else:
     q=new()
     for v in ys:add(-v,q)
     add(-q,*ys);add(-q,V(x),*conditions(x,0,0))
  print('oriented facets',nv,nc,flush=True)
 if project2:
  for i,j in itertools.combinations(bits,2):
   P=i|j;U=full^P;selectors=[]
   for ts in itertools.combinations([b for b in bits if b&U],3):
    t=sum(ts);free=list(subs(t))
    for ctx in subs(U^t):
     for z in (0,*ts):
      q=new();selectors.append(q)
      for y in free:
       a=ctx|y;b=U^a
       add(-q,E[a,b] if y==z else -E[a,b])
   add(*selectors)
  print('projection two',nv,nc,flush=True)
 if lift:
  # For every t there is a weak exceptional lift. k<=|B|+1 and 2<=|B|<=d-6.
  for t in bits:
   if t==8:continue # fixed explicitly above
   selectors=[]
   for a,b,c in itertools.permutations([j for j in bits if j!=t],3):
    free=a|b|c|t;U=full^free
    for B in subs(U):
     if not max(2,k-1)<=B.bit_count()<=d-6:continue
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
 p=argparse.ArgumentParser();p.add_argument('d',type=int);p.add_argument('k',type=int);p.add_argument('r',type=int);p.add_argument('out');p.add_argument('--no-lift',action='store_true');p.add_argument('--no-meet',action='store_true');p.add_argument('--no-boundary',action='store_true');p.add_argument('--no-upper-top',action='store_true');p.add_argument('--no-facets',action='store_true');p.add_argument('--no-near',action='store_true');p.add_argument('--project2',action='store_true');p.add_argument('--no-sym',action='store_true');p.add_argument('--firststep',action='store_true');a=p.parse_args();generate(a.d,a.k,a.r,a.out,lift=not a.no_lift,meet=not a.no_meet,boundary=not a.no_boundary,upper_top=not a.no_upper_top,facets=not a.no_facets,near=not a.no_near,project2=a.project2,sym=not a.no_sym,face_cross=not a.firststep)
