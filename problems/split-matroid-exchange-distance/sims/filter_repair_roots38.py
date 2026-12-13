#!/usr/bin/env python3
"""Keep roots with another locally admissible single-row edge marking.

The alternative may be isomorphic or fail additional geometry. Therefore this
is a safe superset of roots whose old uncolored isomorphism quotient could lose.
Input/output: legacy profile streams with np=0 (no occupancy matrices).
"""
import sys

def alternate(k,a,b,T,lines):
 L=lines[0]; deg=[0]*a; choices=[]; actual=[]
 for l,t in zip(lines[1:],T):
  singles=[]; v_single=-1
  for j in range(a):
   p=l&(7<<(3*(b+j)))
   if p.bit_count()==2:
    singles.append(j);deg[j]+=1
    if p&L:
     assert v_single<0;v_single=j
  if v_single>=0:
   assert len(singles)==t[3]+1 and t[4]==1
   choices.append(singles);actual.append(v_single)
  else:assert len(singles)==t[3]
 if len(choices)<=1 or all(len(c)==1 for c in choices):return False
 lo=[max(0,d-1) for d in deg]; hi=[min(2,d) for d in deg]
 count=[0]*a
 order=sorted(range(len(choices)),key=lambda i:len(choices[i]))
 remaining=[sum(j in c for c in choices) for j in range(a)]
 def rec(t,changed):
  if t==len(order):return changed and all(x<=n<=y for x,n,y in zip(lo,count,hi))
  i=order[t];C=choices[i]
  for j in C:remaining[j]-=1
  for j in C:
   if count[j]>=hi[j]:continue
   count[j]+=1
   ok=all(n+r>=x for x,n,r in zip(lo,count,remaining))
   if ok and rec(t+1,changed or j!=actual[i]):return True
   count[j]-=1
  for j in C:remaining[j]+=1
  return False
 return rec(0,False)

def main(path):
 it=iter(open(path));k,d,np=map(int,next(it).split());print(k,d,np)
 total=kept=0
 for i in range(np):
  p=list(map(int,next(it).split()));a,b,q,w0,h,Q,S,D,nr,nt=p
  assert nt==0
  T=[tuple(map(int,next(it).split())) for j in range(h)]
  rr=[]
  for _ in range(nr):
   root=list(map(int,next(it).split()));assert len(root)==h+1
   if alternate(k,a,b,T,root):rr.append(root)
  total+=nr;kept+=len(rr);p[8]=len(rr)
  print(*p)
  for t in T:print(*t)
  for r in rr:print(*r)
  if rr:print(i,nr,'->',len(rr),file=sys.stderr)
 assert next(it,None) is None
 print('TOTAL',total,'->',kept,file=sys.stderr)
if __name__=='__main__':main(sys.argv[1])
