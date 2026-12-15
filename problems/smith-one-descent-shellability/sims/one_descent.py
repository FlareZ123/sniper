from functools import lru_cache
from itertools import product
import sys,time

def mono(w):return '10' not in w  # a binary word is nondecreasing iff no adjacent 10

def norm(w):return '0'*len(w) if mono(w) else w
@lru_cache(None)
def co(w):return tuple(dict.fromkeys(norm(w[:i]+w[i+1:]) for i in range(len(w)))) if len(w)>1 else ()
@lru_cache(None)
def down(w):return frozenset([w]).union(*(down(c) for c in co(w)))
@lru_cache(None)
def good(w):
 c=co(w);n=len(c);N=1<<n
 if len(w)<=3:return frozenset(range(N))
 # For a selected prefix S, determine each possible next coatom and its child prefix.
 ds=[down(a) for a in c]
 prefix=[frozenset() for _ in range(N)]
 for S in range(1,N):
  bit=S&-S;j=bit.bit_length()-1;prefix[S]=prefix[S^bit]|ds[j]
 edge=[0]*N
 for j,b in enumerate(c):
  cb=co(b);gb=good(b);db=ds[j];dc=[down(x) for x in cb]
  olds=[0]*N;covers={0:frozenset()}
  for S in range(N):
   if S>>j&1:continue
   old=0
   for k,x in enumerate(cb):
    if x in prefix[S]:old|=1<<k
   if old not in gb:continue
   if old not in covers:covers[old]=frozenset().union(*(dc[k] for k in range(len(cb)) if old>>k&1))
   if (db&prefix[S])<=covers[old]:edge[S]|=1<<j
 reach=[False]*N;reach[0]=True
 for S in range(N):
  if reach[S]:
   x=edge[S]
   while x:
    bit=x&-x;reach[S|bit]=True;x^=bit
 if not reach[-1]:return frozenset()
 finish=[False]*N;finish[-1]=True
 for S in range(N-2,-1,-1):
  x=edge[S]
  while x:
   bit=x&-x
   if finish[S|bit]:finish[S]=True;break
   x^=bit
 return frozenset(S for S in range(N) if reach[S] and finish[S])

def gen(n):
 f,g='111000','110100'
 def rec(w,i,j):
  if len(w)==n:
   if not mono(w):yield w
   return
  for x in '01':
   a=i+(x==f[i]);b=j+(x==g[j])
   if a<6 and b<6:yield from rec(w+x,a,b)
 yield from rec('',0,0)

if __name__=='__main__':
 start=time.time();hi=int(sys.argv[1]) if len(sys.argv)>1 else 15
 for n in range(2,hi+1):
  count=0;bad=0;forcedbad=0;minfrac=1;wmin=''
  for w in gen(n):
   count+=1;G=good(w);c=co(w)
   if not G:print('NO_DUAL_RAO',w,flush=True);raise SystemExit(1)
   if len(G)<2**len(c):forcedbad+=1
   frac=len(G)/2**len(c)
   if frac<minfrac:minfrac=frac;wmin=w
  print(n,count,'restricted',forcedbad,'minfrac',minfrac,wmin,'elapsed',round(time.time()-start,3),flush=True)
