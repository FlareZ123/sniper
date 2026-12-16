from functools import lru_cache
from itertools import combinations_with_replacement

def mask(L,h,t,a,b,d):
 e=L**h
 return {0:1,L:1,t:1,e:-1,e+L:-1,2*e:1,2*e+L:1,e-L+a:1,e+b:1,e+L+d:1}
def coeff(u,L):
 @lru_cache(None)
 def B(n):
  if n<0:return 0
  if n==0:return 1
  return sum(v*B((n-j)//L) for j,v in u.items() if j<=n and (n-j)%L==0)
 return B
def witness2(L,h,a,b,d):
 typ=tuple(1 if r==L-1 else 2 if r==L-2 else 0 for r in (a,b,d))
 flag=0
 if typ in ((1,1,0),(1,1,2)) and (typ==(1,1,0) or h==2):
  flag=1
  if d==1: w='0'*(h-2)+'3';unit=2
  else:w='1' if h==2 else '0'*(h-3)+'21';unit=3
 elif typ in ((2,2,0),(1,2,0)):
  if h==2:w='1';unit=3
  elif h==3:w,unit=('41',3) if typ==(2,2,0) else ('13',2)
  else:w='0'*(h-3)+'21';unit=3 if typ==(2,2,0) else 1
 else:
  w='0'*(h-2)+'1';unit=1 if typ==(1,0,0) or (typ==(2,0,0) and h>=3) else 3
 m=unit+sum(int(x)*L**(i+1) for i,x in enumerate(w))
 return L**h*m+flag*L**(h-1),w,unit,flag
def check():
 counts=[0,0,0,0]
 for L in range(7,13):
  for d,b,a in combinations_with_replacement(range(1,L),3):
   for h in range(2,9):
    n,*_=witness2(L,h,a,b,d)
    assert coeff(mask(L,h,2*L,a,b,d),L)(n)==-1,(L,h,a,b,d,n)
    counts[0]+=1
   for t in range(2*L+1,L**2-2*L+1):
    n=L*(t+L+int(t==2*L+1));assert coeff(mask(L,2,t,a,b,d),L)(n)==-1
    counts[1]+=1
   if (a+b+d)%5:continue
   for h in [3,4,5]:
    for t in range(2*L+1,L**2-L):
     n=L**(h-1)*(t+L+int(t%L==1));assert coeff(mask(L,h,t,a,b,d),L)(n)==-1
     counts[2]+=1
    e=L**h
    for t in sorted(set([L**2+i for i in range(0,2*L)]+[e//2+i for i in range(0,2*L)]+[e-2*L-i for i in range(0,2*L)])):
     s=t%L
     if not(2<=s<=L-3 or (s in (1,L-2) and d!=L-1)):continue
     n=L**(h-1)*(t+L+int(s in (1,2)));assert coeff(mask(L,h,t,a,b,d),L)(n)==-1,(L,h,t,a,b,d)
     counts[3]+=1
  print(L,counts,flush=True)
 print('witness counts',counts)
if __name__=='__main__':check()
