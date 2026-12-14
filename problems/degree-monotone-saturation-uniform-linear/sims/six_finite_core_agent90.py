"""Complete finite template search conditional on the universal cubic-block catalogue.
High-high insertions can be checked before singleton/paired low matchings.
"""
from itertools import combinations, product
from functools import lru_cache
from collections import Counter
from time import monotonic
from six_bowtie90 import has6, check

def sat(n,E):
 E={tuple(sorted(e)) for e in E}
 if has6(n,E):return False,None
 for u,v in combinations(range(n),2):
  if (u,v) not in E and not has6(n,E|{(u,v)}):return False,(u,v)
 return True,None

def paired_matchings(ports,blockids):
 if not ports:yield ();return
 x,*rest=ports
 for j,y in enumerate(rest):
  if blockids[x]==blockids[y]:continue
  for m in paired_matchings(rest[:j]+rest[j+1:],blockids):yield ((x,y),)+m

# label, number of cubics, attachments per cubic, cubic edges, lambda, pair flag
T=[]
def typ(name,ks,edges,lam,b=False):T.append((name,len(ks),tuple(ks),tuple(edges),lam,b))
for k in range(1,4):typ('S'+str(k),[k],[],k-1)
for i in [1,2]:
 for j in range(i,3):typ('E'+str(i)+str(j),[i,j],[(0,1)],i+j-1)
typ('B',[1,1],[(0,1)],0,True)
for i in [1,2]:
 for j in range(i,3):typ('P3'+str(i)+str(j),[i,1,j],[(0,1),(1,2)],i+j)
typ('P4',[2,1,1,2],[(0,1),(1,2),(2,3)],5)
typ('T',[1,1,1],[(0,1),(0,2),(1,2)],3)
typ('C4',[1,1,1,1],[(0,1),(1,2),(2,3),(0,3)],4)
# More constrained types first, cheap singleton last, to prune capacities.
T.sort(key=lambda t:(-t[4],-t[1],t[0]))

@lru_cache(None)
def multisets(s,h,lam,cap,bok):
 out=[]
 def rec(i,h,l,k,bs,acc):
  if h==0:
   if l==0 and bs!=1:out.append(tuple(acc)) # one paired edge has no allowed internal pairing
   return
  if i==len(T) or l<0 or k<0:return
  name,v,ks,es,x,b=T[i]
  mx=min(h//v,k//sum(ks),l//x if x else h//v)
  if max(ks)>s or (b and not bok):mx=0
  for m in range(mx+1):
   rec(i+1,h-m*v,l-m*x,k-m*sum(ks),bs+m*int(b),acc+[i]*m)
 rec(0,h,lam,cap,0,[])
 return tuple(out)

@lru_cache(None)
def excesses(s,delta):
 # sorted degree excesses over 4, sum delta
 out=[]
 def rec(remaining,n,lo,a):
  if n==0:
   if remaining==0:out.append(tuple(a))
   return
  for x in range(lo,remaining//n+1):rec(remaining-x,n-1,x,a+[x])
 rec(delta,s,0,[])
 return tuple(out)

def highhas(adj,d,pref):
 H=len(d)
 # directed allowable neighbors precomputed
 ar=[sum(1<<j for j in range(H) if adj[i]>>j&1 and d[i]<=d[j]) for i in range(H)]
 def dfs(v,seen,k):
  if k<=1:return True
  m=ar[v]&~seen
  while m:
   l=m&-m;m-=l
   if dfs(l.bit_length()-1,seen|l,k-1):return True
  return False
 return any(dfs(i,1<<i,6-pref[i]) for i in range(H))

def highscreen(H,E,d,pref):
 adj=[0]*H
 for u,v in E:adj[u]|=1<<v;adj[v]|=1<<u
 if highhas(adj,d,pref):return False
 for u in range(H):
  for v in range(u+1,H):
   if adj[u]>>v&1:continue
   adj[u]^=1<<v;adj[v]^=1<<u;d[u]+=1;d[v]+=1
   ok=highhas(adj,d,pref)
   adj[u]^=1<<v;adj[v]^=1<<u;d[u]-=1;d[v]-=1
   if not ok:return False
 return True

# Generate each loopless multigraph with prescribed degrees, represented by
# a multiset of distinct-endpoint pairs (each corresponds to a singleton low).
def lowmatch(counts):
 counts=list(counts)
 def rec():
  if not any(counts):yield ();return
  x=next(i for i,c in enumerate(counts) if c)
  a=counts[x];counts[x]=0
  cand=[j for j in range(x+1,len(counts)) if counts[j]]
  if sum(counts[j] for j in cand)>=a:
   def alloc(i,rem,p):
    if i==len(cand):
     if rem==0:
      for q in rec():yield tuple(p)+q
     return
    y=cand[i]
    for z in range(min(counts[y],rem)+1):
     counts[y]-=z
     yield from alloc(i+1,rem-z,p+[(x,y)]*z)
     counts[y]+=z
   yield from alloc(0,a,[])
  counts[x]=a
 yield from rec()

@lru_cache(None)
def patterns(ti,s,eligible):
 name,h,ks,es,lam,b=T[ti]
 al=eligible if b else tuple(range(s))
 out=[]
 for a in product(*(tuple(combinations(al,k)) for k in ks)):
  if name.startswith('E') and ks[0]==ks[1] and a[0]>a[1]:continue
  if b and a[0]>a[1]:continue
  if name.startswith('P3') and ks[0]==ks[2] and a[0]>a[2]:continue
  if name=='T' and tuple(sorted(a))!=a:continue
  if name=='P4' and a>a[::-1]:continue
  if name=='C4':
   orbit=[a[i:]+a[:i] for i in range(4)]+[(a[::-1])[i:]+(a[::-1])[:i] for i in range(4)]
   if a!=min(orbit):continue
  out.append((a,tuple(Counter(x for u in a for x in u)[j] for j in range(s))))
 return tuple(out)

def search(n,p,L,Ba,ell,stop=True,verbose=False):
 C=(n+p+2*L)//2
 assert n==3*p-4*ell+2*Ba+8*L and 2*C==n+p+2*L
 count=Counter();started=monotonic();special=bool(L or Ba)
 # H_c + 2s + delta = C. Anomaly edges counted by eA.
 for s in range(1,C//2+1):
  for delta in range(min(ell,C-2*s)+1):
   hc=C-2*s-delta;H=s+hc
   for ds in excesses(s,delta):
    dA=[4+x for x in ds]
    if special and s>1 and dA[-1]<=dA[-2]:continue
    w=s-1
    for eA in range(min(ell-delta,s*(s-1)//2)+1):
     if special and eA<s-1:continue
     for AE in combinations(list(combinations(range(s),2)),eA):
      adeg=[0]*s
      for u,v in AE:adeg[u]+=1;adeg[v]+=1
      if special:
       if any(not any((min(i,j),max(i,j)) in AE and dA[j]>dA[i] for j in range(s)) for i in range(s-1)):continue
      cap=[dA[i]-adeg[i] for i in range(s)]
      if special:cap[w]-=L+Ba
      if min(cap)<0:continue
      elig=tuple(i for i in range(s) if dA[i]==4 and adeg[i]==0)
      for ms in multisets(s,hc,ell-delta-eA,sum(cap),bool(elig)):
       Bc=2*sum(T[i][5] for i in ms)
       if special and Bc:continue # unique max w: w>=5 or fewer than four free slots at w
       K=sum(sum(T[i][2]) for i in ms)
       # Number singleton lows follows from n,H,Bc,Ba,L.
       A=2*(n-H-Bc-Ba-L)
       if A<0 or A%2:continue
       ac=sum(sum(3-k-sum(j==u or j==v for u,v in T[i][3]) for j,k in enumerate(T[i][2])) for i in ms if not T[i][5])
       if sum(cap)-K+ac!=A:continue
       count['templates']+=1
       e=set(AE);blocks=[];idx=s;slots=[0]*H;paired=[];blockid={}
       for bid,ti in enumerate(ms):
        name,h,ks,edges,lam,b=T[ti]
        e.update((idx+u,idx+v) for u,v in edges)
        blocks.append((ti,idx))
        for j,k in enumerate(ks):
         if b:paired.append(idx+j);blockid[idx+j]=bid
         else:slots[idx+j]=3-k-sum(j==u or j==v for u,v in edges)
        idx+=h
       d=dA+[3]*hc
       def attach(i,prev=None):
        if i==len(blocks):
         count['attachments']+=1
         slots[:s]=cap
         pref=[int(x>0) for x in slots]
         for j in paired:pref[j]=2
         if special:pref[w]=max(pref[w],2 if Ba else 1)
         if not highscreen(H,e,d,pref):return None
         count['HH_pass']+=1
         if verbose:print('HH pass',n,p,L,Ba,ell,dA,ms,sorted(e),slots,paired,flush=True)
         for pp in lowmatch(slots):
          F=set(e)
          q=H
          for u,v in pp:F.add((u,q));F.add((v,q));q+=1
          port=[];ids={}
          for u in paired:
           F.add((u,q));port.append(q);ids[q]=blockid[u];q+=1
          if Ba:
           assert Ba==2;F.update([(w,q),(w,q+1),(q,q+1)]);q+=2
          if L:F.add((w,q));q+=1
          assert q==n
          for mm in paired_matchings(port,ids):
           J=F|set(mm)
           assert len(J)*4-5*n==p
           count['graphs']+=1
           ok,_=sat(n,J)
           if ok:
            count['saturated']+=1
            g=(n,len(J),sorted(J));print('SAT',n,p,L,Ba,ell,g,flush=True)
            if stop:return g
         return None
        ti,idx=blocks[i];name,h,ks,edges,lam,b=T[ti]
        for pat,usage in patterns(ti,s,elig):
         if i and blocks[i-1][0]==ti and prev is not None and pat<prev:continue
         if any(usage[j]>cap[j] for j in range(s)):continue
         added={(x,idx+j) for j,aa in enumerate(pat) for x in aa}
         e.update(added)
         for j in range(s):cap[j]-=usage[j]
         got=attach(i+1,pat)
         for j in range(s):cap[j]+=usage[j]
         e.difference_update(added)
         if got:return got
        return None
       result=attach(0)
       if result:
        print('DONE',n,p,L,Ba,ell,dict(count),'sec',round(monotonic()-started,3),flush=True);return result,dict(count)
 print('DONE',n,p,L,Ba,ell,dict(count),'sec',round(monotonic()-started,3),flush=True);return None,dict(count)

V=(0,11,10,9,4,11,6,13,8,3,10,9)
N=(12,37,38,27,16,41,18,43,32,9,34,35)
def allcases():
 for n in range(8,32):
  r=n%12
  if n>=N[r]:continue
  for p in range((-n)%4,V[r],4):
   if p==0:continue
   if n==15 and p==5:continue # known SAT, separately literal seed
   for L,Ba in [(0,0),(0,2),(1,0)]:
    x=3*p+2*Ba+8*L-n
    if x>=0 and x%4==0:yield n,p,L,Ba,x//4
Q13=(13,19,[(0,2),(0,3),(0,5),(0,7),(1,4),(1,6),(1,8),(1,9),
 (2,3),(2,10),(3,4),(4,11),(5,6),(5,12),(6,7),(7,11),(8,9),(8,12),(9,10)])
Q15=(15,20,[(0,2),(0,3),(0,4),(0,8),(1,5),(1,6),(1,7),(1,8),
 (2,3),(2,9),(3,10),(4,5),(4,11),(5,12),(6,7),(6,13),(7,14),(9,11),(10,13),(12,14)])
if __name__=='__main__':
 import sys
 if len(sys.argv)>1:search(*map(int,sys.argv[1:]),verbose=False)
 else:
  totals=Counter();cases=0
  for case in allcases():
   g,counts=search(*case,stop=False)
   assert g is None and counts.get('saturated',0)==0, (case,g,counts)
   totals.update(counts);cases+=1
  print('TOTAL',cases,dict(totals),flush=True)
  for seed in [Q13,Q15]:
   n,e,_=seed
   print('FINITE SEED',n,e,4*e-5*n,check(seed),'PASS',flush=True)
