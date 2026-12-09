import argparse,itertools as it,math,sys,time
from pathlib import Path
from fractions import Fraction as F
from functools import reduce

def det2(a,b):return a[0]*b[1]-a[1]*b[0]
def det3(a,b,c):
 return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
def det4(a,b,c,d):
 # Laplace on first two rows, 2x2 complementary minors.
 return ((a[0]*b[1]-a[1]*b[0])*(c[2]*d[3]-c[3]*d[2])
 -(a[0]*b[2]-a[2]*b[0])*(c[1]*d[3]-c[3]*d[1])
 +(a[0]*b[3]-a[3]*b[0])*(c[1]*d[2]-c[2]*d[1])
 +(a[1]*b[2]-a[2]*b[1])*(c[0]*d[3]-c[3]*d[0])
 -(a[1]*b[3]-a[3]*b[1])*(c[0]*d[2]-c[2]*d[0])
 +(a[2]*b[3]-a[3]*b[2])*(c[0]*d[1]-c[1]*d[0]))

def det(rows):
 if len(rows)==2:return det2(*rows)
 if len(rows)==3:return det3(*rows)
 if len(rows)==4:return det4(*rows)
 raise ValueError('bad dimension')
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def normalized(v):
 g=reduce(math.gcd,v,0);return tuple(x//g for x in v)
def vertex_set(rows):
 d=len(rows[0])-1;out=set();tested=0
 for R in it.combinations(rows,d):
  z0=det([r[1:] for r in R])
  if z0==0:continue
  # Cofactor vector of homogeneous constraints R v=0.
  v=[z0]+[(-1)**j*det([r[:j]+r[j+1:] for r in R]) for j in range(1,d+1)]
  if z0<0:v=[-z for z in v]
  tested+=1
  if all(dot(r,v)>=0 for r in rows):out.add(normalized(v))
 return out,tested

def linear_solve(A,b):
 # rational Gauss-Jordan, singular returns None. Only used on <=10 systems.
 n=len(A);B=[[F(x) for x in row]+[F(rhs)] for row,rhs in zip(A,b)]
 for i in range(n):
  j=next((j for j in range(i,n) if B[j][i]),None)
  if j is None:return None
  B[i],B[j]=B[j],B[i];v=B[i][i];B[i]=[x/v for x in B[i]]
  for j in range(n):
   if j!=i and B[j][i]:
    z=B[j][i];B[j]=[x-z*y for x,y in zip(B[j],B[i])]
 return [r[-1] for r in B]

def copositive(c,m):
 # Q(t)=c0 sum ti^2 + sum_j cj sum_i ti ti+j; 2A integer.
 A=[[c[min((i-j)%m,(j-i)%m)]*(2 if i==j or 2*min((i-j)%m,(j-i)%m)==m else 1) for j in range(m)] for i in range(m)]
 # symmetry is optional optimization: support orbit under D_m.
 seen=set();count=0
 for k in range(1,m+1):
  for S in it.combinations(range(m),k):
   if S in seen:continue
   for z in range(m):
    for sign in (-1,1):seen.add(tuple(sorted((z+sign*i)%m for i in S)))
   B=[[A[i][j] for j in S]+[-1] for i in S]+[[1]*k+[0]]
   x=linear_solve(B,[0]*k+[1]);count+=1
   if x is not None and all(t>=0 for t in x[:-1]) and x[-1]<0:
    return False,(S,x)
 return True,count

def triple_orbits(m):
 def canon(S):return min(tuple(sorted((s*k+i)%m for k in S)) for s in [-1,1] for i in range(m))
 return sorted({canon(S) for S in it.combinations(range(m),3)})
def atom(m,t,trips):
 out=[sum(z**3 for z in t)]
 out += [sum(t[i]**2*(t[(i+j)%m]+t[(i-j)%m]) for i in range(m)) for j in range(1,m//2+1)]
 out += [sum(t[(z+i)%m]*t[(z+j)%m]*t[(z+k)%m]+t[(z-i)%m]*t[(z-j)%m]*t[(z-k)%m] for z in range(m)) for i,j,k in trips]
 return out

def rhs(m,v,trips):
 den=v[0];a=[F(z,den) for z in v]
 dist=lambda j:min(j%m,(-j)%m)
 return [F(m)]+[F(2*m,15)*(1+6*a[j]) for j in range(1,m//2+1)]+[F(2*m,15)*(a[dist(j-i)]+a[dist(k-i)]+a[dist(k-j)]) for i,j,k in trips]

def solve_tall(A,b):
 n=len(A[0]);m=len(A);B=[[F(x) for x in row]+[F(rhs)] for row,rhs in zip(A,b)]
 for i in range(n):
  j=next((j for j in range(i,m) if B[j][i]),None)
  if j is None:return None
  B[i],B[j]=B[j],B[i];v=B[i][i];B[i]=[x/v for x in B[i]]
  for j in range(m):
   if j!=i and B[j][i]:
    z=B[j][i];B[j]=[x-z*y for x,y in zip(B[j],B[i])]
 x=[B[i][-1] for i in range(n)]
 if any(dot(r,x)!=z for r,z in zip(A,b)):return None
 return x

def load(path):
 data={};m=None
 for line in Path(path).read_text().splitlines():
  a,*b=line.split();b=list(map(int,b))
  if a=='m':
   m,=b;assert m not in data;data[m]=([], {})
  elif a=='r':data[m][0].append(tuple(b))
  elif a=='v':
   d=m//2;v=tuple(b[:d+1]);assert v not in data[m][1];data[m][1][v]=b[d+1:]
  else:raise ValueError(line)
 assert set(data)==set(range(4,10))
 return data

def verify(m,rows,certs):
 d=m//2;assert all(len(r)==d+1 for r in rows)
 for j in range(d):
  r=[0]*(d+1);r[j+1]=1;assert tuple(r) in rows
  r[0]=1;r[j+1]=-1;assert tuple(r) in rows
 ncheck=0
 for r in rows:
  ok,n=copositive(r,m);assert ok,(m,r,n);ncheck+=n
 vs,tested=vertex_set(rows)
 assert set(certs)==vs,('vertices mismatch',m,len(vs),len(certs),len(vs-set(certs)),len(set(certs)-vs))
 trips=triple_orbits(m);na=0
 for v,codes in certs.items():
  assert all(0<c<4**m for c in codes) and len(codes)==len(set(codes))
  C=[atom(m,[(c//4**i)%4 for i in range(m)],trips) for c in codes]
  weights=solve_tall(list(zip(*C)),rhs(m,v,trips));assert weights is not None and all(w>0 for w in weights),(m,v)
  na+=len(codes)
 print('PASS',m,'rows',len(rows),'supports',ncheck,'nonsingular active sets',tested,'vertices',len(vs),'atoms',na,flush=True)

def emit_lean(data,path,kernel):
 # Recover exact weights; the generated proof checks each identity with Nat
 # arithmetic in the kernel, not the Python linear solver.
 out=[kernel.read_text().rstrip(),'','namespace CyclicLiftAgent9','','def certs : Nat → List (List Nat)']
 for m,(rows,certs) in data.items():
  out.append(f'  | {m} => [')
  for v,codes in certs.items():
   trips=triple_orbits(m)
   C=[atom(m,[(c//4**i)%4 for i in range(m)],trips) for c in codes]
   weights=solve_tall(list(zip(*C)),rhs(m,v,trips));assert weights is not None and all(w>0 for w in weights)
   W=math.lcm(*(w.denominator for w in weights))
   values=[*v,W,*[x for c,w in zip(codes,weights) for x in (c,int(W*w))]]
   out.append('    ['+','.join(map(str,values))+'],')
  out[-1]=out[-1].rstrip(',');out.append('  ]')
 out.extend(['  | _ => []',''])
 for m,(rows,certs) in data.items():
  out.extend(['set_option maxRecDepth 100000 in','set_option maxHeartbeats 0 in',f'theorem m{m} : (certs {m}).length = {len(certs)} ∧ (certs {m}).all (check {m}) = true := by decide'])
 out.extend(f'#print axioms m{m}' for m in data)
 out.append('end CyclicLiftAgent9')
 path.write_text('\n'.join(out)+'\n')

if __name__=='__main__':
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('data',nargs='?',type=Path,default=Path(__file__).with_name('CyclicLiftDataAgent9.txt'))
 parser.add_argument('--emit-lean',type=Path)
 args=parser.parse_args();data=load(args.data)
 for m,(rows,certs) in data.items():verify(m,rows,certs)
 if args.emit_lean:emit_lean(data,args.emit_lean,Path(__file__).with_name('CyclicLiftKernelAgent9.lean'))
