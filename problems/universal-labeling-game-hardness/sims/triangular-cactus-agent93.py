"""Exact local minimax certificates for the cactus effective-degree theorem.
Run python triangular-cactus-agent93.py 4 (or 5,6).
Optional positional selectors: h+triangle, and A. Standard library only.
"""
from functools import lru_cache
from itertools import combinations_with_replacement
import sys,time

def restricted(k):
 @lru_cache(None)
 def zero(S,P,Z,done,q):
  if not Z and not q: return True
  for z in set(Z)|({-1} if q else set()):
   rem=list(Z)
   if z!=-1: rem.remove(z)
   R=tuple(rem); Q=q-(z==-1)
   for t in (range(1,k+1) if S==0 else range(k,0,-1)):
    if t==S or t==z or S+t in P or S+t in done: continue
    if z!=-1 and z<=k and S+t<=k: continue
    d=tuple(sorted(set(done)|{t}))
    if zero(S,P,R,d,Q) and zero(S+t,P,R,tuple(sorted(set(done)|{0})),Q):return True
  return False
 @lru_cache(None)
 def pos(S,P,C,m,q,b):
  if not m:return zero(S,P,C,tuple(sorted(set(C))),q)
  for t in range(k,0,-1):
   if S==b+t or S+t==b or S+t in P or S+t in C:continue
   if pos(S,P,tuple(sorted(C+(b+t,))),m-1,q,b) and pos(S+t,P,tuple(sorted(C+(b,))),m-1,q,b):return True
  return False
 def solve(A,P,m,q):
  return any(pos(A,P,(),m,q,b) for b in sorted(range(1,k+1),key=lambda b:(b==A,abs(b-4)))) if m else zero(A,P,(),(),q)
 return solve,pos,zero

def unrestricted(k):
 @lru_cache(None)
 def play(S,P,G,q,D,need):
  if S>k:need=False
  if not G and not q:return not need
  def valid(s,g):
   if s in P or s in D:return False
   for m,a,b in g:
    if (m&1 and a==s) or (m&2 and b==s) or (m&4 and a==b):return False
   return True
  if q:
   for t in range(1,k+1):
    if t==S or S+t in P or S+t in D:continue
    if not valid(S+t,G):continue
    if play(S,P,G,q-1,tuple(sorted(set(D)|{t})),need) and play(S+t,P,G,q-1,tuple(sorted(set(D)|{0})),need):return True
  for g in set(G):
   m,a,b=g;rest=list(G);rest.remove(g)
   for e,(u,v) in enumerate(((0,1),(0,2),(1,2))):
    bit=1<<e
    if m&bit:continue
    if e==1 and a==b and (m&1)==(m&2)//2:continue
    for t in range(1,k+1):
     good=True
     for dest in (u,v):
      s=S+(dest==0)*t; aa=a+(dest==1)*t;bb=b+(dest==2)*t;mm=m|bit
      if s in P or s in D or (mm&1 and aa==s) or (mm&2 and bb==s) or (mm&4 and aa==bb):good=False;break
      if not valid(s,rest):good=False;break
      if mm==7:
       if not play(s,P,tuple(rest),q,tuple(sorted(set(D)|{aa,bb})),need or (min(aa,bb)==0 and max(aa,bb)<=k)):good=False;break
      else:
       if (aa,mm&1)>(bb,(mm&2)//2):aa,bb=bb,aa;mm=(mm&4)|((mm&1)<<1)|((mm&2)>>1)
       if not play(s,P,tuple(sorted(rest+[(mm,aa,bb)])),q,D,need):good=False;break
     if good:return True
  return False
 def solve(A,P,m,q):return play(A,P,((0,0,0),)*m,q,(),False)
 return solve,play

def main(k):
 r,pos,zero=restricted(k);solve,play=unrestricted(k);start=time.time();count=0;bad=[];rescue=0
 for h,tri in [(0,False),(1,False),(2,False),(2,True)]:
  if len(sys.argv)>2 and int(sys.argv[2])!=h+tri:continue
  for A in range(h*k+1):
   if len(sys.argv)>3 and int(sys.argv[3])!=A:continue
   pos.cache_clear();zero.cache_clear();play.cache_clear()
   for m in range(k-h+tri+1):
    q=k-h+tri-m
    cap=A+k*(2*m+q)
    for P in combinations_with_replacement(range(cap+2),h):
     if A in P:continue
     if tri and P[0]==P[1] and P[0]!=cap+1:continue
     if tri and A==0 and sum(x<=k for x in P)>1:continue
     count+=1
     if not r(A,P,m,q):
      if solve(A,P,m,q):rescue+=1
      else:bad.append((A,P,m,q,tri));print('FAIL',k,bad[-1],flush=True)
   print('progress',k,h,tri,A,count,len(bad),rescue,'sec',round(time.time()-start,1),flush=True)
 print('PASS' if not bad else 'FAIL',k,count,len(bad),rescue)
 return not bad

if __name__=='__main__':sys.exit(0 if main(int(sys.argv[1])) else 1)
