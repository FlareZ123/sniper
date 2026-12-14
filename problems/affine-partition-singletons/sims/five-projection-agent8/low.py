import sys;sys.path.insert(0,'../four-projection-agent8')
import couple5 as c
from itertools import combinations,permutations,product
import math,collections as C
p=17; reps=((2,3),(2,5),(2,6),(3,7));P=[(1,s) for s in range(p)]+[(0,1)]
def det(a,b):return (a[0]*b[1]-a[1]*b[0])%p
def norm(X,a,b,z):
 A,B,Z=[P[i] for i in (a,b,z)];d=det(Z,B);e=det(A,Z);out=[]
 for x in X:
  x=P[x];u=det(x,B)*e%p;v=det(A,x)*d%p
  out.append(v*pow(u,-1,p)%p if u else p)
 return tuple(sorted(out))
def cover():
 U={(0,1,t,s,17) for t in range(2,17) for s in range(t+1,17)};n=[]
 for t,s in reps:
  X=(0,1,t,s,17);O={norm(X,*q) for q in permutations(X,3)};n.append(len(O));assert O<=U;U-=O
 assert not U and n==[30,15,30,30];print('orbit sizes',n)
def clean_catalog(t,s):
 V=set();L=0
 templates={tuple([1]*17):0}
 for a in range(p):
  for b in (1,16,9,8):
   D=1 if b in (1,16) else 9
   templates[tuple((D+b*pow((x-a)%p,8,p))%p for x in range(p))]=1 if b in (1,16) else 2
 for ln in open(f'c_{t}_{s}_0_0.out'):
  m,n,q,*pts=map(int,ln.split());pts=tuple(divmod(x,p) for x in pts)
  if m==9:
   a,b=pts[:2];assert all(det((x[0]-a[0],x[1]-a[1]),(b[0]-a[0],b[1]-a[1]))==0 for x in pts);L+=1;continue
  assert m==8
  co=C.Counter()
  for a in range(18):
   v=C.Counter((x+a*y)%p if a<17 else y for x,y in pts);co[templates[tuple(v[j] for j in range(p))]]+=1
  assert co=={0:8,1:8,2:2}
  v=c.mom(pts,None,8);V.add(v);V.add(c.scale(v,16))
 assert L==13
 return V
def main():
 cover();cnts=[]
 for t,s in reps:
  V=clean_catalog(t,s);print('dir',t,s,'keys',len(V));tot=[];rat=set()
  for b in (9,10):
   surv=[]
   for zi,z in enumerate(c.orbits(b)):
    w=[pow(math.prod(x-y for y in z if x!=y)%17,-1,17) for x in z]
    for heavy in combinations(range(b),11-b):
     li=[i for i in range(b) if i not in heavy]
     if b==9:
      for H in {c.scale(v,pow(w[li[0]],-1,17)) for v in V}:
       if all(c.scale(H,w[i]) in V for i in li):
        surv.append((zi,heavy,H));rat.add(tuple(w[i]*pow(w[li[0]],-1,p)%p for i in heavy))
     else:
      a,b0=li[:2]
      for va,vb in product(V,repeat=2):
       Hs=[c.scale(va,pow(w[a],-1,17)),c.scale(vb,pow(w[b0],-1,17))]
       if all(c.scale(c.linear(Hs,c.coef([z[a],z[b0]],z[i])),w[i]) in V for i in li):surv.append((zi,heavy,va,vb))
   print('b',b,'survivors',len(surv),'marked',len({(u[0],u[1]) for u in surv}));tot.append(len(surv));assert b!=10 or not surv
  print('heavy ratios',rat);assert all(min(a,17-a) in (1,8) for r in rat for a in r);cnts.append(tot)
 assert cnts==[[36,0],[0,0],[54,0],[36,0]]
 for a in (1,8,9,16):
  opts=[]
  for b in (0,a,9*a%p):
   costs=set()
   for l,d in product(range(p),repeat=2):
    v=[(d+l*x+b*pow(x,8,p))%p for x in range(p)];v=[x-p if x>=15 else x for x in v]
    if max(v)<=13 and sum(v)==34 and -sum(min(0,x) for x in v)<=2:costs.add(sum(x*(x-1)//2 for x in v))
   opts.append(costs)
  print('heavy',a,opts)
  reach={0}
  for S,n in zip(opts,(8,8,2)):
   for _ in range(n):reach={u+v for u in reach for v in S}
  assert all(x<561 or (x-561)%17 for x in reach)
 print('PASS low occupied cases')
if __name__=='__main__':main()
