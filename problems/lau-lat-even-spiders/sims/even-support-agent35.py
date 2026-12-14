"""General equal-sum support construction; independent literal checks."""
def support(n,k):
 assert n>=3 and k>=3
 t=(n-1)*k;m=t//2;e=t%2
 A=(n+1)*k+e;B=2*n*k+1;C=(4*n-2)*k
 H=A+B+m+C;L=C+1-m;U=L+k-1
 assert H==((15*n-3)*k+1)//2+1
 delta=int(L%2==1 and k%2==1);l=L-delta;u=U-delta
 T=[]
 for fam,count in ((0,m+e),(1,m)):
  for x in range(count):
   a=A+x if fam==0 else A+m+1+x
   b=B+m+x if fam==0 else B+x
   c=C-2*x-fam
   if l<=c<=u:
    if delta:shift=m+1
    elif L%2:shift=m-1 if fam==0 else m+1
    else:shift=m
    a-=shift;c+=shift
   T.append((a,b,c))
 P=[(H-y,y) for y in range((4*n-1)*k+1+delta,4*n*k+1+delta)]
 assert len(T)==t and len(P)==k
 lab=[x for g in T+P for x in g];N=4*n*k+1
 assert all(sum(g)==H for g in T+P) and len(lab)==len(set(lab)) and min(lab)>=1 and max(lab)<=N,(n,k,T,P)
 Cmp=sorted(set(range(1,N+1))-set(lab));assert len(Cmp)==(n+1)*k+1
 return H,T,P,Cmp,A,m,e,delta

def interval_sum(q,S,lo,hi):
 assert q>=0
 if q==0:return [] if S==0 else None
 base=q*(2*lo+q-1)//2
 if hi-lo+1<q or S<base or S>q*(2*hi-q+1)//2:return None
 d,r=divmod(S-base,q)
 return [lo+i+d+(i>=q-r) for i in range(q)]

def hub(n,k):
 H,T,P,C,A,m,e,delta=support(n,k)
 assert 3<=k<=15*n-6
 lo=A-m-2
 J=(4*n-delta)*k+1
 S=H-J
 if k>=14:G=interval_sum(k+1,H,1,lo)
 elif k>=5:
  low=lo+(m-k)//2
  G=[J]+interval_sum(k,S,1,low)
 elif k==4:
  if n==3:G=[J]+interval_sum(4,S,1,3*n+3)
  else:
   lower_min,lower_max=3,6*n+5
   upper_min,upper_max=6*n+13,8*n+5
   z=max(lower_min,S-upper_max)
   assert z<=lower_max and upper_min<=S-z<=upper_max
   G=[J]+interval_sum(2,z,1,3*n+3)+interval_sum(2,S-z,3*n+6,4*n+3)
 elif n==3:G=[5,7,15,37]
 else:
  r=m//2
  u=A+r-(m%2);v=A+m+r
  w=S-u-v
  G=[J,u,v,w]
 assert G is not None
 assert len(G)==k+1 and len(set(G))==k+1 and sum(G)==H and set(G)<=set(C),(n,k,G,H)
 return G

if __name__=='__main__':
 count=0
 for n in range(3,81):
  for k in range(3,min(15*n-6,100)+1):
   hub(n,k);count+=1
  for k in (15*n-7,15*n-6):
   hub(n,k);count+=1
 print('PASS',count,'literal support partitions and hub subsets')
