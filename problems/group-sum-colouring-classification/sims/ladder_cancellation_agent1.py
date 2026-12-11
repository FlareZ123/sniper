from math import prod
from collections import Counter

def build(exponents,p,j=None):
 m=len(exponents);T=sum(p**a-1 for a in exponents);r=m-1
 j=p**(sum(exponents)//2) if j is None else j
 assert sum(exponents)%2==0 and all(p**a>=5 for a in exponents)
 assert j>2*T+4*m-1
 sign=[];W=[];ed=[]
 def add(s,w=None):v=len(sign);sign.append(s);W.append(s if w is None else w);return v
 b=[add(-1) for i in range(m+1)];c=[add(1) for i in range(m+1)]
 ed.extend(zip(b,c));B=set(b);C=set(c)
 A=2*m+1;P=T+r;X=P;Y=A
 W[b[0]]=-X-A;W[c[0]]=j-T;W[b[-1]]=X;W[c[-1]]=Y
 for i,a in enumerate(exponents):
  x=add(1,3);B.add(x);ed.extend([(b[i],x),(x,b[i+1])])
  beta=p**a-3;u=c[i]
  for l in range(1,beta):
   v=add((-1)**l,1);C.add(v);ed.append((u,v));u=v
  ed.append((u,c[i+1]))
 assert len(sign)==T+2 and sum(sign)==0 and sum(W)==j and sum(W[v] for v in B)==0
 assert max(Counter(v for e in ed for v in e).values())==3 if m>=2 else True
 assert all(sign[u]!=sign[v] for u,v in ed)
 assert all(abs(w-s)<j for w,s in zip(W,sign))
 deg=Counter(v for e in ed for v in e);assert all(w==s for i,(w,s) in enumerate(zip(W,sign)) if deg[i]==3)
 return sign,W,ed,B,C,b,c

def literal_partition_check(p,exps,j):
 # j need not be the square-root of the chromatic coefficient, for literal small cores.
 sign,W,ed,B,C,b,c=build(exps,p,j)
 n=len(sign);N=1<<n;adj=[0]*n
 for u,v in ed:adj[u]|=1<<v;adj[v]|=1<<u
 maskB=sum(1<<v for v in B);maskC=sum(1<<v for v in C)
 vals=[0]*N;connected=[False]*N
 for M in range(1,N):
  bit=M&-M;v=bit.bit_length()-1;vals[M]=vals[M-bit]+W[v]
  if vals[M]%j:continue
  reach=bit;todo=bit
  while todo:
   t=todo&-todo;todo-=t;x=t.bit_length()-1;new=adj[x]&M&~reach;reach|=new;todo|=new
  connected[M]=reach==M
 # Enumerate admissible connected-block partitions; exact uniqueness of one/two blocks.
 def rec(M):
  if not M:yield [];return
  bit=M&-M;rest=M-bit;q=rest
  while True:
   block=q|bit
   if connected[block]:
    for pp in rec(M^block):yield [block]+pp
   if not q:break
   q=(q-1)&rest
 got={tuple(sorted(x)) for x in rec(N-1)}
 assert got=={(N-1,),tuple(sorted((maskB,maskC)))}
 # Independent connected spanning subset coefficient, manageable tiny ladder.
 if len(ed)<=22:
  cc=Counter()
  for bits in range(1<<len(ed)):
   par=list(range(n))
   def root(x):
    while par[x]!=x:x=par[x]
    return x
   for i,(u,v) in enumerate(ed):
    if bits>>i&1:par[root(u)]=root(v)
   w=Counter()
   for v,x in enumerate(W):w[root(v)]+=x
   if all(x%j==0 for x in w.values()):cc[len(w)-1]+=(-1)**bits.bit_count()
  s=(-1)**(n-1);assert cc==Counter({0:s*prod(p**a for a in exps),1:-s})
 print('literal',p,exps,j,'n',n,'edges',len(ed),'partitions',len(got),flush=True)

def materialize(p,exps):
 sign,W,ed,B,C,b,c=build(exps,p);j=p**(sum(exps)//2)
 g=min(p**a+1 for a in exps);L=max(4,((g+3)//4)*2) # even >= g/2
 assert L%2==0 and 2*L>=g
 # Do not materialize huge graphs in the checker. For a small accepted case, build all attachments.
 ncore=len(sign);eta=[w-s for w,s in zip(W,sign)]
 assert sum(eta)==j
 assert sum(abs(e) for e in eta)==j+2*(sum(p**a-1 for a in exps)+3*len(exps)-1)
 if j>200: return ncore+(3*L-1)*sum(abs(e) for e in eta)
 # theta unit of desired imbalance +/-1, ports on both shores
 def unit(s):
  def v(s0):x=len(sign);sign.append(s0);return x
  a,b=v(-s),v(-s);ports={-1:[],1:[]}
  for _ in range(3):
   u=a
   for t in range(1,L):
    q=v(-s*((-1)**t));ports[sign[q]].append(q);ed.append((u,q));u=q
   ed.append((u,b))
  return ports
 for v,e in enumerate(eta):
  if not e:continue
  s=1 if e>0 else -1;root=v
  for _ in range(abs(e)):
   ports=unit(s);q=ports[-sign[root]].pop();ed.append((root,q));root=ports[sign[root]].pop()
 assert sum(sign)==j and len({tuple(sorted(x)) for x in ed})==len(ed)
 deg=Counter(v for e in ed for v in e);assert min(deg.values())==2 and max(deg.values())==3
 assert all(sign[u]!=sign[v] for u,v in ed)
 # bridge chain and connected core ensure connectivity; check literal BFS.
 adj=[[] for _ in sign]
 for u,v in ed:adj[u].append(v);adj[v].append(u)
 seen={0};todo=[0]
 while todo:
  for v in adj[todo.pop()]:
   if v not in seen:seen.add(v);todo.append(v)
 assert len(seen)==len(sign)
 print('materialized',p,exps,'j',j,'n',len(sign),'m',len(ed),'girth lower',g,flush=True)
 return len(sign)
if __name__=='__main__':
 literal_partition_check(5,[1,1],101)
 literal_partition_check(7,[1,1],101)
 literal_partition_check(5,[1,1,1,1],101)
 for p,k in [(3,4),(5,3),(7,3),(11,2),(3,6),(5,4),(7,3)]:
  exps=[2]*k if p==3 else [1]*(2*k)
  if (p,k) in [(3,6),(5,4),(7,3)]:exps=[(2*k+i)//3 for i in range(3)]
  print('params',p,k,exps,'order',materialize(p,exps),flush=True)
