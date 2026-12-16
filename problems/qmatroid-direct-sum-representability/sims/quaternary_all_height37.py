from itertools import product
import sys
from pathlib import Path
from fractions import Fraction
from concurrent.futures import ProcessPoolExecutor
import base64,zlib,json
Z=(0,0);ONE=(1,0);X=(2,0)
MUL=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2)); INV=(0,1,3,2)
def poly(s):
 return tuple(sum(((int(c)>>k)&1)<<i for i,c in enumerate(s[::-1])) for k in range(2))
def st(a):return ''.join(str(((a[0]>>j)&1)+2*((a[1]>>j)&1)) for j in range(deg(a),-1,-1)) or '0'
def add(a,b):return (a[0]^b[0],a[1]^b[1])
sub=add
def scale(a,k):
 x,y=a
 return Z if k==0 else a if k==1 else (y,x^y) if k==2 else (x^y,x)
def deg(a):return (a[0]|a[1]).bit_length()-1
def lc(a):d=deg(a);return (a[0]>>d&1)+2*(a[1]>>d&1)
def sh(a,j):return (a[0]<<j,a[1]<<j)
def mul(a,b):
 c=Z;x,y=b
 while x:
  t=x&-x;x-=t;c=add(c,sh(a,t.bit_length()-1))
 a=scale(a,2)
 while y:
  t=y&-y;y-=t;c=add(c,sh(a,t.bit_length()-1))
 return c
def divmodp(a,b):
 d=deg(b);q=Z;ib=INV[lc(b)]
 while deg(a)>=d:
  s=deg(a)-d;k=MUL[lc(a)][ib];q=add(q,sh(scale(ONE,k),s));a=add(a,sh(scale(b,k),s))
 return q,a
def rem(a,b):return divmodp(a,b)[1]
def gcd(a,b):
 while b!=Z:a,b=b,rem(a,b)
 return scale(a,INV[lc(a)]) if a!=Z else Z
def square(a,p):return rem(mul(a,a),p)
def irreducible(p):
 m=deg(p);t=X
 for j in range(1,m//2+1):
  t=square(square(t,p),p)
  if gcd(p,add(t,X))!=ONE:return False
 return True
def rref_pairs():
 for i in range(4):
  for j in range(i+1,4):
   I=[k for k in range(i+1,4) if k!=j];J=list(range(j+1,4))
   for a in product(range(4),repeat=len(I)):
    for b in product(range(4),repeat=len(J)):
     u=[0]*4;v=[0]*4;u[i]=v[j]=1
     for k,c in zip(I,a):u[k]=c
     for k,c in zip(J,b):v[k]=c
     yield u,v
P=list(rref_pairs());assert len(P)==357
def lin(B,c):
 a=Z
 for b,k in zip(B,c):a=add(a,scale(b,k))
 return a
def rank(cols):
 piv={}
 for a in cols:
  while a!=Z:
   d=deg(a);k=lc(a)
   if d not in piv:piv[d]=scale(a,INV[k]);break
   a=add(a,scale(piv[d],k))
 return len(piv)
def verify(n,p,B,step=1,assertion=True):
 if assertion:assert deg(p)==2*n+1 and lc(p)==1 and irreducible(p)
 if assertion:assert len(B)==rank(B)==4 and max(map(deg,B))<deg(p)
 for u,v in P:
  b,c=lin(B,u),lin(B,v)
  cols=[rem(sh(d,step*j),p) for d in (b,c) for j in range(n)]
  if rank(cols)!=2*n:
   if assertion:raise AssertionError((n,u,v))
   return False
 return 357 if assertion else True

def split(p):
 a=[0,0];b=[0,0]
 for k in range(2):
  for j in range(deg(p)+1):
   if p[k]>>j&1:(a if j%2==0 else b)[k]|=1<<(j//2)
 return tuple(a),tuple(b)
def lift(p):return tuple(sum(1<<(2*j) for j in range(deg(p)+1) if p[k]>>j&1) for k in range(2))
def mons(d):
 for j in range(d+1):
  for a in product('0123',repeat=j):yield poly('1'+''.join(a))
def factors(p):
 out={};p=scale(p,INV[lc(p)])
 for f in mons(deg(p)):
  if deg(f)<=0:continue
  if deg(f)>deg(p):break
  while rem(p,f)==Z:
   out[f]=out.get(f,0)+1;p=divmodp(p,f)[0]
  if p==ONE:break
 assert p==ONE
 return out
def powp(p,n):
 a=ONE
 for _ in range(n):a=mul(a,p)
 return a
def allpol(d):
 for a in product('0123',repeat=d):yield poly(''.join(a))
def unitnorm(E,O,f):return rem(add(mul(E,E),mul(X,mul(O,O))),f)!=Z

def invmod(a,b):
 t0,t1=Z,ONE;r0,r1=b,a
 while r1!=Z:
  q,r=divmodp(r0,r1);r0,r1=r1,r;t0,t1=t1,add(t0,mul(q,t1))
 if deg(r0)!=0:return None
 return rem(scale(t0,INV[lc(r0)]),b)

def local_data(B,p0,n0):
 rows=[];full={};ell=0;fc={}
 for u,v in P:
  b,c=lin(B,u),lin(B,v);U,V=split(b);W,Zz=split(c);D=add(mul(U,Zz),mul(V,W));delta=deg(D);assert D!=Z
  H=max(deg(b),deg(c))-3
  if H<0:continue
  ell=max(ell,H+2*max(deg(V),deg(Zz))-2*delta+1,H+2*max(deg(U),deg(W))-2*delta)
  d=scale(D,INV[lc(D)]);fs=fc.get(d)
  if fs is None:
   fs=factors(d);fc[d]=fs
   assert all(irreducible(f) for f in fs)
   check=ONE
   for f,a in fs.items():check=mul(check,powp(f,a))
   assert check==d
  for f,a in fs.items():full[f]=max(full.get(f,0),a)
  for h in mons(H):
   E,O=split(mul(p0,h));N1=add(mul(Zz,E),mul(W,O));N2=add(mul(U,O),mul(V,E))
   if max(deg(N1),deg(N2))>=n0+delta:continue
   assert rem(N1,D)!=Z or rem(N2,D)!=Z
   he,ho=split(h)
   r1=(add(mul(Zz,he),mul(W,ho)),add(mul(Zz,mul(X,ho)),mul(W,he)))
   r2=(add(mul(U,ho),mul(V,he)),add(mul(U,he),mul(V,mul(X,ho))))
   rows.append((fs,r1,r2,N1,N2))
 return rows,full,ell

def solve_congruences(r1,r2,f,e):
 # solve a_i + b_i*z=0 mod f^e, return (s,z) modulo f^s or None
 best=(0,Z)
 for a,b in (r1,r2):
  g=powp(f,e);a=rem(a,g);b=rem(b,g)
  v=0
  while v<e and rem(b,f)==Z:
   if rem(a,f)!=Z:return None
   a=divmodp(a,f)[0];b=divmodp(b,f)[0];v+=1
  if v==e:continue
  s=e-v;g=powp(f,s);z=rem(mul(a,invmod(b,g)),g)
  if s>=best[0]:
   if best[0] and rem(z,powp(f,best[0]))!=best[1]:return None
   best=(s,z)
  elif rem(best[1],g)!=z:return None
 return best

def coordinates(f,a,vals):
 g=powp(f,a);idx={v:i for i,v in enumerate(vals)};coords={idx[(ONE,Z)]:0};rep=[(ONE,Z)]
 def prod(u,v):
  E,O=u;F,P=v;Y=rem(add(mul(E,F),mul(X,mul(O,P))),g);Zz=rem(add(mul(E,P),mul(O,F)),g)
  if rem(Y,f)!=Z:return (ONE,rem(mul(Zz,invmod(Y,g)),g))
  assert rem(Zz,f)!=Z;return (rem(mul(Y,invmod(Zz,g)),g),ONE)
 for i,v in enumerate(vals):
  if i in coords:continue
  off=len(rep);more=[]
  for j,u in enumerate(rep):
   t=prod(u,v);k=idx[t];assert k not in coords;coords[k]=off+j;more.append(t)
  rep+=more
 assert len(coords)==len(vals)==len(rep) and len(vals)&(len(vals)-1)==0
 return [coords[i] for i in range(len(vals))]

# Literal allowed sets, independent of the search and greedy assignment.
def tail_certificate(data):
 p0=poly('1221123222');B=list(map(poly,['211213','2130113','2201002','3023101']))
 assert verify(4,p0,B,2)==357
 rows,full,ell=local_data(B,p0,4)
 assert len(rows)==23523 and len(full)==106 and sum(deg(f)*a for f,a in full.items())==435 and ell==7
 table={}
 for line in data.splitlines():
  f,a,g,n,s,mask=line.split();f=poly(f);assert f not in table
  table[f]=(int(a),int(g),int(n),int(s),int(mask,16))
 assert set(table)==set(full)
 # Build normalized unit cosets and their exact residue masks at every f-power.
 # Check a literal allowed mask and exact Walsh spectral norm; no optimization here.
 R=Fraction(4**ell); E0,O0=split(p0);masks={};valid={}
 for f,a in full.items():
  aa,g,n,s,V=table[f];assert aa==a
  mod=powp(f,a);vals=[]
  for z in allpol(deg(mod)):
   if unitnorm(ONE,z,f):vals.append((ONE,z))
   if rem(z,f)==Z and unitnorm(z,ONE,f):vals.append((z,ONE))
  assert len(vals)==len(set(vals))==g==4**(deg(f)*a)
  assert V.bit_count()==n and 0<n<=g and V>>g==0
  bases=[i for i,(E,O) in enumerate(vals) if rem(add(mul(E,O0),mul(O,E0)),mod)==Z]
  assert len(bases)==1 and V>>bases[0]&1
  co=coordinates(f,a,vals);assert sorted(co)==list(range(g))
  w=[0]*g
  for i,j in enumerate(co):w[j]=V>>i&1
  h=1
  while h<g:
   for j in range(0,g,2*h):
    for k in range(j,j+h):w[k],w[k+h]=w[k]+w[k+h],w[k]-w[k+h]
   h*=2
  assert w[0]==n and sum(abs(x) for x in w)==s
  R*=Fraction(s,n)
  valid[f]=V;residue={}
  for i,(E,O) in enumerate(vals):
   typ=0 if E==ONE else 1;z=O if typ==0 else E
   for e in range(a+1):
    key=typ,e,rem(z,powp(f,e));residue[key]=residue.get(key,0)|(1<<i)
  masks[f]=residue
 # For each possible h and canonical pair, establish that some entire local
 # allowed set fails the necessary Cramer congruences.  The affine solver
 # cancels f-valuations, then solves a unit coefficient equation.  The two
 # normalized charts exhaust the group, so its masks are exact.
 cached={};witnesses=0
 for fs,r1,r2,N1,N2 in rows:
  for f,e in fs.items():
   gg=powp(f,e)
   if rem(N1,gg)==Z and rem(N2,gg)==Z:continue
   key=f,e,r1,r2
   if key not in cached:
    mask=0
    for typ,rr in enumerate(((r1,r2),(r1[::-1],r2[::-1]))):
     sol=solve_congruences(*rr,f,e)
     if sol is not None:mask|=masks[f].get((typ,*sol),0)
    cached[key]=mask
   if cached[key]&valid[f]==0:
    witnesses+=1;break
  else:raise AssertionError('uncovered local collision')
 assert witnesses==23523
 assert (2+878*(R-1))**2<4**311
 print('PASS: 357 seed ranks; 23523 collision rows; 106 local groups; exact Walsh tail m>=311',flush=True)
 return R

def verify_row(line):
 n,p,*r=line.split();n=int(n);p=poly(p)
 if len(r)==1:
  f=poly(r[0]);assert deg(f)==n-1
  B=[add(sh(f,i),sh(ONE,4*i)) for i in range(4)]
 else:B=list(map(poly,r))
 assert verify(n,p,B)==357
 return n

def load_data():
 return json.loads(zlib.decompress(base64.b64decode(Path(__file__).with_name('quaternary-height-four37.zlib.b64').read_text())))

def finite_certificate(data,workers=1,start=0,stop=None):
 rows=data.splitlines();ns={int(r.split()[0]) for r in rows}
 assert len(ns)==len(rows)==68 and min(ns)==6
 ds={9}|{2*n+1 for n in ns}
 assert all(any(m%d==0 for d in ds) for m in range(13,311,2))
 rows=rows[start:stop]
 if workers==1:verified=list(map(verify_row,rows))
 else:
  with ProcessPoolExecutor(max_workers=workers) as pool:verified=list(pool.map(verify_row,rows))
 assert set(verified)=={int(r.split()[0]) for r in rows}
 print('PASS:',len(verified),'literal field witnesses,',357*len(verified),'ranks; finite coverage 13..309 (excluding 11)',flush=True)

if __name__=='__main__':
 data=load_data()
 if len(sys.argv)==1:tail_certificate(data['tail']);finite_certificate(data['finite'])
 elif sys.argv[1]=='tail':tail_certificate(data['tail'])
 else:finite_certificate(data['finite'],int(sys.argv[1]),int(sys.argv[2]) if len(sys.argv)>2 else 0,int(sys.argv[3]) if len(sys.argv)>3 else None)
