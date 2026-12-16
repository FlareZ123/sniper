"""Bounded exact witness-layer scan of public DistanceRegular.org matrices.

One fixed vertex and one representative per distance; sufficient for a
known distance-transitive graph, otherwise only a candidate search.
Failures output a complete Hall subset (0-based matrix coordinates).
No assertion of distance-transitivity follows from regularity alone.
"""
from collections import deque
from html.parser import HTMLParser
from urllib.parse import urljoin,urlsplit
from urllib.request import urlopen,Request
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from math import isqrt
import json,re,argparse,sys

BASE='https://www.math.mun.ca/distanceregular/'
INDEX=BASE+'indexes/atoz.html'

class Page(HTMLParser):
 def __init__(self):super().__init__(convert_charrefs=True);self.links=[];self.words=[]
 def handle_starttag(self,tag,attrs):
  if tag=='a':
   for k,v in attrs:
    if k=='href' and v:self.links.append(v)
 def handle_data(self,d):self.words.append(d)

def get(url,cap):
 if urlsplit(url).netloc!='www.math.mun.ca' or not urlsplit(url).path.startswith('/distanceregular/'):
  raise ValueError('outside source')
 with urlopen(Request(url,headers={'User-Agent':'Mathematics-research/1.0 (bounded public graph census)'}),timeout=10) as f:
  data=f.read(cap+1)
 if len(data)>cap:raise ValueError('size cap')
 return data

def page(url):
 p=Page();p.feed(get(url,1000000).decode('utf8','replace'));return p

def matrix(raw,maxn):
 # Plain text 0/1 adjacency matrices, either spaces or contiguous bits.
 # Also allow a single leading order line, but do not guess an edge-list format.
 lines=[x.strip() for x in raw.decode('ascii').splitlines() if x.strip()]
 if not lines:raise ValueError('empty')
 if lines[0].isdigit() and len(lines[0])>1 and int(lines[0])==len(lines)-1:
  lines=lines[1:]
 s=[re.sub(r'\s+','',line) for line in lines]
 n=len(s)
 if n>maxn:raise ValueError('order cap')
 if any(len(x)!=n or set(x)-{'0','1'} for x in s):raise ValueError('unrecognized matrix format')
 adj=[tuple(j for j,v in enumerate(row) if v=='1') for row in s]
 if any(s[i][i]!='0' for i in range(n)) or any(s[j][i]!='1' for i,a in enumerate(adj) for j in a):raise ValueError('not simple symmetric')
 if len({len(a) for a in adj})!=1:raise ValueError('not regular')
 return adj

def bfs(adj,x):
 n=len(adj);d=[-1]*n;d[x]=0;q=deque([x])
 while q:
  u=q.popleft();nd=d[u]+1
  for v in adj[u]:
   if d[v]<0:d[v]=nd;q.append(v)
 if min(d)<0:raise ValueError('disconnected')
 return d

def matching_hall(A,B,edges):
 # Hopcroft-Karp with a terminal alternating-reachability Hall certificate.
 L=[u for u in A if edges[u]];R=set(v for u in L for v in edges[u])
 if not L:return (len(L),len(R),0,None)
 left={};right={};INF=len(L)+1
 def phase():
  d={u:0 for u in L if u not in left};q=deque(d);lim=INF
  while q:
   u=q.popleft()
   if d[u]>=lim:continue
   for v in edges[u]:
    z=right.get(v)
    if z is None:lim=min(lim,d[u]+1)
    elif z not in d:d[z]=d[u]+1;q.append(z)
  if lim==INF:return False
  def aug(u):
   for v in edges[u]:
    z=right.get(v)
    if (z is None and d[u]+1==lim) or (z is not None and d.get(z,INF)==d[u]+1 and aug(z)):
     left[u]=v;right[v]=u;return True
   d[u]=INF;return False
  return any([aug(u) for u in L if u not in left])
 while phase():pass
 if len(left)==len(L)==len(R):return len(L),len(R),len(left),None
 if len(left)==len(L):return len(L),len(R),len(left),{'side':'right','imbalance':len(R)-len(L)}
 S=set(u for u in L if u not in left);N=set();q=deque(S)
 while q:
  u=q.popleft()
  for v in edges[u]:
   if v not in N:
    N.add(v)
    if v in right and right[v] not in S:S.add(right[v]);q.append(right[v])
 assert len(N)<len(S)
 return len(L),len(R),len(left),{'S':sorted(S),'N':sorted(N),'deficit':len(S)-len(N)}

def scan(adj,all_y=False):
 x=0;dx=bfs(adj,x);L=adj[x]
 if not L:return []
 # Fast direct bitset BFS for large dense graphs (ordinary BFS for sparse).
 if len(L)>40:
  masks=[sum(1<<j for j in a) for a in adj];n=len(adj);full=(1<<n)-1
  def fast(u):
   d=[-1]*n;seen=0;f=1<<u;k=0
   while f:
    seen|=f;nxt=0
    while f:
     b=f&-f;f^=b;j=b.bit_length()-1;d[j]=k;nxt|=masks[j]
    f=nxt&~seen;k+=1
   if seen!=full:raise ValueError('disconnected')
   return d
  dist=fast
 else:dist=lambda u:bfs(adj,u)
 du={u:dist(u) for u in L};reps={}
 for y,d in enumerate(dx):
  if d:reps.setdefault(d,y)
 result=[]
 for y in (range(1,len(adj)) if all_y else reps.values()):
  D=dx[y];dy=dist(y);R=adj[y]
  starL=[u for u in L if dy[u]==D];starR=[v for v in R if dx[v]==D]
  plusL=[u for u in L if dy[u]==D+1];plusR=[v for v in R if dx[v]==D+1]
  def ed(A,B,h):return {u:[v for v in B if du[u][v]==h] for u in A}
  e0=ed(plusL,plusR,D);zeroR={v for a in e0.values() for v in a}
  remL=[u for u in plusL if not e0[u]];remR=[v for v in plusR if v not in zeroR]
  layer=[]
  for h,A,B,e in [(-1,starL,starR,ed(starL,starR,D-1)),(0,plusL,plusR,e0),(1,remL,remR,ed(remL,remR,D+1))]:
   q=matching_hall(A,B,e)
   layer.append((h,*q))
  result.append((y,D,layer))
 return result

def selftest():
 # Cycle 5 and Petersen: exact finite sanity checks, not a census.
 c=[((i-1)%5,(i+1)%5) for i in range(5)]
 p=[(i,) for i in range(5)]
 from itertools import combinations
 V=list(combinations(range(5),2));a=[tuple(j for j,y in enumerate(V) if not set(x)&set(y)) for x in V]
 for g in [c,a]:
  for y,D,l in scan(g,True):assert all(t[-1] is None for t in l),(y,D,l)
 # Deliberately non-tame bipartite layer: three left/right vertices, two left
 # only see one right, third sees all three. Must emit the exact Hall deficit.
 q=matching_hall([0,1,2],[3,4,5],{0:[3],1:[3],2:[3,4,5]})
 assert q==(3,3,2,{'S':[0,1],'N':[3],'deficit':1}),q
 print('selftest pass',flush=True)

def task(url,maxn):
 try:
  p=page(url);txt=' '.join(' '.join(p.words).split());
  declared=bool(re.search(r'Distance-transitive\s*:\s*Yes\b',txt,re.I))
  links=sorted(set(urljoin(url,h) for h in p.links if h.lower().endswith('.am')))
  if not links:return {'page':url,'status':'no-am','declared_yes':declared}
  # One named graph page sometimes covers a family; cap at four matrices.
  out=[]
  for link in links[:4]:
   try:
    raw=get(link,6_000_000);adj=matrix(raw,maxn);results=scan(adj)
    fails=[(y,D,h,l,r,m,wit) for y,D,layers in results for h,l,r,m,wit in layers if wit is not None]
    out.append({'matrix':link,'sha256':sha256(raw).hexdigest(),'n':len(adj),'degree':len(adj[0]),'diameter':max(x[1] for x in results),'distance_reps':len(results),'failed':fails})
   except Exception as e:out.append({'matrix':link,'status':'skip','reason':str(e)[:150]})
  return {'page':url,'declared_yes':declared,'status':'scanned','matrices':out}
 except Exception as e:return {'page':url,'status':'skip','reason':str(e)[:150]}

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--max-pages',type=int,default=80);ap.add_argument('--max-order',type=int,default=1200);ap.add_argument('--offset',type=int,default=0);ap.add_argument('--local');ap.add_argument('--selftest',action='store_true');args=ap.parse_args()
 sys.setrecursionlimit(10000);selftest()
 if args.selftest:return
 if args.local:
  raw=open(args.local,'rb').read();print(json.dumps(scan(matrix(raw,args.max_order),True)));return
 p=page(INDEX)
 links=sorted(set(urljoin(INDEX,h) for h in p.links if '/graphs/' in urljoin(INDEX,h) and h.endswith('.html')))
 links=[h for h in links if h.startswith(BASE+'graphs/')]
 print('index',len(links),'unique graph pages',flush=True)
 if not links:raise RuntimeError('no graph pages parsed')
 count=failcount=0
 # Bounded parallelism, no aggressive retry or arbitrary external URLs.
 with ThreadPoolExecutor(max_workers=3) as pool:
  for row in pool.map(lambda x:task(x,args.max_order),links[args.offset:args.offset+args.max_pages]):
   for a in row.get('matrices',[]):
    if 'failed' in a:count+=1;failcount+=len(a['failed'])
   print(json.dumps(row,separators=(',',':')),flush=True)
 print('summary',count,'matrices;',failcount,'failed witness layers',flush=True)

if __name__=='__main__':main()
