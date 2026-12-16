from tree_blocks30 import *
import sys,time,pickle,os
from collections import Counter,deque

def ism(l):return l[0].lower() in 'xy'
def color(l):return l[0].lower()
def active(l):return l[0] in 'xy'
def charged(l):return ism(l) and l[1]=='1'

def graph(ls,es):
 g=[[] for _ in ls]
 for u,v in es:g[u].append(v);g[v].append(u)
 return g

def dist(g,u):
 d=[-1]*len(g);d[u]=0;q=[u]
 for v in q:
  for w in g[v]:
   if d[w]<0:d[w]=d[v]+1;q.append(w)
 return d

def valid_partial(ls,es):
 g=graph(ls,es);marks=[i for i,l in enumerate(ls) if ism(l)]
 for u in marks:
  d=dist(g,u)
  for v in marks:
   if v>u and d[v]==(4 if color(ls[u])==color(ls[v]) else 3):return False
  if charged(ls[u]):
   for v in g[u]:
    if ls[v]=='B' and sum(ls[w]!='f' for w in g[v])==2:return False
 return True

def glue(a,b,u,v):
 # a,b pair labels,edges; u,v marks same color; identify, reject double charge
 la,ea=a;lb,eb=b
 if color(la[u])!=color(lb[v]) or (charged(la[u]) and charged(lb[v])):return
 l=list(la);l[u]=color(la[u])+str(int(charged(la[u]) or charged(lb[v])))
 m={v:u}
 for i,x in enumerate(lb):
  if i!=v:m[i]=len(l);l.append(x)
 e=list(ea)+[(m[i],m[j]) for i,j in eb]
 return tuple(l),tuple(e)

def neutral(a,b,u,v,two=False):
 la,ea=a;lb,eb=b
 if color(la[u])!=color(lb[v]) or charged(la[u]) or charged(lb[v]):return
 if two and not active(la[u]):return
 l=list(la)+list(lb);e=list(ea)+[(i+len(la),j+len(la)) for i,j in eb];w=v+len(la)
 if two:
  chain=[u,len(l),len(l)+1,len(l)+2,len(l)+3,len(l)+4,w];l+=['B','B',color(la[u]).upper()+'0','B','B']
 else:
  chain=[u,len(l),len(l)+1,w];l+=['B','B']
 e+=list(zip(chain,chain[1:]));return tuple(l),tuple(e)

def full_check(ls,es):
 # check full tree component in G augmented by xy, two pure ears and one dummy 3-path
 n=len(ls);g=graph(ls,es);far=[u for u,l in enumerate(ls) if l in ('f','F')]
 if len(far)==2 and dist(g,far[0])[far[1]] not in (1,5):return False,'far'
 coredeg=[sum(ls[w]!='f' for w in g[u])+ism(ls[u]) for u in range(n)]
 for u,l in enumerate(ls):
  if l=='f':
   v=g[u][0]
   if any(coredeg[w]==2 for w in g[v] if w!=u):return False,'leaf'
  if charged(l) and any(coredeg[w]==2 for w in g[u]):return False,'leaf'
 # graph with extra A leaves
 labels=list(ls);edges=list(es)
 for i,l in enumerate(ls):
  if charged(l):edges.append((i,len(labels)));labels.append('l')
 # verify incremental defect <= -1
 a=sum(ism(l) for l in ls);d=3*(len(edges)+a)-4*len(labels)
 if d>=0:raise ValueError(('cost mismatch',d,ls,es))
 x,y=len(labels),len(labels)+1;labels+=['h','h'];edges.append((x,y))
 for i,l in enumerate(ls):
  if ism(l):edges.append((i,x if color(l)=='x' else y))
 for _ in range(2):
  j=len(labels);labels+=['e']*3;edges.extend(zip([x,j,j+1,j+2],[j,j+1,j+2,y]))
 limit=len(labels);j=limit;labels+=['z']*2;edges.extend([(x,j),(j,j+1),(j+1,y)])
 g=graph(labels,edges);bits=[sum(1<<w for w in row) for row in g];mask=(1<<limit)-1
 def reach(u):
  def dfs(v,seen,k):
   if k==1:return bits[v]&~seen
   bs=bits[v]&~seen;out=0
   while bs:
    t=bs&-bs;bs-=t;out|=dfs(t.bit_length()-1,seen|t,k-1)
   return out
  return dfs(u,1<<u,5)
 for u in range(limit):
  if (reach(u)&mask)!=(mask&~((1<<u)|bits[u])):return False,'path'
 return True,'pass'

def main():
 osblocks=ordinary();fs=farblocks();f1=[b for b in fs if b.far==1];starts={}
 def save(a,cost):
  if a is None or cost>0:return
  ls,es=a
  if not valid_partial(ls,es):return
  g=graph(ls,es);far=[u for u,l in enumerate(ls) if l in ('F','f')]
  if len(far)==2 and dist(g,far[0])[far[1]] not in (1,5):return
  k=canonical(ls,es)
  if k in starts:assert starts[k][1]==cost
  starts[k]=(a,cost)
 for b in fs:save((b.labels,b.edges),b.cost)
 for i,b in enumerate(f1):
  for c in f1[i:]:
   cost=b.cost+c.cost
   if cost>0:continue
   a=(b.labels,b.edges);q=(c.labels,c.edges)
   db=dist(graph(*a),0);dc=dist(graph(*q),0)
   for u,v in product(b.marks,c.marks):
    if db[u]+dc[v]==5:save(glue(a,q,u,v),cost)
   if cost>=0:continue
   for o in osblocks:
    if o.kind!='A' or o.cost+cost>0:continue
    for u,v in product(b.marks,c.marks):
     if db[u]+dc[v]!=4:continue
     for p,r in o.edges:
      for p,r in [(p,r),(r,p)]:
       mid=glue((o.labels,o.edges),a,p,u)
       if mid is not None:save(glue(mid,q,r,v),cost+o.cost)
 print('starts',len(starts),Counter(c for a,c in starts.values()),flush=True)
 statepath=sys.argv[1] if len(sys.argv)>1 else None
 if statepath and os.path.exists(statepath):
  with open(statepath,'rb') as f:stats,seen,todo,i=pickle.load(f)
 else:stats=Counter();seen=set();todo=list(starts.values());i=0
 begin=time.monotonic()
 while todo:
  a,cost=todo.pop();ls,es=a;k=canonical(ls,es)
  if k in seen:continue
  seen.add(k);stats['checked']+=1;stats['maxn']=max(stats['maxn'],len(ls));ok,reason=full_check(ls,es);stats[reason]+=1
  if ok:
   print('SURVIVOR',cost,ls,es,flush=True);return
  if cost==0:continue
  for o in osblocks:
   if o.cost+cost>0:continue
   b=(o.labels,o.edges)
   for u,v in product([i for i,l in enumerate(ls) if ism(l)],o.marks):
    if color(ls[u])!=color(o.labels[v]):continue
    for c in (glue(a,b,u,v) if active(ls[u]) else None,neutral(a,b,u,v),neutral(a,b,u,v,True)):
     stats['generated']+=1
     if c is None or not valid_partial(*c):continue
     kk=canonical(*c)
     if kk not in seen:todo.append((c,cost+o.cost))
  i+=1
  if statepath and time.monotonic()-begin>15:
   with open(statepath+'.tmp','wb') as f:pickle.dump((stats,seen,todo,i),f)
   os.replace(statepath+'.tmp',statepath)
   print('CHECKPOINT',i,'todo',len(todo),'stats',stats,flush=True);return
  if i%100==0:print('grow',i,'todo',len(todo),'stats',stats,flush=True)
 print('DONE',stats,flush=True)
 if statepath and os.path.exists(statepath):os.unlink(statepath)
if __name__=='__main__':main()
