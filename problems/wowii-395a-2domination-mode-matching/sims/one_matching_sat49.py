#!/usr/bin/env python3
"""Exact specialization of the remaining k=11,L=M=a=3, mu(B)=1 lane."""
from itertools import combinations,combinations_with_replacement,product,permutations
from wow_sat49 import AND,OR,NOT,ATM,ATL,E,var,partitions
from z3ct49 import Solver
import argparse,time

def incidences(a=3,L=3):
 """All low subgraphs and leaf/high-neighbor incidence types; quotient labels."""
 lowpairs=list(combinations(range(a),2));seen=set()
 for mask in range(1<<len(lowpairs)):
  low=tuple(e for j,e in enumerate(lowpairs) if mask>>j&1);d=[sum(i in e for e in low) for i in range(a)]
  for la in product(*(range(3-di) for di in d)):
   if sum(la)>L:continue
   lens=[2-d[i]-la[i] for i in range(a)]
   todo=set(range(a));good=True
   while todo:
    C={next(iter(todo))};changed=True
    while changed:
     old=len(C)
     for u,v in low:
      if u in C or v in C:C.update((u,v))
     changed=len(C)!=old
    if not any(lens[i] for i in C):good=False;break
    todo-=C
   if not good:continue
   if not any(d[i]==0 and la[i]==0 for i in range(a)):continue
   def rec(row,used,rows):
    if row==a:
     key=min(tuple(tuple(sorted(p[v] for v in x)) for x in rows) for p in permutations(range(used))) if used else tuple(rows)
     opts=[]
     for perm in permutations(range(a)):
      lo=tuple(sorted(tuple(sorted((perm[u],perm[v]))) for u,v in low));l=[0]*a;rr=[()]*a
      for i in range(a):l[perm[i]]=la[i];rr[perm[i]]=key[i]
      rrkey=min(tuple(tuple(sorted(p[v] for v in x)) for x in rr) for p in permutations(range(used))) if used else tuple(rr)
      opts.append((lo,tuple(l),rrkey,used))
     canon=min(opts)
     if canon not in seen:seen.add(canon);yield canon
     return
    if lens[row]==0:yield from rec(row+1,used,rows+[()]);return
    for r in combinations(range(used+lens[row]),lens[row]):
     nu=max(used,max(r)+1)
     if set(r)-set(range(used))!=set(range(used,nu)):continue
     yield from rec(row+1,nu,rows+[r])
   yield from rec(0,0,[])

def leaf_assign(la,b,c,L):
 for nB in range(L-sum(la)+1):
  for targets in combinations_with_replacement(range(b),nB):
   lB=tuple(targets.count(i) for i in range(b))
   for part in partitions(L-sum(la)-nB):
    if len(part)>c:continue
    yield la+lB+part+(0,)*(c-len(part))

def problem(k,L,M,low,rows,b,lam,q,lex=True):
 a=len(rows);h=k-a;c=h-b
 known={};variables=[]
 for i in range(k):
  for j in range(i+1,k):
   if i<a:known[i,j]=(i,j) in low if j<a else (j-a in rows[i])
   else:variables.append((i,j))
 def edge(i,j):
  u,v=sorted((i,j));return ('true' if known[u,v] else 'false') if (u,v) in known else E(u,v)
 # B consists of high neighbors, any low with a low neighbor, and the leaves attached to lows.
 lowB={i for e in low for i in e};BH=set(range(a,a+b));B=lowB|BH
 if len(B)+(k-a-b)//2<=q:return None
 if k-b+2<=q:return None
 s=[];add=lambda p:s.append('(assert '+p+')');declare=lambda p:s.append('(declare-const '+p+' Bool)')
 for i,j in variables:declare(E(i,j))
 bedges=[];nextleaf=k
 for i,nl in enumerate(lam):
  for _ in range(nl):
   if i<a and i in B:bedges.append((i,nextleaf,'true'))
   nextleaf+=1
 for i,j in combinations(sorted(B),2):
  e=edge(i,j)
  if e!='false':bedges.append((i,j,e))
 for (i,j,e),(u,v,f) in combinations(bedges,2):
  if len({i,j,u,v})<4:continue
  if e==f=='true':return None
  add(OR([NOT(e),NOT(f)]))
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
 for X in combinations(range(k),q):
  X=set(X)
  if any(i not in X and lam[i]+sum(edge(i,j)=='true' for j in X)<2 for i in range(a)):continue
  terms=[]
  for i in range(a,k):
   if i in X:continue
   inc=[edge(i,j) for j in X];base=lam[i]+inc.count('true');inc=[e for e in inc if e not in ('true','false')]
   if base>=2:continue
   terms.append(ATM(inc,1-base))
  add(OR(terms))
 return '\n'.join(s)+'\n'

def main():
 p=argparse.ArgumentParser();p.add_argument('--timeout',type=int,default=300000);p.add_argument('--start',type=int,default=0);p.add_argument('--end',type=int);p.add_argument('--count-only',action='store_true');p.add_argument('--dump');args=p.parse_args()
 k,L,M,a,q=11,3,3,3,6;idx=0;skips=0;counts={'sat':0,'unsat':0,'unknown':0};start=time.monotonic()
 for low,la,rows,b in incidences():
  for lam in leaf_assign(la,b,k-a-b,L):
   text=problem(k,L,M,low,rows,b,lam,q)
   if text is None:skips+=1;continue
   idx+=1
   if idx<=args.start or args.end is not None and idx>args.end:continue
   if args.count_only:continue
   if args.dump:open(args.dump,'w').write(text+'(check-sat)\n')
   z=Solver(args.timeout);z.add(text);status,data=z.check();del z;counts[status]+=1
   print('case',idx,'low',low,'rows',rows,'b',b,'lam',lam,status,'elapsed',round(time.monotonic()-start,2),flush=True)
   if status!='unsat':print(data,flush=True)
 print('TOTAL',idx,'SKIPS',skips,counts,'seconds',time.monotonic()-start,flush=True)
 if not args.count_only and (counts['sat'] or counts['unknown']):raise SystemExit(1)
if __name__=='__main__':main()
