#!/usr/bin/env python3
"""Order-15 b=1 lanes: exact column-multiset incidence reduction."""
from itertools import permutations, product
from one_matching_sat49 import problem,leaf_assign
from z3ct49 import Solver
import argparse,time,sys

def profiles(k,L,M,a):
 h=k-a;s=M-L;q=k//2+s+1;required=2*(s+1)-(k%2)
 for low in [(),((0,1),)]:
  g=2 if low else 0
  for protected in range(min(a-g,L)+1):
   if a-g-protected<required:continue
   la=(0,)*g+(1,)*protected+(0,)*(a-g-protected)
   rem=tuple(2-int(i<g)-la[i] for i in range(a))
   # With mu(B)<=1, any A-A edge belongs to a triangle with a common high neighbor.
   masks=[m for m in range(1,1<<a) if not low or (m&3) in (0,3)]
   groups=[tuple(range(g)),tuple(range(g,g+protected)),tuple(range(g+protected,a))]
   perms=[]
   for ps in product(*(list(permutations(x)) for x in groups)):
    perm=sum(ps,());perms.append(tuple(sum(1<<perm[i] for i in range(a) if m>>i&1) for m in range(1<<a)))
   def rec(rr,lo,cols):
    if not any(rr):
     w=len(cols);c=h-w
     if w+g+c//2<=q or k-w+2<=q:return
     if c<=2 and w+g<=q:return
     if any(tuple(sorted(p[m] for m in cols))<cols for p in perms):return
     rows=tuple(tuple(j for j,m in enumerate(cols) if m>>i&1) for i in range(a))
     yield low,la,rows,w
     return
    if len(cols)>=h:return
    avail=sum(1<<i for i in range(a) if rr[i])
    for m in masks:
     if m<lo or m&~avail:continue
     yield from rec(tuple(rr[i]-((m>>i)&1) for i in range(a)),m,cols+(m,))
   yield from rec(rem,1,())

def main():
 p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('L',type=int);p.add_argument('M',type=int);p.add_argument('a',type=int);p.add_argument('--timeout',type=int,default=30000);p.add_argument('--start',type=int,default=0);p.add_argument('--end',type=int);p.add_argument('--count-only',action='store_true');p.add_argument('--expect',type=int);args=p.parse_args()
 k,L,M,a=args.k,args.L,args.M,args.a;q=k//2+M-L+1;idx=0;skips=0;counts={'sat':0,'unsat':0,'unknown':0};start=time.monotonic()
 for low,la,rows,b in profiles(k,L,M,a):
  for lam in leaf_assign(la,b,k-a-b,L):
   text=problem(k,L,M,low,rows,b,lam,q)
   if text is None:skips+=1;continue
   idx+=1
   if idx<=args.start or args.end is not None and idx>args.end:continue
   if args.count_only:continue
   z=Solver(args.timeout);z.add(text);status,data=z.check();del z;counts[status]+=1
   print('case',idx,'low',low,'rows',rows,'b',b,'lam',lam,status,'elapsed',round(time.monotonic()-start,2),flush=True)
   if status!='unsat':print(data,flush=True)
 print('TOTAL',idx,'SKIPS',skips,counts,'seconds',time.monotonic()-start,flush=True)
 if args.expect is not None and idx!=args.expect:sys.exit(1)
 if counts['sat'] or counts['unknown']:sys.exit(1)
if __name__=='__main__':main()
