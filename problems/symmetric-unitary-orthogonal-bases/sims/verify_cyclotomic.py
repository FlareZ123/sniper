"""Exact cyclotomic certificates for q=1 mod 4 symmetric-unitary bases."""
from verify_distributed import Field
from verify_four_vertex import edge, signed, check_anti
from itertools import combinations
from collections import Counter, defaultdict
from math import isqrt, comb


def primitive(F):
 n=F.q-1; ps=[]; m=n
 for a in range(2,isqrt(m)+1):
  if m%a==0:
   ps.append(a)
   while m%a==0:m//=a
 if m>1:ps.append(m)
 def power(x,n):
  y=1
  while n:
   if n&1:y=F.mul(y,x)
   x=F.mul(x,x);n//=2
  return y
 for g in range(2,F.q):
  if all(power(g,n//a)!=1 for a in ps):return g
 raise AssertionError('no primitive')


def table(F,d,g=None):
 g=primitive(F) if g is None else g
 x=1;C=[-1]*F.q;S=[]
 for i in range(F.q-1):
  assert C[x]==-1; C[x]=i%d
  if i%d==0:S.append(x)
  x=F.mul(x,g)
 assert x==1 and all(c>=0 for c in C[1:]);return g,C,S


def edges(k):
 assert k in (2,3)
 return [(0,1),(1,2),(2,3),(3,0)] if k==2 else list(combinations(range(4),2))


def single(F,d):
 assert d in (8,12) and (F.q-1)%d==0 and ((F.q-1)//d)%2
 q=F.q;g,C,S=table(F,d);half=d//2
 even=sum(1<<j for j in range(0,d,2));odd=((1<<d)-1)^even
 Edges=edges(d//4)
 # Normalize one edge to (0,1); any found witness is exact.
 for x in range(2,q):
  for y in range(x+1,q) if d==12 else range(2,q):
   if x==y:continue
   v=(0,1,x,y)
   cs=[C[F.sub(v[a],v[b])]%half for a,b in Edges]
   if len(set(cs))!=half:continue
   masks={}
   for k in range(q):
    if k in v:continue
    ds=[C[F.sub(z,k)] for z in v];M=sum(1<<i for i in set(ds))
    if M.bit_count()==4:masks.setdefault(M,k)
   if d==8:
    if even in masks and odd in masks:return g,[(v,(masks[even],masks[odd]))]
   else:
    for a,k in masks.items():
     if a&odd:continue
     for b,l in masks.items():
      if b&even:continue
      c=((1<<d)-1)^a^b
      if c in masks:return g,[(v,(k,l,masks[c]))]
 return None


def plans(F,v,lab):
 if len(lab)==2:
  a,b,c,d=v
  M1=((a,b),(c,d));M2=((b,c),(d,a))
  return [(lab[0],M1,M2),(lab[1],M2,M1)]
 assert len(lab)==3
 plus=[x for x in v if F.chi(F.sub(x,lab[2]))==1]
 minus=[x for x in v if F.chi(F.sub(x,lab[2]))==-1]
 assert len(plus)==len(minus)==2
 a,b=plus;c,d=minus
 M0=((a,b),(c,d));M1=((a,c),(b,d));M2=((a,d),(b,c))
 return [(lab[0],M0,M1),(lab[1],M2,M0),(lab[2],M1,M2)]


def check(F,d,g,blocks,full=False):
 q=F.q;assert q%4==1 and d>=8 and d%4==0 and (q-1)%d==0
 assert ((q-1)//d)%2;g,C,S=table(F,d,g)
 assert C[F.neg(1)]==d//2 and all(F.chi(s)==1 for s in S)
 em=[];fm=[]
 for v,lab in blocks:
  assert len(v)==4 and len(set(v))==4 and len(set(lab))==len(lab) and not set(v)&set(lab)
  assert all(0<=x<q for x in v+lab)
  em.extend(C[F.sub(v[a],v[b])]%(d//2) for a,b in edges(len(lab)))
  fm.extend(C[F.sub(z,k)] for z in v for k in lab)
  assert all(F.chi(F.sub(z,lab[0]))==1 for z in v)
  assert all(F.chi(F.sub(z,lab[1]))==-1 for z in v)
  if len(lab)==3:assert sum(F.chi(F.sub(z,lab[2])) for z in v)==0
  P=plans(F,v,lab)
  cols=defaultdict(list)
  for k,M,N in P:
   A,B=signed(*M,1),signed(*N,-1);check_anti(A,B,v)
   for j,R in enumerate((A,B)):
    for e,s in R.items():cols[e].append((k,j,s))
  assert set(cols)=={edge(v[a],v[b]) for a,b in edges(len(lab))}
  pairs=defaultdict(list)
  for e,L in cols.items():
   assert len(L)==2
   (k,j,s),(l,J,t)=sorted(L)
   diff=sum(F.chi(F.sub(z,k))-F.chi(F.sub(z,l)) for z in e)
   pairs[k,j,l,J].append((diff,s*t))
  assert all(len(L)==2 and L[0][0]==L[1][0] and L[0][1]==-L[1][1] for L in pairs.values())
 assert sorted(em)==list(range(d//2)) and sorted(fm)==list(range(d))
 if full:
  E=Counter();V=Counter();L=Counter();P=defaultdict(list)
  for s in S:
   for t in range(q):
    def f(x):return F.add(F.mul(s,x),t)
    for v,lab in blocks:
     w=tuple(f(z) for z in v);ls=tuple(f(k) for k in lab)
     for a,b in edges(len(lab)):E[edge(w[a],w[b])]+=1
     for k in ls:
      L[k]+=1
      for z in w:V[z,k]+=1
     for k,M,N in plans(F,w,ls):
      A,B=signed(*M,1),signed(*N,-1);check_anti(A,B,w)
      for j,R in enumerate((A,B)):
       for e,sgn in R.items():P[e].append((k,tuple(sorted(w)),j,sgn))
  assert len(E)==q*(q-1)//2 and set(E.values())=={1}
  assert len(V)==q*(q-1) and set(V.values())=={1} and all(z!=k for z,k in V)
  assert set(L.values())=={(q-1)//4} and set(L)==set(range(q))
  assert set(P)==set(E) and all(len(v)==2 for v in P.values())
  pair=defaultdict(list)
  for e,lst in P.items():
   (k,v,j,s),(l,w,J,t)=sorted(lst)
   assert v==w and k!=l
   delta=sum(F.chi(F.sub(z,k))-F.chi(F.sub(z,l)) for z in e)
   pair[k,v,j,l,w,J].append((delta,s*t))
  assert all(len(L)==2 and L[0][0]==L[1][0] and L[0][1]==-L[1][1] for L in pair.values())
 return True


def orders(N):
 for p in range(3,N,2):
  if any(p%d==0 for d in range(2,isqrt(p)+1)):continue
  q=p;e=1
  while q<N:
   if q%4==1:yield q,p,e
   q*=p;e+=1

# Small multi-block certificates (field encoding: verify_distributed.Field).
MULTI=[(7,2,16,9,[((0,1,23,29),(5,18)),((0,21,47,23),(7,36))]),
 (113,1,16,3,[((0,1,30,75),(14,20)),((0,27,59,77),(109,65))]),
 (101,1,20,2,[((0,1,76,25),(96,35)),((0,88,99,31),(45,73,50))]),
 (61,1,20,2,[((0,1,4,54),(13,11)),((0,16,12,18),(3,44,54))]),
 (241,1,16,7,[((0,1,160,105),(41,34)),((0,113,179,193),(121,230))])]


def main():
 n=0;miss=[];small=[]
 for q,p,e in sorted(orders(3000)):
  for d in (8,12):
   if (q-1)%d or not ((q-1)//d)%2:continue
   F=Field(p,e);W=single(F,d)
   if W is None:miss.append(q);continue
   g,blocks=W;assert check(F,d,g,blocks,full=q in (73,89,109,121,137,157,169))
   n+=1
   if q<350:small.append((q,d,g,blocks))
 assert n==110 and miss==[9,13,25,37,41,61]
 for p,e,d,g,blocks in MULTI:
  assert check(Field(p,e),d,g,blocks,True)
 for d in range(8,101,4):
  B=sum(comb(4,t)*(d-1)**t*(t-1) for t in range(2,5))
  assert B==3*d**4-4*d**3+1
  assert 4*(B+4)-4*d**3>7*d**4
  assert any(4*a+6*b==d//2 for a in range(d) for b in range(d))
 print('single base exact witnesses:',n,'misses:',miss)
 print('small examples:',small)
 print('multi-block full developments:',[p**e for p,e,d,g,bs in MULTI])
 print('full edge, flag, and phase allocation checks passed; no floating-point assumptions')
if __name__=='__main__':main()
