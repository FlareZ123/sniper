"""Exact rational count-envelope comparison using the proven meter-11 hazard."""
import sys
from pathlib import Path
from fractions import Fraction
CAP=32760
def read(path,sgn,t):
 lines=Path(path).read_text().splitlines()
 assert lines[0].startswith(f"n=24 t={t} ") and f" count=1 sign={sgn} A=4649 D=200 " in lines[0]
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
def lower_gate(path):
 rows,vals=read(path,1,10)
 h,mn,mx,z,d,rn,rd=rows[-1]
 assert h>=24 and rn>0 and rd>0 and Fraction(d*rn,rd)>=Fraction(4649,200),(h,d,rn,rd)
 print(f"PASS lower anchor={h-1} exact_rate={d*rn}/{rd}")
 return h-1,vals
if __name__=="__main__":
 if len(sys.argv)==2:lower_gate(sys.argv[1])
 else:
  h,l=lower_gate(sys.argv[1]);rows,u=read(sys.argv[2],-1,11)
  assert len(u)>=24
  lam=Fraction(4649,200);ratios=[]
  for m in range(23,h+1):
   up=u[23]*lam**(m-23)
   assert l[m]>up,(m,l[m],up)
   ratios.append(l[m]/up)
  print(f"PASS all-length n24 count envelopes; finite m=23..{h}; min ratio {float(min(ratios)):.9f}")
