"""Integer/Fraction gate for a common block multiplier of signed count envelopes."""
from fractions import Fraction
from pathlib import Path
from math import prod
import re,sys
def read(path,n,t,sgn):
 lines=Path(path).read_text().splitlines();head=lines[0]
 assert head.startswith(f"n={n} t={t} ") and f" count=1 sign={sgn} " in head
 def field(k):return int(re.search(r" "+k+r"=(-?\d+)(?: |$)",head)[1])
 C,L,P,Q,N,k=map(field,("cap","L","weightP","weightQ","norm","block"))
 assert C>0 and P>0 and Q>0 and k>0 and 1<=L<=n
 G=n-L
 assert N==(min(C,C*P**t//Q**t) if G else C)>0
 rows=[tuple(map(int,l.split())) for l in lines[1:] if l and l[0].isdigit()]
 assert rows and all(len(r)==7 for r in rows) and [r[0] for r in rows]==list(range(len(rows)))
 assert all(-C<=r[1]<=r[3]<=r[2]<=C and r[1]*sgn>0 and r[2]*sgn>0 for r in rows)
 initials=[]
 for p in range(t+1):
  for S in range(1<<p):
   ages=[t-p+1+i for i in range(p) if not (S>>i&1)]
   h=len(ages)
   if p-h>L or h>G:continue
   lo=min(ages) if h and h==G else 0
   hi=max(ages) if h else 0
   e=hi if (sgn>0)==(P>=Q) else lo
   initials.append(sgn*N*Q**e//P**e)
 assert rows[0][1:5]==(min(initials),max(initials),sgn*N,0)
 prodD=[1];vals=[];rates=[]
 for h,mn,mx,z,d,rn,rd in rows:
  if h:
   assert d>0;prodD.append(prodD[-1]*d)
  vals.append(Fraction(sgn*z*prodD[h],N))
  if h>=k and h%k==0:
   assert rn>0 and rd>0
   rates.append((h-k,Fraction(prodD[h]//prodD[h-k]*rn,rd)))
  else:assert rn==0 and rd==1
 assert rates
 return vals,rates,k
def check(n,lower,upper,R=None):
 l,lr,k=read(lower,n,10,1);u,ur,k2=read(upper,n,11,-1);assert k==k2
 maxl=max(r for _,r in lr);minu=min(r for _,r in ur)
 print(f"available block-{k} rates: lower={maxl} upper={minu}")
 if R is None:
  assert maxl>minu,("no strict block rate separation",maxl,minu)
  R=(maxl+minu)/2
 la=[(h,r) for h,r in lr if r>=R];ua=[(h,r) for h,r in ur if r<=R]
 assert la and ua and R>0
 hl,rl=la[0];hu,ru=ua[0]
 # Every later finite dot is a scalar seed via unrounded T^r of its anchor.
 def bound(vals,h,m,lower):
  candidates=([vals[m]] if m<len(vals) else [])
  candidates += [vals[j]*R**((m-j)//k) for j in range(h,min(m+1,len(vals))) if (m-j)%k==0]
  assert candidates
  return (max if lower else min)(candidates)
 H=max(hl,hu,12)
 ratios=[]
 for m in range(12,H+k):
  lo=bound(l,hl,m,True);up=bound(u,hu,m,False)
  assert lo>up,(m,lo,up)
  ratios.append((lo/up,m))
 mn,mm=min(ratios)
 print(f"PASS n={n} block={k} R={R} lower_anchor={hl} lower_rate={rl} upper_anchor={hu} upper_rate={ru}")
 print(f"PASS strict every m=12..{H+k-1}; weakest m={mm}, ratio > {int(mn*1000000)}/1000000")
 print("PASS all lengths by block growth; equality m<=11")
if __name__=="__main__":
 check(int(sys.argv[1]),sys.argv[2],sys.argv[3],Fraction(sys.argv[4]) if len(sys.argv)>4 else None)
