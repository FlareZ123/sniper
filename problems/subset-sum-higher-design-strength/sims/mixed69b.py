from mixed69 import *
def low(h,k):
 s,r=divmod(k,3);B=C(h-3,s-1);A=C(h-3,s);D=C(h-3,s-2)
 L=[abs(5*B-D),abs(A-5*B),3*abs(A-B)][r]
 diff=(B+D) if r==0 else (A+B)
 P=C(h-2,s-1) if r==0 else C(h-2,s)
 return L,diff,P

def fail(h,k,j,c):
 L,diff,P=low(h,k)
 return tuple(i for i,cond in enumerate([L<=j+2*c,3*diff*diff<=4*j*j,P<=j+2*c]) if cond)
if __name__=='__main__':
 import math,collections
 cnt=0;bad=[];bad2=[];counts=collections.Counter();last=collections.Counter()
 for h,k in gen():
  cnt+=1;j,c=scalar(h,k)
  if fail(h,k,j,c):
   bad.append((3*h,k))
   for G in structures(3*h):
    j,c=exact_bounds(3*h,k,G); fs=fail(h,k,j,c)
    if fs:
     bad2.append((G,k,fs));counts.update(fs)
     for i in fs:last[i]=max(last[i],3*h)
 assert cnt==32497 and len(bad)==541 and len(bad2)==56
 assert counts=={0:21,1:11,2:43}
 print('scalar',cnt,'fail',len(bad),'group fails',len(bad2),'phase counts',counts,'max',last)
 print('orders',sorted(set(math.prod(G) for G,*_ in bad2)))
