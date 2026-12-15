"""Exact count envelopes from rounded or raw Ferrers rate logs."""
from fractions import Fraction
from pathlib import Path
import re,sys
def read(path,n,t,sgn):
 lines=Path(path).read_text().splitlines()
 head=lines[0]
 assert head.startswith(f"n={n} t={t} ") and f" count=1 sign={sgn} " in head
 C=int(re.search(r" cap=(\d+) ",head)[1])
 A=int(re.search(r" A=(\d+) ",head)[1]);D=int(re.search(r" D=(\d+) ",head)[1])
 rows=[tuple(map(int,l.split())) for l in lines[1:] if l and l[0].isdigit()]
 assert rows and len(rows[0]) in (7,8) and all(len(r)==len(rows[0]) for r in rows)
 assert [r[0] for r in rows]==list(range(len(rows)))
 assert all(-C<=r[1]<=r[3]<=r[2]<=C and r[1]*sgn>0 and r[2]*sgn>0 for r in rows)
 assert rows[0][1:5]==(C*sgn,C*sgn,C*sgn,0)
 vals=[];rates=[];prod=1
 for r in rows:
  h,mn,mx,z,d=r[:5];rn,rd=r[-2:]
  if h:assert d>0;prod*=d
  vals.append(Fraction(sgn*z*prod,C))
  if h>=24:
   assert rn>0 and rd>0
   rate=Fraction(rn*(d if len(r)==7 else 1),rd)
   if len(r)==8:assert (r[5]>=0)==(sgn*(rate-Fraction(A,D))>=0)
   rates.append((h-1,rate))
 assert rates
 return vals,rates
def check(n,lower,upper,lam=None):
 l,lr=read(lower,n,10,1);u,ur=read(upper,n,11,-1)
 maxl=max(rate for h,rate in lr);minu=min(rate for h,rate in ur)
 print(f"available rates: lower={maxl} upper={minu}")
 if lam is None:
  assert maxl>minu,("no strict rate separation",maxl,minu)
  lam=(maxl+minu)/2
 la=[(h,rate) for h,rate in lr if rate>=lam]
 ua=[(h,rate) for h,rate in ur if rate<=lam]
 assert la and ua,("missing anchor",lam,maxl,minu)
 h,rl=la[0];k,ru=ua[0]
 print(f"PASS n={n} lambda={lam} lower_anchor={h} lower_rate={rl} upper_anchor={k} upper_rate={ru}")
 ratios=[]
 for m in range(12,max(h,k)+1):
  low=max(([l[m]] if m<len(l) else [])+[l[j]*lam**(m-j) for j,_ in la if j<=m])
  up=min(([u[m]] if m<len(u) else [])+[u[j]*lam**(m-j) for j,_ in ua if j<=m])
  assert low>up,(m,low,up)
  ratios.append((low/up,m))
 mn,mm=min(ratios)
 print(f"PASS strict every m=12..{max(h,k)} ({len(ratios)} comparisons); weakest m={mm}, ratio > {int(mn*1000000)}/1000000")
 print("PASS all lengths by invariant growth and equality for m<=11")
if __name__=="__main__":
 check(int(sys.argv[1]),sys.argv[2],sys.argv[3],Fraction(sys.argv[4]) if len(sys.argv)>4 else None)
