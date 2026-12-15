"""Numerical diagnostics only; not a proof of real-parameter existence.
Install mpmath; run python check_fixed.py. 400-digit relative-bracket tests.
"""
import mpmath as m
m.mp.dps = 400
V=lambda x,y:(m.mpf(x),m.mpf(y))
add=lambda x,y: (x[0]+y[0],x[1]+y[1])
sub=lambda x,y: (x[0]-y[0],x[1]-y[1])
mul=lambda t,x: (t*x[0],t*x[1])
dot=lambda x,y:x[0]*y[0]+x[1]*y[1]
D2=lambda x,y:dot(sub(x,y),sub(x,y))
norm=lambda x:m.sqrt(dot(x,x))
lerp=lambda a,b,t:add(a,mul(t,sub(b,a)))
orient=lambda a,b,c:sub(b,a)[0]*sub(c,a)[1]-sub(b,a)[1]*sub(c,a)[0]
A=V(0,0);B=V(1,0)
def setup(C):
 a=norm(sub(C,B));b=norm(C)
 if a>b:C=V(1-C[0],C[1]);a,b=b,a
 U=mul(1/b,C);Vb=mul(1/a,sub(C,B));alpha=U[0];beta=-Vb[0];tau=(1+1/beta)/2;R0=2/alpha
 for k in range(2,100):
  ep=m.mpf(10)**(-k);d=1-ep;P=V(ep,0);W=V(ep/2,0);Q=add(B,mul(tau*ep,Vb));R1=mul(R0*ep,U)
  if not (tau*ep<a and R0*ep<b and norm(Q)>d):continue
  v=sub(Q,W);aa=dot(v,v);bb=2*dot(W,v);cc=dot(W,W)-d*d
  l=(-bb+m.sqrt(bb*bb-4*aa*cc))/(2*aa);O=lerp(W,Q,l)
  if min(orient(P,R1,Q),orient(P,A,Q))==0:continue
  if not all(orient(P,R,O)<0 and orient(R,Q,O)<0 and orient(Q,P,O)<0 for R in [A,R1]):continue
  if not all(D2(x,y)<d*d for j,x in enumerate([C,R1,O,Q]) for y in [C,R1,O,Q][j+1:]):continue
  if not (D2(P,Q)<d*d and D2(P,O)<d*d and D2(B,O)<d*d and dot(U,O)>R0*ep/2):continue
  return C,d,P,Q,O,U,R0,ep
 raise RuntimeError('no small eps')
def greedy(C,O,Q,R,d,k):
 u=m.mpf(0);us=[u];Du=sub(C,R);Dw=sub(Q,O)
 for i in range(k):
  if u==1:us.append(u);continue
  left=[lerp(R,C,u),lerp(O,Q,u)];g=1-u
  for x in left:
   for y,v in zip(left,[Du,Dw]):
    z=sub(y,x);aa=dot(v,v);bb=2*dot(z,v);cc=dot(z,z)-d*d
    assert cc<0, (u,cc)
    disc=m.sqrt(bb*bb-4*aa*cc)
    rt=(-2*cc)/(bb+disc) if bb>=0 else (-bb+disc)/(2*aa)
    g=min(g,rt)
  u+=g
  if u>=1:u=m.mpf(1)
  us.append(u)
 return us
def test(C,counts):
 C,d,P,Q,O,U,R0,ep=setup(C);errs=[]
 for n in counts:
  k=n-2;hi=R0;lo=hi/2
  while greedy(C,O,Q,mul(lo*ep,U),d,k)[-1]==1:
   hi=lo;lo/=2
   assert lo>m.mpf("1e-350"), "precision exhausted"
  for _ in range(180):
   mid=(lo+hi)/2;R=mul(mid*ep,U)
   us=greedy(C,O,Q,R,d,k)
   if us[-1]==1:hi=mid
   else:lo=mid
  r=hi;R=mul(r*ep,U);us=greedy(C,O,Q,R,d,k)
  quads=[[A,P,O,R],[B,Q,O,P]]+[[lerp(R,C,u),lerp(R,C,v),lerp(O,Q,v),lerp(O,Q,u)] for u,v in zip(us,us[1:])]
  assert r>0 and all(v>u for u,v in zip(us,us[1:])),(C,n,r,us)
  for quad in quads:
   o=[orient(quad[i],quad[(i+1)%4],quad[(i+2)%4]) for i in range(4)]
   assert all(x>0 for x in o) or all(x<0 for x in o),(C,n,quad,o)
   dm=max(D2(x,y) for j,x in enumerate(quad) for y in quad[j+1:]);errs.append(abs(dm-d*d))
  area=lambda p:abs(sum(p[i][0]*p[(i+1)%len(p)][1]-p[i][1]*p[(i+1)%len(p)][0] for i in range(len(p)))/2)
  assert abs(sum(area(q) for q in quads)-area([A,B,C]))<m.mpf('1e-50')
 assert max(errs)<m.mpf('1e-35'),(C,max(errs))
 return ep,max(errs)
if __name__=='__main__':
 tris=[V('0.5',m.sqrt(3)/2),V('0.5','0.5'),V('0.5','0.0001'),V('0.99999','0.0001')]
 for C in tris:
  ep,err=test(C,[3,4,5,9,20]);print(tuple(map(lambda x:m.nstr(x,7),C)), 'eps',m.nstr(ep,3),'maxerr',m.nstr(err,3),flush=True)
 print('PASS',len(tris),'shapes, 20 count/shape combinations')
