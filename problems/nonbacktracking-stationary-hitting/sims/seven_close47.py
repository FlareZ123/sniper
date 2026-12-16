"""Exact final degree-seven local closure; Python 3, NetworkX and SymPy.
Run next to seven_reduction47.py. All bounds and inversions are rational.
"""
from seven_reduction47 import *
import seven_reduction47 as core
import networkx as nx
from sympy import Rational, zeros
from collections import defaultdict
E=E+(F(0),)*2
core.E=E

# Strengthened leaf bound via Foster's sum of all expected tree degrees.
def leafbound(s,k,U,weights):
 data=[]
 for b in range(min(k,5)+1):
  d=7-b;mu=F(d*(d+5),7*d-1);M=d*U
  if M<mu:data.append(None);continue
  f=lambda x:((d-x)/(d-1))**(d-1)*weights(d)
  slope=(f(mu)-f(M))/(M-mu) if M>mu else F(0)
  data.append((mu,f(mu),slope))
 a=min(x[2] for x in data if x is not None)
 v=[None if x is None else x[1]+a*x[0] for x in data]
 dp=[None]*(k+1);dp[0]=F(0)
 for _ in range(s):dp=[max((dp[h-b]+v[b] for b in range(min(len(v)-1,h)+1) if dp[h-b] is not None and v[b] is not None),default=None) for h in range(k+1)]
 assert dp[k] is not None
 return dp[k]-a*2*(s-1)
def forestbase(s,k,B):
 return base(s,k,B)+leafbound(s,k,cap(s,k),lambda d:F(2,d)-F(2,B+d%2))
def direct(s,k):
 b=min(z for z in range(2,7*s+1) if any(2<=t<=s-2 for t,j in cuts(s,k,z)))
 U=cap(s,k);w=lambda d:max(F(0),F(2,d)-F(2,b))
 return chord(s,k,U)+F(2*(s-1),b)+leafbound(s,k,U,w)

# Keep the entire cut-count profile, with independently valid cumulative caps.
@lru_cache(None)
def profiles(s,k,n):
 cc=tuple(int(tree(s,k,(F(1),)*i,True)[1]) for i in range(1,n+1))
 den=lcm(*[(e/2).denominator for e in E[:n]])
 sh=[[x for x in cuts(s,k,p) if 2<=x[0]<=s-2] for p in range(2,n+2)];sets=[set(x) for x in sh]
 cp=[min((t+2*j for t,j in x),default=1000000) for x in sh];cz=[min((t for t,j in x),default=1000000) for x in sh]
 Z=(0,)*n
 def ok(v):
  x=0
  for a,b in zip(v,cc):
   x+=a
   if x>b:return False
  return True
 def counts(R,Q,i=0):
  if i==n:yield ();return
  for x in range(min(R//cz[i],Q//cp[i],cc[i])+1):
   for tail in counts(R-cz[i]*x,Q-cp[i]*x,i+1):yield (x,)+tail
 typed=[[] for _ in range(n+1)]
 for t in range(1,s):
  for j in range(max(0,k-5*(s-t)),min(k,5*t)+1):
   for a in counts(s-t,s-t+2*(k-j)):
    if not ok(a):continue
    res=reserve(t,j,a)
    if res is None:continue
    if sum(a)==1 and (t,j) not in sets[next(i for i,x in enumerate(a) if x)]:continue
    for p in range(n+1):
     if p and not a[p-1]:continue
     ch=tuple(x-int(i==p-1) for i,x in enumerate(a));v=tuple(int(i==p-1) for i in range(n))
     typed[p].append((t,j,ch,v,int(den*res)))
 def merge(ans,x,y):
  for c,v in x.items():
   for d,w in y.items():
    z=tuple(a+b for a,b in zip(c,d))
    if not ok(z):continue
    q=v+w
    if z not in ans or q<ans[z]:ans[z]=q
 @lru_cache(None)
 def node(S,K,p):
  if p and (S,K) not in sets[p-1]:return {}
  ans={}
  for t,j,ch,v,w in typed[p]:
   if t>S or j>K:continue
   merge(ans,forest(S-t,K-j,ch),{v:w})
  return ans
 @lru_cache(None)
 def forest(S,K,ch):
  if S<0 or K<0 or K>5*S or sum(a*b for a,b in zip(ch,cp))>S+2*K or sum(a*b for a,b in zip(ch,cz))>S:return {}
  r=sum(ch)
  if not r:return {Z:0} if S==K==0 else {}
  p=next(i for i,x in enumerate(ch) if x)
  if r==1:return node(S,K,p+1)
  nc=tuple(x-int(i==p) for i,x in enumerate(ch));ans={}
  for t,j in sh[p]:
   if t>S-r+1 or j>K:continue
   x=node(t,j,p+1)
   if x:merge(ans,x,forest(S-t,K-j,nc))
  return ans
 ans=node(s,k,0);ans[Z]=0
 return {a:F(x,den) for a,x in ans.items()},cc

def countbound(s,k,B):
 u=cap(s,k);w=W(B,B-1);b=forestbase(s,k,B);pp,cc=profiles(s,k,B-2)
 ub=chord(s,k,F(1))+b+max(sum(a*b for a,b in zip(v,w))-r for v,r in pp.items())
 for U in [F(1),u]:
  lam=seriesmax(s,k,U)+F(1,3)-F(2,B);ww=(lam,)+w[1:];ub=min(ub,chord(s,k,U)+b+max(sum(a*b for a,b in zip(v,ww)) for v in pp))
 return ub,len(pp),cc

# All series-decomposition configurations for s=24,25,26 and k<=2.
def rup(t,j,p):
 D=j+2*p
 return min(F(t-1,3),F(2,16-t-D)) if 16-t-D>0 else F(t-1,3)
def ecap(t,j,p,U):
 D=j+2*p;h=min(t-1,3*((t+D+2)//8)-1)
 return min(U,F(h,h+1),rup(t,j,p))
def parts(s,k,num):
 if num==0:
  if s==k==0:yield ()
  return
 for t in range(8,s-8*(num-1)+1):
  for j in range(k+1):
   if (t-j)%2:continue
   for tail in parts(s-t,k-j,num-1):yield ((t,j),)+tail

def class_net(l,rs,U,alpha):
 lo=max(F(l)/(l+sum(rs)),l*(1-U));hi=F(7,9)
 assert lo<=hi
 net=lambda x:(F(3,4)-alpha)*(l-1)*x-(F(3,4)-x/l)*(x-(1-U)*l)
 return max(net(lo),net(hi))
def reserve_piece(t,j,p,U,virtual_probs):
 X=F(t+j+2*p-8,8)-sum(virtual_probs)
 return (U-ecap(t,j,p,U))*max(F(0),X)
def one_class(seq,U,alpha):
 l=len(seq);rs=[rup(t,j,1) for t,j in seq]
 res=sum(reserve_piece(t,j,1,U,[r/(l+r+(l-1)*F(2,7))]) for (t,j),r in zip(seq,rs))
 return class_net(l,rs,U,alpha)-res

def chain(seq,U,alpha):
 (t,j),(a,b),(v,h)=seq
 rs=[rup(t,j,1),rup(a,b,2),rup(v,h,1)]
 ps=[r/(2+r+F(2,7)) for r in rs]
 res=reserve_piece(t,j,1,U,[ps[0]])+reserve_piece(a,b,2,U,[ps[1],ps[1]])+reserve_piece(v,h,1,U,[ps[2]])
 return class_net(2,rs[:2],U,alpha)+class_net(2,rs[1:],U,alpha)-res

def classbound(s,k):
 pp,cc=profiles(s,k,6);u=cap(s,k);w=W(8,7);B=forestbase(s,k,8)
 assert cc[0]==2
 g=[max(sum(a*b for a,b in zip(v[1:],w[1:])) for v in pp if v[0]==q) for q in range(3)]
 alpha=min(g[0]-g[1],(g[0]-g[2])/2);assert alpha==F(13,28)
 result=[chord(s,k,u)+B+g[0]];nums=[]
 for typ in (2,3,4):
  seqs=list(parts(s,k,2 if typ==2 else 3));nums.append(len(seqs))
  result.append(max(min(chord(s,k,U)+B+g[0]+(chain if typ==4 else one_class)(seq,U,alpha) for U in [F(1),u]) for seq in seqs))
 return result,nums,g

# Complete complement census for the only remaining small graphs.
def partitions(n,k,maxb=5):
 if n==0:
  if k==0:yield ()
  return
 for b in range(min(maxb,k),-1,-1):
  if k-b>(n-1)*b:continue
  for x in partitions(n-1,k-b,b):yield (b,)+x

def deg_graphs(deg):
 n=len(deg);adj=[set() for _ in range(n)];r=list(deg)
 def rec(i):
  if i==n:
   assert all(x==0 for x in r)
   yield nx.Graph([(a,b) for a in range(n) for b in adj[a] if a<b]);return
  d=r[i];v=[x for x in range(i+1,n) if r[x]>0]
  if d>len(v):return
  groups=defaultdict(list)
  for x in v:groups[r[x],tuple(sorted(adj[x]))].append(x)
  groups=list(groups.values())
  def picks(j,d):
   if j==len(groups):
    if d==0:yield []
    return
   for c in range(min(len(groups[j]),d)+1):
    for tail in picks(j+1,d-c):yield groups[j][:c]+tail
  for nei in picks(0,d):
   r[i]=0
   for x in nei:r[x]-=1;adj[x].add(i);adj[i].add(x)
   if nx.is_graphical(r[i+1:]):yield from rec(i+1)
   for x in nei:r[x]+=1;adj[x].remove(i);adj[i].remove(x)
   r[i]=d
 yield from rec(0)
def graphs(s,k):
 seen=defaultdict(list)
 for bs in partitions(s,k):
  ds=[s-8+b for b in bs]
  if min(ds)<0 or not nx.is_graphical(ds):continue
  for G in deg_graphs(ds):
   G.add_nodes_from(range(s));H=nx.complement(G)
   if not nx.is_biconnected(H):continue
   h=nx.weisfeiler_lehman_graph_hash(H)
   if any(nx.is_isomorphic(H,J) for J in seen[h]):continue
   seen[h].append(H);yield H

def inverse(G,ground,mod=False):
 vs=[v for v in range(len(G)) if v!=ground];i={v:j for j,v in enumerate(vs)};M=zeros(len(vs))
 for u,v in G.edges:
  c=Rational(5,6) if mod and ground in (u,v) else Rational(1)
  if u!=ground:M[i[u],i[u]]+=c
  if v!=ground:M[i[v],i[v]]+=c
  if u!=ground and v!=ground:M[i[u],i[v]]-=c;M[i[v],i[u]]-=c
 return M.inv(),i

def j0(G):
 m,i=inverse(G,0)
 r=[F(0) if u==0 else F(m[i[u],i[u]]) for u in range(len(G))]
 def w(u,v):return r[u]+r[v]-(2*F(m[i[u],i[v]]) if u and v else 0)
 return sum((w(u,v)**2+(r[u]-r[v])**2)/2 for u,v in G.edges)
def js(G):
 out=[F(0)]*len(G)
 for v in G:
  b,i=inverse(G,v);m,_=inverse(G,v,True)
  for a in i:out[a]+=sum(F(b[i[u],i[a]])*F(m[i[u],i[a]])*F(5,6) for u in G[v])
 return out

def lower_milli(x):return x.numerator*1000//x.denominator

def run():
 for s,k in [(10,2),(11,1)]:
  gap=3*(A(s,k)-EPS*s)-direct(s,k);assert gap>0
  print('direct',s,k,'margin>=',lower_milli(gap),'/1000')
 for s,k,B in [(18,2,8),(19,1,8),(20,2,8),(21,1,10),(22,2,8),(22,4,8)]:
  ub,n,cc=countbound(s,k,B);gap=3*(A(s,k)-EPS*s)-ub;assert gap>0
  print('counts',s,k,B,n,cc,'margin>=',lower_milli(gap),'/1000')
 for s,k in [(24,2),(25,1),(26,2)]:
  vals,nums,g=classbound(s,k);gaps=[3*(A(s,k)-EPS*s)-x for x in vals];assert min(gaps)>0
  print('classes',s,k,nums,'g',g,'margins>=',list(map(lower_milli,gaps)),'/1000')
 for s,k in [(8,2),(9,1),(9,5)]:
  Gs=list(graphs(s,k));assert len(Gs)==(33 if k==5 else 1)
  if (s,k)==(8,2):
   v=js(Gs[0]);assert max(v)==F(1271,1128) and min(v)==F(8873,7896) and max(v)<=A(s,k)-EPS*s
   print('small',s,k,len(Gs),'max J',max(v),'min J',min(v))
  elif (s,k)==(9,1):
   G=Gs[0];v=js(G);a=next(x for x in G if G.degree(x)==6)
   assert v[a]==A(s,k)==F(224317,179352) and max(v)-A(s,k)==F(1,329)
   print('cap',v[a],'nonport upper excess',max(v)-A(s,k))
  else:
   ub=max(map(j0,Gs));assert ub<=A(s,k)-EPS*s
   print('small',s,k,len(Gs),'max J0',ub)
 assert C+5*L==F(6,7)
 print('All 14 profiles closed; the unique nine-vertex cap has entrance equality. PASS')
if __name__=='__main__':run()
