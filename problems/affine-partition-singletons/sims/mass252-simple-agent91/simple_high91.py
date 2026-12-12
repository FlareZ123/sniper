"""Mass252 simple-pair high-line certificate (q=17).
Run generators first: four_balance 2,3,4 -> four_{a}.out;
signed1 a b for (2,3),(2,5),(2,6),(3,7) -> signed1_{a}{b}.out.
All computations use exact small integers (NumPy int64), no solver.
"""
from collections import Counter, defaultdict
from itertools import product, combinations
from math import comb
from pathlib import Path
import sys
import numpy as np
D=Path(sys.argv[1]) if len(sys.argv)>1 else Path('.')
p=17
S={x*x%p for x in range(1,p)}

def pv(c,t):return sum(int(k)*pow(int(t),j,p) for j,k in enumerate(c))%p

def pnorm(c):
 c=tuple(map(int,c));b=next(x for x in c if x);return tuple(x*pow(b,-1,p)%p for x in c),b

def evalmat(ts,ss):
 return np.array([[int(np.prod([(int(t)-int(s))*pow((int(x)-int(s))%p,-1,p) for s in ss if s!=x],dtype=np.int64)%p) for x in ss] for t in ts],dtype=np.int64)

def fits(ts,v,d):
 assert len(ts)>d
 return np.array_equal(evalmat(ts,ts[:d+1])@np.array(v[:d+1])%p,np.array(v))

def all_forms(d):
 for n in range(d+1):
  for lo in product(range(p),repeat=n):yield (*lo,1)

def masks():
 G=[]
 for j in range(4):
  for lo in product(range(p),repeat=3-j):
   a,b,c,d=(*([0]*j),1,*lo)
   if (a*d-b*c)%p==0:continue
   G.append(tuple(p if (c*t+d)%p==0 else (a*t+b)*pow((c*t+d)%p,-1,p)%p for t in range(p))+(p if c==0 else a*pow(c,-1,p)%p,))
 assert len(set(G))==4896
 for k,expected in [(4,[(0,1,2,p),(0,1,3,p),(0,1,4,p)]),(5,[(0,1,2,3,p),(0,1,2,5,p),(0,1,2,6,p),(0,1,3,7,p)])]:
  seen=set();reps=[]
  for X in combinations(range(2,p),k-3):
   I=(0,1,*X,p)
   if I in seen:continue
   reps.append(I);seen.update(tuple(sorted(g[i] for i in I)) for g in G)
  assert reps==expected and len(seen)==comb(18,k)

def moments(a,Y,jmax=8):
 # Divide each binary homogeneous moment by XY(X+Y)(X+aY).
 X=np.arange(p,dtype=np.int64)
 xp=np.array([[pow(int(x),j,p) for x in X] for j in range(jmax+1)],dtype=np.int64)
 yp=[np.ones_like(Y)]
 for j in range(1,jmax+1):yp.append(yp[-1]*Y%p)
 out={}
 for j in range(1,jmax+1):
  c=np.stack([comb(j,b)*(yp[b]@xp[j-b])%p for b in range(j+1)],axis=1)
  if j<4:assert not np.any(c);continue
  q=np.zeros((len(Y),j-3),dtype=np.int64)
  for b in range(j-3):q[:,b]=(c[:,b+1]-(a+1)*(q[:,b-1] if b>=1 else 0)-a*(q[:,b-2] if b>=2 else 0))%p
  for b in range(j+1):assert np.all((c[:,b]-(q[:,b-1] if 1<=b<=j-3 else 0)-(a+1)*(q[:,b-2] if 2<=b<=j-2 else 0)-a*(q[:,b-3] if 3<=b<=j-1 else 0))%p==0)
  out[j]=q
 return out

def center(Y,B):return np.array([(row[(np.arange(p)-sx)%p]+sy)%p for row,(sx,sy) in zip(Y,B)])

def classify(a):
 Y=np.loadtxt(D/f'four_{a}.out',dtype=np.int64)
 assert len(Y)=={2:8276,3:21366,4:8650}[a] and len(np.unique(Y,axis=0))==len(Y)
 assert np.all(Y[:,0]==0)
 for m in [0,1,a]:assert np.all(np.sort((Y-m*np.arange(p))%p,axis=1)==np.arange(p))
 M=moments(a,Y)
 idx=np.full(len(Y),99)
 for j in range(4,9):idx[(idx==99)&np.any(M[j]!=0,axis=1)]=j
 assert Counter(idx)=={2:{4:5712,5:2176,6:136,8:238,99:14},3:{4:19448,5:1088,6:544,8:272,99:14},4:{4:7344,5:1088,8:204,99:14}}[a]
 assert all(np.all(row==row[1]*np.arange(p)%p) for row in Y[idx==99])
 # Remove all affine translations in index 4 by making moment 5 zero.
 s=idx==4;c=M[4][s,0];B=-M[5][s]*np.array([pow(int(x),-1,p) for x in c])[:,None]*pow(5,-1,p)%p
 Mc=moments(a,np.unique(center(Y[s],B),axis=0));assert not np.any(Mc[5])
 # For index 5 evaluate next quotient at its extra linear root; translation-invariant.
 shapes5=defaultdict(set)
 for c,d in zip(M[5][idx==5],M[6][idx==5]):
  L,b=pnorm(c);x,y=-L[1]%p,L[0]
  v=sum(int(z)*pow(x,2-j,p)*pow(y,j,p) for j,z in enumerate(d))%p
  shapes5[L].add(v*b*b%p)
 assert len(shapes5)==4 and all(len(v)==1 and 0 not in v for v in shapes5.values())
 # Index 6 shape and translation-invariant remainder of moment 7 modulo its quadratic.
 shapes6=defaultdict(set);B6=[]
 for c,d in zip(M[6][idx==6],M[7][idx==6]):
  L,b=pnorm(c);assert c[0]==b
  u=int(d[0])*pow(b,-1,p)%p;v=(int(d[1])-u*int(c[1]))*pow(b,-1,p)%p
  r=(d-np.convolve(c,[u,v]))%p
  shapes6[L].add(int(r[2])**2*pow(b,-5,p)%p)
  if a==2:assert not np.any(r);B6.append((-u*pow(7,-1,p)%p,-v*pow(7,-1,p)%p))
 assert len(shapes6)=={2:1,3:2,4:0}[a]
 for L in shapes6:
  cs={b for c in M[6][idx==6] for LL,b in [pnorm(c)] if LL==L}
  assert len(cs)==8 and len({c in S for c in cs})==1
 if a==2:
  C=moments(a,center(Y[idx==6],B6));assert not np.any(C[7]);assert set(map(tuple,C[8]*np.array([pow(int(c[0]),-4,p) for c in M[6][idx==6]])[:,None]%p))=={(0,4,12,8,0)}
 if a==3:assert all(len(v)==1 and 0 not in v for v in shapes6.values())
 return Y,idx,M,Mc

def find_poly(domains,ts,j):
 # Interpolate every tuple at d+1 sites, then check every remaining site.
 d=j-4;k=j-3
 ids=sorted(range(len(ts)),key=lambda i:len(domains[i]));piv=ids[:d+1];rest=ids[d+1:]
 ds=[np.unique(domains[i],axis=0) for i in piv];sizes=[len(x) for x in ds]
 N=int(np.prod(sizes,dtype=object));ss=[ts[i] for i in piv];rs=[ts[i] for i in rest]
 mat=evalmat(rs,ss);pb=np.array([p**i for i in range(k)],dtype=np.int64)
 tables=[np.zeros(p**k,dtype=bool) for _ in rest]
 for table,i in zip(tables,rest):table[domains[i]@pb]=True
 survivors=0
 for start in range(0,N,100000):
  z=np.arange(start,min(start+100000,N),dtype=np.int64);inds=[]
  for n in sizes:inds.append(z%n);z=z//n
  A=np.stack([a[z] for a,z in zip(ds,inds)],axis=1)
  for row,table in zip(mat,tables):
   if not len(A):break
   V=np.einsum('ijk,j->ik',A,row)%p;A=A[table[V@pb]]
  survivors+=len(A)
 return N,survivors

def mass14(data):
 n4=n8=0
 assert set.union(*[{c*pow(x,4,p)%p for x in range(1,p)} for c in [1,3,9,10]])==set(range(1,p))
 for a,b in product([2,3,4],repeat=2):
  Y,idx,M,Mc=data[a];ts=[t for t in range(p) if t not in (0,1,b)];DD=[t*(t-1)*(t-b)%p for t in ts]
  for c in [1,3,9,10]:
   dom=[Mc[6][Mc[4][:,0]==c*d%p]*pow(d,-1,p)%p for d in DD]
   N,s=find_poly(dom,ts,6);assert s==0;n4+=N
  V=np.unique(M[8][idx==8],axis=0);assert len(V)=={2:14,3:16,4:12}[a]
  N,s=find_poly([V*pow(d,-1,p)%p for d in DD],ts,8);assert s==0;n8+=N
 patterns=[]
 for b in [2,3,4]:
  for A in all_forms(1):
   ts=[t for t in range(p) if t not in (0,1,b) and pv(A,t)]
   vals=[pow(t*(t-1)*(t-b)%p,-3,p)*pow(pv(A,t),-2,p)%p for t in ts]
   assert not fits(ts,vals,2)
  for A in all_forms(2):
   ts=[t for t in range(p) if t not in (0,1,b) and pv(A,t)]
   ca=[t*(t-1)*(t-b)*pv(A,t)%p for t in ts]
   if len({x in S for x in ca})!=1:continue
   patterns.append((b,A));assert len(ts)==12 and len(A)==3
   ds=[t*(t-1)*(t-b)%p for t in ts];aa=[pv(A,t) for t in ts]
   assert not fits(ts,[d**3*x**4%p for d,x in zip(ds,aa)],4)
   for B in all_forms(1):
    z=[pv(B,t)**2*pow((d*x)%p,-3,p)%p for t,d,x in zip(ts,ds,aa)]
    assert len(set(z))!=1 or z[0]==0
 assert patterns==[(2,(2,15,1)),(4,(4,1,1)),(4,(4,5,1))]
 print('mass14 PASS I4 prefixes',n4,'I8 prefixes',n8,'I5 54 scalar tests; I6 921 forms, 3 survivors excluded')

def bm(P,j):return tuple(comb(j,k)*sum(pow(x,j-k,p)*pow(y,k,p) for x,y in P)%p for k in range(j+1))
def first(P):return next((j for j in range(1,9) if any(bm(P,j))),99)

def mass13(data):
 pairs=[(2,3),(2,5),(2,6),(3,7)];shapes=[]
 for a,b in pairs:
  Y,idx,_,_=data[a];good=np.all(np.sort((Y-b*np.arange(p))%p,axis=1)==np.arange(p),axis=1)
  assert Counter(idx[good])=={(2,3):{8:68,99:13},(2,5):{99:13},(2,6):{8:102,99:13},(3,7):{8:68,99:13}}[a,b]
  lines=(D/f'signed1_{a}{b}.out').read_text().splitlines();assert len(lines)==(4 if (a,b)==(2,6) else 0)
  for l in lines:
   v=list(map(int,l.split()));P=[(0,1),(0,v[0])]+list(enumerate(v[1:],1));assert len(set(P))==18 and (0,0) not in P
   for m in [0,1,a,b]:assert Counter((y-m*x)%p for x,y in P)==Counter([0]+list(range(p)))
   # Scale generates the entire normalized-negative-at-origin family.
   shapes.extend(tuple(sorted((s*x%p,s*y%p) for x,y in P)) for s in range(1,p))
 shapes=set(shapes);assert len(shapes)==32
 groups=defaultdict(list)
 for P in shapes:groups[first(P)].append(P)
 assert {j:len(v) for j,v in groups.items()}=={5:16,6:16}
 # Each signed set has exactly five balanced projective directions.
 for P in shapes:assert [m for m in range(p) if Counter((y-m*x)%p for x,y in P)==Counter([0]+list(range(p)))]==[0,1,2,6]
 # index 5: use the X^(j-1)Y coefficient of full moment, nonzero at j=5,7.
 assert len({bm(P,7)[1]*pow(bm(P,5)[1],-11,p)%p for P in groups[5]})==1
 assert all(bm(P,7)[1] for P in groups[5])
 # index 6: one projective full tensor, one square class of its scalar.
 C={pnorm(bm(P,6))[0] for P in groups[6]};cs={pnorm(bm(P,6))[1] for P in groups[6]};assert len(C)==1 and len(cs)==8 and len({c in S for c in cs})==1
 ts=[t for t in range(p) if t not in (0,1,2,6)];dd=[t*(t-1)*(t-2)*(t-6)%p for t in ts]
 assert not fits(ts,[pow(d,10,p) for d in dd],2)
 for A in all_forms(1):
  z=[d*pv(A,t)%p for t,d in zip(ts,dd) if pv(A,t)]
  assert len({x in S for x in z})==2
 print('mass13 PASS 32 signed shapes, 18 scalar tests; signed negative mass1 impossible in 6 balanced directions')

if __name__=='__main__':
 masks();data={a:classify(a) for a in [2,3,4]};mass14(data);mass13(data)
