"""Independent exact integer Fourier--Motzkin verification of core exclusions.
Every row means c.x <= d with integral variables. Positive linear combinations
and division by gcd(c), rounding RHS down, preserve validity. Contradiction
is a derived 0 <= negative integer. No floating arithmetic or SMT is used.
"""
import gzip,itertools,math,json,sys,time
from nci_four_exception_agent43 import incidence,bridge_masks,EDGES,N

def system(key):
 J=incidence(key);n=N+(J is not None);nv=3+2*n
 def v(i):return tuple(int(i==j) for j in range(nv))
 K,C,r=map(v,range(3));A=[v(3+2*i) for i in range(n)];B=[v(4+2*i) for i in range(n)]
 def add(*xs):return tuple(map(sum,zip(*xs))) if xs else (0,)*nv
 def neg(x):return tuple(-z for z in x)
 def sub(x,y):return add(x,neg(y))
 def le(x,y):return sub(x,y)+(0,)
 Z=(0,)*nv;Q=add(K,C);W=[sub(a,b) for a,b in zip(A,B)]
 base=[le(Z,K),le(Z,C)]
 for i in range(n):base += [le(Z,A[i]),le(A[i],K),le(Z,B[i]),le(B[i],C)]
 for i,j in itertools.combinations(range(n),2):
  if j==N and i in J:base += [le(A[i],A[j]),le(B[i],B[j])]
  else:base += [le(add(A[i],A[j]),add(K,B[i])),le(add(A[i],A[j]),add(K,B[j])),le(add(B[i],B[j]),add(C,A[i])),le(add(B[i],B[j]),add(C,A[j]))]
 delta=Z if J is None else sub(W[N],add(*(W[i] for i in J)))
 def bal(s,l):return add(r,delta if l else Z,*(W[i] for i in range(N) if s>>i&1))
 def gd(i,s,l):return (le(B[i],bal(s,l)),le(bal(s,l),sub(Q,A[i])))
 guards=[gd(i,s,l) for l in range(1+(J is not None)) for s,i in EDGES]
 if J is not None:guards += [gd(N,s,0) for s in bridge_masks(J)]
 return nv,base,guards

def impossible(rows,nv,limit=500000):
 """Return (certified, combinations, max rows). No false positive possible."""
 D={};work=0;peak=0
 def put(row,D):
  c=row[:-1];d=row[-1];g=math.gcd(*c)
  if not g:return d>=0
  if g!=1:c=tuple(x//g for x in c);d//=g
  if c not in D or d<D[c]:D[c]=d
  return True
 for x in rows:
  if not put(x,D):return True,work,peak
 active=set(range(nv))
 while D and active:
  peak=max(peak,len(D))
  # Eliminate a variable minimizing the number of pair combinations.
  def cost(i):
   p=sum(c[i]>0 for c in D);n=sum(c[i]<0 for c in D)
   return (p*n-p-n,p*n,i)
  i=min(active,key=cost);active.remove(i);P=[];M=[];Z={}
  for c,d in D.items():
   if c[i]>0:P.append((c,d))
   elif c[i]<0:M.append((c,d))
   else:Z[c]=d
  work+=len(P)*len(M)
  if work>limit:return False,work,peak
  for a,b in P:
   for c,d in M:
    x=a[i];y=-c[i];g=math.gcd(x,y);x//=g;y//=g
    row=tuple(y*u+x*v for u,v in zip(a,c))+(y*b+x*d,)
    if not put(row,Z):return True,work,peak
  D=Z
 return False,work,peak

def branches(key,entry):
 nv,base,guards=system(key)
 for i,core in enumerate(entry['cores']):
  bm=int(entry['base'][i],16);rows=[x for j,x in enumerate(base) if bm>>j&1];neg=[]
  for k in core:
   if k>0:rows.extend(guards[k-1])
   else:neg.append(guards[-k-1])
  for b in range(1<<len(neg)):
   # Every false guard violates at least one of its two inclusive inequalities.
   alt=[tuple(-x for x in g[(b>>j)&1][:-1])+(-g[(b>>j)&1][-1]-1,) for j,g in enumerate(neg)]
   yield i,b,nv,rows+alt

def check(key,entry):
 bad=[];cnt=work=peak=0;t=time.monotonic()
 for i,b,nv,rows in branches(key,entry):
  ok,k,p=impossible(rows,nv);cnt+=1;work+=k;peak=max(peak,p)
  if not ok:bad.append((i,b,k,p));print('unresolved',key,i,b,k,p,flush=True)
 print(key,'branches',cnt,'certified',cnt-len(bad),'work',work,'peak',peak,'sec',time.monotonic()-t,flush=True)
 return bad
if __name__=='__main__':
 bank=json.load(gzip.open(sys.argv[1],'rt'));bad={k:check(k,bank[k]) for k in (sys.argv[2:] or bank)};assert not any(bad.values()),bad
