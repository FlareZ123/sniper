import random,itertools
# GF(4) represented in F_2[t]/(t^2+t+1)
def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
  if a&4:a^=7
 return c
def add(a,b):return tuple(x^y for x,y in zip(a,b))
def sc(a,v):return tuple(mul(a,x) for x in v)
def omega(a,b):return mul(a[0],b[1])^mul(a[1],b[0])
# single triple, m=3, r=1, N=3
pairs=[(0,1),(0,2),(1,2)]
def f(x,y):return tuple(omega(x[j],y[i]) for i,j in pairs)
def g(u,y):
 z=(0,0)
 for t,(i,j) in zip(u,pairs):z=add(z,sc(t,y[3-i-j]))
 return z
def T(x,y):return add(sc(omega(x[1],y[0]),add(x[2],y[2])),sc(omega(x[2],y[0]),y[1]))
def prod(a,b):
 x,u,z=a;y,v,w=b
 return tuple(add(i,j) for i,j in zip(x,y)),add(add(u,v),f(x,y)),add(add(add(z,w),g(u,y)),T(x,y))
def gen():return tuple(tuple(random.randrange(4) for _ in range(2)) for _ in range(3)),tuple(random.randrange(4) for _ in range(3)),tuple(random.randrange(4) for _ in range(2))
random.seed(48)
for i in range(100000):
 a,b,c=gen(),gen(),gen();assert prod(prod(a,b),c)==prod(a,prod(b,c))
print('PASS: 100000 associativity tests, m=3, q=4')
# test exact size of fixed-point centralizer using explicit commuting law
W=list(itertools.product(range(4),repeat=2));vs=list(itertools.product(range(4),repeat=3))
def hact(h,w):return (mul(h[0],w[0])^mul(h[1],w[1]),mul(h[2],w[0])^mul(h[3],w[1]))
def fixedcount(x,u,h):
 ys=[w for w in W if hact(h,w)==w]
 ws={a:sum(add(hact(h,w),w)==a for w in W) for a in W}
 cnt=0
 for y in itertools.product(ys,repeat=3):
  if f(x,y)!=f(y,x):continue
  off=add(add(g(u,y),T(x,y)),T(y,x))
  cnt+=sum(ws[add(g(v,x),off)] for v in vs)
 return cnt
H=[h for h in itertools.product(range(4),repeat=4) if mul(h[0],h[3])^mul(h[1],h[2])==1]
assert len(H)==60
for _ in range(100):
 x,u,z=gen();h=random.choice(H);c=fixedcount(x,u,h)
 I=(1,0,0,1)
 if h==I:assert c>=4**4
 elif h[0]^h[3]:assert c==4**3
 else:
  if any(hact(h,w)!=w for w in x):assert c==4**4,(x,h,c)
  else:assert c==4**(3+3+1),(x,h,c)
print('PASS: exact fixed-space counts on 100 random elements of P semidirect SL2(4)')
