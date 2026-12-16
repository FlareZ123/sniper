"""Independent exact two-child bound; paired-grid/Hölder certificate."""
from nci_weighted_simple_agent70 import *
from collections import defaultdict
from itertools import product
import ctypes,ctypes.util
from functools import lru_cache

# Direct multinomial enumeration over the three weight types.
J=defaultdict(int)
for a in range(28):
 for b in range(28-a):
  ca=comb(27,a)*comb(27-a,b)
  for c in range(14):
   x=3*c-a
   if not -1<=x<=13:continue
   for d in range(14-c):
    y=3*d-b
    if not (-1<=y<=13 and -1<=x+y<=13):continue
    cb=ca*comb(13,c)*comb(13-c,d)
    for e in range(14):
     for f in range(14-e):
      J[a+c+e,b+d+f]+=cb*comb(13,e)*comb(13-e,f)
JA={(x,y):comb(q,x)*comb(q-x,y) for x in range(q+1) for y in range(q-x+1)}
assert all(0<=J[x,y]<=n for (x,y),n in JA.items())

def mt2(n,den,x,y,row):
 if not n:return 0
 k,j=divmod(sum(a*b for a,b in zip(row,(x,y,x*(x-1),y*(y-1),x*y))),64)
 num=n**m*R[j];d=den**m*factorial(x)*factorial(y)
 if k+16>=0:num<<=k+16
 else:d<<=-(k+16)
 return ceildiv(num,d)

# Exact GMP multiplication of nonnegative packed coefficient arrays.
gmp=ctypes.CDLL(ctypes.util.find_library('gmp'))
class MPZ(ctypes.Structure):
 _fields_=[('_mp_alloc',ctypes.c_int),('_mp_size',ctypes.c_int),('_mp_d',ctypes.POINTER(ctypes.c_ulong))]
for fn,args,res in [
 ('__gmpz_init',[ctypes.POINTER(MPZ)],None),('__gmpz_clear',[ctypes.POINTER(MPZ)],None),
 ('__gmpz_import',[ctypes.POINTER(MPZ),ctypes.c_size_t,ctypes.c_int,ctypes.c_size_t,ctypes.c_int,ctypes.c_size_t,ctypes.c_void_p],None),
 ('__gmpz_export',[ctypes.c_void_p,ctypes.POINTER(ctypes.c_size_t),ctypes.c_int,ctypes.c_size_t,ctypes.c_int,ctypes.c_size_t,ctypes.POINTER(MPZ)],None),
 ('__gmpz_mul',[ctypes.POINTER(MPZ),ctypes.POINTER(MPZ),ctypes.POINTER(MPZ)],None)]:
 f=getattr(gmp,fn);f.argtypes=args;f.restype=res

def mul_bytes(a,b):
 if '--python' in sys.argv:
  return (int.from_bytes(a,'little')*int.from_bytes(b,'little')).to_bytes(len(a)+len(b),'little')
 A,B,C=MPZ(),MPZ(),MPZ()
 for x in A,B,C:gmp.__gmpz_init(ctypes.byref(x))
 try:
  gmp.__gmpz_import(ctypes.byref(A),len(a),-1,1,0,0,a)
  gmp.__gmpz_import(ctypes.byref(B),len(b),-1,1,0,0,b)
  gmp.__gmpz_mul(ctypes.byref(C),ctypes.byref(A),ctypes.byref(B))
  out=ctypes.create_string_buffer(len(a)+len(b));count=ctypes.c_size_t()
  gmp.__gmpz_export(out,ctypes.byref(count),-1,1,0,0,ctypes.byref(C))
  return out.raw
 finally:
  for x in A,B,C:gmp.__gmpz_clear(ctypes.byref(x))

def conv2(A,B,L,scale=64):
 ax,ay=len(A)-1,len(A[0])-1;bx,by=len(B)-1,len(B[0])-1
 sx,sy=ax+bx,ay+by;stride=sy+1
 width=max(1,( (sum(map(sum,A))*sum(map(sum,B))).bit_length()+7)//8)
 def pack(a,x,y):
  out=bytearray((x*stride+y+1)*width)
  for i,row in enumerate(a):
   k=i*stride*width
   for j,v in enumerate(row):
    if v:out[k+j*width:k+(j+1)*width]=v.to_bytes(width,'little')
  return bytes(out)
 z=mul_bytes(pack(A,ax,ay),pack(B,bx,by));X=min(L,sx);Y=min(L,sy)
 return [[shceil(int.from_bytes(z[(i*stride+j)*width:(i*stride+j+1)*width],'little'),scale) for j in range(Y+1)] for i in range(X+1)]
assert conv2([[1,2],[3,4]],[[2,3],[4,5]],3,0)==[[2,7,6],[10,30,22],[12,31,20]]
def powers2(A,ns,L):
 outs=[[[SCALE]] for _ in ns];k=1
 while k<=max(ns):
  for i,n in enumerate(ns):
   if n&k:outs[i]=conv2(outs[i],A,L)
  k*=2
  if k<=max(ns):A=conv2(A,A,L)
 return outs

def normalize(A):
 s=max(0,(sum(map(sum,A))-1).bit_length()-64)
 return [[shceil(a,s) for a in row] for row in A],s
JROWS=[(511,855,-101,-123,-174),(607,860,-100,-124,-173),(667,863,-107,-126,-170),(711,865,-113,-128,-162),(741,860,-119,-132,-144),(705,800,-128,-141,-64),(685,695,-147,-149,27),(675,675,-148,-148,52),(668,668,-141,-141,58),(650,650,-127,-127,52),(627,627,-114,-114,44)]

def smaller(a,k,b,l):
 if a==0:return b!=0
 if b==0:return False
 return (a.bit_length()-k < b.bit_length()-l) or (a.bit_length()-k == b.bit_length()-l and (a<<max(0,l-k))<(b<<max(0,k-l)))
def joints(Ds):
 pairs=[(s,t) for t in range(1,N) for s in range(max(1,H+1-t),t+1)]
 best={D:[None]*len(pairs) for D in Ds}
 for row in JROWS:
  A=[[0]*(q+1) for _ in range(q+1)];B=[a[:] for a in A]
  for (x,y),den in JA.items():
   A[x][y]=mt2(J[x,y],den,x,y,row);B[x][y]=mt2(den,den,x,y,row)
  A,sa=normalize(A);B,sb=normalize(B)
  cf,*cr=powers2(A,[q]+[q-D for D in Ds],N-1)
  ps=powers2(B,Ds,N-1)
  for D,cx,py in zip(Ds,cr,ps):
   cp=conv2(cx,py,N-1);restore=(q*r-D)*sa+D*sb
   for i,(s,t) in enumerate(pairs):
    exp=sum(a*b for a,b in zip(row,(r*s,r*t,s*(s-1),t*(t-1),s*t)))//64
    a=cf[s][t]**(r-1)*cp[s][t];k=64*m+exp-restore
    if best[D][i] is None or smaller(a,k,*best[D][i]):best[D][i]=(a,k)
  print('joint row',row,flush=True)
 for D in Ds:
  jv=0
  for (s,t),(a,k) in zip(pairs,best[D]):
   v=root_ceil(shceil(a*(factorial(s)*factorial(t))**m,k),m)
   jv+=ceildiv(v*simple(s,q,q)*simple(t,q,q),Q*Q)
  if D==44:assert jv==2149768306433500134
  if D==46:
   assert jv==4178921834711418128
   assert jv+12542537723990106165<SCALE
   assert q*q+14*(q*r-D)+2==42235
  print('D',D,'joint numerator',jv,'ratio',jv/SCALE,'profiles',len(pairs),flush=True)
 return best
if __name__=='__main__':joints([int(s) for s in sys.argv[1:] if s.isdigit()] or [44,46])
