from pathlib import Path
from itertools import permutations
from fractions import Fraction as F
from math import factorial,prod,comb
from sympy import QQ
from sympy.polys.matrices import DomainMatrix as DM

def comps(n,k):
 if k==1:yield(n,);return
 for i in range(n+1):
  for z in comps(n-i,k-1):yield(i,*z)
parts=[p for p in comps(6,7) if sum(e>0 for e in p[:4])<=2 and p[1]>=p[2]>=p[3] and p[4]>=p[5]>=p[6] and p[4]%2==p[5]%2==p[6]%2]
assert len(parts)==35
Q=lambda x: QQ.convert(F(x))
G=[(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)]
grid=[tuple(int(i==j) for i in range(4))+y for j in range(4) for y in G]

def power(v,p):return prod(a**e for a,e in zip(v,p))
def multi(p):return factorial(sum(p))//prod(factorial(e) for e in p)
def col(v):
 assert len(v)==7 and any(v) and sum(x!=0 for x in v[:4])<=2
 x,y=v[:4],v[4:];px=set(permutations(x[1:]));py=set(permutations(y))
 return [Q(F(x[0]**e[0])*F(sum(power(p,e[1:4]) for p in px),len(px))*F(sum(power(p,e[4:]) for p in py),len(py))) for e in parts]

def target(kind,l,r):
 # q_t=(1/4)sum grid l^4+t*z1^4. q_b after z1->b*z1, (1+t)b^4=1.
 # Output Bernstein degree 1 (t), or 2 (b) coefficients of normalized q*A.
 n=2 if kind=='t' else 3
 out=[[[QQ.zero for _ in range(3)] for e in parts] for k in range(n)]
 for i,e in enumerate(parts):
  for j in range(7):
   if e[j]<2:continue
   p=list(e);p[j]-=2;g=F(sum(power(v,p) for v in grid),4)
   fac=F(multi(p),multi(e));c=0 if j==0 else 1 if j<4 else 2
   if kind=='t':a=[g+l*int(p[0]==4),g+r*int(p[0]==4)]
   else:
    if p[0]==4:a=[F(1)]*3
    elif p[0]==0:a=[g]*3
    elif p[0]==1:a=[g*l,g*(l+r)/2,g*r]
    elif p[0]==2:a=[g*l*l,g*l*r,g*r*r]
    else:assert not g;a=[F(0)]*3
   for k,x in enumerate(a):out[k][i][c]+=Q(fac*x)
 return out

def rank(cs):return DM([[c[i] for c in cs] for i in range(35)],(35,len(cs)),QQ).rank()

def exact(kind,l,r,vs,small=False):
 qs=target(kind,l,r);n=len(vs);cs=[[col(v) for v in a] for a in vs];m=35
 if small:
  assert kind=='t' and l==r==F(1,2) and n==1
  rhs=DM([[q[0]+q[1]+4*q[2]] for q in qs[0]],(m,1),QQ);M=DM([[c[i] for c in cs[0]] for i in range(m)],(m,len(cs[0])),QQ)
 else:
  assert n==len(qs)
  rows=[];rr=[]
  for k,q in enumerate(qs):
   for i in range(m):
    row=[]
    for j in range(n):row.extend([c[i] if j==k else QQ.zero for c in cs[j]])
    row.extend([-q[i][0],-q[i][2]]);rows.append(row);rr.append([q[i][1]])
  M=DM(rows,(m*n,sum(map(len,vs))+2),QQ);rhs=DM(rr,(m*n,1),QQ)
 a,d=M.solve_den(rhs,method='rref');w=[x[0]/d for x in a.to_list()];assert M*DM([[x] for x in w],(len(w),1),QQ)==rhs
 assert all(x>0 for x in w),('nonpositive',kind,l,r,min(w))
 if small:
  assert rank(cs[0])==35
 else:
  assert w[-2]>0 and w[-1]>0
  if kind=='b' and l==0:assert rank(cs[2])==35
  elif kind=='b':assert rank(cs[0])==35
  else:assert rank(cs[0]+cs[1])==35
 print('PASS',kind,l,r,'A',('1','4') if small else tuple(map(str,w[-2:])), 'orbits',list(map(len,vs)),'rank',list(map(rank,cs)))

def decode(v):
 return tuple(int(k) if k.isdigit() else 96-ord(k) for k in v)

if __name__=='__main__':
 data=Path(__file__).with_name('RowCenter35.txt').read_text().strip().split('@ ')[1:]
 seen=[]
 for rec in data:
  hdr,*rows=rec.strip().splitlines();kind,l,r=hdr.split();l,r=F(l),F(r)
  vs=[[decode(v) for v in row.split()] for row in rows]
  exact('t' if kind=='s' else kind,l,r,vs,small=kind=='s');seen.append((kind,l,r))
 assert seen==[('s',F(1,2),F(1,2)),('b',F(0),F(1,2)),('b',F(1,2),F(3,4)),('t',F(1,2),F(3))]
 assert (1+3)*F(3,4)**4>1
 print('PASS all t>=0, full invariant span for all finite t>0')
