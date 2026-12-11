"""Exact rational certificate for D > 697/100 using A59 quadratic reverse threshold
and A70 rank-one coverage profiles. No optimizer or third-party dependency."""
from fractions import Fraction as F
from itertools import accumulate
import json
from pathlib import Path
D=F(697,100); C=F(847,200)
ROWS=[([56,80],[128,64],1152),([58,77],[128,64],1152),([61,71],[128,64],1152),([62,68],[128,64],1152),([33,43,73,84],[64,64,48,16],1280),([29,41,69,82],[48,80,32,32],1283),([25,36,47,73],[32,32,64,64],1280),([36,48,72],[64,64,64],1280),([64],[192],1152),([48],[192],1344),([44,64],[48,144],1229),([60,72],[120,72],1152),([64,68],[96,96],1152),([56,68],[48,144],1200),([64,68],[48,144],1152)]
def profiles(ts,cap):
 if not ts:yield ()
 else:
  for n in range(cap//ts[0]+1):
   for rest in profiles(ts[1:],cap-n*ts[0]):yield (n,)+rest

def coverage(tests):
 rows=[];old_count=0;new_count=0
 for ts,ws,rhs in ROWS:
  assert ts==sorted(set(ts)) and 0<ts[0] and ts[-1]<96 and len(ts)==len(ws) and min(ws)>0 and sum(ws)==192
  v=list(accumulate(ws))
  for X in profiles(ts,191):
   s=sum(x*a for x,a in zip(X,v)); q=sum(x*a*a for x,a in zip(X,v)); m=max([a for x,a in zip(X,v) if x]+[0]);assert s*s-q<=(rhs-768)*(s-m);old_count+=1
  rows.append((ts,[F(w,192) for w in ws],F(rhs,1536)))
 for test in tests:
  ts,a,c,den,ls=test['ts'],test['a'],test['c'],test['den'],test['lambda']
  assert test['rden']==8 and test['vden']==4
  assert ts==sorted(set(ts)) and 0<ts[0] and ts[-1]<96 and len(ts)==len(a)==len(c) and min(a)>=0 and min(c)>=0 and den==sum(a)>0
  vectors=[]
  for vs,r,l in ls:
   assert vs and sorted(set(t for t,v in vs))==[t for t,v in vs] and all(t in ts and v>0 for t,v in vs) and r>=0 and l>=0
   v=[dict(vs).get(t,0) for t in ts];vectors.append((list(accumulate(v)),r,l))
  for X in profiles(ts,191):
   N=list(reversed(list(accumulate(reversed(X)))));L=128*sum((x-y) for x,y,n in zip(a,c,N) if n);R=0
   for v,r,l in vectors:
    s=sum(x*z for x,z in zip(X,v));q=sum(x*z*z for x,z in zip(X,v));R+=l*(8*r*s-8*(s*s-q))
   assert L<=R,(test,X,L,R);new_count+=1
  br=F(sum(c),den)+sum(F(l,den)*F(r,8)**2 for vs,r,l in ls)
  rows.append((ts,[F(w,den) for w in a],(1+br)/2))
 print('PASS coverage',old_count,new_count,flush=True)
 return rows

def make_dual(rows,data):
 N,S,T=data['N'],data['S'],data['T'];bins=data['bins'];assert N%192==0 and N>0 and S>0 and T>0
 assert bins==sorted(set([96]+[t for ts,ws,rhs in rows for t in ts]))
 B=[t*N//192 for t in bins];assert B[-1]==N//2
 scores=[[sum(w for t,w in zip(ts,ws) if t<b) for b in bins]for ts,ws,rhs in rows]
 anchors=[]
 for k,xx,ll in data['anchors']:
  assert len(xx)==len(B) and min(xx)>=0 and sum(xx)==T and len(ll)==len(rows) and min(ll)>=0
  lam=[F(l,S) for l in ll];L=[sum(z*v for z,v in zip(lam,row)) for row in zip(*scores)];rhs=sum(z*row[2] for z,row in zip(lam,rows))
  scale=N*10**10;cc=[(scale*v).__floor__() for v in L];rr=(scale*rhs).__ceil__();p0=[];p=0;lookup=dict(zip(B,xx))
  for j in range(1,N//2+1):
   p0.append(p);p+=lookup.get(j,0)
  anchors.append((k,p0,cc,rr))
 def dual(b):
  nearest=sorted(anchors,key=lambda a:abs(F(a[0],1000)-b))[:2]
  best=F(0);zzden=N*b.denominator;znum=b.numerator;S0=10**10
  for k,p0,cc,rr in nearest:
   ei=0;vg=[];acc=0
   for j,p in enumerate(p0,1):
    z=znum*j
    if z>=zzden:g=e=0
    elif p*zzden <= T*(zzden-z):
     g=(S0*2*p*zzden*zzden)//(T*z*z);e=(-S0*p*p*zzden*zzden)//(T*T*z*z)
    else:
     g=(S0*2*(zzden-z)*zzden)//(z*z);e=(-S0*(zzden-z)**2)//(z*z)
    ei+=e;acc+=g;vg.append(acc)
   res=F(ei+min(acc-vg[j-1]+c for j,c in zip(B,cc))-rr,scale)
   best=max(best,res)
  return best
 return dual

def base(y):return y*y/D*(1-y+y**3/D)**2+2/y

def deriv(y):
 z=1-y+y**3/D
 return 2*y/D*z*z+2*y*y/D*z*(-1+3*y*y/D)-2/(y*y)

def check_positive(dual):
 assert D<8 and D>0 and 1-2+8/D>0 and -1+12/D>0
 assert base(F(23,10))>1 and deriv(F(23,10))>0
 gaps=[]
 for j in range(2000,2300):
  a,b=F(j,1000),F(j+1,1000);c=(a+b)/2
  gap=base(c)-abs(deriv(c))*(b-a)/2+dual(b)-1
  gaps.append(gap)
  assert gap>0,(j,float(gap))
 print('PASS positive intervals',len(gaps),'min margin',float(min(gaps)),min(gaps),flush=True)

def check_negative(dual):
 assert F(2057,1000)**2<C
 assert D-F(2090,1000)**2>0 and (D-F(2090,1000)**2)**2 < D
 X=F(2641,1000);assert X*X>D
 gaps=[];mins=[]
 for j in range(10285,10450):
  a,b=F(j,5000),F(j+1,5000)
  if b*b<=C:continue
  if D-a*a<=0 or (D-a*a)**2<D:continue
  p=max(C,a*a);A=(D-p)**2/D;assert A>0
  minnum=None
  for k in range(2000):
   t,u=F(k,2000),F(k+1,2000)
   s=min(F(1),(1-u)**2/A);T=1-X*(1-s)
   L=C*t+4*(1-u*u)**2*max(F(0),T-u)
   if minnum is None or L<minnum:minnum=L
  gap=minnum**2/(D*b*b)+2/b+dual(b)-1
  gaps.append(gap);mins.append((gap,j,minnum));assert gap>0,(j,float(gap),float(minnum))
 print('PASS nonpositive intervals',len(gaps),'boxes',len(gaps)*2000,'min margin',float(min(gaps)),min(gaps),'argmin',min(mins)[1],flush=True)

if __name__=='__main__':
 here=Path(__file__).parent
 tests=json.load(open(here/'new_coverage_tests.json'));data=json.load(open(here/'scalar_anchors.json'))
 dual=make_dual(coverage(tests),data)
 check_positive(dual);check_negative(dual)
