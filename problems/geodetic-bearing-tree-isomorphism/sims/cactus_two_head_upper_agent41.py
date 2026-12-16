#!/usr/bin/env python3
"""Exact rational certificate for two explicit arm heads; no numerical hull dependency."""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement
from functools import lru_cache
from math import comb,gcd,isqrt
LAM=Q(13353,10000);K=2;H=5;D=10**10
GRID=(((2219583570, 2219583570, 2219583570, 2287894376), (2222857456, 2222857456, 2222857456, 1047865054), (2963809941, 2963809941, 0, 3055025360), (3324471759, 0, 3324471759, 1713393527), (3324471760, 0, 1662235880, 3350343525), (3329375355, 0, 3329375355, 784741298), (3490809183, 0, 2792647346, 2123376330), (3729022002, 0, 0, 3871947892), (3757849212, 0, 0, 3787090520)), ((2796766501, 1864511001, 1864511001, 2835344413), (3132480631, 1566240316, 1566240316, 3162923335), (3490809183, 1396323674, 2094485510, 2798096420), (3568568805, 1756833873, 878416937, 3574897930), (3704762426, 1481904972, 2963809941, 2222857456), (3962085876, 1864511001, 3729022002, 1398383251), (4002822869, 1970620490, 0, 4040072392), (4029284607, 1973527155, 0, 4031801075), (4182801388, 4182801388, 0, 2171559864), (4215136541, 4215136541, 0, 2123968091), (4439167140, 2219583570, 4439167140, 554895893), (4445714911, 2963809941, 2963809941, 740952486), (4445714911, 4445714911, 0, 1047865054), (4661277501, 3729022002, 0, 2835344413)), ((4182801388, 0, 3137101041, 3147974907), (4464687047, 0, 1970620490, 3971912579), (4498073974, 0, 1105211248, 4510359992), (4808484116, 0, 4433896101, 2114170963), (4837158341, 0, 4698720947, 1141089693)), ((4907074454, 0, 0, 4907859499), (4896361560, 0, 0, 4913716186)), ((4944155763, 0, 0, 4944152698),), ((4938275441, 0, 0, 4938275447),))
EXTRA=('(()((()((()())))))','((()())(()((()()))))','((()(()))(()((()()))))','((()((()())))(()((()((()()))))))','(((()())(()((()()))))((()(()))(()((()())))))','(((()())(()((()()))))((()((()())))(()((()((()())))))))','(((()(()))(()((()()))))((()((()())))(()((()((()())))))))','((((()())(()((()()))))((()(()))(()((()())))))(((()())(()((()()))))((()((()())))(()((()((()()))))))))','((((()())(()((()()))))((()(()))(()((()())))))(((()(()))(()((()()))))((()((()())))(()((()((()()))))))))','(((((()())(()((()()))))((()(()))(()((()())))))(((()())(()((()()))))((()((()())))(()((()((()()))))))))((((()())(()((()()))))((()(()))(()((()())))))(((()(()))(()((()()))))((()((()())))(()((()((()())))))))))')
L=()
def U(t):return (t,)
def P(t,s):return tuple(sorted((t,s)))
def parse(s):
 stack=[]
 for i,c in enumerate(s):
  if c=='(':stack.append([])
  elif c==')':
   t=tuple(sorted(stack.pop()));assert len(t)<=2
   if stack:stack[-1].append(t)
   else:assert i+1==len(s);return t
  else:raise ValueError(s)
 raise ValueError(s)
def show(t):return '('+''.join(map(show,t))+')'
@lru_cache(None)
def size(t):return 1+sum(map(size,t))
@lru_cache(None)
def trees(n):
 if n==1:return (L,)
 out={U(t) for t in trees(n-1)}
 for i in range(1,(n-1)//2+1):
  for t in trees(i):
   for s in trees(n-1-i):out.add(P(t,s))
 return tuple(sorted(out))
@lru_cache(None)
def ab(t):
 if not t:return 1,(1,)
 if len(t)==1:
  a,b=ab(t[0]);return a,(a,)+b
 s,t=t;a,b=ab(s);c,e=ab(t);m=max(len(b),len(e));b=b+(0,)*(m-len(b));e=e+(0,)*(m-len(e))
 if s==t:return comb(a+1,2)+sum(comb(z+1,2) for z in b),(0,)+tuple(a*z for z in b)
 return a*c+sum(z*y for z,y in zip(b,e)),(0,)+tuple(c*z+a*y for z,y in zip(b,e))
def state(t):return min(H,next(i for i,z in enumerate(ab(t)[1]) if z))
@lru_cache(None)
def normalize(t):
 a,b=ab(t);den=LAM**(size(t)+1);b=b+(0,)*max(0,K+2-len(b));return Q(a)/den,tuple(Q(z)/den for z in b)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def det(M):
 if not M:return 1
 return sum((-1)**i*x*det([row[:i]+row[i+1:] for row in M[1:]]) for i,x in enumerate(M[0]))
def normal(ps):
 n=len(ps[0]);M=[tuple(x-y for x,y in zip(p,ps[0])) for p in ps[1:]]
 return tuple((-1)**i*det([r[:i]+r[i+1:] for r in M]) for i in range(n))
ACTIVE=tuple(tuple([0]+[i for i in range(1,K+1) if h==0 or i>=h]+[K+1]) for h in range(H+1))
def facets(h):
 vs=GRID[h];act=ACTIVE[h];assert any(all(v[j]>0 for j in act) for v in vs)
 assert all(v[j]==0 for v in vs for j in range(K+2) if j not in act)
 res=set()
 # Positive-normal facets of each coordinate projection suffice; proof in manuscript.
 for k in range(1,len(act)+1):
  for J in combinations(act,k):
   ps=sorted(set(tuple(v[j] for j in J) for v in vs))
   for vs0 in combinations(ps,k):
    n=normal(vs0)
    if max(n)<0:n=tuple(-z for z in n)
    if min(n)<=0:continue
    r=dot(n,vs0[0]);g=gcd(*n);n=tuple(z//g for z in n);r//=g
    if any(dot(n,p)>r for p in ps):continue
    res.add((tuple(n[J.index(j)] if j in J else 0 for j in range(K+2)),r))
 assert res
 return tuple(sorted(res))
FACETS=tuple(facets(h) for h in range(H+1))
V=tuple(tuple(tuple(Q(z,D) for z in v) for v in vs) for vs in GRID)
guards=0
def le(a,b,label):
 global guards
 assert a<=b,label
 guards+=1
def inside(h,head,x2,label):
 global guards
 assert all(z>=0 for z in head) and x2>=0
 assert all(head[j]==0 for j in range(K+1) if j not in ACTIVE[h])
 for n,r in FACETS[h]:
  rhs=Q(r,D)-dot(n[:-1],head)
  assert rhs>=0,(label,h,'linear')
  assert n[-1]**2*x2<=rhs**2,(label,h,'quadratic')
  guards+=2

def ceilroot(q):
 scale=10**17;r=Q(isqrt(q.numerator*scale**2//q.denominator)+1,scale);le(q,r*r,'ceilroot');return r

def main():
 E={t for n in range(1,8) for t in trees(n)}|set(map(parse,EXTRA));assert len(E)==57
 for t in E:le(normalize(t)[0],1,'exception A')
 for h,vs in enumerate(V):
  for a,*rest in vs:le(a,1,'vertex A')
 finite=0
 for t in ({U(t) for t in E}|{P(t,s) for t,s in combinations_with_replacement(sorted(E),2)})-E:
  a,b=normalize(t);inside(state(t),(a,*b[1:K+1]),dot(b[K+1:],b[K+1:]),('finite',show(t)));finite+=1
 for h,vs in enumerate(V):
  for vi,v in enumerate(vs):
   a=v[0];b=(a if h==0 else Q(0),*v[1:-1]);x=v[-1]
   inside(0,(a/LAM,*(q/LAM for q in b[:K])),(b[K]**2+x*x)/LAM**2,('unary',h,vi))
   for j,ws in enumerate(V):
    for wi,w in enumerate(ws):
     c=w[0];e=(c if j==0 else Q(0),*w[1:-1]);y=w[-1];z=tuple(c*u+a*v for u,v in zip(b,e));A=a*c+dot(b,e)+x*y
     inside(min(H,1+min(h,j)),(A,*z[:K]),z[K]**2+(c*x+a*y)**2,('binary',h,vi,j,wi))
   for t in E:
    c,e=normalize(t);j=state(t);d2=dot(e[max(K+1,h):],e[max(K+1,h):]);f2=dot(e[K+1:],e[K+1:]);le(d2,f2,'mixed convexity');d=ceilroot(d2)
    A=a*c+dot(b,e[:K+1])+d*x;z=tuple(c*u+a*v for u,v in zip(b,e[:K+1]));X2=z[K]**2+c*c*x*x+f2*a*a+2*c*a*d*x
    inside(min(H,1+min(h,j)),(A,*z[:K]),X2,('mixed',h,vi,show(t)))
 print('finite',finite,'guards',guards,'facets',tuple(map(len,FACETS)))
 print('PASS');return True
if __name__=='__main__':assert main()
