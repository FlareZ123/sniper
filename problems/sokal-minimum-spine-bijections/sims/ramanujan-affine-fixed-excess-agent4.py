"""Exact diagnostics for affine Ramanujan fixed-total-excess theorem."""
from fractions import Fraction as F
from math import comb, factorial, prod

def choose(n,k):return comb(n,k) if 0<=k<=n else 0
def rising(x,n):return prod(x+j for j in range(n))
def falling(x,n):return prod(x-j for j in range(n))
def U(j,x):return F(rising(x,j),factorial(j))
def W(i,t,k):return factorial(i+t-k)//factorial(i-k)
def weight(i,s,k,j):
 if s==0:
  return F(choose(i-j+k-1,k),i*choose(i-1,k)*(j+1))
 return F(W(i,s-1,k)*choose(i-j+k-1,k),choose(i,k)*(j+1))

def pair_check():
 count=0
 for i in range(2,22):
  for s in range(7):
   for ell in range(1,min(6,i)+1):
    for k in range(s+ell,i):
     for j in range(k,i):
      for d in range(ell+1):
       v=j-d; low,high=sorted((k,v));u=max(0,k-v)
       assert low>=s and high<i
       a=F(W(i,s+ell-1,k)*choose(i-j+k-1,k),choose(i,k)*(v+1))
       b=weight(i,s,low,high)
       assert a<=b*(u+1)*rising(s+i,ell),(i,s,ell,k,j,d,a,b)
       count+=1
 return count

def p(i,y):return [(-1)**(i-j)*choose(i,j)*rising(y+j,i-j) for j in range(i+1)]
def eval_functional(i,ell,s,x):
 S=s+ell;N=S+2*i
 R=[rising(x,j) for j in range(N+1)]
 Rp=[sum(prod(x+k for k in range(j) if k!=h) for h in range(j)) for j in range(N+1)]
 C=[sum(factorial(q-1)*R[j-q] for q in range(1,j+1)) for j in range(N+1)]
 L=[j*R[j]+(1-x)*Rp[j]-C[j] for j in range(N+1)]
 a=p(i,x+s);b=p(i,x+S)
 boundary=F(sum(a[j]*b[k]*C[S+j+k] for j in range(i+1) for k in range(i+1)),factorial(i)**2)
 tangent=F(sum(a[j]*b[k]*L[S+j+k] for j in range(i+1) for k in range(i+1)),factorial(i)**2)
 return boundary,tangent

def pref_diag(i,t,X):return sum(W(i,t,k)*U(k,X)**2 for k in range(min(t,i)+1))
def pref_off(i,d,t,X):
 j=i-d
 plus=sum(W(i,t,k)*F(choose(j+k-(t>0),k),choose(i,k))*U(k,X) for k in range(t+1,d))
 minus=(F(d,i)*W(i,t,d)*U(d,X) if 1<=t<d else 0)
 minus+=sum(W(i,t,k)*U(k,X)*U(k-d,X) for k in range(d,min(t,i)+1))
 return plus-minus

def mixed_check():
 count=0
 for i in range(1,10):
  for ell in range(1,min(i,5)+1):
   for s in range(5):
    S=s+ell;t=S-1;N=s+i
    for x in [1,2,5,11]:
     C,T=eval_functional(i,ell,s,x)
     prefix=sum(rising(x,h)*(pref_diag(i,t-h,x+h)+sum((-1)**(d+1)*choose(ell,d)*pref_off(i,d,t-h,x+h) for d in range(1,ell+1))) for h in range(S))
     residual=sum(F(W(i,t,k)*choose(i-j+k-1,k),choose(i,k))*U(k,x)*sum((-1)**d*choose(ell,d)*U(j-d,x)/F(j-d+1) for d in range(ell+1)) for k in range(S,i) for j in range(k,i))
     assert C==prefix+(1-x)*residual,(i,ell,s,x,C,prefix,residual)
     h=F(rising(x,N+ell),factorial(i))
     hprime=h*sum(F(1,x+j) for j in range(N+ell))
     proper=(S+2*i+i*ell)*h+(1-x)*hprime-(1-x)*h*sum(F((-1)**d*choose(ell,d)*falling(i,d),d*rising(x+N+ell-d,d)) for d in range(1,ell+1))
     assert T==proper-C,(i,ell,s,x,T,proper-C)
     count+=1
 return count

def interpolate(nodes,u):
 a=[F(falling(v,u)) for v in nodes]
 for p_ in range(1,len(nodes)):
  for k in range(len(nodes)-1,p_-1,-1):a[k]=(a[k]-a[k-1])/F(nodes[k]-nodes[k-p_])
 def val(x):return sum(a[j]*prod(x-v for v in nodes[:j]) for j in range(len(nodes)))
 return [sum((-1)**(t-j)*choose(t,j)*val(j) for j in range(t+1))/factorial(t) for t in range(len(nodes))]

def partitions(n,m=None):
 if n==0:yield ();return
 for a in range(min(n,n if m is None else m),0,-1):
  for p_ in partitions(n-a,a):yield (a,)+p_

def interpolation_check():
 count=0
 for K in range(1,12):
  for lam in partitions(K):
   h=len(lam);nodes=[j+lam[-j-1] for j in range(h)]
   for u in range(h,nodes[-1]+1):
    c=interpolate(nodes,u)
    for v in nodes:assert sum(c[t]*falling(v,t) for t in range(h))==falling(v,u)
    for t in range(h):assert abs(c[t])<=(4*K*K)**(u-t)
    for b in (3,10):
     for j,v in enumerate(nodes):
      assert sum(F(factorial(b+t),factorial(b+u))*c[t]*choose(b+v,b+t) for t in range(h))==choose(b+v,b+u)
    count+=1
 return count

if __name__=='__main__':
 print('pairing weights',pair_check(),flush=True)
 print('mixed residual and proper evaluations',mixed_check(),flush=True)
 print('fixed-excess interpolation',interpolation_check(),flush=True)
 print('PASS')
