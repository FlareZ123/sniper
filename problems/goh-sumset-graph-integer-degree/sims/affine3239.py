from functools import lru_cache
q=323
J=[1,17,19,323]
def K(x,y):return min(((x+j-1)//j+(y+j-1)//j-1)*j for j in J)
@lru_cache(None)
def T(x,y,k):
 assert 1<=k<=min(x,y)
 if k==1:return K(x,y)
 ans=k*(x+y)-(4*k*k-2*k)//3
 for j in J[1:]:
  if j<=k:continue
  r=(x-k+j)//j;v=(y-k+j)//j
  if r*j>x+j-k-1 or v*j>y+j-k-1 or r+v-1>q//j:continue
  d=max(0,x-r*j)+max(0,y-v*j)
  rho=max(0,r*j-x)+max(0,v*j-y)
  if d>=k or rho+k>=j:continue
  val=max(k*(x+y-j),k*(x+y-k)-(k-d)*(j-rho-k),k*(r+v-1)*j)
  ans=min(ans,val)
 return max(k*max(x,y),k*min(q,x+y-k)-90,ans)
expected={
 63:[(11,1,0,52,52)],
 64:[(11,1,0,53,53),(11,2,0,53,53),(11,3,0,53,53),(11,4,0,53,53),(11,1,1,52,53),(12,1,0,52,53),(12,2,0,52,53)]}
for c,l,k,expected_gap in [(63,21,22,8100),(64,22,24,9192)]:
 b,s,t=83,230,52;u=q-s;g=c-t;C=[]
 assert (4*q-17)*s//(68*b)+1==t
 for r in range(2*t-u,g+1):
  for f in range(g-r+1):
   for e in range(max(1,f),min(b,c-r)+1):
    if f and (r+e>g):continue
    y=c-r-f;z=u-max(0,2*t-c)
    if y<t or z<t:continue
    if any(T(y,e,h)>h*z+e*(y-t) for h in range(1,min(y,e)+1)):continue
    C.append((r,e,f,y,z))
 assert C==expected[c],C
 assert k>=2*g and l>g
 assert all(l*(min(k,e)+min(k,f))<=k*(l-r) for r,e,f,y,z in C)
 lowc=l*(2*c-l)-90;lowmix=k*(b+c-k)-90
 gap=k*lowc+2*l*lowmix-l*k*q
 assert gap==expected_gap and gap>0
 print(c,C,"thresholds",l,k,"lower masses",lowc,lowmix,"gap",gap)
