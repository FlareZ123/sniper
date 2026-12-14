import itertools as I, math, collections as C
p=17; inv=[0]+[pow(i,-1,p) for i in range(1,p)]; powers=[[pow(a,k,p) for k in range(17)] for a in range(p)]
def mom(pts,neg,k):
 return tuple(math.comb(k,j)* (sum(powers[x][k-j]*powers[y][j] for x,y in pts)-(powers[neg[0]][k-j]*powers[neg[1]][j] if neg is not None else 0))%p for j in range(k+1))
def shift(pts,neg,a,b):return tuple(sorted(((x+a)%p,(y+b)%p) for x,y in pts)),None if neg is None else ((neg[0]+a)%p,(neg[1]+b)%p)
def load(t,k0):
 shapes=set()
 for dirty in (0,1):
  for ln in open(f'c{t}_{dirty}.out'):
   m,*ls=map(int,ln.split())
   if m!=k0: continue
   pts=tuple(divmod(x,p) for x in ls);neg=(0,0) if dirty else None
   v=mom(pts,neg,k0);w=mom(pts,neg,k0+1);d=max(i for i,x in enumerate(v) if x)
   b=w[d+1]*inv[((k0+1)*v[d])%p]%p
   a=(w[d]-(k0+1)*b*(v[d-1] if d else 0))*inv[((k0+1)*v[d])%p]%p
   pts,neg=shift(pts,neg,-a,-b);shapes.add((pts,neg))
 print('shapes',t,k0,C.Counter(n is not None for s,n in shapes),flush=True)
 out=set()
 for pts,neg in shapes:
  ms=tuple(mom(pts,neg,k) for k in range(k0,11))
  for a in range(1,p):out.add((tuple(tuple(x*pow(a,k,p)%p for x in v) for k,v in enumerate(ms,k0)),neg is not None))
 print('moment tuples',t,k0,C.Counter(n for s,n in out),flush=True)
 return out
def orbits(n):
 seen=set();res=[]
 for zs in I.combinations(range(p),n):
  if zs in seen:continue
  res.append(zs)
  for a in range(1,p):
   for b in range(p):seen.add(tuple(sorted((a*z+b)%p for z in zs)))
 return res
def coef(zs,z):
 return [math.prod((z-v)*inv[(u-v)%p] for v in zs if u!=v)%p for u in zs]
def scale(v,c):return tuple(x*c%p for x in v)
def linear(vals,cs):return tuple(sum(c*v[j] for c,v in zip(cs,vals))%p for j in range(len(vals[0])))
def solve5(t):
 data=load(t,5); grp=C.defaultdict(list)
 for ms,d in data:grp[ms[0]].append((ms,d))
 print('distinct H5',len(grp),'maxgroup',max(map(len,grp.values())),flush=True)
 zslist=orbits(12);surv=[]; total=C.Counter()
 for zi,zs in enumerate(zslist):
  ww=[inv[math.prod(z-v for v in zs if v!=z)%p] for z in zs]
  Hs={scale(m,inv[next(v for v in m if v)]) for m in grp}
  for H in Hs:
   opts=[[(tuple(scale(v,inv[w]) for v in ms),d) for ms,d in grp.get(scale(H,w),[])] for w in ww]
   if any(not x for x in opts) or not any(d for ls in opts for m,d in ls):continue
   total['H5']+=1
   order=sorted(range(12),key=lambda i:len({ms[1] for ms,d in opts[i]}));i,j=order[:2]
   groups=[]
   for ls in opts:
    g=C.defaultdict(list)
    for ms,d in ls:g[ms[1]].append((ms,d))
    groups.append(g)
   for v,u in I.product(groups[i],groups[j]):
    mo=[linear([v,u],coef([zs[i],zs[j]],z)) for z in zs]
    if any(m not in groups[l] for l,m in enumerate(mo)):continue
    oo=[groups[l][m] for l,m in enumerate(mo)]
    if not any(d for ls in oo for m,d in ls):continue
    total['H6']+=1
    order2=sorted(range(12),key=lambda i:len(oo[i])); picked=[]
    def dfs(n,dirty):
     total['nodes']+=1
     if n==12:
      if dirty:surv.append((zi,H,mo,tuple(picked)));print('SURV5',t,zi,H,'dirty',sum(d for m,d in picked),flush=True)
      return
     l=order2[n];z=zs[l]
     req={}
     for k in range(2,min(n,6)):
      cs=coef([zs[order2[r]] for r in range(k+1)],z)
      req[k]=linear([picked[r][0][k] for r in range(k+1)],cs)
     for ms,d in oo[l]:
      if all(ms[k]==v for k,v in req.items()):
       if not dirty and not d and n==11:continue
       picked.append((ms,d));dfs(n+1,dirty or d);picked.pop()
    dfs(0,False)
  print('orbit',zi,'total',total,'surv',len(surv),flush=True)
 return surv
if __name__=='__main__':
 for t in (2,3,4):
  s=solve5(t);print('FINAL',t,len(s),flush=True);assert not s
