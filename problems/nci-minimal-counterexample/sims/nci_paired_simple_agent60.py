"""Exact certificate for the 42263-element unrestricted NCI upper bound.
Python 3 standard library only; all decisions integer."""
from collections import Counter, defaultdict
from math import comb, factorial
from itertools import combinations, product
from functools import lru_cache
import sys

q,r,m,h,D,N,H=53,54,27,13,44,136,139
def norm(v):
    a=next(x for x in v if x)
    return tuple(x*a%3 for x in v)
points=sorted({norm(v) for v in product(range(3),repeat=3) if any(v)})
edges=[tuple(i for i,p in enumerate(points) if sum(a*b for a,b in zip(p,c))%3==0)
       for c in points]
assert len(points)==len(edges)==13 and all(len(e)==4 for e in edges)
edges[0]+=tuple(range(13,26))
assert len(edges)==h and sum(len(e)-1 for e in edges)==q-1
assert all(2<=len(e)<q for e in edges)
assert all(len(set(e)&set(f))<=1 for e,f in combinations(edges,2))
W=Counter(sum(x in e for e in edges)-1 for x in range(q))
assert W==Counter({-1:27,0:13,3:13})

# Independent exact assignment counts for both colors.
sd={(0,0):1}
jd={(0,0,0,0):1}
for w,p in sorted(W.items(),key=lambda z:z[1]):
    sn=defaultdict(int)
    jn=defaultdict(int)
    for i in range(p+1):
        for (x,a),n in sd.items():sn[x+i,a+w*i]+=n*comb(p,i)
        for j in range(p-i+1):
            c=comb(p,i)*comb(p-i,j)
            for (x,y,a,b),n in jd.items():jn[x+i,y+j,a+w*i,b+w*j]+=n*c
    sd,jd=sn,jn
S,SA,J,JA=defaultdict(int),defaultdict(int),defaultdict(int),defaultdict(int)
for (x,a),n in sd.items():
    SA[x]+=n
    if -1<=a<=h:S[x]+=n
for (x,y,a,b),n in jd.items():
    JA[x,y]+=n
    if -1<=a<=h and -1<=b<=h and -1<=a+b<=h:J[x,y]+=n
assert all(SA[x]==comb(q,x) for x in range(q+1))
assert all(JA[x,y]==comb(q,x)*comb(q-x,y)
           for x in range(q+1) for y in range(q-x+1))
del sd,jd,sn,jn
print("exact local assignment counts PASS",flush=True)

def root_ceil(n,k):
    if n<=1:return n
    lo=1<<((n.bit_length()-1)//k)
    hi=1<<((n.bit_length()+k-1)//k)
    while lo<hi:
        a=(lo+hi)//2
        if a**k>=n:hi=a
        else:lo=a+1
    return lo
R=[root_ceil(1<<(48*64+j),64) for j in range(64)]
assert all((a-1)**64 < 1<<(48*64+j) <= a**64
           for j,a in enumerate(R))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def mt(n,den,f,row,fac):
    if not n:return 0
    k,j=divmod(dot(f,row),64)
    num=n**m*R[j];d=den**m*fac
    if k+16>=0:num <<= k+16
    else:d <<= -(k+16)
    return (num+d-1)//d
def conv(a,b,H):
    c=[0]*min(len(a)+len(b)-1,H+1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:len(c)-i]):
                if y:c[i+j]+=x*y
    return c
def power(a,n,H):
    p=[1]
    while n:
        if n&1:p=conv(p,a,H)
        n//=2
        if n:a=conv(a,a,H)
    return p
def shceil(num,shift):
    if shift<0:return num<<-shift
    z=num>>shift
    return z+int(num != z<<shift)
def bound_power(cap,k,row,target,facm):
    # Upper integer on (2**64 times expected count)**m.
    exp=dot(row,target)//64
    return shceil(cap*facm,64*m*(2*q-1)+exp-k)

# Uniform upper bound for simplicity of a configuration matching.
# For N residual column stubs, elementary symmetric sums are maximized
# by balanced column degrees. Expose row stubs in decreasing row size.
Q=1<<48
pc=[[Q]*(q+1) for _ in range(H+1)]
for n in range(q+1,H+1):
    a,b=divmod(n,q)
    for d in range(2,min(q,n)+1):
        ed=sum(comb(q-b,d-j)*comb(b,j)*a**(d-j)*(a+1)**j
               for j in range(max(0,d-(q-b)),min(b,d)+1))
        den=comb(n,d)
        pc[n][d]=(ed*Q+den-1)//den
@lru_cache(None)
def simple(n,k,dmax):
    if n<=q or n<=k:return Q
    if k==0 or dmax*k<n:return 0
    best=0
    for d in range((n+k-1)//k,min(n,dmax)+1):
        z=(pc[n][d]*simple(n-d,k-1,d)+Q-1)//Q
        best=max(best,z)
    return best

# Exact packed bivariate multiplication. Pure Python is the reference
# backend. Optional --gmp uses the same nonnegative integer product.
def mul_bytes(a,b):
    return (int.from_bytes(a,'little')*int.from_bytes(b,'little')).to_bytes(len(a)+len(b),'little')
if "--gmp" in sys.argv:
    import ctypes
    import ctypes.util
    gmp=ctypes.CDLL(ctypes.util.find_library("gmp"))
    class MPZ(ctypes.Structure):
        _fields_=[("_mp_alloc",ctypes.c_int),("_mp_size",ctypes.c_int),
                  ("_mp_d",ctypes.POINTER(ctypes.c_ulong))]
    for fn,args,res in [
        ('__gmpz_init',[ctypes.POINTER(MPZ)],None),
        ('__gmpz_clear',[ctypes.POINTER(MPZ)],None),
        ('__gmpz_import',[ctypes.POINTER(MPZ),ctypes.c_size_t,ctypes.c_int,ctypes.c_size_t,ctypes.c_int,ctypes.c_size_t,ctypes.c_void_p],None),
        ('__gmpz_export',[ctypes.c_void_p,ctypes.POINTER(ctypes.c_size_t),ctypes.c_int,ctypes.c_size_t,ctypes.c_int,ctypes.c_size_t,ctypes.POINTER(MPZ)],ctypes.c_void_p),
        ('__gmpz_mul',[ctypes.POINTER(MPZ),ctypes.POINTER(MPZ),ctypes.POINTER(MPZ)],None)]:
        f=getattr(gmp,fn);f.argtypes=args;f.restype=res
    def mul_bytes(a,b):
        A,B,C=MPZ(),MPZ(),MPZ()
        for x in (A,B,C):gmp.__gmpz_init(ctypes.byref(x))
        try:
            gmp.__gmpz_import(ctypes.byref(A),len(a),-1,1,0,0,a)
            gmp.__gmpz_import(ctypes.byref(B),len(b),-1,1,0,0,b)
            gmp.__gmpz_mul(ctypes.byref(C),ctypes.byref(A),ctypes.byref(B))
            out=ctypes.create_string_buffer(len(a)+len(b))
            count=ctypes.c_size_t()
            gmp.__gmpz_export(out,ctypes.byref(count),-1,1,0,0,ctypes.byref(C))
            return out.raw
        finally:
            for x in (A,B,C):gmp.__gmpz_clear(ctypes.byref(x))

def conv2(A,B,L,scale=64):
    ax,ay=len(A)-1,len(A[0])-1
    bx,by=len(B)-1,len(B[0])-1
    sx,sy=ax+bx,ay+by
    stride=sy+1
    Sa=sum(map(sum,A));Sb=sum(map(sum,B))
    # Every integer convolution coefficient <= Sa*Sb. This digit
    # width prevents any carry between distinct encoded monomials.
    w=max(1,((Sa*Sb).bit_length()+7)//8)
    def pack(a,x,y):
        out=bytearray((x*stride+y+1)*w)
        for i,row in enumerate(a):
            k=i*stride*w
            for j,v in enumerate(row):
                if v:out[k+j*w:k+(j+1)*w]=v.to_bytes(w,'little')
        return bytes(out)
    z=mul_bytes(pack(A,ax,ay),pack(B,bx,by))
    X=min(L,sx);Y=min(L,sy)
    return [[shceil(int.from_bytes(z[(i*stride+j)*w:(i*stride+j+1)*w],'little'),scale)
             for j in range(Y+1)] for i in range(X+1)]
assert conv2([[1,2],[3,4]],[[2,3],[4,5]],3,0)==[[2,7,6],[10,30,22],[12,31,20]]
def powers2(A,ns,L):
    outs=[[[1<<64]] for _ in ns]
    k=1
    while k<=max(ns):
        for i,n in enumerate(ns):
            if n&k:outs[i]=conv2(outs[i],A,L)
        k*=2
        if k<=max(ns):A=conv2(A,A,L)
    return outs
def normalize(A):
    S=sum(map(sum,A))
    shift=max(0,(S-1).bit_length()-64)
    return [[shceil(a,shift) for a in row] for row in A],shift

SROWS=[(870, -131), (872, -130), (866, -127), (854, -123), (836, -118)]
JROWS=[(511, 855, -101, -123, -174), (607, 860, -100, -124, -173), (667, 863, -107, -126, -170), (711, 865, -113, -128, -162), (741, 860, -119, -132, -144), (705, 800, -128, -141, -64), (685, 695, -147, -149, 27), (675, 675, -148, -148, 52), (668, 668, -141, -141, 58), (650, 650, -127, -127, 52), (627, 627, -114, -114, 44)]

svals=[[] for _ in range(N,H+1)]
for row in SROWS:
    A=[mt(S[x],SA[x],(x,x*(x-1)),row,factorial(x)) for x in range(q+1)]
    B=[mt(SA[x],SA[x],(x,x*(x-1)),row,factorial(x)) for x in range(q+1)]
    cf=power(A,q,H)
    cp=conv(power(A,q-D,H),power(B,D,H),H)
    for t in range(N,H+1):
        svals[t-N].append(bound_power(cf[t]**(r-1)*cp[t],0,row,
                                      (r*t,t*(t-1)),factorial(t)**m))
sv=sum((root_ceil(min(a),m)*simple(t,q,q)+Q-1)//Q
       for t,a in zip(range(N,H+1),svals))
pairs=[(s,t) for t in range(1,N) for s in range(max(1,H+1-t),t+1)]
best=[None]*len(pairs)
for row in JROWS:
    A=[[0]*(q+1) for _ in range(q+1)]
    B=[a[:] for a in A]
    for x in range(q+1):
        for y in range(q-x+1):
            den=JA[x,y];f=(x,y,x*(x-1),y*(y-1),x*y)
            fac=factorial(x)*factorial(y)
            A[x][y]=mt(J[x,y],den,f,row,fac)
            B[x][y]=mt(den,den,f,row,fac)
    A,sa=normalize(A);B,sb=normalize(B)
    cf,cr=powers2(A,[q,q-D],N-1)
    cp=conv2(cr,powers2(B,[D],N-1)[0],N-1)
    restore=(q*r-D)*sa+D*sb
    for i,(s,t) in enumerate(pairs):
        e=dot(row,(r*s,r*t,s*(s-1),t*(t-1),s*t))//64
        a=cf[s][t]**(r-1)*cp[s][t]
        k=64*m+e-restore
        # Compare exact nonnegative dyadics before multiplying the
        # common factorial prefactor. No floating-point selection.
        if best[i] is None:best[i]=(a,k);continue
        b,l=best[i]
        da=a.bit_length()-k;db=b.bit_length()-l
        if a==0 or (b!=0 and (da<db or (da==db and
                (a<<max(0,l-k))<(b<<max(0,k-l))))):
            best[i]=(a,k)
jv=0
for (s,t),(a,k) in zip(pairs,best):
    v=root_ceil(shceil(a*(factorial(s)*factorial(t))**m,k),m)
    jv+=(v*simple(s,q,q)*simple(t,q,q)+Q*Q-1)//(Q*Q)
assert (sv,jv)==(15228927673082804214,2149768306433500134)
assert sv+jv<2**64
order=q*q+(h+1)*(q*r-D)+2
assert order==42263
print("PASS",order,"single profiles",H-N+1,"joint profiles",len(pairs))
print("exact numerators",sv,jv,"sum",sv+jv,"denominator",2**64)
