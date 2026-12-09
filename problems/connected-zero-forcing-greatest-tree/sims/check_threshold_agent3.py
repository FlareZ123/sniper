from functools import lru_cache

def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return tuple(c)
def add(a,b):return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))
def ge(a,b):return len(a)>=len(b) and all(a[i]>=x for i,x in enumerate(b))
def Q(ls):
 a=(1,);b=(0,)
 for l in ls:
  z=(1,)*l;b=add(mul(b,z),(0,)*l+a);a=mul(a,z)
 return add(a,b)
@lru_cache(None)
def F(g,e):
 a,b=divmod(e,g);return Q((a+1,)*(g-b)+(a+2,)*b)
def prod(gs):
 p=(1,)
 for g,e in gs:p=mul(p,F(g,e))
 return p
def target(p,s):
 b,r=divmod(p,3)
 if s<=b:
  a,t=divmod(p,s);return ((a,0),)*(s-t)+((a+1,0),)*t
 if s==b+1:
  return ((3,0),)*(b-1)+((3,1),) if r==0 else ((3,0),)*(b-1)+((2,0),(2,0)) if r==1 else ((3,0),)*b+((2,0),)
 assert s==b+2
 if r==0:return ((3,0),)*(b-2)+((3,1),(3,1))
 if r==1:return ((3,0),)*(b-1)+((4,2),)
 return ((3,0),)*(b-1)+((2,0),(3,1))
def check_finite():
 count=0
 richs=[(),((1,1),),((2,1),),((3,1),),((3,2),),((4,2),),((3,1),(3,1))]
 for w in range(3,7):
  for rich in richs:
   W=sum(3*(e+1)-g for g,e in rich)
   for a in range((w-W)//2+1):
    z=w-W-2*a;gs=list(rich)+[(1,0)]*a+[(2,0)]*z
    p=sum(g for g,e in gs);s=sum(e+1 for g,e in gs)
    while p<5:p+=3;s+=1;gs.append((3,0))
    assert ge(prod(target(p,s)),prod(gs)),(w,gs,p,s)
    count+=1
 print('normalized finite residues',count,'PASS')
 c=[0]*3
 for h in range(4,26):
  for e in range(1,h-2):
   assert ge(prod([(2,0),(h-2,e-1)]),F(h,e));c[0]+=1
 for g in range(4,21):
  a=g//2;b=g-a;P=a*b
  for h in range(1,21):
   for e in range(1,31):
    old=prod([(g,0),(h,e)])
    if e>h or h<=P:
     assert ge(prod([(a,0),(b,0),(h,e-1)]),old);c[1]+=1
    elif h-2<=e<=h:
     new=prod([(2,0),(3,1),(4,3)]) if (g,h,e)==(4,5,5) else prod([(g-1,0),(2,0),(h-1,e-1)])
     assert ge(new,old),(g,h,e,new,old);c[2]+=1
 print('splitting grid',c,'PASS')
 a=prod([(3,1)]*3);b=prod([(3,0),(6,4)]);assert a[:3]==b[:3] and a[3]<b[3]
 a=prod([(2,0),(3,1),(3,1)]);b=prod([(3,0),(5,3)]);assert a[:3]==b[:3] and a[3]<b[3]
 a=prod([(4,1),(3,1)]);b=prod([(4,2),(3,0)]);assert ge(b,a) and b[3]>a[3]
 assert F(4,1)==prod([(2,0),(2,0)])
 a=prod([(4,2),(3,1)]);b=prod([(4,3),(3,0)]);assert a[-1]==b[-1] and a[-2]<b[-2]
 print('local nonexistence comparisons PASS')
@lru_cache(None)
def parts(n,k,lo=1):
 if k==0:return ((),) if n==0 else ()
 if k==1:return ((n,),) if n>=lo else ()
 return tuple((i,)+p for i in range(lo,n//k+1) for p in parts(n-i,k-1,i))
@lru_cache(None)
def comp(n,k):
 if k==1:return ((n,),)
 return tuple((i,)+p for i in range(n+1) for p in comp(n-i,k-1))
def census(P=14):
 count=0;cells=0
 for p in range(5,P+1):
  for s in range(1,p+2):
   ms=[0]*(s+1);pool=set()
   for b in range(1,s+1):
    for gs in parts(p,b):
     if b>1 and gs[-2]<2:continue
     for es in comp(s-b,b):
      if any(gs[i]==gs[i-1] and es[i]<es[i-1] for i in range(1,b)):continue
      pol=prod(zip(gs,es));assert len(pol)==s+1
      count+=1;pool.add(pol);ms=[max(x,y) for x,y in zip(ms,pol)]
   if s<=p//3+2:assert tuple(ms)==prod(target(p,s))
   else:assert tuple(ms) not in pool,(p,s,ms)
   cells+=1
 print('balanced group census',count,'profiles in',cells,'cells PASS')
if __name__=='__main__':
 import sys
 check_finite();census(int(sys.argv[1]) if len(sys.argv)>1 else 12)
