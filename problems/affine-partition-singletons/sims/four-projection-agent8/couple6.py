import couple5 as c
from couple5 import p,inv,scale,linear,coef,I,C,math
def mul1(v,a,b):return tuple((a*(v[j] if j<len(v) else 0)+b*(v[j-1] if j else 0))%p for j in range(len(v)+1))
def shiftmom(ms,a,b):
 out=[]
 for k in range(6,11):
  vals=[0]*(k+1)
  for j in range(6,k+1):
   v=ms[j-6]
   for _ in range(k-j):v=mul1(v,a,b)
   for i,x in enumerate(v):vals[i]=(vals[i]+math.comb(k,j)*x)%p
  out.append(tuple(vals))
 return tuple(out)
def getshift(m6,m7,target):
 w=tuple((a-b)%p for a,b in zip(target,m7));d=max(i for i,x in enumerate(m6) if x)
 b=w[d+1]*inv[(7*m6[d])%p]%p
 a=(w[d]-7*b*(m6[d-1] if d else 0))*inv[(7*m6[d])%p]%p
 if scale(mul1(m6,a,b),7)!=w:return None
 return a,b
def solve6(t):
 data=c.load(t,6);grp=C.defaultdict(list)
 for ms,d in data:grp[ms[0]].append((ms,d))
 zero=(0,)*7; keys=list(grp)+[zero]; total=C.Counter();surv=[]
 for zi,zs in enumerate(c.orbits(12)):
  ww=[inv[math.prod(z-v for v in zs if v!=z)%p] for z in zs]
  candidates=[]
  for a,b in I.product(keys,repeat=2):
   if a==b==zero:continue
   aa,bb=scale(a,inv[ww[0]]),scale(b,inv[ww[1]])
   first=next(v for v in aa+bb if v)
   if first not in (1,3):continue
   vv=[scale(linear([aa,bb],coef(zs[:2],z)),w) for z,w in zip(zs,ww)]
   if any(v!=zero and v not in grp for v in vv):continue
   if not any(d for v in vv for ms,d in grp.get(v,[])):continue
   total['H6']+=1
   candidates.append(vv)
  print('H6 orbit',t,zi,len(candidates),flush=True)
  for vv in candidates:
   idx=[i for i,v in enumerate(vv) if v!=zero]
   opts=[[(tuple(scale(v,inv[w]) for v in ms),d) for ms,d in grp.get(m,[])] for m,w in zip(vv,ww)]
   idx.sort(key=lambda i:len(opts[i]))
   i,j,k=idx[:3]
   cs=[coef([zs[r] for r in (i,j,k)],z) for z in zs]
   for ms1,d1 in opts[i]:
    for ms2,d2 in opts[j]:
     for ms3,d3 in opts[k]:
      for aa,bb in I.product(range(p),repeat=2):
       m7_3=tuple((x+y)%p for x,y in zip(ms3[1],scale(mul1(ms3[0],aa,bb),7)))
       mo=[linear([ms1[1],ms2[1],m7_3],cs0) for cs0 in cs]
       if any(v==zero and any(m) for v,m in zip(vv,mo)):continue
       oo=[];good=True
       for l in idx:
        ls=[]
        for ms,d in opts[l]:
         q=getshift(ms[0],ms[1],mo[l])
         if q is not None:ls.append((ms,d,q))
        if not ls:good=False;break
        oo.append(ls)
       if not good:continue
       total['H7']+=1
       oo=[list(set((shiftmom(ms,*q),d) for ms,d,q in ls)) for ls in oo]
       order=sorted(range(len(idx)),key=lambda l:len(oo[l]));picked=[]
       def dfs(n,dirty):
        total['nodes']+=1
        if n==len(idx):
         if dirty:
          surv.append((zi,vv,mo));print('SURV6',t,zi,aa,bb,'dirty',sum(d for m,d in picked),flush=True)
         return
        l=order[n];z=zs[idx[l]];req={}
        for k in range(2,min(n-1,5)):
         qcs=coef([zs[idx[order[r]]] for r in range(k+2)],z)
         req[k]=linear([picked[r][0][k] for r in range(k+2)],qcs)
        for ms,d in oo[l]:
         if all(ms[k]==v for k,v in req.items()):
          if not dirty and not d and n==len(idx)-1:continue
          picked.append((ms,d));dfs(n+1,dirty or d);picked.pop()
       dfs(0,False)
  print('orbit',zi,'total',total,'surv',len(surv),flush=True)
 return surv
if __name__=='__main__':
 for t in (2,3,4):
  s=solve6(t);print('FINAL',t,len(s),flush=True);assert not s
