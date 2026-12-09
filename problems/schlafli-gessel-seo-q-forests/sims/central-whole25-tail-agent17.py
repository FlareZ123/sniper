from fractions import Fraction as F
Q=F(5,2)
p=1/Q
H,N=52,300
def partition_bound(x):
 return 1/((1-x)*(1-x*x)*(1-x**3)*(1-x**4/(1-x)))
P=partition_bound(p)
def A(e,k):return 1+p**(1+e)/(1-p)**k+P**k*p**(4+2*e)/(1-p**(5+e))
S=max(P**2*A(1,1)*A(1,2),P*A(0,1)*A(0,3),P**3*A(1,1)**2,P**2*A(0,2)*A(1,1))
assert S*S*P*P/(1-p)<(Q*Q/2)**7
assert 3*S*S/(1-p)<(Q*Q/2)**7
print("large gap factor",float(S*S*P*P/(1-p)))
one=[1]+[0]*N
Pj=[one];Rj=[one]
def mul(a,b):
 c=[0]*(N+1)
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b[:N-i+1]):
    if y:c[i+j]+=x*y
 return c
def shift(a,j):return [0]*j+a[:N-j+1] if j<=N else [0]*(N+1)
def add(a,b):return [x+y for x,y in zip(a,b)]
def power(a,k):
 b=one
 for _ in range(k):b=mul(a,b)
 return b
def mx(*a):return [max(x) for x in zip(*a)]
for j in range(1,N+1):
 a=Pj[-1].copy();b=Rj[-1].copy()
 for n in range(j,N+1):a[n]+=a[n-j];b[n]+=Rj[-1][n-j]
 Pj.append(a);Rj.append(b)
def series(e,k,fac):
 s=one
 for j in range(1,N+1):
  d=j*j+e*j
  if d>N:break
  s=add(s,shift(mul(mul(power(Pj[j],k),fac(j)),Pj[1]),d))
 return s
Pi,R=Pj[-1],Rj[-1]
C=lambda j:R;T=lambda j:Rj[j];O=lambda j:one
up=mul(power(Pi,2),mul(series(1,1,C),series(1,2,T)))
diag=mul(Pi,mul(series(0,1,C),series(0,3,T)))
lo1=mul(mul(power(Pi,3),R),mul(series(1,1,C),series(1,1,O)))
lo2=mul(mul(power(Pi,2),power(R,2)),mul(series(0,2,O),series(1,1,O)))
lo3=mul(mul(power(Pi,3),power(R,2)),mul(series(1,1,O),series(1,1,O)))
lo=mx(lo1,lo2,lo3)
U=mx(mul(up,up),mul(up,diag),mul(up,lo),mul(diag,diag))
U=[min(a,b) for a,b in zip(U,power(Pi,18))]
# each loss has multiplicity <=2
base=mul(U,[2]*(N+1))
x=F(9,20)
assert partition_bound(x)<3
assert 4/(1-x)<8
rem=8*3**18*(p/x)**(N+1)
for g in range(1,7):
 c=2**max(2,g)
 assert c*x**(2*g)<1
 t=add(base,[c*v for v in shift(base,2*g)])
 tail=sum(F(t[k])*p**k for k in range(H+1,N+1))+rem
 assert tail<F(1,4)
 print('g',g,'tail',float(tail))
p9=power(Pi,9);p18=power(Pi,18)
assert 2*max(p9[:H+1])<2**63
coeff_bound=2*(1+64)*sum(p18[:H+1])
assert coeff_bound<2**127
assert 4*(H+1)*coeff_bound*5**H<2**255
print('all rational tail, gap, int64, packing and int256 bounds PASS')
