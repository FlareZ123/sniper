from verify_order24_high_agent139 import *

def refined_profiles(d,k,l,t,w=0):
 c=threshold(d);q=A-d;M=(t,k-t,d-k,l,n-d-1-l)
 for p,cap in profiles(d,k,l,c,w):
  g,a,b,e,f=p
  if g==0:g2=0 if a+b>=d-2 and e+f>=2*q+2 else 1
  else:g2=g+1
  if not M[g2]:continue
  for x in range(max(0,a-(M[1]-(g2==1))),min(a,M[0]-(g2==0))+1):
   yield (g2,x,a-x,b,e,f),cap

def ucostN(a,T):
 I=(len(a)-1)//2
 return int(a[0] or not sum(a[1:T+1]) or not sum(a[I+1:I+T+1]))

def valueN(M,p,a,T):
 g,*s=p;I=len(M);u=a[0];r=a[1:1+I];b=a[1+I:];S=[x+y for x,y in zip(r,b)]
 if S[g]==M[g]:return F(1)
 R=B=Z=F(1)
 for i,m in enumerate(M):
  if not m:continue
  N=m-(i==g);R*=H(N,r[i],s[i]);B*=H(N,b[i],s[i]);Z*=H(N,S[i],s[i])
 if u and g<T:R=Z=F(0)
 return F(S[g],M[g])+F(M[g]-S[g],M[g])*(R+B-Z)

def boundN(M,ps,aa,ww,th,la,D,T):
 I=len(M);assert len(th)==I*(I-1)//2 and all(type(t)==int for t in th);assert all(type(t)==int and t>=0 for t in la)
 assert len(aa)==len(ww) and all(type(w)==int and w>0 for w in ww)
 if aa:assert sum(ww)==D>0
 else:assert D==1
 u=0
 for a,w in zip(aa,ww):
  assert len(a)==1+2*I and a[0] in (0,1) and all(type(x)==int and x>=0 for x in a)
  r=a[1:1+I];b=a[1+I:];assert all(r[i]+b[i]<=M[i] for i in range(I)) and sum(r)+a[0]>0 and sum(b)>0 and sum(a)<=11
  u+=w*ucostN(a,T)
 mx={}
 for p,cc in ps:
  assert len(cc)==len(la);g=p[0]
  val=sum((w*valueN(M,p,a,T) for a,w in zip(aa,ww)),F(0))+sum(t*x for t,x in zip(th,cross(p)))-sum(t*x for t,x in zip(la,cc))
  mx[g]=max(mx.get(g,val),val)
 assert set(mx)=={i for i,m in enumerate(M) if m}
 return F(u+sum(M[g]*x for g,x in mx.items()),D)

def singleton_profiles(d,k,l,sh,sl,w=0,t0=False):
 c=threshold(d);q=A-d;V=n-d-1;M=(k,d-k,sh,l-sh,sl,V-l-sl)
 for p,cap in profiles(d,k,l,c,w):
  g,a,b,e,f=p;h=a+b;j=e+f
  if t0 and g==0 and h>=d-2 and j>=2*q+2:continue
  if t0 and g>=2 and h==1 and j==q and f:continue
  g2=(2 if h==1 else 3) if g==2 else ((4 if h==1 else 5) if g==3 else g)
  if not M[g2]:continue
  for x in range(max(0,e-(M[3]-(g2==3))),min(e,M[2]-(g2==2))+1):
   for y in range(max(0,f-(M[5]-(g2==5))),min(f,M[4]-(g2==4))+1):
    s=x+y
    if g2==0 and s>=2 and j<=q:continue
    if g2==1 and s:continue
    weak=g2 in (2,4) and j==q-1
    new=cap+[int(weak)-2*int(g2==0 and s==2 and j>=2*q and h==d-1 and e>=q-1)]
    if t0:new.append(int(g2 in (2,4) and j==q)-int(g2==0 and s==1))
    total=sh+sl;hi=int(g2 in (2,3));weight=1+hi
    if g2==0:
     coef=2-int(s>=2)
     triok=j>=2*max(q-int(k==d),A-2-h)+2
     samebonus=int(s>=3 or (s==2 and not triok))
     new += [s*(2*k-coef*a),s*(2*(d-k)-coef*b),
             -(2-samebonus)*C(s,2),-coef*s*(j-s)]
    elif g2>=2:
     new += [-weight*s*a,-weight*s*b,
             2*C(total,2)-weight*V*C(s,2),
             2*total*(V-total)-weight*V*s*(j-s)]
    else:new += [0,0,0,0]
    if g2==0:new[-2]*=V;new[-1]*=V
    yield (g2,a,b,x,e-x,y,f-y),new

def expand(pairs,size):
 out=[0]*size;seen=set()
 for i,x in pairs:
  assert type(i)==type(x)==int and 0<=i<size and i not in seen and x!=0
  seen.add(i);out[i]=x
 return out

def no_singletons(d,l):
 q=A-d;V=n-d-1;a=d//2;b=d-a;D=C(d,a)
 f2=C(d-2,a-2)+C(d-2,b-2)
 for h in range(2,d+1):
  f=C(d-h,a-h)+C(d-h,b-h)
  assert f*(1 if h==2 else 2)<=f2
 assert V*f2<(q+2)*D
 # weighted split score <=q+1: q+1 deficits then all pair traces
 assert all(not no1(x,q+1-x,V,d-1,d-1,l) for x in range(q+2))

def verify_single(path):
 doc=json.loads(gzip.decompress(base64.b64decode(Path(path).read_bytes())))
 seen=set()
 for d,k,l,rows in doc:
  assert (d,k,l) not in seen;seen.add((d,k,l))
  V=n-d-1;keys=set();worst=F(0)
  for w,sh,sl,cert in rows:
   assert w==0 and 0<=sh<=l and 0<=sl<=V-l and (sh,sl) not in keys
   keys.add((sh,sl))
   if cert=='no-W-singletons':assert sh==sl==0;no_singletons(d,l);continue
   M=(k,d-k,sh,l-sh,sl,V-l-sl);ps=list(singleton_profiles(d,k,l,sh,sl,w,k<d))
   if cert is None:
    assert any(m and all(p[0]!=i for p,_ in ps) for i,m in enumerate(M));continue
   aa,ww,st,sa,D=cert
   z=boundN(M,ps,aa,ww,expand(st,15),expand(sa,len(ps[0][1])),D,2)
   assert z<(12 if aa else 0),(d,k,l,sh,sl,z)
   if aa:worst=max(worst,z)
  assert keys==set(product(range(l+1),range(V-l+1)))
  print('PASS',d,k,l,len(keys),'worst',worst)
 assert seen=={(5,5,0),(5,5,1),(6,1,0)}

if __name__=='__main__':verify_single(sys.argv[1])
