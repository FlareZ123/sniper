"""Finite-order D=5 saturated block-credit certificates (A33).

The LP only proposes multipliers. Each accepted inequality is recomputed over Q,
including a box correction for any rounding residual. No topology sampling or
floating-point sign test is used to prove an upper bound. Run with Python 3 and
SciPy/NumPy, with assertions enabled, alongside A71's two certificate scripts.
"""
import numpy as np
from scipy.optimize import linprog
from nb_d5_entrance_connectivity71 import (
    F, C, RHO, LAM, BETA, M, K1, DC, S0, RS, NVAR, linrow, n, t, bnd_rows
)
from nb_d5_joint_layers71_aggregate import ROWS as GROUPS

def joint_rows(q):
    rows=[]
    def add(d,b,name): rows.append((linrow(d),F(b),name))
    add({2:1,1:-F(323,1000)},F(169,1000)*q-F(138,1000)-F(180,169),'cactus2')
    for (L,R),nums in GROUPS.items():
      a,b,d,z,u,th,*ls=map(lambda x:F(x,10**9),nums)
      coef={0:-u,1:-z}
      for i in range(L,R+1):
        coef[t(i)]=th;coef[n(i)]=coef.get(n(i),0)-th*C/F(i*(i+1))
      coef[n(R)]=coef.get(n(R),0)-a
      for k,l in zip(range(3,R+1),ls):
        coef[n(k)]=coef.get(n(k),0)-2*l;coef[n(k-1)]=coef.get(n(k-1),0)+2*l
      corr=max(0,-(a+b*q-2*d+u*F(q,q-1)))
      add(coef,b*q+a-2*d+corr,f'joint {L}-{R}')
    return rows

def rows_extra(q,h,p):
 extra=[]
 for r in range(h,7):
  # q^2/(q(q-1)-(q-1-r)N+k) >= 2q/t - S/t^2 (t chosen degree scale)
  for t0 in range(max(2,h-1),q+4):
   d={0:-1,n(r):F(q-1-r,t0*t0),1:-F(1,t0*t0)}
   b=F(q*(q-1),t0*t0)-F(2*q,t0)
   extra.append((linrow(d),b,f'density {r}/{t0}'))
  # stronger endpoint-cut size nontrivial edge budget if min internal degree h>=5
  if h>=3 and r<2*(h-1):
   # low cut, nontriv smaller side >= h when h<=q/2 (else no nontriv)
   t=min(h,q//2+1)
   # max number tree edges with both sides >=t <= max(0,q-2*t+1)
   # singleton cut low vertex degree<=r, baseline reciprocals
   a=F(1,max(5,r))-F(1,q-1)
   if a>0:extra.append((linrow({0:-1,n(r):a}),-F(q,q-1)+a*max(0,q-2*t+1),f'lowcut singleton {r}'))
 return extra

def cases(q,h):
 yield (7,0)
 for r in range(h,7):
  for s in range(2,q//2+1):
   if s*(h+1-s)>r or (q-s)*(h+1-(q-s))>r:continue
   yield r,s

def branch(q,h,p,r0,s):
 extra=rows_extra(q,h,p)
 for r in range(h,r0):
  a=F(1,max(5,r))-F(1,q-1)
  extra.append((linrow({0:-1,n(r):a}),-F(q,q-1),f'singletons {r}'))
  if r<5:extra.append((linrow({n(r):5-r,1:-1}),F(0),f'singleton stubs {r}'))
 if s==0:return extra
 # There exists a cut of size <=r0 with sides s,q-s. k_i min deficits.
 v=q-s
 u=s*(s-1)+r0;w=v*(v-1)+r0
 k1=max(0,5*s-u);k2=max(0,5*v-w)
 extra.append((linrow({1:-1}),F(-k1-k2),'cut stubs'))
 for t1 in range(5,q):
  for t2 in range(5,q):
   t=min(t1,t2);const=F(2*s,t1)-F(u+k1,t1*t1)+F(2*v,t2)-F(w+k2,t2*t2)+F(k1+k2,t*t)
   extra.append((linrow({0:-1,1:-F(1,t*t)}),-const,f'cut harmonic {t1},{t2}'))
 return extra

def leafcap(q,p):
 e=F(3*p,4*(q-1))*(1-F(4,3*p+1))**2
 return (1-e/(p-1))**(p-1)

def branch2(q,h,p,r0,s):
 extra=branch(q,h,p,r0,s)
 # leaf bound for singleton cuts, nontrivial cuts may exist at r>=r0.
 # In such a case use min possible smaller side from min degree.
 for r in range(h,7):
  minsize=next((j for j in range(2,q//2+1) if j*(h+1-j)<=r),q//2+1)
  max_nontriv=0 if r<r0 else max(0,q-2*minsize+1)
  cap=max(leafcap(q,d) for d in range(h,r+1))
  a=(F(1,max(5,r))-F(1,q-1))/cap
  extra.append((linrow({0:-1,n(r):a}),-F(q,q-1)+a*max_nontriv,f'leaf {r}'))
  if r<5:extra.append((linrow({n(r):F(5-r)/cap,1:-1}),F(5-r)*max_nontriv/cap,f'leaf stubs {r}'))
 # nested singleton cut reserves. use unweighted upper count or p-specific probability cap
 if r0>h:
  last=r0-1;co={0:-1}
  for r in range(h,last+1):
   a=F(1,max(5,r))-(F(1,max(5,r+1)) if r<last else F(1,q-1))
   cap=max(leafcap(q,d) for d in range(h,r+1))
   co[n(r)]=a/cap
  extra.append((linrow(co),-F(q,q-1),'nested leaf'))
  if h<5:
   co={1:-1}
   for r in range(h,min(5,r0)):
    cap=max(leafcap(q,d) for d in range(h,r+1));co[n(r)]=1/cap
   extra.append((linrow(co),F(0),'nested stubs'))
 return extra

def root_new(q,h,p):
 def correction(d):
  a=F(1,max(5,d)); val=F(1,h)-F(1,d) if d<=2*h else F(d,4*h*h)
  return C*a*val
 if p<5:return 1+2*LAM+correction(p)-M
 return max(1+LAM+F(1,d*(d+1))+correction(d)-M for d in range(max(h,5),q))

def branch3(q,h,p,r0,s,kfixed):
 extra=branch2(q,h,p,r0,s)
 if kfixed is None:
  extra.append((linrow({1:-1}),F(-6),'k tail'))
  return extra
 k=kfixed
 extra.extend([(linrow({1:1}),F(k),'k exact upper'),(linrow({1:-1}),F(-k),'k exact lower')])
 # refine nontrivial minimum side with exact deficit k
 for r in range(h,7):
  minsize=next((j for j in range(2,q//2+1) if j*(h+1-j)<=r and j*(6-j)-r<=k and (q-j)*(6-(q-j))-r<=k),q//2+1)
  B=0 if r<r0 else max(0,q-2*minsize+1)
  cap=max(leafcap(q,d) for d in range(h,r+1))
  a=(F(1,max(5,r))-F(1,q-1))/cap
  extra.append((linrow({0:-1,n(r):a}),-F(q,q-1)+a*B,f'leaf exactk {r}'))
  if r<5:
   maxlow=k//(5-r)
   extra.append((linrow({n(r):1}),B+maxlow*cap,f'exactk low {r}'))
  if r<r0 and r<5 and p<5:
   # root contributes a known deficit 5-p; if p>r, not counted among low p
   maxlow=(k-(5-p))//(5-r)+(1 if p<=r else 0)
   extra.append((linrow({n(r):1}),maxlow*cap,f'exactk root {r}'))
 return extra

def kcases(q,h,p,r,s):
 lo=max(0,5-p)
 if s:lo=max(lo,max(0,s*(6-s)-r)+max(0,(q-s)*(6-(q-s))-r))
 hi=max(0,5-h)*q
 for k in range(lo,min(5,hi)+1):yield k
 if hi>=6:yield None

def finrows(q,h,p,r0,s,kfixed):
 extra=branch3(q,h,p,r0,s,kfixed)
 for r in range(h,7):
  # maximal nontrivial cuts in a tree, given reference deficit and min degree
  minsize=next((j for j in range(2,q//2+1) if j*(h+1-j)<=r and (kfixed is None or j*(6-j)-r<=kfixed and (q-j)*(6-(q-j))-r<=kfixed)),q//2+1)
  B=0 if r<r0 else max(0,q-2*minsize+1)
  c=C/F(r*(r+1)); a=F(1,max(5,r))-F(1,q-1)
  extra.append((linrow({t(r):1,n(r):-c*(1-F(2,q-1))}),F(0),f'finite W {r}'))
  extra.append((linrow({t(r):1,n(r):-c*(1-F(1,max(5,r))-F(1,q-1))}),c*a*B,f'singleton W {r}'))
 return extra

def leafcap_max(p,Pmax):
 e=F(3*p,4*Pmax)*(1-F(4,3*p+1))**2
 return (1-e/(p-1))**(p-1)

def caprows(q,h,p,r0,s,kfixed):
 extra=finrows(q,h,p,r0,s,kfixed)
 if s==0:return extra
 v=q-s
 # Biconnectedness prevents all cut edges at one vertex of either nonsingleton side.
 D1=min(q-1,max(5,s+r0-2));D2=min(q-1,max(5,v+r0-2));D=max(D1,D2)
 extra.append((linrow({0:-1}),-F(s,D1)-F(v,D2),'cut cap A'))
 for r in range(h,7):
  minsize=next((j for j in range(2,q//2+1) if j*(h+1-j)<=r and (kfixed is None or j*(6-j)-r<=kfixed and (q-j)*(6-(q-j))-r<=kfixed)),q//2+1)
  B=0 if r<r0 else max(0,q-2*minsize+1)
  c=C/F(r*(r+1)); a=F(1,max(5,r))-F(1,D)
  extra.append((linrow({t(r):1,n(r):-c*(1-F(2,D))}),F(0),f'cut cap W {r}'))
  if a>=0:
   extra.append((linrow({t(r):1,n(r):-c*(1-F(1,max(5,r))-F(1,D))}),c*a*B,f'cut cap singleton W {r}'))
   cap=max(leafcap_max(d,D) for d in range(h,r+1))
   al=F(1,max(5,r))-F(1,min(D1,D2))
   if al>=0:extra.append((linrow({0:-1,n(r):al/cap}),-F(s,D1)-F(v,D2)+al*B/cap,f'cut cap leaf {r}'))
  extra.append((linrow({t(r):1,n(r):-c*(1-F(1,D1)-F(1,D2))}),c*(F(1,D1)-F(1,D2))*(v-1),f'cut cap side W {r}'))
 # exact deficit k permits integer-balancing improvement on reciprocal bound of two sides.
 if kfixed is not None:
  U=s*(s-1)+r0;V=v*(v-1)+r0
  def bal(j,total,D):
   total=min(total,j*D)
   if total<5*j:return None
   m,b=divmod(total,j);return F(j-b,m)+F(b,m+1)
  possible=[]
  for ks in range(kfixed+1):
   a,b=bal(s,U+ks,D1),bal(v,V+kfixed-ks,D2)
   if a is not None and b is not None:possible.append(a+b)
  if possible:extra.append((linrow({0:-1}),-min(possible),'integer cut harmonic'))
 return extra

def solve5(q,h,p,r,s,k):
    rows=bnd_rows(q,h,p)+joint_rows(q)+caprows(q,h,p,r,s,k)
    alpha0=F(13,100)
    obj=linrow({0:-DC-2*K1*alpha0,1:S0-LAM,**{t(r):1 for r in RS}})
    const=(BETA-RHO+K1*alpha0**2)*q+root_new(q,h,p)
    A,b,_=zip(*rows)
    res=linprog(-np.array(obj,float),A_ub=np.array(A,float),b_ub=np.array(b,float),bounds=(0,None),method='highs')
    assert res.success,(q,h,p,r,s,k,res.message)
    return res,rows,obj,const

# Exact rational verification: solver only proposes nonnegative weights.
def certificate(q,h,p,r,s,k):
    res,rows,obj,const=solve5(q,h,p,r,s,k)
    assert res.success,(q,h,p,r,s,k,res.message)
    weights=[F(max(0,round(-x*10**9)),10**9) for x in res.ineqlin.marginals]
    co=[F(0)]*NVAR; rhs=F(0)
    for (row,b,_),y in zip(rows,weights):
        if y:
            rhs+=y*b
            co=[a+y*x for a,x in zip(co,row)]
    hi=[F(q,max(5,h)),F(q*max(0,5-h))]+[F(q-1)]*5+[C*F(q-1,i*(i+1)) for i in RS]
    lo=[F(q,q-1),F(max(0,5-p))]+[F(0)]*10
    for i in RS:
        if i<h:hi[n(i)]=hi[t(i)]=F(0)
    bound=const+rhs+sum((x-y)*(H if x>y else L) for x,y,H,L in zip(obj,co,hi,lo))
    assert bound<0,(q,h,p,r,s,k,bound)
    return bound

def main():
    domains=[(6,5,11,13),(5,5,11,18),(4,5,11,21),(4,4,20,24),(3,5,21,24),(3,3,21,24),(3,4,26,29)]
    count=0
    for h,p,l,u in domains:
        ncase=0;worst=F(-100)
        for q in range(l,u+1):
            for r,s in cases(q,h):
                for k in kcases(q,h,p,r,s):
                    bound=certificate(q,h,p,r,s,k);ncase+=1;worst=max(worst,bound)
        count+=ncase;print('PASS',h,p,l,u,ncase,worst,float(worst),flush=True)
    Q=F(-679770865363,94500000000000);B=F(46464926144928152333,125725099500000000000)-F(1,36)
    assert Q*48+B<0
    print('PASS h2 p2 q>=48',Q*48+B,'total',count,flush=True)
if __name__=='__main__':main()
