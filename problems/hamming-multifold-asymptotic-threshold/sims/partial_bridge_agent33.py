#!/usr/bin/env python3
"""Exact box exclusion for partial-Z bridge model, 1<=n<=20."""
S=2**20
S2=S*S
S3=S2*S
S4=S2*S2
for n in range(1,21):
 stack=[(0,n*S,0,S,0)];seen=leaves=depth=0
 while stack:
  dl,dh,sl,sh,h=stack.pop();seen+=1;depth=max(depth,h)
  q=S2+dl*S+n*sl*sl+2*sl*S
  # 240n times variance-based difference q^2/80 - upper numerator
  gv=3*n*q*q-240*n*sh*sh*S2-240*(dh-3*S)*S3-20*n*dh*S3+20*dl*dl*S2
  # 720 times no-bridge-based difference q^2/80 - upper numerator
  gn=9*q*q-720*sh*sh*S2-8*(S+dh)**2*S2
  if gv>=0 or gn>=0:
   leaves+=1;continue
  # split longest normalized interval, exact integer endpoints
  if dh-dl>=n*(sh-sl):
   m=(dl+dh)//2
   assert dl<m<dh,(n,dl,dh,sl,sh,gv,gn)
   stack.extend([(dl,m,sl,sh,h+1),(m,dh,sl,sh,h+1)])
  else:
   m=(sl+sh)//2
   assert sl<m<sh,(n,dl,dh,sl,sh,gv,gn)
   stack.extend([(dl,dh,sl,m,h+1),(dl,dh,m,sh,h+1)])
 assert seen==2*leaves-1
 print('PASS',n,seen,leaves,depth)
