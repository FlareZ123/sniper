from global_lp import *
@lru_cache(None)
def sparse(n,k,L):
 J=LP();x=[J.var(i,lo=1 if i==k else 0,hi=min(L,C(k,i)*C(n-k,k-i)))for i in range(k+1)]
 J.add([(i,1)for i in x],L)
 for H in Hrows(n,k)[1:]:J.add([(i,-q)for i,q in zip(x,H)])
 J.c[x[0]]=-1;res,val=J.solve();assert val is not None
 return -val

def gaps(L,S,tmin=125,tmax=None):
 n,k,F,N,p,v=15,6,2003,5005,Q(2003,5005),9
 q=Q(k*(n-k),n*(n-1));B=(Q(F*(n-k),n)-tmin)/(N*q)
 r=Q(k,n-k-1);d=C(n-k-1,k);A=((r+sparse(n-1,k,43)/d)/(1+r)-p)*Q(n-1,k)
 if tmax is not None:A=min(A,(tmax-Q(F*(n-k),n))/(N*q))
 print('A B',float(A),float(B),flush=True)
 U=[]
 for m in range(1,n):
  rem=F;total=0
  for j in range(min(m,k),-1,-1):
   take=min(rem,C(m,j)*C(n-m,k-j));total+=j*take;rem-=take
  assert rem==0
  U.append(min((Q(total,N)-p*Q(m*k,n))/q,m*B,(n-m)*A))
 T=[[Q(min(l,m))-Q(l*m,n)for m in range(1,n)]for l in range(1,n)]
 g=[L.var(('g',i),hi=A+B)for i in range(1,n)]
 for row,u in zip(T,U):L.add(list(zip(g,row)),u)
 W=S['W'];z=Q(n)*p/q
 L.add([(j,-n*u)for j,u in zip(g,U)]+[(W[1],z)])
 L.add([(j,m*(n-m))for m,j in enumerate(g,1)]+[(W[1],-z)]+[(W[i],-p*Q(i*(n-i+1))/q)for i in range(2,k+1)])
 return g
