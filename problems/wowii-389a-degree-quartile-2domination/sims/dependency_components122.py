from fractions import Fraction as Q
from itertools import product
from math import prod
p=Q(1,4);s=1-p;u=Q(11,25);R=10000;D=24
F=lambda n:1-s**n-n*p*s**(n-1)
def ceil(x):return (x.numerator+x.denominator-1)//x.denominator
q={}
for h in (1,2):
 for d in range(3,D+1):
  tau=min(1,u/F(d-1));n=d-1-h
  q[h,d]=tuple(ceil(R*tau*(1 if d==D or j>=2 else (1-s**n if j==1 else F(n)))) for j in range(h+1))
patterns={2:[((0,1),),((0,1),(0,1))],3:[((0,1),(1,2)),((0,1),(1,2),(0,2)),((0,1,2),),((0,1,2),(0,1)),((0,1,2),(0,1,2))]}
limits={2:(Q(1,4),Q(7,10)),3:(Q(1,6),Q(43,100))}
for r,pats in patterns.items():
 for pat in pats:
  h=tuple(sum(i in e for e in pat) for i in range(r))
  states=[(3**(len(pat)-sum(z)),tuple(sum(v for v,e in zip(z,pat) if i in e) for i in range(r))) for z in product((0,1),repeat=len(pat))]
  den=4**len(pat)*R**r;maxa=maxb=0
  for d in product(range(3,D+1),repeat=r):
   x=tuple(q[i,j] for i,j in zip(h,d));A=B=0
   for w,j in states:
    y=tuple(xi[ji] for xi,ji in zip(x,j));a=prod(y)
    b=R*sum(prod(y[k] for k in range(r) if k!=i) for i in range(r))-(r-1)*a
    A+=w*a;B+=w*b
   maxa=max(maxa,A);maxb=max(maxb,B)
  assert Q(maxa,den)<=limits[r][0] and Q(maxb,den)<=limits[r][1],(r,pat,Q(maxa,den),Q(maxb,den))
  print(r,pat,float(Q(maxa,den)),float(Q(maxb,den)),flush=True)
P=((u,Q(1)),limits[2],limits[3]);A=[Q(1)];B=[Q(1)]
for c in range(1,31):
 A.append(max(A[c-r]*a for r,(a,b) in enumerate(P,1) if r<=c))
 B.append(max(A[c-r]*(b-a)+B[c-r]*a for r,(a,b) in enumerate(P,1) if r<=c))
weights={3:Q(430,1000),4:Q(207,1000),5:Q(24,1000),6:Q(-127,1000)}
tail=Q(-188,1000)
for c in range(3,31):
 gain=min(F(c),u*F(c)/F(c-1))
 assert p+s*B[c]-gain<=weights.get(c,tail),(c,p+s*B[c]-gain)
for c in range(3,10):
 assert s*(Q(c,c-1)*u-B[c])<=Q(11,30)
assert s*u*Q(10,9)==Q(11,30)
assert F(30)>=u
bin_tail=lambda k:u**k+k*(1-u)*u**(k-1)
assert p-u+s*bin_tail(11)<=tail
margin=sum(weights.values())+4*tail
assert margin==Q(-109,500)
assert margin+Q(59,100)*Q(11,30)==Q(-1,600)
print('Histogram:',margin,'with 100J<=59M bound:',margin+Q(59,100)*Q(11,30))
# Independent A47 scalar replay
p,u,v,lam=Q(31,200),Q(8,25),Q(49,200),Q(12,125);s=1-p
F1=lambda k:1-s**k
F2=lambda k:1-s**k-k*p*s**(k-1)
def B47(c,l,z):
 no=Q(1);one=Q(0)
 for x in [1-z]*c+[p]*l:
  no,one=no*(1-x),one*(1-x)+no*x
 return no+one
W47={3:Q(518888,10**6),4:Q(133522,10**6),5:Q(13889,10**6),6:Q(-67840,10**6),7:Q(-132271,10**6)}
for d in range(3,10):
 for l in range(d):
  c=d-l
  if c<=l or c<2:continue
  t=int(c==2);z=v if t else u
  for r in ([1] if l>=2 else [0,1]):
   U=v if r else u
   if l==0:g=min(F2(c),U*F2(c)/F2(c-1))
   elif l==1:g=min(F1(c)/2,U*F1(c)/F1(c-1))
   else:g=min(U,F1(c)/2)
   assert p+s*B47(c,l,z)-g-lam*(r-2*t)<=W47.get(d,p-u)
for c in range(2,8):
 for l in range(c):
  if c+l<3:continue
  z=v if c==2 else u
  H=c*z*(s**l/Q(c-1)+ (l*p*s**(l-1)/c if l else 0))
  assert s*(H-B47(c,l,z))<=Q(5,16)
assert s*u*Q(8,7)<Q(5,16)
assert F2(9)>u and F1(8)>2*u and F1(6)/2>v
assert lam-(u-v)>s*B47(6,0,u)
assert s*(u/s)**8*(u+10*(1-u))/(p*p*9)<1
assert (u/s)**7*(s*(u+9*(1-u))+u*p)/p<1
assert 3*u<2*s
margin47=sum(W47.values())+3*(p-u)
assert margin47==Q(-7203,250000)
assert margin47+Q(92,1000)*Q(5,16)==Q(-31,500000)
print('A47 independent exact scalar replay:',margin47,'inclusive bracket',Q(-31,500000))
