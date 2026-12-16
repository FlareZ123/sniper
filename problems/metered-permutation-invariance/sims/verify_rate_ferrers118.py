"""Exact two-sided count-growth anchor checker, no floating-point sign tests."""
import sys
from pathlib import Path
from fractions import Fraction
CAP=32760
def read(path,sgn,t):
 lines=Path(path).read_text().splitlines()
 assert lines[0].startswith(f"n=24 t={t} ") and f" count=1 sign={sgn} " in lines[0]
 rows=[tuple(map(int,l.split())) for l in lines[1:] if l and l[0].isdigit()]
 assert rows and all(len(r)==7 for r in rows)
 assert [r[0] for r in rows]==list(range(len(rows)))
 assert all(-CAP<=r[1]<=r[3]<=r[2]<=CAP and r[1]*sgn>0 and r[2]*sgn>0 for r in rows)
 assert rows[0][1:5]==(CAP*sgn,CAP*sgn,CAP*sgn,0)
 vals=[];prod=1
 for h,mn,mx,z,d,rn,rd in rows:
  if h:assert d>0;prod*=d
  vals.append(Fraction(sgn*z*prod,CAP))
 return rows,vals
def gate(path,sgn,lam):
 rows,vals=read(path,sgn,10 if sgn==1 else 11)
 eligible=[r for r in rows if r[0]>=24 and r[5]>0 and r[6]>0 and sgn*(Fraction(r[4]*r[5],r[6])-lam)>=0]
 assert eligible,("no rate certificate",rows[-1],lam)
 r=eligible[0];h=r[0]-1;rate=Fraction(r[4]*r[5],r[6])
 print(f"PASS sign={sgn} anchor={h} exact_rate={rate} target={lam}")
 return h,vals
if __name__=="__main__":
 if len(sys.argv)==3:gate(sys.argv[1],int(sys.argv[2]),Fraction(929,40))
 else:
  lam=Fraction(sys.argv[3]) if len(sys.argv)==4 else Fraction(929,40)
  h,l=gate(sys.argv[1],1,lam);k,u=gate(sys.argv[2],-1,lam)
  ratios=[]
  for m in range(23,max(h,k)+1):
   low=max(l[m] if m<len(l) else 0,l[h]*lam**(m-h) if m>=h else 0)
   up=min(u[m] if m<len(u) else u[k]*lam**(m-k),u[k]*lam**(m-k) if m>=k else u[m])
   assert low>up,(m,low,up)
   ratios.append(low/up)
  print(f"PASS all-length n24 count envelopes; finite m=23..{max(h,k)}; min ratio > {int(min(ratios)*1000000)}/1000000")
