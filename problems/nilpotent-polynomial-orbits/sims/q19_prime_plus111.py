"""Exact integer primality certificates: Pocklington, cubic and norm-one."""
from math import gcd,isqrt,lcm

def mul(x,y,D,n):return ((x[0]*y[0]+D*x[1]*y[1])%n,(x[0]*y[1]+x[1]*y[0])%n)
def power(x,e,D,n):
 z=(1,0)
 while e:
  if e&1:z=mul(z,x,D,n)
  x=mul(x,x,D,n);e//=2
 return z

def square(z):return z>=0 and isqrt(z)**2==z

def composite_impossible(n,F,G,cap=10000):
 if F*F>n:return True
 if (G-1)**2>n:return True
 if F>1 and F**3>n:
  q,r=divmod((n-1)//F,F)
  if not square(r*r-4*q):return True
 if G>2 and (G-1)**3>n:
  R=(n+1)//G;r=R%G
  possible=False
  for d in (r,r-G):
   q=(R-d)//G;D=d*d+4*q
   if q>0 and square(D):
    z=isqrt(D)
    if (z-d)%2==0 and z>abs(d):possible=True
  if not possible:return True
 M=lcm(F,G);g=gcd(F,G);rs=[1%M]
 if 2%g==0:
  m=G//g
  rs.append((1+F*((-2//g)*pow(F//g,-1,m)%m))%M if m>1 else 1%M)
 starts=[r+max(0,(2-r+M-1)//M)*M for r in set(rs)]
 bound=isqrt(n)
 if sum(max(0,(bound-r)//M+1) for r in starts)>cap:return False
 return all(n%d for r in starts for d in range(r,bound+1,M))

def verify_prime(p,cert,proved):
 if p in proved:return
 assert p>=2
 if p<=100000:assert all(p%d for d in range(2,isqrt(p)+1))
 else:
  assert p%2==1
  row=cert[str(p)]
  if isinstance(row,list):row={'minus':row}
  F=G=1;seen=set()
  for q,e,a in row.get('minus',[]):
   assert q not in seen and 2<=q<p and e>=1 and 1<a<p
   seen.add(q);verify_prime(q,cert,proved);F*=q**e
   assert pow(a,p-1,p)==1 and gcd(pow(a,(p-1)//q,p)-1,p)==1
  assert (p-1)%F==0
  if 'plus' in row:
   D,rows=row['plus'];assert gcd(2*D,p)==1;seen=set()
   for q,e,x,y in rows:
    assert q not in seen and 2<=q<p and e>=1 and 0<=x<p and 0<=y<p
    seen.add(q);verify_prime(q,cert,proved);G*=q**e
    assert (x*x-D*y*y)%p==1
    assert power((x,y),p+1,D,p)==(1,0)
    z,w=power((x,y),(p+1)//q,D,p)
    assert gcd(p,gcd(z-1,w))==1
  assert (p+1)%G==0 and composite_impossible(p,F,G)
 proved.add(p)
