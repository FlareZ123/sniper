"""Symbolic endpoint families for fixed-length insertion kernel.
Names: initial high H0...Hs, low L1...L_l, generic X(g,i), cap C_i.
An original cutoff multiplicity c0 = r-a+x, low multiplicities arbitrary y_i.
Generic transient colors have zero initial multiplicity and are assigned in each
open interval of integer length d via binomial(d,t).
"""
from itertools import product,combinations
from collections import defaultdict, Counter
from functools import lru_cache
from math import comb
import pickle,time,sys

def compositions(a):
 if a==0:yield ();return
 for i in range(1,a+1):
  for tail in compositions(a-i):yield (i,)+tail

def weakparts(a,l):
 if l==0:
  if a==0:yield ()
  return
 for i in range(a+1):
  for t in weakparts(a-i,l-1):yield (i,)+t

# terms: (degree in q, exponents in cutoff x and ordered low y's) -> integer
# path weights only linear factors, either q, q+c, or 1+c.
@lru_cache(None)
def multiply(P,q,constant,variable):
 R=defaultdict(int)
 for deg,exps,coeff in P:
  if q:R[(deg+1,exps)]+=coeff
  if constant:R[(deg,exps)]+=coeff*constant
  if variable>=0:
   t=list(exps);t[variable]+=1;R[(deg,tuple(t))]+=coeff
 return tuple((d,e,c) for (d,e),c in sorted(R.items()) if c)

def seqs(N,req,r):
 # Generate all words with every name >= req used (initial high names indexed first)
 mask=(1<<(N-req))-1
 def rec(a,left,need):
  if left==0:
   if not need:yield tuple(a)
   return
  if need.bit_count()>left:return
  for v in range(N):
   newneed=need & ~(1<<(v-req)) if v>=req else need
   if newneed.bit_count()>left-1:continue
   a.append(v);yield from rec(a,left-1,newneed);a.pop()
 yield from rec([],r,mask)

def allfamilies(r):
 fam={};paths=0
 # parent m>=r. Distinct higher original colors with fixed positive multiplicities.
 for a in range(r):
  for higher in compositions(a):
   orig=(r-a,)+higher;nh=len(orig)
   for nr in range(r+1): # number of selected non-initial labels
    for ncap in range(nr+1):
     for caps in combinations(range(r),ncap):
      # remaining names distributed among low interval and nh generic high gaps
      for parts in weakparts(nr-ncap,nh+1):
       nl=parts[0];ng=parts[1:];names=[('H',i) for i in range(nh)]+[('L',i) for i in range(nl)]+[('X',g,i) for g,k in enumerate(ng) for i in range(k)]+[('C',i) for i in caps]
       # coordinate order, variable index for x0 and selected low initial multiplicities
       key=lambda v: (-1,v[1],0) if v[0]=='L' else (v[1],0,0) if v[0]=='H' else (v[1],1,v[2]) if v[0]=='X' else (nh,v[1],0)
       ranks=[key(v) for v in names]; variables=[0 if v==('H',0) else v[1]+1 if v[0]=='L' else -1 for v in names]
       captime=[v[1]+1 if v[0]=='C' else 1 for v in names]
       initial=list(orig)+[0]*(len(names)-nh)
       P0=((0,(0,)*(nl+1),1),)
       for seq in seqs(len(names),nh,r):
        if any(captime[v]>i for i,v in enumerate(seq,1)):continue
        cur=initial.copy();P=P0
        for i,v in enumerate(seq,1):
         # cutoff or larger maximum is certainly present before all r steps;
         # original low variable counts don't influence maximum
         M=max((u for u in range(len(names)) if cur[u]>0 and names[u][0]!='L'),key=lambda u:ranks[u])
         cv=cur[v];x=variables[v]
         if ranks[v]<ranks[M]:
          P=multiply(P,False,cv+1,x);cur[v]+=2;cur[M]-=1
         elif v==M:
          P=multiply(P,True,cv,x);cur[v]+=1
         else:
          P=multiply(P,True,0,-1);cur[v]+=1
        paths+=1
        # signature: initial top net changes, low added counts, list of retained
        # new generic counts in each original gap, all r fixed cap counts.
        dh=tuple(cur[i]-initial[i] for i in range(nh));dl=tuple(cur[nh+i] for i in range(nl))
        dx=[];trans=[]
        for g in range(nh):
         rem=[];tr=[0]
         for i in range(ng[g]):
          c=cur[names.index(('X',g,i))]
          if c:rem.append(c);tr.append(0)
          else:tr[-1]+=1
         dx.append(tuple(rem));trans.extend(tr)
        dc=tuple(cur[names.index(('C',i))] if i in caps else 0 for i in range(r))
        sig=(orig,dh,dl,tuple(dx),dc)
        dest=fam.setdefault(sig,defaultdict(int));bt=tuple(trans)
        for d,e,c in P:dest[(d,e,bt)]+=c
 return fam,paths

