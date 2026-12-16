from fractions import Fraction as F
from math import prod
PHI_UP=F(1618034,1000000); PHI_LO=F(1618033,1000000)
assert PHI_LO**2<PHI_LO+1<PHI_UP+1<PHI_UP**2
assert PHI_UP**2<3
assert F(48,49)*F(10,9)**22>9

def parts(b,m=1):
 if b==0:yield ();return
 for a in range(m,b+1):
  for p in parts(b-a,a):yield(a,)+p

def H(n):return (8 if n%2==0 else 14)*3**(n//2-1)
def gamma(a):return F(2**a*(2**(a+1)+1),3**(a+1))
def beta_upper(a):return (PHI_UP*2**(a+1)+1)/PHI_LO**(a+3)
num=large=0
for b in range(1,22):
 for P in parts(b):
  G=prod(gamma(a) for a in P);B=prod(beta_upper(a) for a in P)
  if F(48,49)*G>=9:large+=1;continue
  D=2*B/PHI_LO-F(7,6)
  assert D>=0
  for parity in [0,1]:
   n=max(16,b+len(P)+2)
   if n%2!=parity:n+=1
   num+=1
   assert 64*3**(n-2)*G>=(H(n)+2*D*PHI_UP**n)**2,(n,P)
assert (num,large)==(764,3123)
print('PASS',num,'parity inequalities;',large,'large-gamma profiles',flush=True)

# Exact sufficient-state enumeration of planted rooted trees.
assert 6*8>=7*PHI_UP**4 and 6*13>=7*PHI_UP**5
fib=[0,1]
for j in range(2,18):fib.append(fib[-1]+fib[-2])
D={1:{(1,1,2,1)}}
for m in range(1,15):
 if m>1:
  catalog=sorted((s,*state) for s,states in D.items() for state in states)
  out=set()
  def gen(rem,start,k,a,b,pe,po):
   if rem==0:
    out.add((a,b,pe*(2**k+1),po));return
   for i in range(start,len(catalog)):
    s,ca,cb,ce,co=catalog[i]
    if s>rem:break
    gen(rem-s,i,k+1,a*(ca+cb),b*ca,pe*co,po*ce)
  gen(m-1,0,0,1,1,1,1)
  D[m]=out
 n=m+1;cp=H(n)-2*fib[n+2]
 for a,b,pe,po in D[m]:
  W=2*(pe+2*po)-2*(2*a+b)
  assert W>=cp,(n,a,b,pe,po,W,cp)
 print('n',n,'distinct planted states',len(D[m]),'PASS',flush=True)
print('PASS all small orders n=2..15')
