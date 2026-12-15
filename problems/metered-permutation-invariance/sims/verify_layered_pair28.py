"""Layerwise exact signed count-growth gate; full-only rate anchor shifted by t.
Rows h carry d_h(0..t), rate of f_(h-1), and memory census."""
from fractions import Fraction as Q
from pathlib import Path
import re,sys
def read(path,n,t,sgn):
 lines=Path(path).read_text().splitlines();head=lines[0]
 assert head.startswith(f"n={n} t={t} ") and f"layerwise=1 sign={sgn}" in head
 C=int(re.search(r" cap=(\d+) ",head)[1]);A=int(re.search(r" A=(\d+) ",head)[1]);D=int(re.search(r" D=(\d+) ",head)[1]);F=int(re.search(r" full=(\d+) ",head)[1])
 rows=[tuple(map(int,l.split())) for l in lines[1:] if l and l[0].isdigit()]
 assert rows and all(len(r)==t+12 for r in rows),(t,[len(r) for r in rows[:2]])
 assert [r[0] for r in rows]==list(range(len(rows)))
 S=[1]*(t+1);vals=[];rates=[];peakmax=keepmax=0
 for h,mn,mx,z,*rest in rows:
  ds=rest[:t+1];sl,rn,rd,peak,keep,hidden,full=rest[t+1:]
  assert -C<=mn<=z<=mx<=C and mn*sgn>0 and mx*sgn>0
  if h:
   assert all(d>0 for d in ds) and ds[t-1]==ds[t] and full==F
   S=[ds[p]*S[min(p+1,t)] for p in range(t+1)]
  else:assert ds==[0]*(t+1) and mn==mx==z==C*sgn
  assert 0<=keep<=hidden<=full and peak>=keep
  peakmax=max(peakmax,peak);keepmax=max(keepmax,keep)
  vals.append(Q(sgn*z*S[0],C))
  if h>=24:
   assert rn>0 and rd>0
   rate=Q(rn,rd);assert (sl>=0)==(sgn*(rate-Q(A,D))>=0)
   if h-1+t<len(rows):rates.append((h-1+t,rate))
 assert rates
 print(f"meter={t} full={F} maximum retained={keepmax} maximum extra={peakmax} cells")
 return vals,rates
def check(n,lower,upper,lam=None):
 l,lr=read(lower,n,10,1);u,ur=read(upper,n,11,-1)
 maxl=max(r for _,r in lr);minu=min(r for _,r in ur)
 print(f"available full rates (with shifted empty anchors): lower={maxl} upper={minu}")
 if lam is None:
  assert maxl>minu,("no strict rate separation",maxl,minu)
  lam=(maxl+minu)/2
 la=[(h,r) for h,r in lr if r>=lam];ua=[(h,r) for h,r in ur if r<=lam]
 assert la and ua,("missing anchor",lam,maxl,minu)
 h,rl=la[0];k,ru=ua[0]
 print(f"PASS n={n} lambda={lam} shifted lower_anchor={h} lower_rate={rl} shifted upper_anchor={k} upper_rate={ru}")
 ratios=[]
 for m in range(12,max(h,k)+1):
  low=max(([l[m]] if m<len(l) else [])+[l[j]*lam**(m-j) for j,_ in la if j<=m])
  up=min(([u[m]] if m<len(u) else [])+[u[j]*lam**(m-j) for j,_ in ua if j<=m])
  assert low>up,(m,low,up)
  ratios.append((low/up,m))
 mn,mm=min(ratios);print(f"PASS strict every m=12..{max(h,k)} ({len(ratios)} comparisons); weakest m={mm}, ratio > {int(mn*1000000)}/1000000")
 print("PASS all lengths by full-only invariant growth and equality for m<=11")
if __name__=="__main__":check(int(sys.argv[1]),sys.argv[2],sys.argv[3],Q(sys.argv[4]) if len(sys.argv)>4 else None)
