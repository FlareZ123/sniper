from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations, product, combinations
from math import factorial, comb, isqrt, lcm

def partitions(n):
 if n==0:yield ();return
 def extend(a,top):
  if len(a)==n:yield tuple(a);return
  for x in range(top+2):yield from extend(a+[x],max(top,x))
 yield from extend([0],0)
@lru_cache(None)
def canon(es):
 ds=Counter(x for e in es for x in e);groups=[tuple(i for i,d in ds.items()if d==j)for j in sorted(set(ds.values()),reverse=True)];best=None
 for ps in product(*(permutations(g)for g in groups)):
  m={x:i for i,x in enumerate(sum(ps,()))};e=tuple(sorted(tuple(sorted((m[a],m[b])))for a,b in es));best=e if best is None or e<best else best
 return best
def normalize(es):return canon(tuple(sorted(tuple(sorted(e))for e in es)))
@lru_cache(None)
def coeffs(m):
 simple=Counter()
 for a in partitions(2*m):
  es=[tuple(sorted(a[i:i+2]))for i in range(0,2*m,2)]
  if any(u==v for u,v in es)or len(set(es))!=m:continue
  simple[normalize(es)]+=1
 tab=defaultdict(Counter)
 for h,num in simple.items():
  v=max(max(e)for e in h)+1
  for a in partitions(v):
   es=[(a[x],a[y])for x,y in h]
   if any(x==y for x,y in es):continue
   j=max(a)+1;mu=(-1)**(v-j)
   for k in Counter(a).values():mu*=factorial(k-1)
   tab[normalize(es)][v]+=F(num*mu,2**m)
 return tab
D=F(10,7)
raw4=[('01 01 01 01',2,4,0,0,True),('01 01 01 02',2*D,3,1,0,False),('01 01 02 02',2,4,0,0,True),('01 01 02 12',2,4,0,0,False),('01 01 01 23',4,3,0,1,False),('01 01 02 03',1,2,2,0,True),('01 01 02 13',2,3,1,0,False),('01 01 02 23',1,2,2,0,False),('01 01 23 23',4,4,0,0,True),('01 02 03 12',2*D,3,1,0,False),('01 02 13 23',4,4,0,0,True),('01 01 02 34',2*D,2,1,1,False),('01 01 23 24',2,2,2,0,True),('01 02 03 04',1,0,4,0,True),('01 02 03 14',D,1,3,0,False),('01 02 12 34',4*D,3,0,1,False),('01 02 13 24',2,2,2,0,True),('01 01 23 45',8,2,0,2,True),('01 02 03 45',2,0,3,1,False),('01 02 13 45',2*D,1,2,1,False),('02 03 14 15',1,0,4,0,True),('01 02 34 56',4,0,2,2,True),('01 23 45 67',16,0,0,4,True)]
# Triple hom bounds: triple edge 2 sum x^3; double wedge sum d_i r_i;
# triangle tr X^3; star sum r_i^3; path r^T X r; disjoint components multiply.
raw3=[('01 01 01',2,3,0,0,False),('01 01 02',D,2,1,0,False),('01 02 12',2*D,3,0,0,False),('01 01 23',4,2,0,1,False),('01 02 03',1,0,3,0,False),('01 02 13',D,1,2,0,False),('01 02 34',2,0,2,1,False),('01 23 45',8,0,0,3,False)]
BND={m:{normalize([tuple(map(int,e))for e in h.split()]):(F(k),a,b,c,pos)for h,k,a,b,c,pos in raw}for m,raw in [(4,raw4),(3,raw3)]}
def ppower2(e,p,t):
 assert e>=0 and int(e)==e,(e,p,t)
 return p**(int(e)//2)*(t if int(e)%2 else 1)
def leading(m,offset2,p,t,drop=False):
 out=Counter();checks=0
 for h,(k,a,b,c,pos)in BND[m].items():
  terms=sorted((v,z)for v,z in coeffs(m)[h].items()if z)
  if not terms:continue
  for (u,y),(v,z)in zip(terms,terms[1:]):
   assert v==u+1 and y*z<0 and abs(z)*p<=abs(y),(m,h,u,v,y,z,p)
   checks+=1
  v,z=terms[0]
  if drop and z<0 and pos:continue
  out[(a,b,c)]+=abs(z)*k*ppower2(2*(v-c)-offset2-b,p,t)
 return dict(out),checks
# polynomial operations generic dimension
DIM=4
Z=(0,)*DIM

def add(*ps):
 o=Counter()
 for f in ps:
  for a,c in f.items():o[a]+=c
 return {a:c for a,c in o.items()if c}
def scale(f,c):return {a:c*b for a,b in f.items()if c*b}
def mul(f,g):
 o=Counter()
 for a,b in f.items():
  for c,d in g.items():o[tuple(x+y for x,y in zip(a,c))]+=b*d
 return {a:c for a,c in o.items()if c}
def power(f,n):
 o={Z:F(1)}
 for _ in range(n):o=mul(o,f)
 return o
def term(c,*a):return {tuple(a)+(0,)*(DIM-len(a)):F(c)}
A=term(1,1,0,0,0);B=term(1,0,1,0,0);C=term(1,0,0,1,0);E=term(1,0,0,0,1)
W=add(power(A,2),power(B,2),power(C,2));sumvars=add(A,B,C,E)
def prod(*fs):
 o={Z:F(1)}
 for f in fs:o=mul(o,f)
 return o

def embed(p):return {a+(0,)*(DIM-len(a)):v for a,v in p.items()}
def subst(p,forms):
 out={}
 for ex,c in p.items():out=add(out,scale(prod(*(power(x,k)for x,k in zip(forms,ex)if k)),c))
 return out

def cond_poly(p,t,dz):
 Bz=add(B,scale(A,dz));Cz=add(C,scale(B,dz));a2=power(A,2);a3=power(A,3);b2=power(B,2);b3=power(B,3)
 T0=add(scale(b3,2*D),scale(prod(a2,B),6*D*p+3*D),scale(a3,4*D*p*t+3*D*t))
 T1=scale(add(scale(a3,2*D*t),scale(prod(A,B,Bz),4*t),scale(prod(a2,Bz),4*p),scale(prod(b2,Cz),2*t),scale(prod(a2,Cz),2*p*t),prod(a2,Bz),scale(prod(a2,Cz),t)),3)
 ca=add(scale(prod(A,power(Bz,2)),D*t),scale(prod(a2,Bz),4*p),scale(a3,6*p*t))
 cd=add(scale(prod(A,Bz,Cz),2*D*p),scale(prod(A,power(Bz,2)),2*D*p*t),scale(prod(a2,Bz),4*p*p),scale(a3,4*p*p*t))
 la=add(scale(prod(B,power(Bz,2)),D*p),scale(prod(B,a2),2*D*p*p))
 ld=add(scale(prod(B,power(Cz,2)),D*p),scale(prod(B,power(Bz,2)),D*p*p),scale(prod(B,a2),D*p**3))
 T2=scale(add(ca,cd,la,ld),3)
 # T3 = expected ordered distinct outside triples, leading bound divided by p^(3/2).
 t3,checks=leading(3,3,p,t,False)
 T3=subst(t3,[A,Bz,Cz]);return add(T0,T1,T2,T3),checks

# Rational-only sharpening of the four-edge hom bounds.
def rup(x,den=10000):
 x=F(x); a=isqrt(x.numerator*den*den//x.denominator)
 if F(a,den)**2<x:a+=1
 y=F(a,den);assert y*y>=x
 return y

def jpoly(p,t,gamma):
 # Four-edge hom bounds exploiting maximal coefficient fraction gamma.
 changes={'01 01 01 01':2*gamma,'01 01 01 02':rup(gamma*(1+gamma)),
 '01 01 02 02':1+gamma,'01 01 02 12':1+gamma,
 '01 01 01 23':4*rup(gamma), '01 01 02 13':rup(2*(1+gamma)),
 '01 02 03 12':rup(2*(1+gamma)), '01 01 02 34':2*rup(1+gamma)}
 out=Counter();checks=0
 for h,k,a,b,c,pos in raw4:
  k=changes.get(h,k);terms=sorted((v,z)for v,z in coeffs(4)[normalize([tuple(map(int,e))for e in h.split()])].items()if z)
  if not terms:continue
  for (u,y),(v,z) in zip(terms,terms[1:]):assert v==u+1 and y*z<0 and abs(z)*p<=abs(y);checks+=1
  v,z=terms[0]
  if z<0 and pos:continue
  out[(a,b,c,0)]+=abs(z)*k*ppower2(2*(v-c)-6-b,p,t)
 return dict(out),checks

def forms2(p,t,dz,ab,bc,eps,epsd,eta,etac,gamma,lam,ab_d=None,bc_d=None,mode=0):
 def gap(ab,bc):
  h=2*dz*(1+p); ca=1-F(4,3)*p+2*dz**2+p*dz**2+ab;cb=2+2*dz**2+p*(1+dz**2)+h*h/(4*ab)+bc;cc=p+h*h/(4*bc)
  return 1-7*p-6*p*ca,2-2*p-6*p*cb,F(4,3)-6*p*cc
 d,u,v=gap(ab,bc);dd,ud,vd=gap(ab_d if ab_d is not None else ab,bc_d if bc_d is not None else bc)
 J,jchecks=jpoly(p,t,gamma);JD,_=jpoly(p,t,F(1));T,tchecks=cond_poly(p,t,dz)
 X=add(scale(power(B,2),1-p),scale(power(C,2),F(2,3)));Y=scale(power(A,2),2*p)
 P=add(scale(power(X,2),1-eps),scale(power(Y,2),-(1/eps-1)),scale(power(A,4),d*(1-gamma)),scale(J,-p),scale(prod(power(A,2),power(B,2)),u*(1-eta)),scale(power(A,4),-u*(1/eta-1)*2*gamma*p),scale(prod(power(A,2),power(C,2)),v*(1-etac)),scale(power(A,4),-v*(1/etac-1)*gamma*p*p))
 a=add(scale(A,lam),E);Yd=add(Y,scale(prod(a,B),2*dz),scale(prod(a,C),2*p))
 Dlower=add(prod(power(a,2),power(A,2)),power(A,4))
 H=add(scale(power(X,2),1-epsd),scale(power(Yd,2),-(1/epsd-1)),scale(Dlower,dd),scale(prod(power(a,2),power(B,2)),ud),scale(prod(power(a,2),power(C,2)),vd),scale(JD,-p),scale(prod(a,T),-4*p*t))
 return P,H,(d,u,v,dd,ud,vd),(J,JD,T),(jchecks,tchecks)

def step(poly):
 out=Counter()
 for ex,c in poly.items():
  for i in range(3):out[ex[:i]+(ex[i]+1,)+ex[i+1:]]+=c
 return {e:c for e,c in out.items()if c}

def clear(poly):
 den=lcm(*(c.denominator for c in poly.values()))
 return {e:int(c*den)for e,c in poly.items()}

def check_P(P,r):
 P=clear(P)
 for _ in range(r):P=step(P)
 assert all(e[3]==0 and sum(e)==r+4 for e in P)
 assert len(P)==comb(r+6,2) and min(P.values())>0
 print('Non-dominant positive coefficients:',len(P))

def check_H(H,r):
 Z=add(A,B,C)
 hs=[mul({e[:3]+(0,):v for e,v in H.items()if e[3]==i},power(Z,i))for i in range(3)]
 den=lcm(*(c.denominator for h in hs for c in h.values()))
 hs=[{e:int(c*den)for e,c in h.items()}for h in hs]
 for _ in range(r):hs=[step(h)for h in hs]
 es=set().union(*(h.keys()for h in hs))
 assert len(es)==comb(r+6,2) and all(e[3]==0 and sum(e)==r+4 for e in es)
 for e in es:
  a,b,c=[h.get(e,0)for h in hs];assert a>0 and c>0 and (b>=0 or b*b<4*a*c),(e,a,b,c)
 print('Dominant coefficientwise positive quadratics:',len(es))

def main():
 p=F(1,22);t=F(2133,10000);dz=F(377,1250)
 gamma,ab,bc,eps,eta,etac=F(56,125),F(81,1000),F(2,25),F(76,125),F(517,1000),F(627,1000)
 abd,bcd,epsd,lam=F(183,1000),F(2,25),F(783,1000),F(563,625)
 assert t*t>=p and dz*dz>=2*p and lam*lam<=gamma/(1-gamma)
 assert 0<gamma<1 and all(0<x<1 for x in [eps,epsd,eta,etac]) and ab>0 and bc>0 and abd>0 and bcd>0
 # p*(1-4p/3) is increasing on [0,p0].
 assert p<F(3,8) and p<F(1,2)
 P,H,c,_,checks=forms2(p,t,dz,ab,bc,eps,epsd,eta,etac,gamma,lam,abd,bcd)
 assert all(x>0 for x in c) and checks==(60,13)
 assert len(coeffs(4))==23 and len(coeffs(3))==8
 print('alternating coefficient comparisons:',checks,'positive gap coefficients:',len(c))
 check_P(P,157);check_H(H,187)
 print('PASS: n>=22(k-2)+2, k>=5; equality only support <=1')

if __name__=='__main__':main()
