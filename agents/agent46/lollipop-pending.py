from itertools import product
from collections import Counter
from math import ceil

def mul(A,B):
 C=Counter()
 for (i,j),a in A.items():
  for (k,l),b in B.items(): C[i+k,j+l]+=a*b
 return {k:v for k,v in C.items() if v}
def add(*As):
 C=Counter()
 for A in As:C.update(A)
 return {k:v for k,v in C.items() if v}
def sub(A,B):return add(A,{k:-v for k,v in B.items()})
def shift(A,a,b,sign=1):return {(i+a,j+b):sign*v for (i,j),v in A.items()}
def deck_interval(word):
 C=Counter()
 for i in range(len(word)):
  a=b=0
  for v in word[i:]:
   a+=1-v;b+=v;C[a,b]+=1
 return dict(C)
def gadget(g):
 def mono(bits):return (len(bits)-sum(bits),sum(bits))
 if len(g)==3:
  c,u,v=g;return dict(Counter(mono([c,u,v][:j]) for j in (1,2,3))),deck_interval([u,v])
 c,u,l,v,w=g
 L=[l,u,v,w];E=deck_interval(L)
 A=Counter({mono([c]):1})
 for ltake in range(2):
  for vtake in range(3):
   A[mono([c,u]+[l]*ltake+[v,w][:vtake])]+=1
 return dict(A),E
def deck(word,g):
 I=deck_interval(word);A,E=gadget(g);T=(len(word)-sum(word),sum(word));J={(T[0]-i,T[1]-j):v for (i,j),v in I.items()};J[T]=J.get(T,0)+1
 return add(I,E,mul(A,J))
def first(D):
 F=Counter()
 for (i,j),a in D.items():F[i+j]+=j*a
 return tuple(F[i] for i in range(1,max(i+j for i,j in D)+1))
def masks_deck(word,g):
 m=len(word);n=m+len(g);bits=[g[0]]+list(word)+list(g[1:]);adj=[0]*n
 edges=[(i,(i+1)%(m+1)) for i in range(m+1)]
 if len(g)==3:edges.extend([(0,m+1),(m+1,m+2)])
 else:edges.extend([(0,m+1),(m+1,m+2),(m+1,m+3),(m+3,m+4)])
 for i,j in edges:adj[i]|=1<<j;adj[j]|=1<<i
 ans=Counter();ones=sum(v<<i for i,v in enumerate(bits))
 for S in range(1,1<<n):
  R=S&-S;W=R
  while W:
   t=W&-W;W-=t;new=adj[t.bit_length()-1]&S&~R;W|=new;R|=new
  if R==S:
   a=(S&ones).bit_count();ans[S.bit_count()-a,a]+=1
 return dict(ans)
def check_univ(m,k,unique):
 classes={};ds={};num=0
 for w in product(range(2),repeat=m):
  if w>w[::-1]:continue
  for g in product(range(2),repeat=k):
   D=deck(w,g);f=first(D);key=(g,tuple(w[i]+w[m-1-i] for i in range(m//2)))
   assert classes.setdefault(f,key)==key,(m,w,g,key,classes[f]);h=tuple(sorted(D.items()))
   if unique:assert ds.setdefault(h,(w,g))==(w,g),(m,w,g,ds[h])
   num+=1
 return num,len(classes)
def at(A,s):return tuple(sorted((k,v) for k,v in A.items() if sum(k)==s))
def word(a):return tuple(v for b in a for v in (b,1-b))
G={(0,1):1,(1,0):-1}
def check_even(r):
 g=(0,1,1,0,1);H=r//2;bs=[j%2 for j in range(r)]
 K={}
 for j,c in enumerate([1,3,4,3,1]):K[2,j+1]=c;K[3,j]=-c
 D=[];C=None
 for d in range(H):
  a=bs.copy();a[d]^=1;a[d+1]^=1;w=word(a);D0=deck(w,g)
  if r<=4:assert masks_deck(w,g)==D0
  delta=add(shift(K,d,d,(-1)**d),shift(K,r-d-2,r-d-2,(-1)**d))
  C0=sub(D0,delta)
  if C is None:C=C0
  assert C==C0,(r,d)
  D.append(D0)
 for s in range(1,2*r+6):
  common=at(C,s);assert sum(at(A,s)!=common for A in D)<=3
 queries=[2*d+7 for d in range(0,H-2,3)]
 if H%3==2:queries.append(2*(H-2)+5)
 assert len(queries)==ceil((H-1)/3)
 sigs=[tuple(at(A,s) for s in queries) for A in D];assert len(set(sigs))==H
 return H,len(queries)
def check_odd(r):
 g=(0,1,0);H=r-1;h=H//2;R0=r-2;bs=[j%2 for j in range(r)]
 KL=mul(G,{(1,1):1,(2,1):2,(3,1):1})
 KR=mul(G,{(1,0):1,(0,1):-1,(2,0):1,(2,1):1,(1,2):1,(2,2):1})
 D=[];C=None
 for d in range(H):
  a=bs.copy();a[d]^=1;a[d+1]^=1;w=word(a);D0=deck(w,g)
  if r<=5:assert masks_deck(w,g)==D0
  e=R0-d;delta=add(shift(KL,d,d,(-1)**d),shift(KR,e,e,(-1)**d));C0=sub(D0,delta)
  if C is None:C=C0
  assert C==C0,(r,d,sub(C,C0))
  D.append(D0)
 for s in range(1,2*r+4):
  common=at(C,s);assert sum(at(A,s)!=common for A in D)<=4
 worst=0
 for d in range(H):
  candidates=set(range(H));q=0
  for j in range(0,h-1,2):
   final=(h%2==0 and j==h-2);s=2*j+(4 if final else 5);q+=1
   val=at(D[d],s);candidates={k for k in candidates if at(D[k],s)==val}
   if len(candidates)==1:break
   if val!=at(C,s):
    s=2*j+4;q+=1;val=at(D[d],s);candidates={k for k in candidates if at(D[k],s)==val};break
  if len(candidates)>1 and h%2:
   s=2*(h-1)+2;q+=1;val=at(D[d],s);candidates={k for k in candidates if at(D[k],s)==val}
  assert candidates=={d},(r,d,candidates);worst=max(worst,q)
 assert worst==ceil((H-1)/4),(r,worst)
 return H,worst
if __name__=='__main__':
 import sys
 mode=sys.argv[1] if len(sys.argv)>1 else 'all'
 if mode in ('univ','all'):
  for m,k,unique in ((4,3,True),(6,3,True),(10,3,True),(8,5,False),(10,5,True)):
   print('universal',m,k,check_univ(m,k,unique),flush=True)
 if mode in ('family','all'):
  for r in list(range(2,42,2))+[48,64,96,128]:print('even',r,check_even(r),flush=True)
  for r in list(range(3,43,2))+[49,65,97,129]:print('odd',r,check_odd(r),flush=True)
  for w,g in [((0,1,1,0),(0,1,0,1,1)),((1,1,0,1),(1,0,1,0,0)),((0,0,1,0),(1,1,0))]:assert deck(w,g)==masks_deck(w,g)
 print('PASS')
