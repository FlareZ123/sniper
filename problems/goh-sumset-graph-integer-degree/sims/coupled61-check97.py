"""Exact certificate checker for the weighted F61 deep-defect quotient.
Uses only the Python standard library. Run alongside coupled61-cert97.json.
Column order: unordered nonzero differences, sum labels, U-minus-point labels.
Certificate values: [constraint_index, integer_multiplier]; equalities first,
then >= inequalities. A feasible nonnegative vector would imply 0 >= positive.
"""
import json
from pathlib import Path
from functools import lru_cache
from collections import Counter
P=61
@lru_cache(None)
def mass_bound(a,b,u):
 return min(a*b,min(a,b)*u,a*b-max(k*(min(P,a+b-k)-u) for k in range(min(a,b)+1)))

def prior_filter(b,c,s,T):
 t=(T+1)//2;g=c-t;u=P-s
 if t>min(c,u) or T>2*c-1:return False
 if c*t>mass_bound(c,c,u):return False
 if (min(P,2*c-1)-1)*max(0,2*t-u)>c*(c-1):return False
 for l in range(max(1,g+1),c+1):
  for k in range(max(1,g),min(b,c)+1):
   r=l*min(P,2*c-l);e=k*min(P,b+c-k)
   if 2*g*(l-g)<=k*l and k*r+2*(l-g)*e>k*l*P:return False
   if k>=2*g and g*(k+l)<=k*l and k*r+2*l*e>k*l*P:return False
 if 2*t-u>g:
  r=min(P,2*c-1)
  if r+min(P,b+c-1)>P:return False
  for k in range(max(1,2*g),min(b,c)+1):
   if 2*min(P,b+c-k)>P-r:return False
 if s>=3*b+c-2:return True
 h=s-b-c-t
 if h<0:return False
 lb=max([1]+[(max(0,k*(k*min(P,2*b-k)+k*min(P,b+c-k))-k*k*s)+b*c-1)//(b*c) for k in range(1,min(b,c)+1)])
 for l in range(lb,b):
  z=min(u,s-b-c-l+1)
  if z<t:continue
  for m in range(1,min(c,b-l)+1):
   w=b-l-m
   if w>h:continue
   y=min(c,t+h-w)
   if y>=t and m*t<=mass_bound(m,y,z):return True
 return False

def residual():
 for b in range(1,P):
  for c in range(1,P-b+1):
   for s in range(2*b+c-1,P):
    T=(234*s+43*b-1)//(43*b)
    if T>min(2*c-7,2*(P-s)) or not prior_filter(b,c,s,T):continue
    t=(T+1)//2;g=c-t;u=P-s;ex=s-2*b-c+1
    if ex<=2 and min(b,u)>=ex+3 and t>ex+1:continue
    if 2*t-u>g and 2*b*c>(P-min(P,2*c-1))*max(min(b,c),2*g):continue
    yield b,c,s,T

def dir_profiles(b,c,s,T,proper):
 t=(T+1)//2;g=c-t;u=P-s;a=b+c;alpha=max(1,2*t-u);ex=s-a-b+1
 for rb in range(b):
  for rc in [0,*range(max(1,2*t-u),c)]:
   if proper and rc>c-alpha:continue
   if not proper and not rc:continue
   for e in range(min(b-rb,c-rc)+1):
    for f in range(e,min(b-rb,c-rc)+1):
     ra=rb+rc+e+f
     if ra<max(0,2*a-P) or ra>=a:continue
     if rb and ra<2*a-s:continue
     if e+f and ra>a-t:continue
     if (e and rc+f>g) or (f and rc+e>g):continue
     if rc and f>g:continue
     for ru in range(u):
      if rb and ru<2*u+a-P:continue
      if ra and ru<2*u+b-P:continue
      if ru and (ra<2*a+b-P or rb<2*b+a-P):continue
      if rc and ru<2*t-c:continue
      if e+f and ru>u-t:continue
      ds=(a-ra,b-rb,u-ru)
      if any(r0 and d1>d0+ex for r0,d0 in zip((ra,rb,ru),ds) for d1 in ds):continue
      z=u-ru
      if any(m and any(k*min(P,y+m-k)>k*z+m*(y-t) for k in range(1,min(y,m)+1)) for m,y in ((e,c-rc-f),(f,c-rc-e))):continue
      yield rb,rc,e,f,ra,ru

def sum_profiles(b,c):
 for X in range(b+1):
  for Y in range(min(b-X,c)+1):
   for Z in range(c-Y+1):
    if not (X%2 and Z%2):yield X,Y,Z,int(X+Y>0)

def point_profiles(b,c,u,t):
 yield 0,0,0
 for q in range(t,min(c,u)+1):yield 0,q,1
 for r in range(min(b,u)+1):
  for q in range(min(c,u-r)+1):yield r,q,2

def vector(b,c,s,T,proper,kind,profile):
 """Return (equality rhs, inequality rhs, equality col, inequality col)."""
 a=b+c;u=P-s;t=(T+1)//2;alpha=max(1,2*t-u)
 rb,rc,e,f,ra,ru=profile if kind==0 else (0,)*6
 X,Y,Z,F=profile if kind==1 else (0,)*4
 r,q,cat=profile if kind==2 else (0,0,-1)
 B=[];D=[];E=[];G=[]
 def eq(rhs,v):B.append(rhs);E.append(v)
 def ge(rhs,v):D.append(rhs);G.append(v)
 eq(30,int(kind==0));eq(b*(b-1)//2,rb);eq(c*(c-1)//2,rc);eq(b*c,e+f);eq(u*(u-1)//2,ru)
 eq(-b*c,2*rb*rc-e*e-f*f)
 eq(P,int(kind==1));eq(s,F);eq(b*b,X);eq(b*c,Y);eq(c*c,Z);eq(b,X%2);eq(c,Z%2)
 ge(c*T,(1-F)*(2*Z-Z%2))
 if proper:ge(-1,-int(2*Z>2*c-alpha))
 eq(-b*b,2*rb*rb-X*X);eq(-c*c,2*rc*rc-Z*Z);eq(-b*c,2*rb*rc-Y*Y)
 eq(0,rb*(e+f)-X*Y);eq(0,rc*(e+f)-Z*Y);eq(0,2*e*f-X*Z)
 for k,n in [(0,b),(1,c),(2,P-a)]:eq(n,int(cat==k))
 eq(u*b,r);eq(u*c,q)
 if T%2==0:ge(-c,-((1-F)*(Z%2)+int(cat==1 and q==t)))
 eq(-u*b,2*ru*rb-r*r);eq(-u*c,2*ru*rc-q*q);eq(0,ru*(e+f)-r*q)
 for R,Q,x,y,z in [(rb,rb,b,b,b),(rc,rc,c,c,c),(e,f,b,c,0),(ra,ra,a,a,a),(rb+e,rb+f,a,b,b),(rc+e,rc+f,a,c,c),(ru,ru,u,u,u)]:
  for k in range(1,min(x,y)+1):ge(k*min(P,x+y-k)-min(z,k),min(R,k)+min(Q,k))
 for R,x,y in [(X,b,b),(Y,b,c),(Z,c,c),(X+Y,a,b),(Y+Z,a,c),(X+2*Y+Z,a,a),(r,u,b),(q,u,c),(r+q,u,a)]:
  for k in range(1,min(x,y)+1):ge(k*min(P,x+y-k),min(R,k))
 return B,D,E,G

def check(row,proper,certificate):
 b,c,s,T=row
 dirs=list(dir_profiles(b,c,s,T,proper))
 if certificate=='empty':return not dirs
 B,D,_,_=vector(*row,proper,0,(0,)*6)
 coeff=[0]*(len(B)+len(D))
 for i,v in certificate:
  assert type(i)==type(v)==int and 0<=i<len(coeff) and coeff[i]==0
  coeff[i]=v
 assert all(v>=0 for v in coeff[len(B):])
 assert sum(v*x for v,x in zip(coeff,B+D))>0
 for kind,profiles in enumerate((dirs,sum_profiles(b,c),point_profiles(b,c,P-s,(T+1)//2))):
  for profile in profiles:
   _,_,E,G=vector(*row,proper,kind,profile)
   assert sum(v*(E+G)[i] for i,v in certificate)<=0,(row,proper,kind,profile)
 return True

def main():
 cert=json.loads(Path(__file__).with_name('coupled61-cert97.json').read_text())
 rows=list(residual());assert len(rows)==127
 used=set();remaining=[]
 for i,row in enumerate(rows):
  modes=[]
  for j,proper in enumerate((True,False)):
   key=f'{i}:{j}'
   if key not in cert:modes.append('proper' if proper else 'full');continue
   assert check(row,proper,cert[key]);used.add(key)
  if modes:remaining.append((i,*row,*modes))
 assert used==set(cert) and len(used)==235 and len(remaining)==19
 assert all(r[-1]=='proper' for r in remaining)
 print('Verified 235 branch exclusions; 108 profiles completely excluded; 19 proper-support profiles remain:')
 for row in remaining:print(*row)
if __name__=='__main__':main()
