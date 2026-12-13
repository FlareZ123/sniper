"""Literal residual classification and protected cube certificates; stdlib only."""
from itertools import combinations, permutations,product
from collections import Counter
from math import factorial
from weightedfiber26 import bit,pairs,adj,admissible,P,BULL

# Template 8: labels 0,1 single; template 9: labels 5,8 single.
E8=[(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(2,3),(2,5),(3,4),(6,8),(7,9),(8,9)]
D8=[2,3,4,5,6,7,8,9]
E9=[(0,2),(0,5),(0,9),(1,3),(1,7),(1,8),(2,5),(2,6),(3,4),(3,8),(4,6),(4,8),(4,9),(5,6),(5,9),(6,7),(7,8),(7,9)]
D9=[0,1,2,3,4,6,7,9]
F9=(5,8)

def graph(edges):return sum(bit(a,b) for a,b in edges)
T8=graph(E8);T9=graph(E9)

def expand(g,col):
 n=len(col);h=g
 for i,c in enumerate(col):
  for j in range(8):
   if c==1 or (c==0 and j<4):h|=bit(i,n+j)
 for a,b in [(0,2),(1,3),(2,3)]:
  for i,j in product(range(2),repeat=2):h|=bit(n+2*a+i,n+2*b+j)
 return h

def twin_quotient(g,n):
 todo=set(range(n));bags=[]
 while todo:
  v=min(todo);same=[u for u in sorted(todo) if all(adj(g,u,x)==adj(g,v,x) for x in range(n) if x not in (u,v))]
  bags.append(same);todo.difference_update(same)
 assert all(len(s) in (1,2) for s in bags)
 for a,b in combinations(bags,2):assert len({adj(g,u,v) for u,v in product(a,b)})==1
 q=graph((i,j) for i,j in pairs(len(bags)) if adj(g,bags[i][0],bags[j][0]))
 return q,bags

def isomorphisms(g,w,h,ds):
 n=len(w);assert n==10
 S=[i for i in range(n) if w[i]==1];D=[i for i in range(n) if w[i]==2];ss=sorted(set(range(n))-set(ds))
 # Restrict to weighted degrees to accelerate, then recursively respect all assigned pair bits.
 a=[sum(adj(g,i,j) for j in range(n)) for i in range(n)];b=[sum(adj(h,i,j) for j in range(n)) for i in range(n)]
 cand=[[j for j in range(n) if (j in ds)==(w[i]==2) and a[i]==b[j]] for i in range(n)]
 order=sorted(range(n),key=lambda i:len(cand[i]));p=[-1]*n;used=set()
 def rec(k):
  if k==n:yield tuple(p);return
  i=order[k]
  for j in cand[i]:
   if j in used or any(adj(g,i,x)!=adj(h,j,p[x]) for x in order[:k]):continue
   p[i]=j;used.add(j);yield from rec(k+1);used.remove(j);p[i]=-1
 yield from rec(0)

def classify(g):
 q,b=twin_quotient(g,18);w=[len(s) for s in b];assert sorted(w)==[1,1]+[2]*8
 for name,t,ds in [(8,T8,D8),(9,T9,D9)]:
  for free in range(2 if name==9 else 1):
   h=t|(bit(*F9) if free else 0)
   for comp in [0,1]:
    z=q^(((1<<45)-1) if comp else 0)
    p=next(isomorphisms(z,w,h,ds),None)
    if p is not None:return name,free,comp,p
 raise AssertionError('unclassified residual')

def bullfree(g,n):
 for ss in combinations(range(n),5):
  mask=sum(1<<k for k,(i,j) in enumerate(P) if adj(g,ss[i],ss[j]))
  if mask in BULL:return False
 return True

def cube(t,ds,extra):
 bags=[];n=0
 for i in range(10):
  k=2 if i in ds else 1;bags.append(list(range(n,n+k)));n+=k
 assert n==18
 G=graph((u,v) for i,j in pairs(10) if adj(t,i,j) for u,v in product(bags[i],bags[j]))
 free=[tuple(bags[i]) for i in ds]
 if extra:free.append((bags[extra[0]][0],bags[extra[1]][0]))
 m=len(free);num=1<<m;universe=(1<<num)-1;freei={frozenset(s):i for i,s in enumerate(free)}
 assert bullfree(t,10)
 if extra:assert bullfree(t|bit(*extra),10)
 # Certify each protected pair with a union of local witnesses covering all free assignments.
 wcount=0
 for u,v in pairs(18):
  if frozenset((u,v)) in freei:continue
  blocked=0;ws=0
  for rem in combinations([i for i in range(18) if i not in (u,v)],3):
   S=sorted((u,v)+rem);p0=0;var=[]
   for k,(i,j) in enumerate(P):
    x,y=S[i],S[j];key=frozenset((x,y))
    if key in freei:var.append((k,freei[key]))
    elif adj(G,x,y)^(key==frozenset((u,v))):p0|=1<<k
   for values in product([0,1],repeat=len(var)):
    pat=p0|sum((1<<idx)*a for (idx,k),a in zip(var,values))
    if pat not in BULL:continue
    cover=sum(1<<a for a in range(num) if all((a>>k&1)==b for (idx,k),b in zip(var,values)))
    if cover&~blocked:ws+=1;blocked|=cover
   if blocked==universe:break
  assert blocked==universe,(u,v,'unprotected')
  wcount+=ws
 return m,153-m,wcount

if __name__=='__main__':
 import sys
 counts=Counter()
 for line in open(sys.argv[1] if len(sys.argv)>1 else 'type0fiber10.out'):
  if not line.startswith('UNREACHED'):continue
  _,c,g=line.split();c=tuple(map(int,c.split(',')));g=int(g);col=[i for i in range(3) for j in range(c[i])]
  assert admissible(g,col)
  name,free,comp,p=classify(expand(g,col));counts[c,name,free,comp]+=1
  print('RESIDUAL',c,g,'Q',name,'extra',free,'complement',comp,'map',p)
 assert sum(counts.values())==30
 assert counts[((1,1,8),8,0,0)]==10
 assert counts[((4,1,5),9,0,0)]==10 and counts[((4,1,5),9,1,0)]==10
 print('COUNTS',counts)
 for name,t,ds,extra in [(8,T8,D8,None),(9,T9,D9,F9)]:
  m,protected,wcount=cube(t,ds,extra)
  aut=list(isomorphisms(t,[2 if i in ds else 1 for i in range(10)],t,ds));assert len(aut)==8
  assert not list(isomorphisms(t,[2 if i in ds else 1 for i in range(10)],((1<<45)-1)^t,ds))
  print('Q',name,'free',m,'protected',protected,'witnesses',wcount,'aut',len(aut),'labeled components per orientation',factorial(18)//(len(aut)*2**8))
 print('TOTAL COMPONENTS',1+4*factorial(18)//(8*2**8))
