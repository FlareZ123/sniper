"""Exact local coefficient certificates for Jackson factors on divergent Newton tails."""
from fractions import Fraction as F
from math import prod
from itertools import permutations

def mul_trunc(a,b,d):
 return [sum(a[j]*b[i-j] for j in range(i+1) if j<len(a) and i-j<len(b)) for i in range(d+1)]

def reciprocal_linear(b,d): return [(-b)**j for j in range(d+1)]

def coefficients(A,b,n,q,c,dmax=4):
 # A = prod_{h<n} (1+b_h*y/q)/(1+b_h*y), truncated.
 # gamma for (R_n(qt)-R_n(0))/t, delta for polynomial part R_n(qt)/(t(t+c)).
 gamma={};delta={}
 rem=[F(0)]+A[:dmax]
 for d in range(1,dmax+1):
  g=rem[d];gamma[d]=g
  tail=[F(1)]+[F(0)]*dmax
  for h in range(n-d,n):tail=mul_trunc(tail,reciprocal_linear(b[h],dmax),dmax)
  for k in range(d,dmax+1): rem[k]-=g*tail[k-d]
 B=mul_trunc(A,reciprocal_linear(c,dmax),dmax)
 rem=[F(0),F(0)]+B[:dmax]
 for d in range(1,dmax+1):
  g=rem[d+1];delta[d]=g
  tail=[F(1)]+[F(0)]*(dmax+1)
  for h in range(n-d-1,n):tail=mul_trunc(tail,reciprocal_linear(b[h],dmax+1),dmax+1)
  for k in range(d+1,dmax+2):rem[k]-=g*tail[k-d-1]
 return gamma,delta

def det(M):
 r=len(M)
 return sum((-1)**sum(p[i]>p[j] for i in range(r) for j in range(i+1,r))*prod(M[i][p[i]] for i in range(r)) for p in permutations(range(r)))

def check_case(q,c,kind,limit,Nmax=300):
 b=[kind(i) for i in range(Nmax+8)]
 A=[F(1)]+[F(0)]*4; saved={}; found={}; C=c/limit if limit else None
 for n in range(1,Nmax+6):
  fac=mul_trunc([F(1),b[n-1]/q],reciprocal_linear(b[n-1],4),4)
  A=mul_trunc(A,fac,4)
  if n<6:continue
  saved[n]=coefficients(A,b,n,q,c)
  N=n-4
  if N<6:continue
  def M(i,j,shifted=False):
   if j>i:return F(0)
   if j==i:return b[i]/c if shifted else F(1)
   d=i-j; g=saved[i][0][d]
   v=1-q**i*g/prod(b[j+1:i])
   return v if shifted else c/b[j]*v
  def W(i,j):
   if j>i:return F(0)
   if j==i:return F(1)
   d=i-j;v=saved[i][1][d]
   return 1-c*q**i*v/prod(b[j:i])
  if 'W' not in found:
   I=range(N+1,N+4);J=range(N,N+3)
   if det([[W(i,j) for j in J] for i in I])<0:found['W']=N
  if 'M' not in found:
   if limit==0:
    I=range(N+2,N+5);J=range(N,N+3)
    D=det([[M(i,j,True) for j in J] for i in I])
   elif C<1:
    I=range(N+1,N+3);J=range(N,N+2);D=det([[M(i,j) for j in J] for i in I])
   elif C==1:
    I=range(N+1,N+4);J=range(N,N+3);D=det([[M(i,j) for j in J] for i in I])
    if D>=0:
     I=range(N+1,N+3);J=range(N,N+2);D=det([[M(i,j) for j in J] for i in I])
   else:
    I=range(N+2,N+5);J=range(N,N+3);D=det([[M(i,j) for j in J] for i in I])
   if D<0:found['M']=N
  if len(found)==2:return found
 return found


def linear_mul(p,b):
 return [b*p[0]]+[p[i-1]+b*p[i] for i in range(1,len(p))]+[p[-1]]

def convert(f,R):
 f=list(f);ans=[F(0)]*len(f)
 for i in range(len(f)-1,-1,-1):
  ans[i]=f[i]
  for j,u in enumerate(R[i]):f[j]-=ans[i]*u
 assert all(v==0 for v in f)
 return ans

def direct(b,n,q,c):
 R=[[F(1)]];S=[[F(1)]]
 for i in range(n):
  S.append(linear_mul(R[-1],c));R.append(linear_mul(R[-1],b[i]))
 p=R[-1];f=[p[i]+(c*(1-q**(i+1))*p[i+1] if i<n else 0) for i in range(n+1)]
 return convert(f,R),convert(f,S)

def ratio(b,n,q,c,dmax):
 A=[F(1)]+[F(0)]*dmax
 for i in range(n):A=mul_trunc(A,mul_trunc([F(1),b[i]/q],reciprocal_linear(b[i],dmax),dmax),dmax)
 return coefficients(A,b,n,q,c,dmax)

def check_formula():
 count=0
 for q in [F(1,4),F(1,2),F(3,4),F(9,10)]:
  for c in [F(1,2),F(1),F(2)]:
   for b in [[F(1)]*18,[F(1,i+1) for i in range(18)],[F(1,(i+1)**2) for i in range(18)],[F(3,4)**i for i in range(18)], [F(2),F(1)]+[F(0)]*16]:
    for n in [8,12,16]:
     M,W=direct(b,n,q,c);ga,de=ratio(b,n,q,c,5)
     for d in range(1,6):
      j=n-d
      assert M[j]==c*(prod(b[j+1:n])-q**n*ga[d])
      assert W[j]==prod(b[j:n])-c*q**n*de[d]
      count+=2
 print('direct polynomial / Laurent coefficient comparisons:',count)

def check_ties():
 count=0;bad=0
 for q in [F(1,4),F(1,2),F(3,4),F(9,10)]:
  for m in [0,1,3]:
   d=F(1);e=q**m;c=e;a=c*(1-q);theta=F(1)
   N=25;b=sorted([d*q**i for i in range(N)]+[e*q**i for i in range(N)],reverse=True)[:N]
   u=[F(0)]*(N+1);v=[F(0)]*(N+1)
   for i in range(1,N+1):
    if i<=m:v[i]=e*(1-q**i)
    elif (i-m)%2==1:
     r=(i-m-1)//2;u[i]=e*(1-q**r);v[i]=e*q**r*(1-q**(m+1+r))
    else:
     r=(i-m-2)//2;u[i]=e*(1-q**(r+1));v[i]=e*q**(r+1)*(1-q**(m+r+1))
    M,W=direct(b,i,q,c)
    assert M[i]==1 and M[i-1]==u[i]+v[i]
    if i>=2:assert M[i-2]==u[i]*v[i-1] and all(x==0 for x in M[:i-2])
    count+=1
   # Half threshold: continuant becomes negative eventually; do not require <=25 for near q=1.
   c0=e/2;H0=F(1);H1=c0*(1-q)
   for i in range(2,N+1):
    M,_=direct(b,i,q,c0);H2=M[i-1]*H1-M[i-2]*H0
    if H2<0:bad+=1;break
    H0,H1=H1,H2
 print('repeated-root boundary factor rows:',count,'subthreshold negative continuants within 25:',bad)

def check_nonchains():
 # Exact search of the predicted entry and 2x2/3x3 obstructions in several summable non-chain examples.
 found=0; eligible=0
 for q in [F(1,3),F(1,2),F(3,4)]:
  for c in [F(1,2),F(2)]:
   for bfun in [lambda i:F(1,(i+1)**2),lambda i:F(2,3)**i,lambda i:F(1,3)**i,lambda i:[F(2),F(1)][i] if i<2 else F(0)]:
    b=[bfun(i) for i in range(120)]
    if b[:12]==[q**i for i in range(12)]:continue  # legitimate single chain
    eligible+=1;A=[F(1)]+[F(0)]*8;rows={};hit=[False,False]
    for n in range(1,90):
     A=mul_trunc(A,mul_trunc([F(1),b[n-1]/q],reciprocal_linear(b[n-1],8),8),8)
     if n<12:continue
     ga,de=coefficients(A,b,n,q,c,8)
     M={n:F(1)};W={n:F(1)}
     for d in range(1,9):
      j=n-d;M[j]=c*(prod(b[j+1:n])-q**n*ga[d]);W[j]=prod(b[j:n])-c*q**n*de[d]
     rows[n]=(M,W)
     for k in range(2):
      if hit[k]:continue
      if min(rows[n][k].values())<0:hit[k]=True;continue
      if n-1 not in rows:continue
      for d in range(2,8):
       j=n-d
       if det([[rows[i][k][h] for h in [j,j+1]] for i in [n-1,n]])<0:hit[k]=True;break
     if all(hit):break
    if all(hit):found+=1
 assert found==eligible==22
 print('summable non-chain examples with both exact negative factors:',found,'/',eligible)


if __name__=='__main__':
 check_formula();check_ties();check_nonchains()
 for q in [F(1,4),F(1,2),F(3,4),F(9,10)]:
  for c in [F(1,2),F(1),F(2)]:
   for name,f,b in [('constant',lambda i:F(1),F(1)),('positive limit',lambda i:1+F(1,i+1),F(1)),('harmonic',lambda i:F(40,i+1),F(0)),('harmonic stairs',lambda i:F(10,1+i//5),F(0))]:
    v=check_case(q,c,f,b);print(q,c,name,v,flush=True);assert len(v)==2
