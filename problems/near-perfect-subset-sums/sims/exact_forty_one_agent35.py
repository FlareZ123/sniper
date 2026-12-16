from math import comb,isqrt,gcd
R=41
P=[p for p in range(2,71*R) if all(p%d for d in range(2,isqrt(p)+1))]
def C(n,k):return comb(n,k) if 0<=k<=n else 0
def smooth(m):
 h=m
 for p in P:
  if p>R: break
  while h%p==0:h//=p
 return m//h
def parity_roots(m):
 roots=[]
 for b in range(m//2+1):
  x=m-2*b;a,u=1,x
  for k in range(1,R): a,u=u,x*u-k*(m-k+1)*a
  if u==0:roots.append(b)
 return roots
def parity(m):return bool(parity_roots(m))
def aug(m,N):
 for p in P:
  if p>m:break
  if N%p:continue
  q=N;v=0
  while q%p==0:q//=p;v+=1
  j=next(j for j in range(R+1) if comb(m-j,R-j)%p)
  if j>=p**v:return False
 return True
def order(g,p):
 x=g;n=1
 while x!=1:x=x*g%p;n+=1
 return n
def resonance(m):
 for p in P:
  if p>m:break
  if p<=R or m%p!=1:continue
  c=m//p
  if not 1<=c<=min(p-2,R//2):continue
  L=order(R*pow(R-1,-1,p)%p,p);d=(p-1)//L
  if L>=3 and (d==1 or (L>=d>=2 and 2*(d-1)*m<d*L*(L-d+1))):return False
 return True
def first(m,p,d):
 return next((k for k in range(1,p) if sum((-1)**l*comb(m//d,l)*pow(R-l*d,k-1,p) for l in range(R//d+1))%p==0),p)
def scalar(m,p):
 j=m%p
 return next((k for k in range(j+1,p-1) if sum((-1)**l*comb(j,l)*pow(R-l,k-1,p) for l in range(j+1))%p==0),p-1)
def candidates():
 counts=[0]*5;can=[]
 for m in range(2*R,71*R):
  counts[0]+=1;N=comb(m,R);d=smooth(m)
  if d<m and (d<=R//2 or any(smooth(m-j)!=m-j for j in range(1,R))):continue
  counts[1]+=1
  if N%2==0 and not parity(m):continue
  counts[2]+=1
  if not aug(m,N):continue
  counts[3]+=1
  if not resonance(m):continue
  counts[4]+=1;can.append(m)
 assert counts==[2829,918,666,209,92]
 print('arithmetic',counts,can,flush=True)
 return can

def witnesses(m,extra=()):
 N=comb(m,R)
 ts=[]
 for t in range(2,gcd(m,N)+1):
  if m%t or N%t or gcd(R,t)!=1:continue
  ds=[d for d in range(2,t+1) if t%d==0]
  if all(d in extra or any(d%l==0 and comb(m//d-1,R//d)%l for l in P if l<=d) for d in ds):ts.append((t,ds))
 cache={}
 for p in P:
  if p<=R or p>m or N%p or N%(p*p)==0:continue
  c,j=divmod(m,p)
  if not(1<=c<p and 1<=j<R):continue
  A=scalar(m,p)
  for t,ds in reversed(ts):
   if t%p==0:continue
   M=m//t
   if M>=p and not(A==p-1 and c+j<p and (j==1 or 2*j*m<t*p*(p-j)) and t*(p-j)*(c*pow(t,-1,p)%p)>m):continue
   for d in ds:
    if (p,d) not in cache:cache[p,d]=first(m,p,d)
   B=min(cache[p,d] for d in ds)
   if not (B==p or (M<p and B>M)):continue
   if M+j-1<p-1 and A>M+j-1:return (m,p,t,'sparse',A,B)
   if A==p-1 and c+j<p and (j==1 or 2*j*m<t*p*(p-j)) and t*(p-j)*(c*pow(t,-1,p)%p)>m:return (m,p,t,'weighted',A,B)
 return None

def main():
 can=candidates();left=[];rows=[]
 for m in can:
  w=witnesses(m)
  if w:rows.append(w)
  else:left.append(m)
 assert len(can)==92 and len(rows)==84 and left==[280,400,616,760,1680,1716,2520,2574]
 for m in left:
  assert comb(m,R)%2==0 and m%2==0 and parity_roots(m)==[m//2]
  w=witnesses(m,(2,));assert w is not None
  rows.append(w)
 assert sorted(row[0] for row in rows)==can
 for row in sorted(rows):print('witness',row)
 print('PASS: all effective radius 41 sizes excluded, subject to cited analytic lemmas')
if __name__=='__main__':main()
