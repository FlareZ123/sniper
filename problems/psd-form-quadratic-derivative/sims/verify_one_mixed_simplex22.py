#!/usr/bin/env python3
"""Exact polynomial PSD certificates for three atoms and one arbitrary mixed column.
Arithmetic in Z[sqrt(30)], triangular Bernstein positivity. The literal cover
is verified recursively, and all local matrices are recomputed.
"""
from itertools import product,combinations
from functools import reduce,lru_cache
from math import gcd,lcm,comb,factorial

ZERO=(0,0)
def aadd(x,y):return (x[0]+y[0],x[1]+y[1])
def amul(x,y):return (x[0]*y[0]+30*x[1]*y[1],x[0]*y[1]+x[1]*y[0])
def ascale(x,k):return (k*x[0],k*x[1])
def sign(x):
 a,b=x
 if a==0:return (b>0)-(b<0)
 if b==0:return (a>0)-(a<0)
 if a>0 and b>0:return 1
 if a<0 and b<0:return -1
 s=(a*a>30*b*b)-(a*a<30*b*b)
 return s if a>0 else -s

# Polynomials stored as sorted tuples (i,j,a,b) for (a+b sqrt30)x^i y^j.
def poly(d):return tuple((i,j,a,b) for (i,j),(a,b) in sorted(d.items()) if (a,b)!=ZERO)
def cp(a,b=0):return ((0,0,a,b),) if a or b else ()
def plus(P,Q):
 d={(i,j):(a,b) for i,j,a,b in P}
 for i,j,a,b in Q:d[i,j]=aadd(d.get((i,j),ZERO),(a,b))
 return poly(d)
def mul(P,Q):
 d={}
 for i,j,a,b in P:
  for k,l,c,e in Q:
   t=(i+k,j+l);d[t]=aadd(d.get(t,ZERO),amul((a,b),(c,e)))
 return poly(d)
def scale(P,v):return tuple((i,j,a*v,b*v) for i,j,a,b in P) if v else ()
def dot(P,Q):return reduce(plus,(mul(a,b) for a,b in zip(P,Q)),())
def canon(P):
 if not P:return ()
 h=reduce(gcd,(x for i,j,a,b in P for x in (a,b)),0)
 return tuple((i,j,a//h,b//h) for i,j,a,b in P)
def det(A):
 n=len(A)
 if n==0:return cp(1)
 if n==1:return A[0][0]
 z=()
 for j in range(n):
  if A[0][j]:z=plus(z,scale(mul(A[0][j],det([r[:j]+r[j+1:] for r in A[1:]])),(-1)**j))
 return z

X=((1,0,1,0),);Y=((0,1,1,0),);V=((0,0,1,0),(0,1,-1,0),(1,0,-1,0))
Z=[(cp(1),(),()),((),cp(1),()),((),(),cp(1)),(X,Y,V)]
M=[[dot(a,b) for b in Z] for a in Z]
def wpoly(v):return cp(0,1) if v==-30 else cp(v)

def mat(w,c,ns):
 W=[wpoly(v) for v in w];W.append(dot(W,Z[-1]))
 gs=[c]+[j for j in range(4) if ns[j]];d=lcm(*(v for v in ns if v));n=len(gs)
 A=[[scale(mul(W[c],M[i][j]),2*d) for j in gs] for i in gs]
 for j,g in enumerate(gs):
  p=scale(mul(W[c],M[c][g]),10*d)
  A[0][j]=plus(A[0][j],p);A[j][0]=plus(A[j][0],p)
 A[0][0]=plus(A[0][0],scale(mul(W[c],M[c][c]),8*d))
 for i,g in enumerate(gs[1:],1):
  for j,h in enumerate(gs):
   p=scale(mul(W[g],M[c][h]),2*d)
   A[i][j]=plus(A[i][j],p);A[j][i]=plus(A[j][i],p)
  A[i][i]=plus(A[i][i],scale(mul(W[g],M[c][g]),8*d//ns[g]))
 return A

@lru_cache(None)
def local_polys(w,c,ns):
 A=mat(w,c,ns);P=set()
 for k in range(1,len(A)+1):
  for I in combinations(range(len(A)),k):P.add(canon(det([[A[i][j] for j in I] for i in I])))
 return tuple(P)

def types(d):
 cap0=list(d)+[1]
 for c in range(4):
  if cap0[c]==0:continue
  cap=cap0.copy();cap[c]-=1
  for ns in product(*(range(v+1) for v in cap)):
   if sum(ns)==6:yield c,ns

# T is tuple of three vertices with integer numerator coordinates, common D.
# Map unit triangle by x=(x0+(x1-x0)s+(x2-x0)t)/D and similarly y.
# Coefficients multiply by D^degree, then convert to triangular Bernstein.
@lru_cache(None)
def transform(T,D,d):
 (x0,y0),(x1,y1),(x2,y2)=T
 A=poly({(0,0):(x0,0),(1,0):(x1-x0,0),(0,1):(x2-x0,0)})
 B=poly({(0,0):(y0,0),(1,0):(y1-y0,0),(0,1):(y2-y0,0)})
 xp=[cp(1)];yp=[cp(1)]
 for i in range(d):xp.append(mul(xp[-1],A));yp.append(mul(yp[-1],B))
 return {(i,j):scale(mul(xp[i],yp[j]),D**(d-i-j)) for i in range(d+1) for j in range(d+1-i)}
@lru_cache(None)
def factors(d):
 # Multiply the degree-d Bernstein coefficient at index (a,b,d-a-b)
 # by d!: falling(a,i)*falling(b,j)*(d-i-j)!.
 return [[((i,j),factorial(a)//factorial(a-i)* (factorial(b)//factorial(b-j))*factorial(d-i-j)) for i in range(a+1) for j in range(b+1)] for a in range(d+1) for b in range(d+1-a)]

def bern_ok(P,T,D):
 if not P:return True
 d=max(i+j for i,j,a,b in P);tr=transform(T,D,d);R=()
 for i,j,a,b in P:R=plus(R,mul(cp(a,b),tr[i,j]))
 r={(i,j):(a,b) for i,j,a,b in R}
 return all(sign(reduce(aadd,(ascale(r.get(ij,ZERO),f) for ij,f in fac),ZERO))>=0 for fac in factors(d))

def children(T,D):
 a,b,c=T;A=tuple(2*x for x in a);B=tuple(2*x for x in b);C=tuple(2*x for x in c)
 ab=tuple(x+y for x,y in zip(a,b));ac=tuple(x+y for x,y in zip(a,c));bc=tuple(x+y for x,y in zip(b,c))
 return [(A,ab,ac),(ab,B,bc),(ac,bc,C),(ab,ac,bc)],D*2

@lru_cache(None)
def poly_ok(P,T,D,depth=0):
 if bern_ok(P,T,D):return True
 if depth>=3:return False
 tt,dd=children(T,D)
 return all(poly_ok(P,t,dd,depth+1) for t in tt)
@lru_cache(None)
def local_ok(w,c,ns,T,D):return all(poly_ok(P,T,D) for P in local_polys(w,c,ns))
def ok(d,w,T,D):return all(local_ok(w,c,ns,T,D) for c,ns in types(d))

# Preorder quadtree certificate: '.' subdivides, A..N select a positive weight.
# Negative sentinel -30 means sqrt(30), not a negative weight.
WEIGHTS=[(1, 1, 1), (1, 1, 2), (1, 2, 2), (2, 2, 3), (2, 3, 3), (3, 4, 4), (4, 4, 5), (4, 5, 5), (5, -30, 5), (5, 5, -30), (5, 5, 6), (7, 7, 8), (12, 13, 14), (12, 14, 13)]
COVERS={
 (0, 0, 16):'B',
 (0, 1, 15):'B',
 (0, 2, 14):'B',
 (0, 3, 13):'C',
 (0, 4, 12):'C',
 (0, 5, 11):'C',
 (0, 6, 10):'C',
 (0, 7, 9):'C',
 (0, 8, 8):'C',
 (1, 1, 14):'B',
 (1, 2, 13):'.ABCB',
 (1, 3, 12):'.A.AACACC',
 (1, 4, 11):'.A.AACACC',
 (1, 5, 10):'.A.AACACC',
 (1, 6, 9):'.C.CACACC',
 (1, 7, 8):'.C.CACACC',
 (2, 2, 12):'D',
 (2, 3, 11):'.AD.ADAAD',
 (2, 4, 10):'.A.AAEAEE',
 (2, 5, 9):'.A.AAEAEE',
 (2, 6, 8):'.E.EAEAEE',
 (2, 7, 7):'.E.EAEAEE',
 (3, 3, 10):'.A.AADA.ADAAD',
 (3, 4, 9):'.A.AA.AG.AGFFGAFF',
 (3, 5, 8):'.A.AAHAFF',
 (3, 6, 7):'.F.HAHAFF',
 (4, 4, 8):'.A.AALA.ALAAK',
 (4, 5, 7):'.AJMM',
 (4, 6, 6):'.N.IAJAM.NAMA',
 (5, 5, 6):'.AJJJ',
}

def main():
 expected={(a,b,16-a-b) for a in range(17) for b in range(a,17-a) if b<=16-a-b}
 assert len(COVERS)==30 and set(COVERS)==expected
 ntri=0;nmat=0
 for d,code in COVERS.items():
  it=iter(code)
  def go(T,D,depth=0):
   nonlocal ntri,nmat
   ch=next(it)
   if ch=='.':
    assert depth<4
    tt,dd=children(T,D)
    for t in tt:go(t,dd,depth+1)
   else:
    w=WEIGHTS[ord(ch)-ord('A')];assert 'A'<=ch<='N'
    assert len(w)==3 and all(isinstance(v,int) and (v>0 or v==-30) for v in w)
    assert ok(d,w,T,D),(d,T,D,w)
    ntri+=1;nmat+=sum(1 for _ in types(d))
  go(((0,0),(1,0),(0,1)),1)
  assert next(it,None) is None
 print('patterns',len(COVERS),'triangles',ntri,'local matrices',nmat,'unique local tests',local_ok.cache_info().currsize,'polynomial interval tests',poly_ok.cache_info().currsize,'PASS',flush=True)
 assert ntri==150
if __name__=='__main__':main()
