#!/usr/bin/env python3
from gap_glue103 import verify, decode
ROW=[5,5,7,10,4,[1,2,3,3,4,5,5],[1,2,2,3,4,5,5,6,7,7],
     -6,"b76ed",-6,"b76dd",[0,1,2,2,4,5,6],"19f5db76eddb"]
print("PASS",verify(ROW))
A,B,f,g,a,P,F,G=decode(ROW)
s,p,q,R,C=ROW[:5]
t,delta=-5,1
assert -R<t<R
assert f(t)+delta-f(t-1) in (0,1)
assert f(t+1)-f(t)-delta in (0,1)
assert g(f(t)+delta+f(t-s))==t
assert g(f(t+s)+f(t)+delta)==t+s
u,v=-R-s-10,R+s+10
while g(u)+g(u-s)>=t:u-=s+q+2*p
while g(v)+g(v-s)<=t:v+=s+q+2*p
assert all(g(n)+g(n-s)!=t for n in range(u,v+1))
print("PASS free site f",t,delta)
