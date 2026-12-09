"""Exact certificate for the 42361-element unrestricted NCI upper bound.
Python 3 standard library only; all decisions integer."""
from collections import Counter, defaultdict
from math import comb, factorial
from itertools import combinations, product

q,r,m,h,D,N,H=53,54,27,13,37,134,140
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
def cap_power(cf,cp):
    # Round upwards before powers for efficiency. Return c,k with
    # cf**(r-1)*cp <= c*2**k, no precision premise.
    if not cf or not cp:return (0,0)
    u=max(0,cf.bit_length()-256);v=max(0,cp.bit_length()-256)
    raw=shceil(cf,u)**(r-1)*shceil(cp,v)
    k=max(0,raw.bit_length()-4096)
    return shceil(raw,k),u*(r-1)+v+k
def bound_power(cap,k,row,target,facm):
    # Upper integer on (2**64 times expected count)**m.
    exp=dot(row,target)//64
    return shceil(cap*facm,64*m*(2*q-1)+exp-k)

SROWS=[(871, -131), (873, -130), (867, -127), (855, -123), (837, -118)]
JROWS=[(513, 856, -99, -123, -174), (608, 861, -100, -125, -173), (668, 864, -107, -126, -170), (712, 866, -113, -128, -163), (741, 861, -119, -132, -144), (700, 796, -128, -141, -59), (682, 693, -148, -149, 30), (675, 675, -148, -148, 53), (669, 669, -141, -141, 58), (650, 650, -128, -128, 52), (628, 628, -114, -114, 44)]

svals=[[] for _ in range(N,H+1)]
for row in SROWS:
    A=[mt(S[x],SA[x],(x,x*(x-1)),row,factorial(x)) for x in range(q+1)]
    B=[mt(SA[x],SA[x],(x,x*(x-1)),row,factorial(x)) for x in range(q+1)]
    cf=power(A,q,H)
    cp=conv(power(A,q-D,H),power(B,D,H),H)
    for t in range(N,H+1):
        svals[t-N].append(bound_power(cf[t]**(r-1)*cp[t],0,row,
                                      (r*t,t*(t-1)),factorial(t)**m))
sv=sum(root_ceil(min(a),m) for a in svals)
pairs=[(s,t) for t in range(1,N) for s in range(max(1,N-t),t+1) if s+t>H]
facm=[(factorial(s)*factorial(t))**m for s,t in pairs]
jvals=[None]*len(pairs)
for row in JROWS:
    A1=[0]*(q+1);B1=[0]*(q+1);A2=A1[:];B2=B1[:]
    for x in range(q+1):
        for y in range(q-x+1):
            den=JA[x,y]
            f=(x,y,x*(x-1),y*(y-1),x*y)
            fac=factorial(x)*factorial(y)
            a=mt(J[x,y],den,f,row,fac);b=mt(den,den,f,row,fac)
            A1[x]+=a;B1[x]+=b;A2[y]+=a;B2[y]+=b
    for axis,(A,B) in enumerate([(A1,B1),(A2,B2)]):
        cf=power(A,q,N-1);cp=conv(power(A,q-D,N-1),power(B,D,N-1),N-1)
        caps=[cap_power(cf[i],cp[i]) for i in range(N)]
        for i,(s,t) in enumerate(pairs):
            c,k=caps[(s,t)[axis]]
            z=bound_power(c,k,row,(r*s,r*t,s*(s-1),t*(t-1),s*t),facm[i])
            if jvals[i] is None or z<jvals[i]:jvals[i]=z
jv=sum(root_ceil(z,m) for z in jvals)
assert (sv,jv)==(11834376569159699837,2345602430975995090)
assert sv+jv<2**64
order=q*q+(h+1)*(q*r-D)+2
assert order==42361
print("PASS",order,"single profiles",H-N+1,"joint profiles",len(pairs))
print("exact numerators",sv,jv,"sum",sv+jv,"denominator",2**64)
