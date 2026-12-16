"""Explicit four-endpoint construction for H(n,b), no solver required.

Bounds: n=1 mod 4, even b>=4: 2*b*b+5; odd b>=5: 4*b*b-4*b+5.
For odd b>=5, all odd n>=4*b*b-2*b+3 also work.
"""
from collections import defaultdict

def construct(n,b):
 D=b-1;m=(n-1)//2
 assert b>=4 and n%2==1 and ((n%4==1 and n>=(4*b*b-4*b+5 if b%2 else 2*b*b+5)) or (b%2 and n>=4*b*b-2*b+3))
 U=lambda i:(-i)%n;V=lambda i:i+1
 E=set()
 def add(a,b):
  assert a!=b
  e=tuple(sorted((a,b)));assert e not in E
  E.add(e)
 for i in range(D):add(U(i),V(i))
 for i in range(1,D-1):add(V(i),U(i+1))
 add(V(0),V(D-1));add(U(0),V(D));add(U(1),V(D+1))
 active={D,D+1};p=0;idx=D
 rem=m-4*D-2
 if D%2==0 and m%2==0:
  N=rem//2;r=N%D;t=2*r;q=(N-r*(D+1))//D
 elif D%2:
  N=rem//2;h=(D+1)//2;t=(N*pow(h,-1,D))%D;q=(N-t*h)//D
 else:
  t=(rem*pow(D+1,-1,2*D))%(2*D);q=(rem-t*(D+1))//(2*D)
 assert q>=0 and t*(D+1)+q*2*D==rem
 def process(a):
  nonlocal idx,p
  i=idx;L=int(i in active)
  if L:active.remove(i)
  l=2-p-a;np=2-L-a
  assert l in (0,1) and np in (0,1)
  if a:add(U(i),V(i))
  if l:add(U(i),V(i+D));active.add(i+D)
  if np:add(V(i),U(i+1))
  p=np;idx+=1
 for _ in range(t):
  for j in range(D+1):process(1)
  assert p==0 and active=={idx,idx+1}
 for j in range(D):process(1)
 for _ in range(q):
  for j in range(2*D):process(0 if j%D in (0,1,2) else 1)
 for j in range(D):process(0 if j in (0,1,2) else 1)
 process(0);process(1)
 assert idx==m-D and p==0 and active=={idx,idx+D-2}
 for j in range(D):
  add(U(idx+j),V(idx+j))
  if j not in (0,D-2):add(V(idx+j),U(idx+j+1))
 add(U(idx),U(m));add(U(idx+1),U(m-1))
 assert len(E)==n
 adj=defaultdict(list)
 for x,y in E:
  assert (x+y)%n in (0,1,b),(n,b,x,y)
  adj[x].append(y);adj[y].append(x)
 assert len(adj)==n and all(len(a)==2 for a in adj.values())
 path=[0];prev=None;cur=0
 while True:
  nxt=next(x for x in adj[cur] if x!=prev)
  if nxt==0:break
  path.append(nxt);prev,cur=cur,nxt
  assert len(path)<=n
 assert len(path)==n,(n,b,len(path))
 return path

if __name__=='__main__':
 tests=0
 for b in range(4,36):
  N=4*b*b-4*b+5 if b%2 else 2*b*b+5
  for n in range(N,N+8*b,4):construct(n,b);tests+=1
  if b%2:
   N=4*b*b-2*b+3
   for n in range(N+2,N+2+8*b,4):construct(n,b);tests+=1
 print('PASS',tests,'direct spanning cycle constructions')
