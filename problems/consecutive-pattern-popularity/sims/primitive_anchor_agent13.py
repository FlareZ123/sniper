from fractions import Fraction as F
from itertools import permutations
from math import comb
D=6;Q=D-1
T=('A','B0','B1','X','Y','Z')
E={('A','A'),('A','X'),('X','B0'),('B0','B1'),('B1','B0'),('B0','Y'),('Y','A'),('A','Z'),('Z','A')}
def mountain(p):return not any(p[i-1]>p[i]<p[i+1] for i in range(1,len(p)-1))
def st(p):return tuple(1+sum(x<y for x in p) for y in p)
cs=[p for p in permutations(range(1,Q+1)) if mountain(p)][:9]
C=dict(zip(T,(cs[:2],cs[2:3],cs[3:7],cs[7:8],cs[8:9],[(1,2,3,4)])))
length={t:1+len(C[t][0]) for t in T}
marked={'X','Y','Z'}
P={(t,r):len({st(p[:r]) for u in T if (t,u) in E for p in C[u] if len(p)>=r}) for t in T for r in range(Q+1)}
def calc(N):
 f=[1]*D
 for n in range(D,N+1):f.append(2*comb(n-1,Q)*f[n-D])
 a=[{t:0 for t in T} for _ in range(N+1)]
 for n in range(1,N+1):
  for t in T:
   r=n-length[t]
   if r<0:continue
   fac=1 if t in marked else comb(n-1,length[t]-1)
   a[n][t]=len(C[t])*fac*(sum(a[r][u] for u in T if (t,u) in E)+P.get((t,r),0))
 return f,a

def tail(L):return F(30,(L-5)**4)+F(20,(L-5)**3)
def cutoff(L=300,L0=60):
 assert L%D==0 and L>=L0>D*2-1
 f,a=calc(L);r0=2*D-1
 B=max(F(sum(a[n].values()),f[n]) for n in range(r0+1))
 S0=sum(F(1,comb(n-1,Q))+F(f[n-D+1],f[n]) for n in range(r0+1,L0+1))+tail(L0)
 assert 4*S0<1
 E0=4*B/(1-4*S0)*4*tail(L)/(1-4*tail(L))
 z={t:F(sum(a[L][u] for u in T if (t,u) in E),f[L]) for t in T}
 W0=z['A']+z['B0']+z['B1'];W1=z['A']+z['B0']/2+2*z['B1'];U=z['A']
 if L//D%2:W0,W1=W1,W0
 return B,S0,E0,z,[(U/(W+E0),(U+E0)/W) for W in (W0,W1)]

def check_small():
 def suffix_orders(t,r):
  return sorted({st(p[:r]) for u in T if (t,u) in E for p in C[u] if len(p)>=r})
 def shapes(n,prev=None):
  for t in T:
   if prev is not None and (prev,t) not in E:continue
   r=n-length[t]
   if r<0:continue
   for p in C[t]:
    for tail in suffix_orders(t,r) if r<=Q else ():
     yield [(t,p)],tail
    for w,tail in shapes(r,t):yield [(t,p)]+w,tail
 def extensions(w,tail):
  n=sum(1+len(p) for t,p in w)+len(tail)
  pred=[0]*n;idx=0;prev=None;lastleaf=[];lastt=None
  def edge(a,b):pred[b]|=1<<a
  for t,p in w:
   leaves=list(range(idx,idx+len(p)));anchor=idx+len(p);idx=anchor+1
   if prev is not None:
    edge(prev,anchor)
    if lastt in marked:
     for a in lastleaf:edge(a,anchor)
   for a in leaves:edge(anchor,a)
   for i,a in enumerate(leaves):
    for j,b in enumerate(leaves):
     if p[i]<p[j]:edge(a,b)
   prev=anchor;lastleaf=leaves;lastt=t
  for i,a in enumerate(range(idx,n)):
   edge(prev,a)
   if lastt in marked:
    for b in lastleaf:edge(b,a)
   for j,b in enumerate(range(idx,n)):
    if tail[i]<tail[j]:edge(a,b)
  values=[0]*n
  def gen(used,r):
   if r==n:yield tuple(values);return
   for i in range(n):
    if not used>>i&1 and not pred[i]&~used:
     values[i]=r+1
     yield from gen(used|1<<i,r+1)
  return gen(0,0)
 f,a=calc(12);words=perms=0
 for n in range(5,13):
  seen=set();counts={t:0 for t in T}
  for w,tail in shapes(n):
   words+=1
   for p in extensions(w,tail):
    assert p not in seen,(n,w,tail,p)
    seen.add(p);counts[w[0][0]]+=1
  assert counts==a[n],(n,counts,a[n]);perms+=len(seen)
 print('small replay:',words,'shapes,',perms,'distinct extensions; no ambiguity')

if __name__=='__main__':
 print(C); print(P)
 for L in (60,120,300,600):
  B,S0,err,z,iv=cutoff(L)
  print('L',L,'B',B,'S0',float(S0),'err',float(err),'z',{k:float(v) for k,v in z.items()},'bounds',[(float(x),float(y)) for x,y in iv])
 check_small()
 f,a=calc(60);B,S0,err,z,iv=cutoff(60)
 assert B<9 and S0<F(1,40) and tail(60)<F(1,8000)
 def ceil(x,y):return (x+y-1)//y
 rounded=sum(ceil(100000,comb(n-1,Q))+ceil(100000*f[n-5],f[n]) for n in range(12,61))
 assert rounded+13<2500
 W0=z['A']+z['B0']+z['B1'];W1=z['A']+z['B0']/2+2*z['B1'];U=z['A']
 assert F(46,100)<U/(W0+F(1,40)) and (U+F(1,40))/W0<F(49,100)
 assert F(39,100)<U/(W1+F(1,40)) and (U+F(1,40))/W1<F(42,100)
 print('primitive separation certified')
