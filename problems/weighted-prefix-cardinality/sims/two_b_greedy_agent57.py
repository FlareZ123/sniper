import random,sys,itertools

def greedy(c,H):
 a=b=0
 for k,n in enumerate(c,1):
  b+=a; a+=k<=H
  if 2*a+b<2*n: return k,a,b,n
  x=max(0,n-b//2);a-=x;b-=2*(n-x)
 return None

def ud(D,H=None):
 def dist(i,j):
  d=abs(i-j)
  if H is not None:d%=H;d=min(d,H-d)
  return d
 E={}
 for (i,j),(u,v) in itertools.combinations(D,2):E.setdefault(dist(i,u),set()).add(dist(j,v))
 seen=set();q=list(E.get(0,()))
 while q:
  x=q.pop()
  if x==0:return False
  if x in seen:continue
  seen.add(x);q.extend(E.get(x,()))
 return True

def sample(K,H,N):
 R=random.Random(571207);V=[(i,j)for i in range(K)for j in range(K-i)];M=K-1 if H>2*K else H//2
 for t in range(N):
  S=R.getrandbits(M);order=V.copy()
  if t%4==0:R.shuffle(order)
  elif t%4==1:order.sort(key=lambda x:R.random()*(x[0]+x[1]+1))
  elif t%4==2:order.sort(key=lambda x:x[0]+x[1]+R.uniform(0,4))
  else:order.sort(key=lambda x:R.random()*(x[0]+x[1]+1)**2)
  def yes(x,y):
   d=abs(x-y)%H;d=min(d,H-d);return d!=0 and (S>>(d-1))&1
  D=[]
  for i,j in order:
   if all((i!=u and (i-u)%H!=0 and not yes(i,u)) or yes(j,v)for u,v in D):D.append((i,j))
  c=[0]*K
  for i,j in D:c[i+j]+=1
  g=greedy(c,H)
  if g:
   assert ud(D,H)
   print('FAIL',K,H,t,'profile',c,'g',g,'D',D,flush=True);return D
 print('PASS',K,H,N,flush=True)
if __name__=='__main__':
 K,H,N=map(int,sys.argv[1:]);sample(K,H,N)
