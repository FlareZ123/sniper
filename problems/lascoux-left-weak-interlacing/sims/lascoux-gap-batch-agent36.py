import itertools,subprocess,os,sys
from fractions import Fraction
def trim(a):
 while a and a[-1]==0:a.pop()
 return a
def rem(a,b):
 a=[Fraction(x) for x in a];b=[Fraction(x) for x in b]
 while len(a)>=len(b):
  c=a[-1]/b[-1];d=len(a)-len(b)
  for i,v in enumerate(b):a[i+d]-=c*v
  trim(a)
 return a
def realroot(a):
 if len(a)<=1:return True
 b=[i*v for i,v in enumerate(a)][1:]
 while b:
  if b[-1]<=0 or len(b)!=len(a)-1:return False
  a,b=b,[-v for v in rem(a,b)]
 return True
def actual(h):
 while sum(h)==0:
  new=[];x=0
  for v in h[:-1]:x+=v;new.append(x)
  assert x+h[-1]==0
  h=trim(new)
 return h
n=int(sys.argv[1]);exe=sys.argv[2];count=0;rows=0;env=dict(os.environ,OMP_NUM_THREADS='1')
for gap in itertools.product(range(3),repeat=n-1):
 if not any(gap):continue
 lam=[sum(gap[i:]) for i in range(n-1)]+[0]
 p=subprocess.run([exe,str(n),*map(str,lam)],stdout=subprocess.PIPE,stderr=subprocess.DEVNULL,text=True,env=env,check=True)
 for l in p.stdout.splitlines():
  w,d,*h=l.split();h=list(map(int,h))
  if any(gap[i]==0 and w[i]>w[i+1] for i in range(n-1)):continue
  h=actual(h);assert all(x>=0 for x in h)
  if not realroot(h):print('FAIL',lam,w,h,flush=True);sys.exit(1)
  rows+=1
 count+=1
 if count%10==0:print('shapes',count,'minimal reps',rows,flush=True)
print('DONE shapes',count,'rows',rows,flush=True)
