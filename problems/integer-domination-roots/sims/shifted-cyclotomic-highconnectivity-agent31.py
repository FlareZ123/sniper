from math import comb
K=5
Z=(0,)*K; ONE=(1,)+(0,)*(K-1)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def mul(a,b):return tuple(sum(a[j]*b[i-j] for j in range(i+1)) for i in range(K))
def power(a,n):
 r=ONE
 for _ in range(n):r=mul(r,a)
 return r
def val(a):return next((i for i,c in enumerate(a) if c),K)
def mon(a,n):return tuple(comb(n,k)*a**(n-k) if k<=n else 0 for k in range(K))
def branch(sizes,edges,root):
 n=len(sizes);nb=[0]*n
 for i,j in edges:nb[i]|=1<<j;nb[j]|=1<<i
 c=[mon(-2,d) for d in sizes];b=[add(mon(-1,d),neg(ONE)) for d in sizes]
 D=A=B=T=Z
 for mask in range(1<<n):
  cov=mask
  for i in range(n):
   if mask>>i&1:cov|=nb[i]
  if cov|(1<<root)!=(1<<n)-1:continue
  q=ONE
  for i in range(n):
   if mask>>i&1 and i!=root:q=mul(q,b[i] if nb[i]&mask else c[i])
  if mask>>root&1:
   D=add(D,mul(q,b[root] if nb[root]&mask else c[root]));T=add(T,mul(q,b[root]))
  else:
   B=add(B,q);T=add(T,q)
   if cov>>root&1:A=add(A,q);D=add(D,q)
 return D,A,B,T
def chain(e,r,inc=0):
 m=len(e)-1;A=[];B=[]
 for i in range(1,m+1):
  d=e[i]-e[i-1];a=2*((max(r,r-d)+1)//2)+ (2*inc if i==1 else 0)
  A.append(a);B.append(a+d)
 assert B[-1]==r
 return A+B,[(i,m+j) for i in range(m) for j in range(i,m)]
# P=2+3x+x^2 has simple root -2. This exponent order supplies B_2
# of even size and a last B group of size r=3.
e=[0,1,1,2,1,0];r=3
sizes,edges=chain(e,r);m=len(e)-1;u=1
common=branch(sizes,edges,m+1);assert val(common[0])>=1
S=branch(sizes+[4],edges+[(u,len(sizes))],len(sizes))
A=branch(sizes+[4,4,4],edges+[(u,len(sizes)),(len(sizes),len(sizes)+1),(len(sizes)+1,len(sizes)+2)],len(sizes)+2)
assert val(S[0])==val(A[0])==0 and val(S[2])>=1 and val(S[3])>=1 and val(A[1])>=1
for inc in range(10):
 ss,ee=chain(e,r,inc);P=branch(ss,ee,m+1)
 if val(P[0])==1:break
else:raise AssertionError('no simple branch')
for j in range(K):
 n=j+1;terms=[mul(power(P[i],j),mul(power(S[i],n),power(A[i],n))) for i in range(4)]
 bh=add(mon(-1,4),neg(ONE));ch=mon(-2,4)
 out=add(add(terms[0],neg(terms[1])),add(mul(bh,terms[3]),mul(add(ch,neg(bh)),terms[2])))
 assert val(out)==j,(j,out)
 print('r=3, requested multiplicity',j,'verified coefficient',out[j])
print('all correction branch tests passed')
