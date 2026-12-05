"""Exact trace-plane norm prescription for q<=9; finite tests, not the proof."""
import rank6_orbit_agent47 as orbit
from functools import reduce

def run(p,m):
 f=orbit.Field(p,m);q=f.q;Q=f.Q;J=q**3+1;N=Q-1;H2=N//(q*q-1)
 add,mul,pw,div,sub,neg=f.add,f.mul,f.pw,f.div,f.sub,f.neg
 F=lambda x:pw(x,q);F2=lambda x:pw(x,q*q);F3=lambda x:pw(x,q**3)
 K=[0]+[f.ex[i*J] for i in range(q**3-1)]
 L=[0]+[f.ex[i*H2] for i in range(q*q-1)]
 FF=[0]+[f.ex[i*(N//(q-1))] for i in range(q-1)]
 def summ(*args):return reduce(add,args,0)
 def prod(*args):return reduce(mul,args,1)
 theta=next(x for x in L if x not in FF and add(x,F(x))==(0 if p!=2 else 1))
 delta=mul(theta,theta) if p!=2 else add(mul(theta,theta),theta)
 def coeff(x):
  b=div(sub(x,F(x)),sub(theta,F(theta)))
  a=sub(x,mul(theta,b));assert a in FF and b in FF
  return a,b
 def evalc(x,s,t,u):return summ(pw(x,3),neg(mul(s,pw(x,2))),mul(t,x),neg(u))
 def find(s,options):
  for t,u in options:
   if all(evalc(x,s,t,u) for x in FF):
    z=next(x for x in K if not evalc(x,s,t,u))
    assert z not in FF
    return z
  raise AssertionError('no irreducible cubic')
 # Check the trace-plane image exactly without constructing its basis.
 image={summ(x,F(x),F2(x)) for x in range(Q)}
 assert len(image)==q**4 and all(add(y,F3(y)) in FF for y in image)
 pairs=0;counts=[0,0]
 for n in L[1:]:
  if n in FF:
   a=None
   for s in FF:
    t=sub(sub(s,n),add(1,1));u=neg(1)
    if all(evalc(x,s,t,u) for x in FF):
     a=next(x for x in K if not evalc(x,s,t,u));break
   assert a is not None and pw(a,H2)==neg(1) and pw(sub(a,1),H2)==n
   b=next(x for x in K[1:] if pw(x,q-1)==neg(a));y=mul(theta if p!=2 else 1,b);counts[0]+=1
  elif p!=2:
   A,B=coeff(div(neg(pw(theta,3)),n));assert A
   s=div(add(delta,B),A);c=div(B,A)
   z=find(s,[(t,sub(mul(c,t),div(1,A))) for t in FF]);y=add(1,mul(theta,z));counts[1]+=1
  else:
   A,B=coeff(div(1,n));assert B
   s=add(1,div(add(1,A),B));c=div(A,B)
   z=find(s,[(t,summ(mul(c,t),mul(delta,summ(1,s,c)),mul(c,add(1,s)))) for t in FF]);y=add(theta,z);counts[1]+=1
  assert y in image and y
  a=pw(y,q-1);v=sub(a,1)
  assert v and pw(v,H2)==n
  # Direct rank-three kernel check for constructed polynomial.
  # Kernel is P_S^{-1}(F_q*y); no exhaustive scan per target needed.
  z=next(x for x in range(Q) if summ(x,F(x),F2(x))==y)
  assert summ(F3(z),neg(mul(v,F2(z))),neg(mul(v,F(z))),neg(mul(a,z)))==0
  pairs+=1
 print('q',q,'trace image',len(image),'ground targets',counts[0],'non-ground targets',counts[1],'all',pairs,'PASS',flush=True)
for p,m in [(2,1),(3,1),(2,2),(5,1),(7,1),(2,3),(3,2)]:run(p,m)
