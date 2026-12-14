import sys
sys.path.insert(0,'../four-projection-agent8')
import couple5 as c
from couple5 import p,inv,scale,linear,coef,I,C,math
import glob
def mom(pts,neg,k):
 return tuple(math.comb(k,j)*(sum(c.powers[x][k-j]*c.powers[y][j] for x,y in pts)-sum(c.powers[x][k-j]*c.powers[y][j] for x,y in neg))%p for j in range(k+1))
def load(t,s):
 shapes=set();counts=C.Counter()
 for fn in glob.glob(f'c_{t}_{s}_*.out'):
  for ln in open(fn):
   m,n,q,*ls=map(int,ln.split());counts[m,n]+=1
   if m!=6:continue
   pts=tuple(divmod(x,p) for x in ls);neg=((0,0),) if n==1 else ((0,0),divmod(q,p)) if n==2 else ()
   v=mom(pts,neg,6);w=mom(pts,neg,7);d=max(i for i,x in enumerate(v) if x)
   b=w[d+1]*inv[(7*v[d])%p]%p;a=(w[d]-7*b*v[d-1])*inv[(7*v[d])%p]%p
   pts=tuple(sorted(((x-a)%p,(y-b)%p) for x,y in pts));neg=tuple(sorted(((x-a)%p,(y-b)%p) for x,y in neg));shapes.add((pts,neg))
 print('catalog',t,s,counts,'canonical',len(shapes),flush=True)
 assert not any(n and m!=6 for m,n in counts)
 out=set()
 for pts,neg in shapes:
  ms=tuple(mom(pts,neg,k) for k in range(6,11))
  for a in range(1,p):out.add(tuple(scale(v,pow(a,k,p)) for k,v in enumerate(ms,6)))
 print('moment tuples',len(out),flush=True)
 return out
def solve(t,s):
 data=load(t,s);grp=C.defaultdict(list)
 for ms in data:grp[ms[0]].append(ms)
 Hs=set()
 for v in grp:
  a=next(x for x in v if x);r=1 if pow(a,8,p)==1 else 3
  Hs.add(scale(v,r*inv[a]%p))
 total=C.Counter();surv=[]
 for zi,zs in enumerate(c.orbits(11)):
  ww=[inv[math.prod(z-v for v in zs if v!=z)%p] for z in zs]
  for H in Hs:
   opts=[[(tuple(scale(v,inv[w]) for v in ms)) for ms in grp.get(scale(H,w),[])] for w in ww]
   if any(not x for x in opts):continue
   total['H6']+=1
   groups=[]
   for ls in opts:
    g=C.defaultdict(list)
    for ms in ls:g[ms[1]].append(ms)
    groups.append(g)
   order=sorted(range(11),key=lambda i:len(groups[i]));i,j=order[:2]
   for v,u in I.product(groups[i],groups[j]):
    mo=[linear([v,u],coef([zs[i],zs[j]],z)) for z in zs]
    if any(m not in groups[l] for l,m in enumerate(mo)):continue
    oo=[groups[l][m] for l,m in enumerate(mo)];total['H7']+=1
    order2=sorted(range(11),key=lambda i:len(oo[i]));picked=[]
    def dfs(n):
     total['nodes']+=1
     if n==11:
      surv.append((zi,H,mo,tuple(picked)));print('SURV',t,s,zi,flush=True);return
     l=order2[n];z=zs[l];req={}
     for k in range(2,min(n,5)):
      cs=coef([zs[order2[r]] for r in range(k+1)],z)
      req[k]=linear([picked[r][k] for r in range(k+1)],cs)
     for ms in oo[l]:
      if all(ms[k]==v for k,v in req.items()):
       picked.append(ms);dfs(n+1);picked.pop()
    dfs(0)
  print('orbit',zi,'total',total,'surv',len(surv),flush=True)
 return surv
if __name__=='__main__':
 for t,s in ((2,3),(2,5),(2,6),(3,7)):
  u=solve(t,s);print('FINAL',t,s,len(u),flush=True);assert not u
