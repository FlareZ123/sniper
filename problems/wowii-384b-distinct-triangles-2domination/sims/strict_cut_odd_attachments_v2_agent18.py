"""Exact local refinements: every unblocked A-heavy in an augmented B-set
must be a high endpoint of the low vertex or vertices used in that augmentation.
The marked triangle endpoint refinements are additional necessary conditions.
"""
import strict_cut_odd_frontier_agent18 as b
import strict_cut_odd_frontier_search_agent18 as s
from fractions import Fraction
from odd_guard_cover_agent18 import cover_possible
from itertools import product
import sys, time, gc, json, gzip, base64
from pathlib import Path
old_options=b.options;old_features=b.features;old_rhs=b.feature_rhs;old_bonus=b.lowbonus
old_guard=b.guard_rhs
# mode: None means only universal endpoint restriction, or (p,ja,jb) where
# p exact unblocked heavy count (-1 if not used), ja,jb marked C triangle
# endpoint classes (-1 if not used).
BRANCH=None

def options(h,*args):
 aug=args[6] if len(args)>6 else False;double=args[7] if len(args)>7 else False
 for j,d,l,U,m in old_options(h,*args):
  # In D or double-C, B can be augmented to a maximum removable K-set
  # using one low vertex, or replacing the double B vertex by its two lows.
  # Any unblocked A-heavy not adjacent to one of those lows could be added.
  if aug or double:
   i,c=(sum(d[:4]),sum(d[4:])) if j<4 else (sum(d[4:]),sum(d[:4]))
   # All unblocked insertion-capable A vertices (including tied tight)
   # must be low endpoints; every tied A vertex avoids B-tight neighbors.
   if j<4 and i+l>=2 and d[4]==0 and (l==0 or (double and i==c)):continue
  yield j,d,l,U,m

def allowed_p(h,p,aug,double):
 a,bb,ss,t,z,q=p
 out=[]
 for pp in range(max(0,ss-2*bb),min(ss,2 if aug or double else ss)+1):
  if not (b.pair_feasible(pp,a,bb,t,z) and b.pair_feasible(pp+z,a,bb,t,z) and C(pp+z,2)-b.max_adj(pp+z)<=3*(5-a-bb)+min(t,2,2*(2-bb))):continue
  if a+bb-z==2 and not aug and not double:
   m=min(6,pp+z)
   if m>=2 and not cover_possible(m,a,bb,t,z,z)[0]:continue
   if pp>=2 and z and not cover_possible(min(6,pp),a,bb,t,z,0)[0]:continue
  out.append(pp)
 return out
C=b.C

def structural(h,p,aug,double):
 # T4 has i+l=2, no B-tight neighbor (margin-one), and l=0.
 # Thus in D or C-double it could be added to the augmented B K-set.
 if (aug or double) and p[4]>0:return 'T4 in augmented branch'
 if not allowed_p(h,p,aug,double):return 'enlarged unblocked pair budget'
 return None

def rhs(h,p,aug,double):
 out=old_rhs(h,p,aug,double)
 ps=allowed_p(h,p,aug,double);assert ps
 z=p[4]
 out=out+[min(ps),-max(ps),min(C(pp+z,2)-b.max_adj(pp+z) for pp in ps)]
 if aug or double:out=out+[-2]
 if BRANCH is not None:
  pp,ja,jb=BRANCH
  if pp>=0:out=out+[pp,-pp]
  if ja>=0:out=out+[1,1]
 return out

def features(h,p,aug,double,j,d,l,U,m):
 out=old_features(h,p,aug,double,j,d,l,U,m)
 x=int(j==2 and d[4]==0)
 i,c=(sum(d[:4]),sum(d[4:])) if j<4 else (sum(d[4:]),sum(d[:4]))
 out=out+[x,-x,C(d[1]+d[2],2) if j>=5 and c+l==3 else 0]
 if aug or double:out=out+[-int(j<4 and i+l>=2 and d[4]==0)]
 if BRANCH is not None:
  pp,ja,jb=BRANCH
  if pp>=0:out=out+[x,-x]
  if ja>=0:
   out=out+[int(j==ja and l>=1 and c-i>=1 and d[jb]>=1),int(j==jb and l>=1 and c-i>=2 and d[ja]>=1)]
 return out

def bonus(N,q,aug,double=False):
 ans=old_bonus(N,q,aug,double)
 if BRANCH is None or len(q)==2:return ans
 pp,ja,jb=BRANCH
 if aug and pp>0:
  # At least pp of the (one or two) high neighbors of the addable low
  # vertex lie in A_H. If pp=2 both are there. For one high neighbor,
  # the following two-vertex probability is a conservative lower bound.
  z=[]
  for k in range(4):
   if k==2:
    if N[2]>=2:z.append(Fraction(q[2]*(q[2]-1),N[2]*(N[2]-1)))
   elif N[k] and pp==1:z.append(Fraction(q[2]*q[k],N[2]*N[k]))
  if z:ans=max(ans,min(z))
 if not aug and not double and ja>=0:
  ans=max(ans,Fraction(q[ja]*q[jb],N[ja]*N[jb]))
 return ans

def activate(branch=None):
 global BRANCH
 BRANCH=branch;b.options=options;b.feature_rhs=rhs;b.features=features;b.lowbonus=bonus;s.feature_rhs=rhs;s.features=features

def clear():
 b.vectors.cache_clear();b.edgeA.cache_clear();b.edgeB.cache_clear();gc.collect()

def solve(h,p,aug,double,branch=None):
 reason=structural(h,p,aug,double)
 if reason:return [h,p,aug,double,"STRUCTURAL",reason],reason,0
 activate(branch);r,info,n=s.solve(h,p,aug,double);clear();return r,info,n

def verify(row):
 branch,cert=row
 if len(cert)==6:
  h,p,aug,double,kind,reason=cert;assert kind=="STRUCTURAL" and structural(h,p,aug,double)==reason;return None,0
 activate(branch);r=b.verify(cert);clear();return r

def main(h,p,aug,double):
 r,info,n=solve(h,p,aug,double)
 print('BASE',h,p,aug,double,'PASS' if r else 'FAIL',info,n,flush=True)
 if r:return [[None,r]],[]
 N=b.sizes(h,*p);a,bb,ss,t,z,q=p
 if aug or double:
  ps=allowed_p(h,p,aug,double)
  branches=[(pp,-1,-1) for pp in ps]
 else:
  branches=[(-1,ja,jb) for ja in (2,3) for jb in (5,6,7) if N[ja] and N[jb]]
 out=[];fail=[]
 for br in branches:
  row,info,n=solve(h,p,aug,double,br)
  print('BRANCH',h,p,aug,double,br,'PASS' if row else 'FAIL',info,n,flush=True)
  if row:out.append([br,row])
  else:fail.append(br)
 print('RESIDUAL',h,p,aug,double,fail,flush=True)
 return out,fail
if __name__=='__main__':
 h=int(sys.argv[1]);aug=bool(int(sys.argv[2]));double=bool(int(sys.argv[3]));p=tuple(map(int,sys.argv[4:]));o,f=main(h,p,aug,double)
 for r in o:verify(r)
 path=Path(f'attachments-{h}-{int(aug)}-{int(double)}-'+ '-'.join(map(str,p))+'.json.gz.b64')
 path.write_text(base64.b64encode(gzip.compress(json.dumps(o,separators=(',',':')).encode(),mtime=0)).decode()+'\n')
