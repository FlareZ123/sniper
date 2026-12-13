import sys,time
for p in map(int,sys.argv[1:]):
 n=13;full=(1<<p)-1;inv2=(p+1)//2
 forbid=[[sum(1<<z for z in {(2*a-b)%p,(2*b-a)%p,((a+b)*inv2)%p}) if a!=b else 0 for b in range(p)] for a in range(p)]
 nodes=0;best=[]
 def dfs(S,cand):
  global nodes,best
  nodes+=1
  if len(S)>len(best):best=S.copy()
  if len(S)==n:return S
  while len(S)+cand.bit_count()>=n:
   v=cand&-cand;cand^=v;x=v.bit_length()-1
   new=cand
   for y in S:new&=~forbid[x][y]
   r=dfs(S+[x],new)
   if r:return r
  return None
 t=time.time();r=dfs([0,1],full&~(1|2|forbid[0][1]));print(p,'result',r,'nodes',nodes,'largest visited',len(best),'time',time.time()-t,flush=True)
