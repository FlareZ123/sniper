"""Finite saturation at degree-six neighbors of a plain C6 center.
Each low link vertex supplies two edge-representative slots and a middle
slot, exactly covered by outside masks. Other vertices see only highs.
No bound on the number of such other vertices is imposed.
"""
from itertools import combinations
from collections import defaultdict,Counter
from fractions import Fraction
import argparse

L=[(1<<((i-1)%6))|(1<<((i+1)%6)) for i in range(6)]
E=[(i,(i+1)%6) for i in range(6)]
IND=[any(not(L[a]>>b&1) for a,b in combinations([i for i in range(6) if m>>i&1],2)) for m in range(64)]
ED=[any(m>>a&1 and m>>b&1 for a,b in E) for m in range(64)]
def bits(s):
 while s:
  x=s&-s;s^=x;yield x.bit_length()-1

def forest(a,S):
 while S:
  r=S&-S;C=r;fr=r;ec=0
  while fr:
   x=fr&-fr;fr^=x;i=x.bit_length()-1;w=a[i]&S;ec+=w.bit_count();u=w&~C;C|=u;fr|=u
  if ec!=2*(C.bit_count()-1):return False
  S&=~C
 return True

def rank_ok(a):
 # Exact rational elimination of triangle boundaries, after leaf peeling.
 T=[];rows=defaultdict(list)
 for i in range(len(a)):
  for j in bits(a[i]&((1<<i)-1)):
   for k in bits(a[i]&a[j]&((1<<j)-1)):
    t=((j,i),(k,j),(k,i));idx=len(T);T.append(t)
    for e in t:rows[e].append(idx)
 from collections import deque
 cnt={e:len(z) for e,z in rows.items()};live=[True]*len(T);Q=deque(e for e,z in cnt.items() if z==1)
 while Q:
  e=Q.popleft()
  if cnt[e]!=1:continue
  j=next(j for j in rows[e] if live[j]);live[j]=False
  for f in T[j]:
   cnt[f]-=1
   if cnt[f]==1:Q.append(f)
 piv={}
 for j,t in enumerate(T):
  if not live[j]:continue
  x={t[0]:Fraction(1),t[1]:Fraction(1),t[2]:Fraction(-1)}
  while x:
   e=min(x);c=x[e]
   if e not in piv:
    piv[e]={f:z/c for f,z in x.items()};break
   for f,z in piv[e].items():
    z=x.get(f,0)-c*z
    if z:x[f]=z
    else:x.pop(f,None)
  else:return False
 return True

def valid(a):
 for i in range(len(a)):
  for j in range(i):
   C=a[i]&a[j]
   if a[i]>>j&1:
    if any(a[k]&C for k in bits(C)):return False
   elif not forest(a,C):return False
 return rank_ok(a)

def exact_covers(low):
 roles=0
 for i in bits(low):roles|=1<<i|1<<((i-1)%6)|1<<(6+i)
 items=[]
 for m in range(1,63):
  if not m&low:continue
  r=0;ok=True
  for i in bits(m&low):
   left=m>>((i-1)%6)&1;right=m>>((i+1)%6)&1
   if left and right:ok=False;break
   r|=1<<((i-1)%6) if left else 1<<i if right else 1<<(6+i)
  if ok:items.append((m,r))
 by={i:[(m,r) for m,r in items if r>>i&1] for i in bits(roles)}
 def rec(R,ss):
  if not R:yield tuple(sorted(ss));return
  a=min(bits(R),key=lambda i:sum(r&R==r for m,r in by[i]))
  for m,r in by[a]:
   if r&R==r:yield from rec(R^r,ss+[m])
 yield from rec(roles,[])

def graph(low,ss):
 n=7+len(ss);a=[0]*n;b=[0]*n
 def edge(g,i,j):g[i]|=1<<j;g[j]|=1<<i
 for i,j in E:edge(a,i,j)
 for i in range(6):edge(a,6,i)
 for i,s in enumerate(ss,7):
  for j in bits(s):edge(a,i,j)
 for i,s in enumerate(ss,7):
  for j,t in enumerate(ss[:i-7],7):
   if not IND[s&t]:edge(a,i,j)
 for i in bits(low):
  V=[j for j,s in enumerate(ss,7) if s>>i&1]
  if len(V)!=3:raise AssertionError(('not saturated',low,ss,i,V))
  x=next(j for j in V if ss[j-7]>>((i-1)%6)&1);z=next(j for j in V if ss[j-7]>>((i+1)%6)&1);y=next(j for j in V if j not in (x,z))
  edge(a,x,y);edge(a,y,z)
  # endpoints not adjacent, due C6 link at low color i.
  if a[x]>>z&1:return None,None
 b=a.copy()
 for i,s in enumerate(ss,7):
  for j,t in enumerate(ss[:i-7],7):
   if ED[s&t]:
    if a[i]>>j&1:return None,None
    continue
   if any(s>>k&1 and t>>k&1 and (s&L[k]) and (t&L[k]) for k in bits(low)):
    # Both are edge representatives at low k; distinct => path endpoints.
    if a[i]>>j&1:return None,None
    continue
   if not(b[i]>>j&1):edge(b,i,j)
 return a,b

def prune(low,ss,a,b):
 n=len(a);high=63^low
 unknown=[m for m in range(63) if m&~high==0]
 def edge(g,i,j):g[i]|=1<<j;g[j]|=1<<i
 def ext_graph(m):
  q=a+[0];i=n
  for k in bits(m):edge(q,i,k)
  for j,s in enumerate(ss,7):
   if not IND[m&s]:edge(q,i,j)
  return q
 if not valid(a):return 'rank'
 # A new pure-high vertex is possible only if its forced edges can coexist.
 unknown=[m for m in unknown if valid(ext_graph(m))]
 # Eliminate every impossible optional edge between known vertices, and
 # impossible adjacency of one pure-high candidate with a known vertex.
 for i in range(7,n):
  for j in list(bits(b[i]&~a[i]&((1<<i)-1))):
   q=a.copy();edge(q,i,j)
   if not valid(q):b[i]&=~(1<<j);b[j]&=~(1<<i)
 U={}
 for m in unknown:
  q=ext_graph(m);u=m
  for i,s in enumerate(ss,7):
   if ED[m&s]:continue
   if q[n]>>i&1:u|=1<<i;continue
   q1=q.copy();edge(q1,i,n)
   if valid(q1):u|=1<<i
  U[m]=u
 def possible_pair(C,types):
  # Need a nonadjacent pair of possible witnesses; known required edges
  # and pure-mask force rules give a sound optimistic test.
  for i in bits(C):
   if C&~((1<<(i+1))-1)&~a[i]:return True
   if any(i==6 or (i<6 and not(m>>i&1)) or (i>=7 and IND[m&ss[i-7]]) for m in types):return True
  for i,m in enumerate(types):
   if IND[m]:return True # arbitrarily many independent same-type vertices
   if any(IND[m&t] for t in types[i+1:]):return True
  return False
 # Propagate impossible known edges and pure-high candidates using all
 # fixed edge-codegree and forced-independent-triple obligations.
 changed=True
 while changed:
  changed=False
  for i in range(n):
   for j in list(bits(b[i]&((1<<i)-1))):
    C=b[i]&b[j];types=[m for m,u in U.items() if u>>i&1 and u>>j&1]
    if not possible_pair(C,types):
     if a[i]>>j&1:return 'edge witness'
     b[i]&=~(1<<j);b[j]&=~(1<<i);changed=True
  for m,u in list(U.items()):
   # Every pure-high vertex must have degree>=6, with arbitrary possible
   # multiplicity for high-pair types and at most 3 per empty/1-mask type.
   # No upper bound used for any type: safe relaxation.
   neighbors=[t for t in U if not ED[m&t] and (m!=t or m.bit_count()<2)]
   if not neighbors and u.bit_count()<6:del U[m];changed=True
  # If only known vertices can supply a deficient degree, reject.
  for i in range(n):
   if i==6 or (i<6 and low>>i&1):continue
   if b[i].bit_count()<6 and not any(u>>i&1 for u in U.values()):return 'degree'
  for i,j,k in combinations(range(n),3):
   if (b[i]>>j&1) or (b[i]>>k&1) or (b[j]>>k&1):continue
   C=b[i]&b[j]&b[k];types=[m for m,u in U.items() if u>>i&1 and u>>j&1 and u>>k&1]
   if not possible_pair(C,types):return 'I3 witness'
 return 'OPEN'

def run(low):
 counts=Counter();opened=[]
 for ss in exact_covers(low):
  counts['covers']+=1;a,b=graph(low,ss)
  if a is None:counts['path/force']+=1;continue
  z=prune(low,ss,a,b);counts[z]+=1
  if z=='OPEN':opened.append(ss)
 return counts,opened
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--low',type=lambda s:int(s,0),nargs='*',default=[63,62,60,58,54]);a=p.parse_args()
 for low in a.low:
  c,O=run(low);print('low',low,'counts',dict(c),'OPEN masks',O[:10],flush=True)
