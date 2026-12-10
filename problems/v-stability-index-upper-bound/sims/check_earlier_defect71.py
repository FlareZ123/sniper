"""Exact earlier same-defect constructions for the unit-private obstruction."""
from fractions import Fraction as F
from itertools import product

def verify(j,X,Y,shared=None):
 m=13*j+9;d=2*m;rs=(m-4,m+3) if shared is None else shared
 if not (len(X)==4 and len(Y)==3 and 0<X[0]<X[1]<X[2]<X[3]<m and 0<Y[0]<Y[1]<Y[2]<m):return False
 if 2*(sum(X)+sum(Y))!=2*(44*j+31)+sum(rs)-(2*m-1):return False
 x=[0]+X;y=[0]+Y
 def gain(s,t,i,k):return i+k-(s+3*t-rs[0]+d-1)//d-(5*s+t-rs[1]+d-1)//d
 if any(gain(s,t,i,k)>2 for i,s in enumerate(x) for k,t in enumerate(y)):return False
 if any(not any(gain(end-1,t,i,k)==2 for k,t in enumerate(y)) for i,end in enumerate(X+[m])):return False
 if any(not any(gain(s,end-1,i,k)==2 for i,s in enumerate(x)) for k,end in enumerate(Y+[m])):return False
 def ceil(a,b):return -((-a)//b)
 for row in (0,1):
  ok=False
  for i,s in enumerate(x):
   sh=(x+[m])[i+1]-1
   for k,t in enumerate(y):
    th=(y+[m])[k+1]-1
    for q in range(-1,4):
     L=rs[row]+1+q*d;cp=i+k-2-(q+1)
     if row==0:
      lo=max(t,ceil(L-sh,3),ceil(5*L-rs[1]-cp*d,14));hi=min(th,(L-s)//3,(5*L-rs[1]-(cp-1)*d-1)//14)
     else:
      lo=max(s,ceil(L-th,5),ceil(3*L-rs[0]-cp*d,14));hi=min(sh,(L-t)//5,(3*L-rs[0]-(cp-1)*d-1)//14)
     if lo<=hi:ok=True
  if not ok:return False
 return True

def from_xy(m,X,Y):
 return [(m+3-Y)//5+1,(3*m+3-Y)//5+1,3*m-3-3*Y,X],[(m-4-X)//3+1,5*m+4-5*X,Y]

def candidate(j,rx=0,ry=0,shift=0):
 m=13*j+9;r1=(m+3-ry)%5;r2=(3*m+3-ry)%5;r3=(m-4-rx)%3
 N=1121*j+826-3*(r1+r2)-5*r3-65*rx-36*ry
 assert N%15==0
 Q=N//15;p0=Q%12
 p=p0+12*((9*m-10*rx-30*p0+180)//360)+12*shift
 q=(Q-13*p)//12;assert 13*p+12*q==Q
 X=3*p+rx;Y=5*q+ry
 return from_xy(m,X,Y)

PREFIX={2:([3,17,21,33],[4,14,27]),3:([3,21,30,44],[1,24,40]),4:([4,29,42,56],[1,29,46]),5:([6,35,63,70],[1,24,52]),6:([12,41,72,83],[1,24,62]),7:([16,47,84,96],[1,24,71]),8:([18,53,93,108],[1,29,81]),9:([20,59,102,120],[1,34,91]),10:([22,65,117,134],[1,33,99]),15:([37,118,159,200],[1,26,150])}

def construct(j):
 if j>=1000:
  x,y=candidate(j);assert verify(j,x,y);return x,y
 for rx,ry,shift in product(range(3),range(5),range(-3,4)):
  x,y=candidate(j,rx,ry,shift)
  if verify(j,x,y):return x,y
 if j in PREFIX:
  x,y=PREFIX[j];assert verify(j,x,y);return x,y
 return None

def prove_tail():
 sx=[F(0),F(43,936),F(2087,4680),F(215,312),F(9,10)]
 ty=[F(0),F(1,30),F(1,2),F(721,936)]
 xx=[0,4,29,42,56];yy=[0,1,29,46];m=61;d=2*m
 pairs=[('grid',i,k,xx[i],yy[k],sx[i],ty[k]) for i,k in product(range(5),range(4))]
 for i,k in [(0,3),(1,3),(2,3),(3,2),(4,2)]:pairs.append(('U',i,k,(xx+[m])[i+1]-1,yy[k],(sx+[F(1)])[i+1],ty[k]))
 for i,k in [(4,0),(4,1),(3,2),(3,3)]:pairs.append(('V',i,k,xx[i],(yy+[m])[k+1]-1,sx[i],(ty+[F(1)])[k+1]))
 boundary={('grid',1,3,1):1,('grid',2,3,1):2,('grid',3,3,0):2,('grid',4,1,0):1,('grid',4,2,1):3,
           ('U',0,3,1):0,('U',1,3,1):1,('U',2,3,0):1,('U',3,2,1):2,
           ('V',4,0,0):0,('V',4,1,1):2,('V',3,2,0):1}
 expected=[[0,1,1,2],[1,2,2,2],[1,2,2,2],[1,2,2,2],[2,2,2,2]]
 observed=set();strict=0
 for typ,i,k,s,t,S,T in pairs:
  vals=[(s+3*t-(m-4)+d-1)//d,(5*s+t-(m+3)+d-1)//d]
  assert i+k-sum(vals)==(expected[i][k] if typ=='grid' else 2)
  for row,(N,h) in enumerate(zip((S+3*T-1,5*S+T-1),vals)):
   key=(typ,i,k,row)
   if N==2*(h-1) or N==2*h:
    assert boundary[key]==h;observed.add(key)
   else:
    assert min(N-2*(h-1),2*h-N)>=F(1,10)
    strict+=1
 assert observed==set(boundary) and strict==46
 assert F(65*18+50,36)<34
 assert 106+3*95+4<700 and 5*106+95+3<700
 assert F(13*1000+9,10)>700
 assert min(b-a for a,b in zip(sx,sx[1:]+[F(1)]))>F(212,13009)
 assert min(b-a for a,b in zip(ty,ty[1:]+[F(1)]))>F(190,13009)
 print('PASS: 46 strict rational margins, 12 exact boundary identities (see proof), all j>=1000')

if __name__=='__main__':
 prove_tail()
 for j in range(2,1000):
  x,y=construct(j);assert verify(j,x,y)
 print('PASS: exact earlier same-defect certificates for all 998 finite-prefix parameters')
 for j in (1000,1001,10000,1000000000):
  x,y=construct(j);print(j,x,y)
