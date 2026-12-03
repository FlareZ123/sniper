from collections import Counter, defaultdict
T=[(0,h) for h in range(2,6)]+[(1,h) for h in range(1,6)]
E=[s+h-1 for s,h in T]
L=[6*e-4*(e%2)-h*(h-1) for (s,h),e in zip(T,E)]
C=[h*(h-1)//2 for s,h in T]
O=[e%2 for e in E]
S=[h*s for s,h in T]
def prof(a,b,total=48):
 err=5*b+a-126; slack=6*(6*total-252)-4*total
 def rec(i,left,ls,x):
  if i==len(T):
   if left:return
   c=sum(v*h for v,h in zip(x,S)); o=sum(v*h for v,h in zip(x,O)); co=sum(v*h for v,h in zip(x,C)); g=x[0];t=x[2];n5=x[3];l0=slack-ls
   if total==48 and t>7:return
   yield c,o,co,g,t,n5,l0,tuple(x)
   return
  cap=left//E[i]
  if L[i]:cap=min(cap,ls//L[i])
  for n in range(cap+1):
   yield from rec(i+1,left-E[i]*n,ls-L[i]*n,x+[n])
 yield from rec(0,err,slack,[])
for a,b in [(23,25),(24,24)]:
 total=a+b; slack=6*(6*total-252)-4*total
 A=defaultdict(list);B=defaultdict(list)
 for p in prof(a,b,total):A[p[0]].append(p)
 for p in prof(b,a,total):B[p[0]].append(p)
 num=0; H=Counter();AA=set();BB=set();allpairs=[]
 for cross,pa in A.items():
  for p in pa:
   for q in B.get(cross,[]):
    ca,oa,ca2,ga,ta,n5a,la,xa=p;cb,ob,cb2,gb,tb,n5b,lb,xb=q
    if total==48 and ta+tb>7:continue
    lA=2*cb2-4*a+4*oa;lB=2*ca2-4*b+4*ob
    if lA<0 or lB<0:continue
    assert la+lb+lA+lB==slack
    if 2*(2*ga-b)>3*lA or 2*(2*gb-a)>3*lB:continue
    if any(n and h>sum(xb[4:]) for (s,h),n in zip(T,xa) if s):continue
    if any(n and h>sum(xa[4:]) for (s,h),n in zip(T,xb) if s):continue
    da=sorted([h for (s,h),n in zip(T,xa) if s for _ in range(n)],reverse=True)
    db=sorted([h for (s,h),n in zip(T,xb) if s for _ in range(n)],reverse=True)
    if any(sum(da[:i])>sum(min(i,x) for x in db) for i in range(1,len(da)+1)):continue
    if sum(h*(h-1)//2 for h in da)>len(db)*(len(db)-1)//2 or sum(h*(h-1)//2 for h in db)>len(da)*(len(da)-1)//2:continue
    da0=sum((h-1)*n for (s,h),n in zip(T,xa))
    db0=sum((h-1)*n for (s,h),n in zip(T,xb))
    if da0 < b-14 or db0<a-14:continue
    if ca2 < 2*b-35 or cb2 < 2*a-35:continue
    if xa[-1] or xb[-1]:continue
    pa0=max(0,4-(da0-(b-14)));pb0=max(0,4-(db0-(a-14)))
    ma=sum(h*n for (s,h),n in zip(T,xa) if h>=2);mb=sum(h*n for (s,h),n in zip(T,xb) if h>=2)
    if ma>(5-pa0)*b or mb>(5-pb0)*a:continue
    num+=1;H[cross,ta+tb]+=1;AA.add(p);BB.add(q);allpairs.append((p,q,lA,lB))
 print(a,b,'compatible',num,'distinct',len(AA),len(BB),'cross',sorted(set(p[0] for p in AA)))
 print('deficit pairs',Counter((sum((h-1)*v for (s,h),v in zip(T,q[-1])),sum((h-1)*v for (s,h),v in zip(T,p[-1]))) for p,q,*_ in allpairs))
 for name,side,n in [('A',BB,a),('B',AA,b)]:
  print(name,'max shadow profiles:')
  for p in sorted(side,key=lambda p:p[-1]):
   x=p[-1];d=sum((h-1)*v for (s,h),v in zip(T,x))
   if d<=n-11:print(' ',d,x,'C',p[2])
 assert num==({23:164,24:219}[a])
 if a==24:
  tight=[(p[-1],q[-1],lA,lB) for p,q,lA,lB in allpairs if sum((h-1)*n for (s,h),n in zip(T,p[-1]))==13 or sum((h-1)*n for (s,h),n in zip(T,q[-1]))==13]
  assert sorted(tight)==[((10,0,1,0,5,0,0,0,0),(10,0,1,0,5,0,0,0,0),0,0),((13,0,0,0,5,0,0,0,0),(13,0,0,0,5,0,0,0,0),2,2)]
