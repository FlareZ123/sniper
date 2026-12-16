"""Independent exact universal gauge and residue factor type replay.
Run from a directory containing pair118-coeffs.txt (or pass its path).
Requires only Python standard library. The prime certificates are in squarefree118.py.
"""
import math,sys,hashlib
N=171639364985380071718335412164807261962536146398789996614919174956958214546273091021312980048506914010415501483946652277613477388219379747046865764925216499989545386474607804981607339677008463594472235199401407995988811797281982123541645350508374530420901849
factors=(41113,4646118447151,18795234122991601675617311,N);M=math.prod(factors)
def trim(a):
 while a and not a[-1]:a.pop()
 return a

def red(a,m):return trim([x%m for x in a])
def add(a,b,m):return red([(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))],m)
def neg(a,m):return red([-x for x in a],m)
def sub(a,b,m):return add(a,neg(b,m),m)
def mul(a,b,m):
 if not a or not b:return []
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return red(c,m)
def divrem(a,b,m):
 a=red(a,m);b=red(b,m);assert b
 iv=pow(b[-1],-1,m);q=[0]*max(0,len(a)-len(b)+1)
 while len(a)>=len(b):
  c=a[-1]*iv%m;j=len(a)-len(b);q[j]=c
  for k,x in enumerate(b):a[j+k]=(a[j+k]-c*x)%m
  trim(a)
 return trim(q),a

def rem(a,b,m):return divrem(a,b,m)[1]
def monic(a,m):return red([x*pow(a[-1],-1,m) for x in a],m)
def gcd(a,b,m):
 a,b=red(a,m),red(b,m);steps=0
 while b:a,b=b,rem(a,b,m);steps+=1
 return monic(a,m),steps

def inv(a,g,m):
 # Extended Euclid, track coefficient of a only, reducing modulo g.
 r,s=red(g,m),rem(a,g,m);u,v=[],[1]
 while s:
  q,t=divrem(r,s,m);r,s=s,t;u,v=v,rem(sub(u,mul(q,v,m),m),g,m)
 assert len(r)==1
 z=red([x*pow(r[0],-1,m) for x in u],m)
 assert rem(mul(a,z,m),g,m)==[1]
 return z

def prod(a,b,g,m):return rem(mul(a,b,m),g,m)
def power(a,k,g,m):
 r=[1]
 for bit in bin(k)[2:]:
  r=prod(r,r,g,m)
  if bit=='1':r=prod(r,a,g,m)
 return r

def derivative(a,m):return red([i*x for i,x in enumerate(a) if i],m)
def Aj(j):return [1]*j

with open(sys.argv[1] if len(sys.argv)>1 else 'pair118-coeffs.txt') as f:
 n=int(f.readline());P=[int(f.readline()) for _ in range(n)];n=int(f.readline());U=[int(f.readline()) for _ in range(n)]
D,steps=gcd(P,U,M);assert len(D)==7 and steps==541
E=[0]*13
for j,c in enumerate(D):
 for k in range(j+1):E[6+j-2*k]+=c*math.comb(j,k)
E=red(E,M);assert len(E)==13 and E[0]==E[-1]==1;inv(derivative(E,M),E,M)
A40inv=inv(Aj(40),E,M);X=neg(prod(Aj(39),A40inv,E,M),M);inv(X,E,M)
r=[0,1]
U0=prod(prod(prod(power(X,6,E,M),power(r,7,E,M),E,M),Aj(32),E,M),A40inv,E,M)
V0=neg(prod(prod(prod(power(X,7,E,M),power(r,7,E,M),E,M),Aj(33),E,M),A40inv,E,M),M)
W0=prod(prod(power(X,39,E,M),power(r,39,E,M),E,M),A40inv,E,M)
assert len(U0)==len(V0)==len(W0)==1
u,v,w=U0[0],V0[0],W0[0]
assert math.gcd(u*w*(v-u),M)==1
T=[v,u]+[0]*5+[1,1];H=[-w]+[0]*38+[1,1]
G,steps2=gcd(T,H,M);assert len(G)==5 and math.gcd(G[0],M)==1
inv(derivative(G,M),G,M);assert rem(T,G,M)==rem(H,G,M)==[]
digest=hashlib.sha256(repr((M,u,v,w,G,D,E)).encode()).hexdigest()
# Computed independently from pinned UniversalGauge35.lean definitions M,UC,VC,WC,negG,D,negE.
assert digest == '14023b13baf81baec1980b290dd48fb0f3442d3b28ee434a6df72c6eb95fbccd'
print('universal gauge exact digest PASS:',digest)
print('monic Euclidean steps',steps,steps2)
def type_of(poly,p):
 g=red(poly,p);counts=[];z=[0,1]
 for k in range(1,len(g)):
  z=power(z,p,g,p);gk,_=gcd(g,sub(z,[0,1],p),p)
  s=len(gk)-1
  count,residue=divmod(s-sum(j*counts[j-1] for j in range(1,k) if k%j==0),k)
  assert count>=0 and residue==0;counts.append(count)
  if sum((j+1)*c for j,c in enumerate(counts))==len(g)-1:break
 assert sum((j+1)*c for j,c in enumerate(counts))==len(g)-1
 return [j+1 for j,c in enumerate(counts) for _ in range(c)]
for i,p in enumerate(factors):
 types=[type_of(f,p) for f in (G,D,E)]
 assert types==([[2,2],[1,1,2,2],[2]*6] if i==0 else [[1,1,2],[1,1,2,2],[1,1]+[2]*5])
 print('prime',p,'factor degree multisets (G,D,E)',types)
 assert rem([v%p,u%p]+[0]*5+[1,1],red(G,p),p)==[]
 assert rem([(-w)%p]+[0]*38+[1,1],red(G,p),p)==[]
