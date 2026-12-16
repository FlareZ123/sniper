#!/usr/bin/env python3
import exceptional_degree9_agent25 as z
from itertools import product
from collections import Counter
V=list(product(range(3),repeat=4))
W=[(1,2,0,0),(1,1,1,0),(1,1,2,2)]
N=8
def vec(*ps):return [z.at(p,j)%3 for p in ps for j in range(N)]
def sum_poly(ps):return z.add(*ps)
def co(v):return [x%3 for x in v]
def check_e9(degree=10):
 c=Counter();out=[]
 for w in W:
  for v in V:
   x,y,t=(v[0]+v[1])%3,(v[0]+v[2])%3,(v[1]+v[2])%3
   M=(x*x+y*y+t*t)%3
   if sum(v)%3 or not M or x*y*t%3 or sum(a*b for a,b in zip(w,v))%3 or sum(a*b*b for a,b in zip(w,v))%3:continue
   b=[(1,a) for a in v];H=(-M)%3
   for p in V:
    if sum(p)%3 or sum(a*c for a,c in zip(v,p))%3 or sum(a*a*c for a,c in zip(v,p))%3 or sum(a*c for a,c in zip(w,p))%3 or sum(a*d*c for a,d,c in zip(w,v,p))%3:continue
    # h=7, P index5, Q index1; Q degree <=1.
    qcols=[]
    for i in range(4):
     for j in range(2):qcols.append(vec(z.shift([1],j),z.sc(z.shift(b[i],j),2*w[i]),z.shift(z.mul(b[i],b[i]),j)))
    rhs=vec([0],z.sc(z.shift([sum(a*c*c for a,c in zip(w,p))],1),-1),z.sc(z.shift(z.add(*(z.sc(bi,pi*pi) for bi,pi in zip(b,p))),1),-1))
    for qs in z.linear(qcols,rhs):
     q=[qs[i*2:i*2+2] for i in range(4)];c['Q']+=1
     # r3: R index6, S index2. Pure P cube suppressed by opposite pair signed cube sum mod9.
     # quadratic r3: 2w b R+2w P Q =0; cubic r3: b^2 R + 2b P Q + S=0.
     # r4 quadratic: 2w b S+w Q^2+2T w P R=0;
     # cubic r4: b^2 S + b Q^2 + 2 T b P R+T P^2 Q=0.
     cols=[]
     for i in range(4):
      cols.append(vec([1],z.sc(b[i],2*w[i]),z.mul(b[i],b[i]),z.shift([2*w[i]*p[i]],1),z.sc(z.shift(b[i],1),2*p[i])))
     for i in range(4):
      cols.append(vec([0],[0],[1],z.sc(b[i],2*w[i]),z.mul(b[i],b[i])))
     rhs=vec([H],z.sc(z.add(*(z.sc(qi,2*wi*pi) for wi,pi,qi in zip(w,p,q))),-1),z.sc(z.add(*(z.sc(z.mul(bi,qi),2*pi) for bi,pi,qi in zip(b,p,q))),-1),z.sc(z.add(*(z.sc(z.mul(qi,qi),wi) for qi,wi in zip(q,w))),-1),z.sc(z.add(*(z.add(z.mul(bi,qi,qi),z.sc(z.shift(qi,1),pi*pi)) for bi,qi,pi in zip(b,q,p))),-1))
     for rs in z.linear(cols,rhs):
      c['RS']+=1;out.append((v,w,p,q,rs[:4],rs[4:]))
 print(c);return out

def check_e3():
 ns=Counter();nc=Counter();nl=Counter();invariants=Counter()
 for B,w,k,H,wi in z.shapes(10):
  key=k,wi;ns[key]+=1
  for D,E in z.corrections(B,w,k,H,10):
   nc[key]+=1
   if z.lift_test(B,D,E,w,k,10) is None:continue
   nl[key]+=1
   assert k==2 and w==(1,2,0,0)
   sign=1 if B[0][1]==2 else -1
   def flip(p,j):return tuple((a*sign**(3*i+j))%3 for i,a in enumerate(p))
   BB=[flip(p,0) for p in B];DD=[flip(p,2) for p in D];EE=[flip(p,1) for p in E]
   if BB[2] == (1,0,2,0):
    for g in (BB,DD,EE):g[2],g[3]=g[3],g[2]
   assert BB==[(1,2,0,0),(1,2,0,0),(1,2,1,0),(1,0,2,0)]
   assert DD==[(0,0,0),(0,0,0),(2,2,2),(1,2,1)]
   assert EE[0][3]==EE[1][3]==0 and (EE[2][3]+EE[3][3])%3==0
   assert EE[0][2]==EE[1][2]
   if EE[2][3]==0:assert EE[0][2]==1
   invariants[EE[0][2],EE[2][3]]+=1
 assert ns=={(1,2):4,(1,0):12,(2,0):4}
 assert nc=={(1,0):324,(2,0):972}
 assert nl=={(2,0):108}
 assert invariants=={(0,1):36,(1,0):36,(2,2):36}
 print('e3 shapes',ns,'corrections',nc,'lifts',nl,'canonical invariants',invariants)

def main():
 check_e3()
 out=check_e9();assert len(out)==4
 for v,w,p,q,R,S in out:
  assert w==(1,2,0,0) and v[:2]==(0,0) and (v[2]+v[3])%3==0 and v[2]!=0
  assert p==(0,0,0,0) and R==[2,2,0,0] and S==[1,1,0,0]
  c=q[0][0];assert c!=0
  assert q==[[c,0],[c,0],[(-c)%3,(-c*v[2])%3],[(-c)%3,(-c*v[3])%3]]
 print('e9 all four canonical invariants PASS')
if __name__=='__main__':main()
