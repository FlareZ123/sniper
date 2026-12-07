import pf4_interval_agent35 as a
from pf4_interval_agent35 import I,Bounds,gv,indices,SCALE
import sys,time

def test(B,k,t):
 try:
  x=B.xs(k,t,3)
  if any(v.l<0 or v.h>=SCALE for v in x):return False
  g=[gv(x[i],x[i-1],x[i+1]) for i in range(1,6)]
  if any(v.l<=0 for v in g):return False
  h=[(g[j]**2-x[j+1]**3*g[j-1]*g[j+1])/(1-x[j+1]) for j in range(1,4)]
  if any(v.l<=0 for v in h):return False
  return (h[1]**2-x[3]**4*h[0]*h[2]).l>0
 except (ValueError,AssertionError):return False

def cell(qlo,qhi,slo,shi,small,ix,depth=0,maxdepth=24):
 B=Bounds(I(qlo,qhi),I(slo,shi),small)
 fail=[(k,t) for k,t in ix if not test(B,k,t)]
 for f in [B.power,B.u,B.r,B.ss,B.x]:f.cache_clear()
 stats[0]+=1;stats[1]+=len(ix);stats[2]=max(stats[2],depth);stats[3]+=len(ix)-len(fail)
 if not fail:return
 if depth>=maxdepth or max(qhi-qlo,shi-slo)<=1:
  print('FAILED',depth, (I(qlo,qhi),I(slo,shi)),fail[:20],flush=True);raise RuntimeError('unproved')
 if qhi-qlo>=shi-slo:
  m=(qhi+qlo)//2
  cell(qlo,m,slo,shi,small,fail,depth+1,maxdepth);cell(m,qhi,slo,shi,small,fail,depth+1,maxdepth)
 else:
  m=(shi+slo)//2
  cell(qlo,qhi,slo,m,small,fail,depth+1,maxdepth);cell(qlo,qhi,m,shi,small,fail,depth+1,maxdepth)

if __name__=='__main__':
 ix=lambda minimum=2,maximum=None:indices(K=16,T=42,minimum=minimum,maximum=maximum)
 regimes={
 'A':(I.rat(1,2).l,I.rat(1,2).h,0,I.rat(1,4).h,True,ix()),
 'B':(0,I.rat(1,3).h,0,I.rat(1,3).h,False,ix()),
 'C':(0,I.rat(1,8).h,I.rat(1,2).l,I.rat(1,2).h,False,ix(3)),
 'D':(I.rat(1,7).l,I.rat(1,7).h,I.rat(1,2).l,I.rat(1,2).h,False,ix(4)),
 'E':(0,I.rat(1,10).h,I.rat(1,2).l,I.rat(1,2).h,False,ix(2,2)),
 }
 for name in (sys.argv[1:] or regimes):
  stats=[0,0,0,0];start=time.monotonic();cell(*regimes[name]);print(name,'PASS',stats,'seconds',time.monotonic()-start,flush=True)
