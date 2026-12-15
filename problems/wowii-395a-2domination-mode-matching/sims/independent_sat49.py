#!/usr/bin/env python3
"""Exact specialization of small-order 395a necessary conditions when mu(B)=0.
All degree-two vertices and their open neighborhood are independent.
"""
from itertools import combinations,combinations_with_replacement,permutations
from wow_sat49 import AND,OR,NOT,ATM,ATL,E,var,partitions
from z3ct49 import Solver
import argparse,time

def incidence(a,p):
 """All incidence types: first p rows have one high neighbor, others two.
 High-neighbor columns are unlabeled; quotient rows within each type.
 """
 lens=[1]*p+[2]*(a-p);N=sum(lens);seen=set()
 def rec(row,used,rows):
  if row==a:
   b=used;best=None
   for perm in permutations(range(b)):
    x=[tuple(sorted(perm[v] for v in r)) for r in rows]
    key=tuple(sorted(x[:p])+sorted(x[p:]))
    if best is None or key<best:best=key
   if best not in seen:seen.add(best);yield best,b
   return
  for r in combinations(range(min(N,used+lens[row])),lens[row]):
   new=set(r)-set(range(used));nused=max(used,max(r)+1)
   if new!=set(range(used,nused)):continue
   yield from rec(row+1,nused,rows+[r])
 yield from rec(0,0,[])

def leaf_assign(rows,b,c,L,p):
 """All attachments on b neighborhood and c other high vertices, modulo C labels."""
 for nB in range(L-p+1):
  for targets in combinations_with_replacement(range(b),nB):
   lB=tuple(targets.count(i) for i in range(b))
   for part in partitions(L-p-nB):
    if len(part)>c:continue
    yield (1,)*p+(0,)*(len(rows)-p)+lB+part+(0,)*(c-len(part))

def problem(k,L,M,rows,b,lam,q,lex=True):
 a=len(rows);h=k-a;c=h-b
 known={};variables=[]
 for i in range(k):
  for j in range(i+1,k):
   if i<a:known[i,j]=(j>=a and j-a in rows[i])
   elif j<a+b:known[i,j]=False
   else:variables.append((i,j))
 def edge(i,j):
  u,v=sorted((i,j));return ('true' if known[u,v] else 'false') if (u,v) in known else E(u,v)
 s=[];add=lambda p:s.append('(assert '+p+')');declare=lambda p:s.append('(declare-const '+p+' Bool)')
 for i,j in variables:declare(E(i,j))
 degs={}
 for i in range(a,k):
  inc=[edge(i,j) for j in range(k) if j!=i];base=lam[i]+inc.count('true');inc=[e for e in inc if e not in ('true','false')]
  add(ATL(inc,3-base))
  for d in range(3,k+L):
   if d<base or d>base+len(inc):degs[i,d]='false';continue
   v=var(i,d);degs[i,d]=v;declare(v);add(f'(= {v} '+AND([ATM(inc,d-base),ATL(inc,d-base)])+')')
 for d in range(3,k+L):add(ATM([degs[i,d] for i in range(a,k) if degs[i,d]!='false'],M))
 sig=lambda i: (lam[i],tuple(edge(i,j) for j in range(a)),i<a+b)
 if lex:
  for i in range(a,k):
   for j in range(i+1,k):
    if sig(i)!=sig(j):continue
    for d in range(3,k+L):
     if degs[j,d]!='false':add('(=> '+degs[j,d]+' '+OR(degs[i,d2] for d2 in range(d,k+L) if degs[i,d2]!='false')+')')
    tie=OR(AND([degs[i,d],degs[j,d]]) for d in range(3,k+L) if degs[i,d]!='false' and degs[j,d]!='false')
    eq=[];terms=[]
    for w in range(a,k):
     if w in (i,j):continue
     x,y=edge(i,w),edge(j,w);terms.append(AND(eq+[x,NOT(y)]));eq.append(f'(= {x} {y})')
    add(f'(=> {tie} '+OR(terms+[AND(eq)])+')')
 # Only selections that already dominate every degree-two vertex need a failure clause.
 for X in combinations(range(k),q):
  X=set(X)
  if any(i not in X and lam[i]+sum(a+v in X for v in rows[i])<2 for i in range(a)):continue
  terms=[]
  for i in range(a,k):
   if i in X:continue
   inc=[edge(i,j) for j in X];base=lam[i]+inc.count('true');inc=[e for e in inc if e not in ('true','false')]
   if base>=2:continue
   terms.append(ATM(inc,1-base))
  add(OR(terms))
 return '\n'.join(s)+'\n'

def main():
 p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('L',type=int);p.add_argument('M',type=int);p.add_argument('a',type=int);p.add_argument('--timeout',type=int,default=300000);p.add_argument('--start',type=int,default=0);p.add_argument('--end',type=int);p.add_argument('--count-only',action='store_true');p.add_argument('--dump');args=p.parse_args()
 k,L,M,a=args.k,args.L,args.M,args.a;q=k//2+M-L;idx=0;counts={'sat':0,'unsat':0,'unknown':0};start=time.monotonic()
 for p in range(min(a,L)+1):
  if a-p<2*(M-L+1)-(k%2):continue
  for rows,b in incidence(a,p):
   if b+(k-a-b)//2<=q or k-b<=q:continue
   c=k-a-b
   if c<0:continue
   for lam in leaf_assign(rows,b,c,L,p):
    idx+=1
    if idx<=args.start or args.end is not None and idx>args.end:continue
    if args.count_only:continue
    text=problem(k,L,M,rows,b,lam,q)
    if args.dump:open(args.dump,'w').write(text+'(check-sat)\n')
    z=Solver(args.timeout);z.add(text);status,data=z.check();del z;counts[status]+=1
    print('case',idx,'p',p,'rows',rows,'b',b,'lam',lam,status,'elapsed',round(time.monotonic()-start,2),flush=True)
    if status!='unsat':print(data,flush=True)
 print('TOTAL',idx,counts,'seconds',time.monotonic()-start,flush=True)
 if not args.count_only and (counts['sat'] or counts['unknown']):raise SystemExit(1)
if __name__=='__main__':main()
