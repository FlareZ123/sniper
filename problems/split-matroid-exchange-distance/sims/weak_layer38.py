"""Integral proportional layers and sharp half-cap routing.
Requires rank_two_exchange_director.py in the same directory.
All token labels globally distinct. Standard library only.
"""
from collections import defaultdict,deque,Counter
from itertools import combinations
from rank_two_exchange_director import sort_pairs
import random

class Flow:
 def __init__(self):self.g=[];self.d=[]
 def node(self):i=len(self.g);self.g.append([]);self.d.append(0);return i
 def edge(self,a,b,l,h):
  assert 0<=l<=h,(a,b,l,h)
  e=[b,len(self.g[b]),h-l];f=[a,len(self.g[a]),0];self.g[a].append(e);self.g[b].append(f);self.d[a]-=l;self.d[b]+=l;return e,l,h
 def maxflow(self,s,t):
  flow=0
  while True:
   p={s:None};Q=deque([s])
   while Q and t not in p:
    a=Q.popleft()
    for i,(b,j,c) in enumerate(self.g[a]):
     if c and b not in p:p[b]=(a,i);Q.append(b)
   if t not in p:return flow
   b=t;x=10**9
   while p[b]!=None:a,i=p[b];x=min(x,self.g[a][i][2]);b=a
   b=t
   while p[b]!=None:
    a,i=p[b];q,j,c=self.g[a][i];assert q==b;self.g[a][i][2]-=x;self.g[b][j][2]+=x;b=a
   flow+=x
 def feasible(self):
  s=self.node();t=self.node();tot=0
  for a,v in enumerate(self.d[:s]):
   if v>0:self.edge(s,a,0,v);tot+=v
   elif v<0:self.edge(a,t,0,-v)
  return self.maxflow(s,t)==tot


def layer(X,Y,C,U,s,V):
 """Return selected token set for s-row layer with caps V, rest caps U-V."""
 k=len(X);r=len(X[0]);f=Flow();src=f.node();snk=f.node();f.edge(snk,src,k*s,k*s)
 LR=[f.node() for _ in X];RR=[f.node() for _ in Y];L={};R={}
 for i in range(k):
  f.edge(src,LR[i],s,s);f.edge(RR[i],snk,s,s)
  for rows,dct,base,right in [(X,L,LR,False),(Y,R,RR,True)]:
   cnt=Counter(C[x] for x in rows[i])
   for c,n in cnt.items():
    z=f.node();dct[i,c]=z;low=max(0,n-(U[c]-V[c]));hi=min(n,V[c]);
    if low>hi:return None
    if right:f.edge(z,base[i],low,hi)
    else:f.edge(base[i],z,low,hi)
 pos={x:i for i,y in enumerate(Y) for x in y};ed={}
 for i,row in enumerate(X):
  for x in row:ed[x]=f.edge(L[i,C[x]],R[pos[x],C[x]],0,1)
 if not f.feasible():return None
 A={x for x,(e,l,h) in ed.items() if h-e[2]}
 for rows in (X,Y):
  for row in rows:
   a=set(row)&A;b=set(row)-A;assert len(a)==s and len(b)==r-s
   assert all(v<=V[c] for c,v in Counter(C[x] for x in a).items())
   assert all(v<=U[c]-V[c] for c,v in Counter(C[x] for x in b).items())
 return A

def random_case(r,k,U,rng):
 C=[]
 for i in range(k):
  p=Counter()
  for j in range(r):
   # Prefer saturated colours and generate random full feasible counts.
   c=rng.choice([c for c,u in enumerate(U) if p[c]<u]);p[c]+=1;C.append(c)
 X=[list(range(i*r,(i+1)*r)) for i in range(k)];Y=[x.copy() for x in X]
 for _ in range(k*r*5):
  i,j=rng.sample(range(k),2);a,b=rng.randrange(r),rng.randrange(r);u,v=Y[i][a],Y[j][b];c,d=C[u],C[v]
  if c==d or (sum(C[w]==d for w in Y[i])<U[d] and sum(C[w]==c for w in Y[j])<U[c]):Y[i][a],Y[j][b]=v,u
 return X,Y,C

def proportional_layers(X,Y,C,U,m):
    r=len(X[0]);assert r%m==0 and all(u%m==0 for u in U)
    s=r//m;V=[u//m for u in U];A=[set(x) for x in X];B=[set(y) for y in Y];layers=[]
    for t in range(m,0,-1):
        H=layer(A,B,C,[t*v for v in V],s,V);assert H is not None
        ax=[x&H for x in A];by=[y&H for y in B];layers.append((ax,by))
        A=[x-H for x in A];B=[y-H for y in B]
    assert not any(A) and not any(B)
    return layers


def half_cap_sort(X,Y,C,U):
    r=len(X[0]);k=len(X);assert r%2==0 and all(u in (r//2,r) for u in U)
    layers=proportional_layers(X,Y,C,U,r//2);B=[set(x) for x in X];moves=[]
    # Unconstrained rank-two colours become singleton parallel classes.
    D=[(0,c) if U[c]==r//2 else (1,x) for x,c in enumerate(C)]
    def ok(S):return len(S)==r and all(n<=U[c] for c,n in Counter(C[x] for x in S).items())
    assert all(map(ok,B))
    for A,T in layers:
        for i,a,j,b in sort_pairs(A,T,D):
            assert i!=j and a in B[i] and b in B[j] and a not in B[j] and b not in B[i]
            B[i].remove(a);B[i].add(b);B[j].remove(b);B[j].add(a);moves.append((i,a,j,b))
            assert ok(B[i]) and ok(B[j])
    assert B==list(map(set,Y)) and len(moves)<=r*(k-1)
    return moves


def obstruction():
    # Rank 5 caps (2,3,3). Two source rows have three b tokens each;
    # all six go to three target rows that each have three d and two b.
    # Every rank-three layer with caps (1,2,2) must take two b at each
    # of the two source rows, but at most one b at each of those targets.
    U=[2,3,3];C=[1,1,1,2,2,1,1,1,2,2,2,2,2,1,1,2,2,2,1,1,2,0,0,1,1]
    X=[list(range(i*5,(i+1)*5)) for i in range(5)]
    Y=[[0,1,3,4,8],[2,5,9,10,11],[6,7,12,15,16],[13,14,18,17,21],[19,23,24,20,22]]
    assert all(len(row)==5 and all(n<=U[c] for c,n in Counter(C[x] for x in row).items()) for row in X+Y)
    assert sorted(x for row in Y for x in row)==list(range(25))
    assert layer(X,Y,C,U,3,[1,2,2]) is None
    # Complementary rank-two layer is equally impossible.
    assert layer(X,Y,C,U,2,[1,1,1]) is None


def bidirectional_obstruction():
    # Explicit rank-three instance in which every isolated specified-row
    # correction costs four, in both endpoint directions (Theorem A).
    U=[1,2,2];C=[2,1,1,1,2,0,1,1,2,2,2,0,1,0,1,0,2,2]
    X=[[11,6,14],[1,15,3],[2,16,4],[17,7,0],[12,9,5],[10,13,8]]
    Y=[[16,4,15],[11,17,0],[10,7,13],[5,2,12],[8,1,3],[9,14,6]]
    for A,B in ((X,Y),(Y,X)):
        for i in range(6):
            T=set(B[i]);P=set(A[i])-T;d=len(P)
            F=[sum(C[x]==c for x in P)+sum(max(0,sum(C[x]==c or x in T for x in A[j])-u) for j in range(6) if j!=i) for c,u in enumerate(U)]
            assert max(d,max(F))==4


def run(n=3000):
    rng=random.Random(381432);maxratio=0;free=0;maxrank=0;maxk=0
    obstruction();bidirectional_obstruction()
    for t in range(n):
        m=rng.randint(1,8);k=rng.randint(2,12);q=rng.randint(2,7);r=2*m
        U=[m if rng.random()<0.8 else r for _ in range(q)]
        X,Y,C=random_case(r,k,U,rng);moves=half_cap_sort(X,Y,C,U)
        maxratio=max(maxratio,len(moves)/(r*(k-1)));free+=any(u==r for u in U);maxrank=max(maxrank,r);maxk=max(maxk,k)
    print('half-cap literal PASS',n,'free-colour',free,'max-rank',maxrank,'max-k',maxk,'max-ratio',maxratio,'two obstructions PASS',flush=True)
    # General proportional layer extraction, without a claim about rank-s paths.
    for t in range(n//2):
        m=rng.randint(2,5);s=rng.randint(2,6);k=rng.randint(2,9);q=rng.randint(2,6);V=[rng.randint(1,s) for _ in range(q)]
        while sum(V)<s:V[rng.randrange(q)]=s
        U=[m*v for v in V];X,Y,C=random_case(m*s,k,U,rng);proportional_layers(X,Y,C,U,m)
    print('general proportional extraction PASS',n//2,flush=True)

if __name__=='__main__':run()
