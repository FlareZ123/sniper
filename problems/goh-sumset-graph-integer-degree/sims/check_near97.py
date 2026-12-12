#!/usr/bin/env python3
"""Receipt audit for complete (unsharded) v2 ambient and dual quotient searches.
Usage: python check_near97.py p numerator denominator [ambient_rows_file]
Requires a{p}-full-{size}.out/.log, q{p}-{B|C}{size}.out/.log,
q{p}-filter.txt and the original rows{p}.txt. Checks exact row identities,
all anchor sizes, exact WIT masks, minima, and objective. Any nonperiodic
ambient witness or nonoptimal quotient witness is rejected. It does not
replace the proof of completeness of each search routine.
"""
import sys
from pathlib import Path
from collections import Counter
p,num,den=map(int,sys.argv[1:4])
root=Path('.')
rows=[tuple(map(int,l.split())) for l in open(sys.argv[4] if len(sys.argv)>4 else f'rows{p}.txt')]
expected=Counter();seen=set();C=Counter();L=Counter();periodic=[]
for i,r in enumerate(rows):
 b,c,s,t,b0,b1,c0,c1,s0,s1=r;anchor=max(range(2),key=lambda j:(2*(b0,b1)[j]+(c0,c1)[j],(b0,b1)[j],-j))
 size=(b0,b1)[anchor];assert size>=2,(i,r);expected[size]+=1
for size,count in sorted(expected.items()):
 base=f'a{p}-full-{size}';n=0
 for line in open(base+'.out'):
  a=line.split();assert a[0]=='DONE',line
  i=int(a[1]);assert i not in seen;seen.add(i);assert tuple(map(int,a[2:12]))==rows[i];n+=1
  vals={a[j]:int(a[j+1]) for j in range(12,len(a),2)};assert vals['aperiodic']==0
  assert rows[i][4+vals['anchor']]==size
  if vals['periodic']:periodic.append((rows[i],vals['periodic']))
  vals.pop('anchor');C.update(vals)
 assert n==count,(size,n,count)
 log=Path(base+'.log').read_text().splitlines();a=log[-1].split();assert a[0]=='FINAL'
 L.update({a[j]:int(a[j+1]) for j in range(1,len(a),2)})
assert seen==set(range(len(rows)))
print('ambient',len(rows),C,L,'periodic',periodic)
Q0=[tuple(map(int,l.split()[:4])) for l in open(f'q{p}-filter.txt')];assert len(Q0)==len(set(Q0));jobs=Counter()
# Ordinary-degree theorem A41: p=47 F=70/33, p=53 F=88/37.
# At p47 only the expensive C11/C12 jobs use the prior bound.
# At p53 all rows use it, including analytically classified E equality rows.
fn,fd={47:(70,33),53:(88,37)}[p]
Q=[];excluded=[];eq=[]
for r in Q0:
 b,c,s,t=r
 use=p==53 or (b>c+1 and c>=11)
 z=fd*b*(t//2)-fn*s
 if use and z>=0:
  if z==0 and t%2==0:
   assert p==53 and num*fd==2*fn*den
   eq.append(r)
  excluded.append(r)
 else:Q.append(r)
print('quotient analytic rows',len(excluded),'even-equality rows',eq)
for b,c,s,t in Q:jobs[('C',c) if c+1<b else ('B',b)]+=1
seen=set();C=Counter();L=Counter();W=[];wcount=Counter()
for (a,b),count in sorted(jobs.items()):
 base=f'q{p}-{a}{b}';n=0
 for line in open(base+'.out'):
  x=line.split();r=tuple(map(int,x[1:5]));assert r in Q
  assert (('C',r[1]) if r[1]+1<r[0] else ('B',r[0]))==(a,b)
  if x[0]=='ROW':
   assert r not in seen;seen.add(r);n+=1;vals=dict(zip(('pre','can','nodes','witness'),map(int,x[5:])));C.update(vals);assert vals['witness']==wcount[r]
  else:
   assert x[0]=='WIT',line
   b1,c,s,t,B,Cmask,S,d=map(int,x[1:]);assert B.bit_count()==b1 and Cmask.bit_count()==c and not (B&Cmask)
   bs={i for i in range(p) if B>>i&1};cs={i for i in range(p) if Cmask>>i&1};ss={(x+y)%p for x in bs for y in bs|cs}
   assert sum(1<<i for i in ss)==S and len(ss)==s
   dd=min(2*sum((x+y)%p not in ss for y in cs)-((2*x)%p not in ss) for x in cs)
   assert d==dd>=t and b1*d*den==num*s
   W.append((sorted(bs),sorted(cs),s,d));wcount[r]+=1
 assert n==count
 a=Path(base+'.log').read_text().splitlines()[-1].split();assert a[0]=='FINAL';L.update({a[j]:int(a[j+1]) for j in range(1,len(a),2)})
assert seen==set(Q) and (W or eq)
print('quotient',len(Q),C,L,'witnesses',W)
