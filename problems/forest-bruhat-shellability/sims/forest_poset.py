"""Exact forest Bruhat covers using the trimming identities, plus direct polynomial check.
F is a tuple of full binary trees, leaves (). Include all isolated leaves in a finite window.
"""
from functools import lru_cache as cache
from itertools import product
import sys
L=()
@cache(None)
def size(T):return 1 if not T else size(T[0])+size(T[1])
@cache(None)
def rank(F):return sum(size(T)-1 for T in F)
@cache(None)
def supp(F):
 s=0;z=0
 for T in F:
  m=size(T);z|=((1<<(m-1))-1)<<s;s+=m
 return z
@cache(None)
def cherries_tree(T):
 if not T:return ()
 a,b=T
 if not a and not b:return (1,)
 return cherries_tree(a)+tuple(size(a)+j for j in cherries_tree(b))
@cache(None)
def cherries(F):
 out=[];s=0
 for T in F:out.extend(s+j for j in cherries_tree(T));s+=size(T)
 return tuple(out)
@cache(None)
def trtree(T,j):
 if T==(L,L):assert j==1;return L
 a,b=T;m=size(a)
 if j<m:return (trtree(a,j),b)
 assert j>m
 return (a,trtree(b,j-m))
@cache(None)
def trim(F,j):
 for i,T in enumerate(F):
  m=size(T)
  if j<m:return F[:i]+(trtree(T,j),)+F[i+1:]
  j-=m
 raise ValueError('not a cherry')
@cache(None)
def sptree(T,j):
 if not T:assert j==1;return (L,L)
 a,b=T;m=size(a)
 if j<=m:return (sptree(a,j),b)
 return (a,sptree(b,j-m))
@cache(None)
def split(F,j):
 for i,T in enumerate(F):
  m=size(T)
  if j<=m:return F[:i]+(sptree(T,j),)+F[i+1:]
  j-=m
 raise ValueError('bad leaf')
@cache(None)
def lifts(F,i):
 if rank(F)==0:return frozenset({F+(L,)})
 j=cherries(F)[0];H=trim(F,j)
 if j<i-1:return frozenset(split(E,j) for E in lifts(H,i-1))
 if j>i-1:return frozenset(split(E,j+1) for E in lifts(H,i))
 return frozenset({split(E,j) for E in lifts(H,j+1)}|{split(E,j+1) for E in lifts(H,j)})
@cache(None)
def covers_at(F,j):
 H=trim(F,j)
 return frozenset({split(E,j) for E in covers(H)}|set(lifts(H,j)))
@cache(None)
def covers(F):
 if rank(F)==0:return frozenset()
 return covers_at(F,cherries(F)[0])
@cache(None)
def down(F):
 z={F}
 for G in covers(F):z.update(down(G))
 return frozenset(z)
@cache(None)
def trees(m):
 if m==1:return (L,)
 return tuple((a,b) for i in range(1,m) for a,b in product(trees(i),trees(m-i)))
@cache(None)
def forests(m):
 if not m:return ((),)
 return tuple((a,)+b for i in range(1,m+1) for a,b in product(trees(i),forests(m-i)))
def code(F):
 n=sum(map(size,F));c=[0]*n
 def walk(T,i):
  if T:c[i]+=1;walk(T[0],i);walk(T[1],i+size(T[0]))
 i=0
 for T in F:walk(T,i);i+=size(T)
 return tuple(c)
def iszig(T):return not T or ((not T[0] or not T[1]) and iszig(T[0]) and iszig(T[1]))
@cache(None)
def zigs(m):
 if m==1:return (L,)
 if m==2:return ((L,L),)
 return tuple((L,T) for T in zigs(m-1))+tuple((T,L) for T in zigs(m-1))
def fromcode(c):
 out=[]
 for x in reversed(c):
  T=L
  for _ in range(x):
   if not out:out.append(L)
   T=(T,out.pop())
  out.append(T)
 return tuple(reversed(out))
@cache(None)
def poly_tree(T,start,lo=1):
 if not T:return {():1}
 out={};a,b=T
 for k in range(lo,start+1):
  for A,x in poly_tree(a,start,k).items():
   for B,y in poly_tree(b,start+size(a),k+1).items():
    z=tuple(sorted((k,)+A+B));out[z]=out.get(z,0)+x*y
 return out
@cache(None)
def poly(F):
 out={():1};i=1
 for T in F:
  z={}
  for A,x in out.items():
   for B,y in poly_tree(T,i).items():
    C=tuple(sorted(A+B));z[C]=z.get(C,0)+x*y
  out=z;i+=size(T)
 return out
def code_mon(m):
 a=[0]*(max(m,default=0))
 for i in m:a[i-1]+=1
 return tuple(a)
def expand(P):
 P=P.copy();out={}
 while P:
  m=max(P);coef=P[m];F=fromcode(code_mon(m))
  assert poly(F)[m]==1 and max(poly(F))==m,(m,F,poly(F))
  out[code(F)]=coef
  for q,v in poly(F).items():
   P[q]=P.get(q,0)-coef*v
   if not P[q]:del P[q]
 return out
def trimcode(c):
 c=list(c)
 while c and not c[-1]:c.pop()
 return tuple(c)
def check(n):
 Fs=forests(n+1);bycode={trimcode(code(F)):F for F in Fs};assert len(bycode)==len(Fs)
 reverse={F:set() for F in Fs}
 for E in Fs:
  if rank(E)==n:continue
  for i in range(1,n+1):
   P={}
   for m,c in poly(E).items():
    for j in range(1,i+1):
     q=tuple(sorted(m+(j,)));P[q]=P.get(q,0)+c
   exp=expand(P);assert all(v==1 for v in exp.values()),(E,i,exp)
   for c in exp:
    G=bycode.get(trimcode(c))
    if G is not None:reverse[G].add(E)
 for G in Fs:
  assert reverse[G]==covers(G),(G,reverse[G],covers(G))
  for j in cherries(G):assert covers(G)==covers_at(G,j)
  for E in covers(G):assert supp(E)&~supp(G)==0 and rank(E)+1==rank(G)
 print('CHECK',n,'forests',len(Fs),'covers',sum(len(covers(G)) for G in Fs),flush=True)
def wit():
 F=lambda c:fromcode(tuple(map(int,c)))
 C=lambda F:''.join(map(str,code(F)))
 X,Y=F('01011010'),F('12310000')
 assert rank(X)==4 and rank(Y)==7 and len(Y)==1 and iszig(Y[0])
 assert C(X)=='01011010' and C(Y)=='12310000'
 A=sorted({A for B in covers(Y) for A in covers(B) if X in covers(A)},key=code)
 assert list(map(C,A))=='01013000 01022000 01120010 01201010 02020010 02101010'.split()
 rows={
 '01230000':(2,3),'01302000':(2,4),'01310100':(),'01400100':(),'01410000':(),
 '02040000':(1,5),'02103000':(1,6),'02110200':(),'02200200':(),
 '02210010':(5,6),'02300010':(5,6),'02310000':(),
 '10230000':(),'10302000':(),'10310100':(),'10400100':(),'10410000':(),
 '11040000':(),'11103000':(),'11110200':(),'11200200':(),
 '11210010':(3,4),'11300010':(3,4),'11310000':(),
 '12030000':(),'12102000':(),'12110100':(),'12200100':(),'12210000':(),'12300000':()}
 actual={C(B):tuple(i+1 for i,a in enumerate(A) if a in covers(B)) for B in covers(Y)}
 assert actual==rows and len(actual)==30
 B=sorted([F(c) for c in rows if rows[c]],key=code)
 assert len(B)==8 and X in down(Y)
 adj=[set() for _ in range(14)]
 for j,b in enumerate(B,6):
  for i in rows[C(b)]:
   adj[j].add(i-1);adj[i-1].add(j)
 assert sum(map(len,adj))==32
 remaining=set(range(14));components=[]
 while remaining:
  todo=[min(remaining)];seen=set()
  while todo:
   i=todo.pop()
   if i in seen:continue
   seen.add(i);todo.extend(adj[i]-seen)
  components.append(seen);remaining-=seen
 assert {frozenset(c) for c in components}=={frozenset([0,4,5,8,9,10,11]),frozenset([1,2,3,6,7,12,13])}
 print('PASS: zigzag rank-seven witness; 30 coatoms, interval 6+8 vertices, 16 edges, two seven-vertex components.')
if __name__=='__main__':
 if sys.argv[1]=='witness':wit()
 else:
  wit()
  for n in range(1,int(sys.argv[1])+1):check(n)
