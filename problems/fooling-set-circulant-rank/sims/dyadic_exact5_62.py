"""Exact lower certificate completing all exponent-five repeated-odd profiles."""
from dyadic_residual62 import Linear, phi, profiles, analytic, sign_unique, check as linear_check, search, expand, classify
from fractions import Fraction as F
from itertools import product
import collections
N=18

def row(i):return [F(j==i) for j in range(N)]
def add(a,b):return [x+y for x,y in zip(a,b)]
def sub(a,b):return [x-y for x,y in zip(a,b)]
def mul(k,a):return [k*x for x in a]
def proj(j,v,off):
 if j==0:return [F(i>=off and i<off+9,9) for i in range(N)]
 avg=[F(i>=off and i<off+9 and (i-off-v)%3==0,3) for i in range(N)]
 if j==1:return sub(avg,proj(0,v,off))
 return sub(row(off+v),avg)
def clone(L):
 x=Linear(L.n);x.rows=L.rows.copy();x.bad=L.bad;return x

def mean_fibers(S):
 # Canonicalize high q sign +; mixed low q signs; high Y mean sign +.
 Z=[(i,j) for i,j,k in S if k];tw=next(i for i,j in Z if j==3)
 Z=[(i^tw,j) for i,j in Z]; low={(i^tw,j) for i,j,k in S if i<=1 and k==0}
 eps=1 if (0,0) in Z else -1
 h=3;q=31;K=16;s=F(3+eps,9);gamma=1-s
 mu=F(h*q-1,2*h*q);mu1=-(F(h-1,2*h)+F(q-1,2)*gamma)/q
 B=[mu-F(h-1,2*h),mu,mu-1]
 for sigma in (1,-1):
  Bp=[-F(h-1,2*h)-mu1, -mu1-(gamma if sigma<0 else 0), -mu1-(gamma if sigma>0 else 0)]
  L=Linear(N);L.add(row(0),F(1,K)-mu);L.add(row(9),mu1)
  for j in range(3):
   signs={i for i in range(2) if (i,j) in low}
   for v in range(9):
    p=proj(j,v,0);r=proj(j,v,9)
    if not signs:L.add(p);L.add(r)
    elif len(signs)==1:L.add(sub(r,mul(1 if 0 in signs else -1,p)))
  if L.bad:continue
  # Paired cosets v=3 and -3; z=0 and one nonzero opposite z-pair.
  def dfs(L,z):
   if z==3:return True
   w=(0,2,1)[z];v=3;u=6
   lv=row(v);lu=row(u);dv=sub(row(v+9),lv);du=sub(row(u+9),lu)
   clv=B[z];clu=B[w];cdv=Bp[z]-B[z];cdu=Bp[w]-B[w]
   # Both shifts zero; one shift zero (its original fiber vanishes);
   # or nonzero shifts and complementary zero counts.
   opts=[[(dv,-cdv),(du,-cdu)],[(dv,-cdv),(lv,-clv)],[(du,-cdu),(lu,-clu)]]
   for n in range(h+1):
    opts.append([(add(mul(h,lv),mul(n,dv)),-h*clv-n*cdv),(add(mul(h,lu),mul(h-n,du)),-h*clu-(h-n)*cdu)])
   for eqs in opts:
    M=clone(L)
    for r,c in eqs:M.add(r,c)
    if not M.bad and dfs(M,z+1):return True
   return False
  if dfs(L,0):return False
 return True

def rigidity(S,b,p,a,q):
 for cuts in product(range(b),range(a+1),range(2)):
  bx=b-cuts[0];ap=a-cuts[1];qq=1-cuts[2]
  if not (ap or qq):continue
  A={tuple(max(0,x-y) for x,y in zip(t,cuts)) for t in S}
  c=max((i for i,j,k in A if j or k),default=0)
  if c==0 or c>=bx:continue
  signs=[{i==c for i,j,k in A if i<=c and j==u and k==v} for u,v in product(range(ap+1),range(qq+1)) if u or v]
  if all(len(x)==1 for x in signs) and len(set.union(*signs))==2:return cuts,c
 return None

def special(S,b,p,a,q):
 if p!=3 or b!=5 or q!=31:return None
 Z0=[(i,j) for i,j,k in S if k]
 if not Z0 or any(i>1 for i,j in Z0):return None
 top=[i for i,j in Z0 if j==a]
 if len(top)!=1:return None
 tw=top[0]
 Z={(i^tw,j) for i,j in Z0};low={(i^tw,j) for i,j,k in S if i<=1 and k==0}
 H=tuple(tuple(j for j in range(a+1) if (i,j,0) in S) for i in range(2,6))
 if H==((1,),)*4 and Z=={(0,j) for j in range(1,a+1)} and low==({(0,0),(1,1)}|{(0,j) for j in range(2,a+1)}):
  return 'p3_product'
 if a!=3 or len(Z)!=3 or {j for i,j in Z}!={0,1,3} or len({i for i,j in Z if j<3})!=2:return None
 if not all(hh and max(hh)<=2 for hh in H) or not any(0 in hh and 1 not in hh for hh in H):return None
 if (1,3) in low and (0,3) not in low:return 'denominator'
 if (0,3) in low and (1,3) not in low and mean_fibers(S):return 'mean_fibers'
 return None

def main():
 b=5;totals=collections.Counter();res={}
 for p,a,q in profiles(b):
  T,n,mins=search(b,p,a,q,known=lambda b0,p0,a0,q0:b0<=4 or analytic(b0,p0,a0,q0))
  ALL=expand(b,p,a,q,T,mins);ct=collections.Counter();left=[]
  for S in ALL:
   t=classify(b,p,a,q,S)
   if t:ct['A49']+=1
   elif sign_unique(S,b,p,a,q):ct['sign_unique']+=1
   elif linear_check(S,b,p,a,q):ct['linear']+=1
   elif rigidity(S,b,p,a,q):ct['selector_rigidity']+=1
   else:
    x=special(S,b,p,a,q)
    if x:ct[x]+=1
    else:left.append(sum(phi(2,i)*phi(p,j)*phi(q,k) for i,j,k in S));ct['surviving']+=1
  if left:res[(p,a,q)]=collections.Counter(left)
  totals.update(ct);totals.update(profiles=1,nodes=n,minima=len(mins),masks=len(ALL))
  print('PROFILE',p,a,q,T,n,len(mins),len(ALL),dict(ct),flush=True)
 print('TOTAL',dict(totals),'residual profiles/costs',res)
 assert totals=={'profiles':60,'nodes':46093,'minima':1111,'masks':7161,'A49':2684,'sign_unique':369,'linear':2988,'selector_rigidity':656,'p3_product':4,'denominator':396,'mean_fibers':56,'surviving':8},totals
 assert res=={(3,3,31):{866:2,867:6}},res
 print('LOWER CERTIFICATE PASS: all exponent-five profiles have CRT minimum except (P,q)=(27,31), whose minimum is 866 by explicit witness.')
if __name__=='__main__':main()
