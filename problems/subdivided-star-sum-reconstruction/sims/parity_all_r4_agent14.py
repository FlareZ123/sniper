#!/usr/bin/env python3
"""Universal exact coefficient certificate for the r=4 minus-divisor line."""
from collections import Counter
class P(dict):
 @staticmethod
 def cast(v):return v if isinstance(v,P) else P({(0,0,0,0,0):v}) if v else P()
 def __add__(a,b):
  c=Counter(a);c.update(P.cast(b));return P({k:v for k,v in c.items() if v})
 __radd__=__add__
 def __neg__(a):return P({k:-v for k,v in a.items()})
 def __sub__(a,b):return a+-P.cast(b)
 def __rsub__(a,b):return P.cast(b)+-a
 def __mul__(a,b):
  c=Counter()
  for x,v in a.items():
   for y,w in P.cast(b).items():c[tuple(i+j for i,j in zip(x,y))]+=v*w
  return P({k:v for k,v in c.items() if v})
 __rmul__=__mul__
 def __pow__(a,n):
  if n<0:
   assert len(a)==1
   x,v=next(iter(a.items()));assert v==1
   return P({tuple(i*n for i in x):1})
  b=P.cast(1)
  for _ in range(n):b=b*a
  return b
 def star(a):return P({tuple(-i for i in x):v for x,v in a.items()})
 def at1(a,axis):
  c=Counter()
  for x,v in a.items():c[tuple(0 if i==axis else y for i,y in enumerate(x))]+=v
  return P({k:v for k,v in c.items() if v})

def cols():
 # monomials z,Q=z^K,I=z^(4i),T=Q^t,B=Q^p
 z,Q,I,T,B=[P({tuple(int(i==j) for j in range(5)):1}) for i in range(5)]
 M=Q*z; L=T*z**4; J=1+z+z**2+z**3
 s,v,p=1-Q,1-L,z*(1-M)
 Z0=1-z**4+z**3*(1-M*z**-4)
 # Z and tails below already multiplied by (1-Q)
 Z=(1-T)*Z0+(1-Q)*T*(1-z**4)
 ZI=z**3*(I-M*z**-4)
 def centered(s0,v0,p0,Z0):return z*((1+z)*((1-Q)*p0*v0+s0*Z0)-(1-Q)*J*s0*v0)
 def medium(pos):
  st,pt=pos-Q,z*(I-M)
  return centered(st,v,pt,Z)+(1-Q)*(-z*pt*(s-st).star()+z**4*st*(p-pt).star())
 def long(pos,Zt):
  vt=pos-L
  # star denominator transforms 1-Q -> 1-Q^-1 = -(1-Q)/Q
  return centered(s,vt,p,Zt)-z*Zt*(v-vt).star()-Q*z**4*vt*(Z-Zt).star()
 tail=(B*Q-T)*Z0+(1-Q)*T*(1-z**4)
 A_tail=(1-Q)*B*ZI+tail
 X_tail=(1-Q)*B*ZI.at1(2)+tail
 return {'O':centered(s,v,p,Z),'e':medium(I*z**-1),'f':medium(I),'X':long(B*z**2,X_tail),'A':long(B*I*z,A_tail),'B':long(B*I*z**2,A_tail),'T':long(T*z**2,P()),'U':long(T*z**3,P())}

H=cols()
def coef(kind,m,t,p,i,a,j,c):
 K=4*m-1;s=a*K+4*j+c
 return sum(v*max(0,1+(s-(x+(q+T*t+B*p)*K+4*h*i))//K) for (x,q,h,T,B),v in H[kind].items())


def inner_sigs(kind,c):
    seen={}
    col=H[kind]
    for m in range(2,21):
        K=4*m-1
        for j in range(1,m):
            for i in (range(1,m) if kind in ('e','f','A','B') else [0]):
                delta=tuple((4*j+c-x-4*h*i)//K for x,q,h,T,B in col)
                assert min(delta)>=-2 and max(delta)<=1
                key=(delta,i==j,i==m-j,i==j-1,j==1)
                seen.setdefault(key,(m,i,j))
    return seen

# row type, c, restrictions on a. The RHS coefficient is evaluated
# from the five indicator flags in the inner signature and outer indices.
rows=[('low1',1),('low4',4),('mid4',4),('mid3',3),('high2',2),('high3',3),('late2',2)]
def outer(kind,row):
    for t in range(2,26):
        if row.startswith('low'):aa=[0]
        elif row.startswith('mid'):aa=range(1,t)
        elif row.startswith('high'):aa=[t]
        else:aa=[t-2] if t>=4 else []
        for a in aa:
            for p in (range(t) if kind in ('X','A','B') else [0]):
                yield t,a,p

def rhs(kind,row,t,a,p,I,J,V,W):
    # I: i=j, J: i=m-j, V: i=j-1, W: j=1
    fprev=int(kind=='O' and W or kind=='f' and V)
    E=int(kind=='e' and I);F=int(kind=='f' and I)
    A=int(kind=='A' and I);B=int(kind=='B' and I);S=A+B
    AR=int(kind=='A' and J);BR=int(kind=='B' and J);SR=AR+BR
    if row=='low1':return fprev-A+BR*(p<t-1)
    if row=='low4':return E+F-S*(p==0)
    if row=='mid4':return E+F+S*((p==a-1)-(p==a))
    if row=='mid3':return E+(2*A+B)*(p==a-1)-S*(p==a)-SR*(p==t-1-a)
    if row=='high2':return -fprev+A*(p==t-1)
    if row=='high3':return -fprev+(2*A+B)*(p==t-1)
    if row=='late2':return AR*(p==0)-BR*(p==1)+A*(p==t-3)-S*(p==t-2)-B*(p==t-1)
    raise ValueError(row)

if __name__=='__main__':
    total=0
    for row,c in rows:
        count=0
        for kind,col in H.items():
            # convert inner signature to grouped sparse hinge terms (T,B,const)
            # so repeated local cases are collapsed further
            reps={}
            for (delta,I,J,V,W),(m,i,j) in inner_sigs(kind,c).items():
                h=Counter()
                for ((x,q,u,T,B),v),d in zip(col.items(),delta):h[T,B,1+d-q]+=v
                key=(tuple(sorted((T,B,k,v) for (T,B,k),v in h.items() if v)),I,J,V,W)
                reps.setdefault(key,(m,i,j))
            for t,a,p in outer(kind,row):
                for (terms,I,J,V,W),(m,i,j) in reps.items():
                    got=sum(v*max(0,a-T*t-B*p+k) for T,B,k,v in terms)
                    want=rhs(kind,row,t,a,p,I,J,V,W)
                    assert got==want,(row,kind,m,t,a,p,i,j,got,want)
                    count+=1
        total+=count; print(row,'PASS',count,flush=True)
    print('total',total)
