import random,itertools
from functools import lru_cache

def kvalue(adj,inc,A,m):
 n=len(adj); full=(1<<n)-1
 # enumerate green and red Y; anchored Y must green, U neighbors of red and green disjoint
 best=0
 for G in range(1<<n):
  if any(adj[i]&G for i in range(n) if G>>i&1):continue
  GU=0
  for i in range(n):
   if G>>i&1:GU|=inc[i]
  allowed=full&~(A|G)
  for i in range(n):
   if inc[i]&GU:allowed&=~(1<<i)
  R=allowed
  while True:
   if G.bit_count()+R.bit_count()>best and not any(adj[i]&R for i in range(n) if R>>i&1):best=G.bit_count()+R.bit_count()
   if not R:break
   R=(R-1)&allowed
 return best

def opt(adj,inc,A,m,budget):
 n=len(adj);full=(1<<n)-1
 Uadj=[sum(1<<i for i in range(n) if inc[i]>>u&1) for u in range(m)]
 for mark in range(m):
  ok=False
  for R in range(1<<n):
   if ok:break
   NR=R; UR=0
   for i in range(n):
    if R>>i&1:NR|=adj[i];UR|=inc[i]
   for Q in range(1<<m):
    if UR>>mark&1 and not Q>>mark&1:continue
    base=R.bit_count()-(UR&~Q).bit_count()
    if base>budget:continue
    N=NR
    for u in range(m):
     if Q>>u&1:N|=Uadj[u]
    if N!=full:continue
    T=R|(Q<<n); c=0;good=True
    while T:
     c+=1;todo=T&-T;comp=todo;T^=todo
     while todo:
      v=(todo&-todo).bit_length()-1;todo&=todo-1
      ne=((adj[v]|(inc[v]<<n)) if v<n else Uadj[v-n])&T
      todo|=ne;comp|=ne;T^=ne
     if not comp&(A|(((1<<m)-1)<<n)):good=False;break
    if good and base+c<=budget:ok=True;break
  if not ok:return mark
 return -1

def main():
 rng=random.Random(381903);ct=0
 for t in range(30000):
  n=rng.randrange(2,9);m=rng.randrange(2,6);p=rng.uniform(.25,.95);q=rng.uniform(.1,.6);adj=[0]*n
  for i,j in itertools.combinations(range(n),2):
   if rng.random()<p:adj[i]|=1<<j;adj[j]|=1<<i
  inc=[sum(1<<u for u in range(m) if rng.random()<q) or 1<<rng.randrange(m) for i in range(n)];A=rng.randrange(1<<n)
  k=kvalue(adj,inc,A,m)
  if k>2:continue
  ct+=1;bad=opt(adj,inc,A,m,k)
  if bad>=0:print('FAIL',n,m,k,bad,adj,inc,A,flush=True);return
 print('PASS',ct)
if __name__=='__main__':main()
