from math import comb,gcd

def T(b,k,a,x,y):
 if k<=0:return 0
 g=gcd(a,b);M=b//g
 inv=pow(2*a//g,-1,M) if M>1 else 0
 z=0
 for t in range(1,k+1):
  rhs=a*(k-t)+t*y-x
  if rhs%g:continue
  j=(rhs//g*inv)%M if M>1 else 0
  if j<=k-t:z+=1+(k-t-j)//M
 return z

def F(p,n,k,a,x,y):
 Q=p;ans=0
 while Q<=n:
  for l in range(k//Q+1):
   K=k-Q*l
   ans+=(-1)**l*comb(n//Q,l)*(Q*T(Q,K,a,x,y)-(Q//p)*T(Q//p,K,a,x,y))
  Q*=p
 return ans

def margin(p,m,s):
 z=p;S=0
 while z<=m:
  S+=z**3*comb(m//z,s//z);z*=p
 return comb(m-3,s-1)-p*p*m*m*S

def main():
 for p,m in [(3,81),(5,125),(11,121)]:
  a=[margin(p,m,s) for s in range(m//p,(m-1)//2+1)]
  print('margin',p,m,len(a),'min',min(a),flush=True);assert min(a)>0
 for p,n in [(3,27),(3,81),(5,125),(7,343)]:
  h=n//p;a=h;d=h//p;cnt=0;surv=[0]*3
  for k in range(h,(n-3)//2+1):
   for X in range(p):
    x=h*X;cnt+=1;v=F(p,n,k,a,x,0)
    if F(p,n,k,a,x,1)!=v:continue
    surv[0]+=1
    if F(p,n,k,a,x,d)!=v:continue
    surv[1]+=1
    if any(F(p,n,k,a,x,y)!=v for y in range(n) if y not in (a,n-a)):continue
    surv[2]+=1;raise Exception((p,n,k,X))
  print('finite',p,n,cnt,'survivors',surv,flush=True)
if __name__=='__main__':main()
