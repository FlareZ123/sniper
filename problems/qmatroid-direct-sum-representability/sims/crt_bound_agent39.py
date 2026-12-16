from itertools import combinations
from collections import Counter

def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  a<<=1;b>>=1
 return c

def div(a,b):
 q=0
 while a and a.bit_length()>=b.bit_length():
  i=a.bit_length()-b.bit_length();q^=1<<i;a^=b<<i
 return q,a

def gcd(a,b):
 while b:a,b=b,div(a,b)[1]
 return a

def fm(a,b,f):return div(mul(a,b),f)[1]

def fp(a,k,f):
 z=1
 while k:
  if k&1:z=fm(z,a,f)
  a=fm(a,a,f);k>>=1
 return z

def inv(a,f):
 assert a;return fp(a,(1<<(f.bit_length()-1))-2,f)

def irred(f):
 n=f.bit_length()-1;x=2
 for j in range(1,n//2+1):
  x=fm(x,x,f)
  if gcd(x^2,f)!=1:return False
 return True

def evalp(p,x,f):
 y=0
 for j in range(p.bit_length()-1,-1,-1):y=fm(y,x,f)^((p>>j)&1)
 return y

def minpoly(a,f):
 c=[1];b=a
 while True:
  d=[0]*(len(c)+1)
  for j,u in enumerate(c):d[j]^=fm(u,b,f);d[j+1]^=u
  c=d;b=fm(b,b,f)
  if b==a:break
 assert all(u in (0,1) for u in c)
 return sum(u<<i for i,u in enumerate(c))

def deriv(f):return sum(1<<(j-1) for j in range(1,f.bit_length(),2) if f>>j&1)

def rank(a):
 piv={}
 for x in a:
  while x:
   j=x.bit_length()-1
   if j in piv:x^=piv[j]
   else:piv[j]=x;break
 return len(piv)

def crtgraph(f,g,beta,r=0,k=0):
 n=f.bit_length()-1;M=mul(f,g);d=deriv(M)
 ellA=inv(fm(2^r,evalp(d,2,f),f),f);ellB=inv(fm(beta^r,evalp(d,beta,f),f),f)
 lam=fm(fp(ellA,1<<k,f),inv(ellB,f),f);invf=inv(evalp(f,beta,f),f)
 vals={evalp(h,beta,f):h for h in range(1<<n)};assert len(vals)==1<<n
 A=[]
 for i in range(n):
  x=1<<i;y=fm(lam,fp(x,1<<k,f),f);h=vals[fm(y^evalp(x,beta,f),invf,f)];P=x^mul(f,h)
  assert evalp(P,2,f)==x and evalp(P,beta,f)==y
  a,b=div(P,2|r);assert b==0;A.append(a)
 assert rank(A)==n
 return A

def primitive_pairs(s):
 C=[]
 for b in range(1,1<<s):
  for c in range(b+1,1<<s):
   if c<b^c and gcd(b,c)==1:C.append((b,c))
 return C

def ratio_good(f,beta,k=0,s=5):
 u=[fp(i,1<<k,f) for i in range(1,1<<s)];v=[evalp(i,beta,f) for i in range(1,1<<s)]
 return len({fm(a,inv(b,f),f) for a,b in zip(u,v)})==len(u)

def main():
 pp=primitive_pairs(5);print('primitive max degrees',Counter(max(b.bit_length(),c.bit_length())-1 for b,c in pp),flush=True)
 for n in range(5,9):
  cnt=0;bad=0;tested=0;first=None
  for f in range((1<<n)|1,1<<(n+1),2):
   if not irred(f):continue
   for beta in range(2,1<<n):
    g=minpoly(beta,f)
    if g==f or g.bit_length()!=n+1:continue
    tested+=1
    if not ratio_good(f,beta):bad+=1;continue
    cnt+=1
    if first is None:
     A=crtgraph(f,g,beta)
     assert all(rank(mul(a,v) for a in A for v in (b,c))==2*n for b,c in pp)
     assert max(a.bit_length()-1 for a in A)==2*n-2
     first=(f,g,beta,A)
  print('n',n,'tested',tested,'good',cnt,'bad',bad,'witness',first,flush=True)
if __name__=='__main__':main()
