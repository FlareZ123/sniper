#!/usr/bin/env python3
"""Audit the hybrid exact C106 census. --partial reports unfinished jobs.
Run in the directory containing the generated row files and receipts.
The mathematical pruning arguments are in exact-order106-agent97.md.
"""
from collections import Counter
from pathlib import Path
import sys
partial='--partial' in sys.argv

def rows(name,n):
 return [tuple(map(int,l.split()[:n])) for l in open(name)]

def anchor(r):
 b,c,s,t,b0,b1,c0,c1,s0,s1=r
 return max(range(2),key=lambda j:(2*(b0,b1)[j]+(c0,c1)[j],(b0,b1)[j],-j))
def size(r):return r[4+anchor(r)]
def qjob(r):return ('C',r[1]) if r[1]+1<r[0] else ('B',r[0])

def complete(base):
 log=Path(base+'.log')
 return log.exists() and bool(log.stat().st_size) and log.read_text().splitlines()[-1].startswith('FINAL ')

def counters(base):
 a=Path(base+'.log').read_text().splitlines()[-1].split();assert a[0]=='FINAL'
 return {a[j]:int(a[j+1]) for j in range(1,len(a),2)}

R0=rows('rows53.txt',10); R1=rows('rows53-near.txt',10);R2=rows('rows53-local.txt',10)
assert [len(x) for x in (R0,R1,R2)]==[126106,18223,15987]
assert len(set(R0))==len(R0) and len(set(R1))==len(R1) and len(set(R2))==len(R2)
assert set(R2)<=set(R1)<=set(R0)
# The two smallest anchors were completed before the local sieve;
# their receipts cover a superset of the needed local rows.
seen=set();C=Counter();L=Counter();per=[];missing=[]
for b in range(7,18):
 R=R1 if b<=8 else R2
 base=(f'a53-full-{b}' if b<=8 else f'a53-v3-{b}' if b<=11 else f'a53-v4-{b}' if b<=13 else f'a53-rev-{b}')
 need={i for i,r in enumerate(R) if size(r)==b};got=set()
 if not complete(base):
  missing.append((b,len(need)));continue
 for line in open(base+'.out'):
  a=line.split();assert a[0]=='DONE',line
  i=int(a[1]);assert i in need and i not in got;got.add(i)
  r=tuple(map(int,a[2:12]));assert r==R[i]
  vals={a[j]:int(a[j+1]) for j in range(12,len(a),2)};assert vals.pop('anchor')==anchor(r)
  assert vals['aperiodic']==0
  if vals['periodic']:per.append((r,vals['periodic']))
  C.update(vals);seen.add(r)
 assert got==need
 L.update(counters(base));print('ambient anchor',b,'completed rows',len(got),flush=True)
assert set(size(r) for r in R2)<=set(range(7,18))
assert set(seen)<=set(R1)
print('ambient required rows covered',len(seen&set(R2)),'of',len(R2),'extra',len(seen-set(R2)),'missing',missing)
print('ambient counters',dict(C),dict(L),'periodic',per)
if not partial:assert set(R2)<=seen and not missing
Q0=rows('q53-filter.txt',4);Q1=rows('q53-ordinary.txt',4);Q2=rows('q53-near.txt',4)
assert [len(x) for x in (Q0,Q1,Q2)]==[294,106,96]
assert len(set(Q0))==len(Q0) and len(set(Q1))==len(Q1) and len(set(Q2))==len(Q2)
eq=[];od=[]
for r in Q0:
 b,c,s,T=r;z=37*b*(T//2)-88*s
 if z>=0:
  od.append(r)
  if z==0 and T%2==0:eq.append(r)
assert set(Q1)==set(Q0)-set(od) and (11,9,37,16) in eq
nx=[]
for r in Q1:
 b,c,s,T=r;e=s-2*b-c+1;t=(T+1)//2
 if c+1<b and c>=10 and 0<=e<=2 and min(b,53-s)>=e+3 and t>e+1:nx.append(r)
assert set(Q2)==set(Q1)-set(nx)
print('quotient analytic excluded',len(od),'ordinary equality rows',eq,'near-critical excluded',len(nx))
seenQ=set();C=Counter();L=Counter();missingQ=[]
for a,b in sorted({qjob(r) for r in Q2}):
 need={r for r in Q2 if qjob(r)==(a,b)}
 base=f'q53-v4-{a}{b}' if a=='C' and b>=10 else f'q53-{a}{b}'
 if not complete(base):missingQ.append((a,b,len(need)));continue
 got=set()
 for line in open(base+'.out'):
  x=line.split();assert x[0]=='ROW',line # any WIT is a mathematical discovery, not an accepted proof of this target
  r=tuple(map(int,x[1:5]));assert r in need and r not in got;got.add(r)
  vals=dict(zip(('pre','can','nodes','witness'),map(int,x[5:])));assert vals['witness']==0;C.update(vals)
 assert got==need;seenQ.update(got);L.update(counters(base));print('quotient anchor',a,b,'completed rows',len(got),flush=True)
print('quotient searched rows',len(seenQ),'of',len(Q2),'missing',missingQ,'counters',dict(C),dict(L))
if not partial:assert seenQ==set(Q2) and not missingQ
# Independently compute the analytic quotient equality witness and both lifts.
B=set(range(11));D=set(range(18,27));S={(x+y)%53 for x in B for y in B|D}
T=min(2*sum((x+y)%53 not in S for y in D)-int(2*x%53 not in S) for x in D)
assert len(S)==37 and T==16 and len(B)*T*37==176*len(S)
for omit in (None,18):
 BB={x for x in range(106) if x%53 in B};CC={x for x in range(106) if x%53 in D and x!=omit};SS={(x+y)%106 for x in BB for y in BB|CC}
 d=min(sum(x!=y and (x+y)%106 not in SS for y in CC) for x in CC)
 assert len(BB)==22 and len(SS)==74 and d==16 and len(CC)==18-(omit is not None)
print('literal analytic witnesses verified')
