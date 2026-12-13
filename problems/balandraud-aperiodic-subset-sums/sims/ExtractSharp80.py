from math import isqrt
F=lambda m:1+(m+1)**2//4
D=lambda x:(x-1).bit_length()
J=lambda x:D(x)+D(D(x))
A=lambda h:isqrt(4*h-5)-1 if h%2 else min(isqrt(4*h-5)-1,h//2-1)
def Z(c,L):
 c=max(c,0);k,r=divmod(c,L);return 1+(L-r)*(F(k)-1)+r*(F(k+1)-1)
def trim(m,h):
 if h%2==0:return 0
 q=m//4;r=0
 while F(r)<h:r+=1
 cap=h-1-h//2
 if (h+3)//2<=q:cap=min(cap,1)
 if 2*r<=q:cap=min(cap,max(0,3*r-2-h//2))
 t=2*(J(h)-1)
 if cap<=1:t=min(t,cap*(J(h)-1))
 if h+1<=q:t=min(t,cap)
 return t
rows=0
for m in range(256,800):
 for h in range(2,m+1):
  a=A(h);B=2*m//7;t=trim(m,h);L=h//2
  assert h*Z(m-a-B-t,L)>=F(m),(m,h,a,t)
  rows+=a+1
assert rows==8916329
print('PASS',rows,'rows')
assert max(max(0,4*A(h)+2-h) for h in range(3,128,2))<=11
assert all(4*A(h)+2<=h and J(h)<=10 for h in range(73,128,2))
for h in range(129,144,2):
 r=0
 while F(r)<h:r+=1
 assert 3*r-2<=h//2
print('PASS small bin constants')
