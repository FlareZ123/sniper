#!/usr/bin/env python3
import json, itertools, math, sys, collections
REPS=[(1,2,3,4,5,6,8),(1,2,3,4,5,8),(1,2,3,4,5,8,10),(1,2,3,4,5,8,10,12), (1,2,3,4,5,8,10,12,15),(1,2,3,4,5,8,14),(1,2,3,4,8),(1,2,3,4,8,10,11,15), (1,2,3,4,8,12),(1,2,3,4,8,13),(1,2,4,6,7,8,9,12,14),(1,2,4,6,7,8,14), (1,2,4,7,8),(1,2,4,7,8,13),(1,2,4,8),(1,2,4,8,15)]
RES=[11,24,28,31,36,37,38,41,51,53,54,56,63]
def coords(B):
 X={0:0}
 for i,v in enumerate(B):
  if v in X:return None
  X.update({a^v:w|(1<<i) for a,w in list(X.items())})
 return X
def data(S):
 p=len(S);n=1<<p;C=[sum(((a&v).bit_count()%2)<<j for j,v in enumerate(S)) for a in range(16)]
 A=[]
 for Y in itertools.permutations(S,4):
  X=coords(Y)
  if X is None:continue
  inv={w:v for v,w in X.items()};image=[inv[v] for v in S]
  if set(image)==set(S):A.append(tuple(S.index(v) for v in image))
 count=[0]*n
 for x in C:count[x]+=1
 for i in range(p):
  for x in range(n):
   if x>>i&1:count[x]+=count[x^(1<<i)]
 assert all(x>0 and x&(x-1)==0 for x in count)
 mob=[[int(j==x.bit_length()-1) for j in range(5)] for x in count]
 for i in range(p):
  for x in range(n):
   if x>>i&1:mob[x]=[u-v for u,v in zip(mob[x],mob[x^(1<<i)])]
 R=[]
 for x,row in enumerate(mob):
  for k in range(5):
   v=(-1)**k*sum(math.comb(j,k)*row[j] for j in range(k,5))
   if v:R.append((x,k,v))
 B=[]
 for ids in itertools.combinations(range(p),4):
  X=coords([S[i] for i in ids])
  if X is None:continue
  ib=set(ids);I=set(ids);E=set()
  for j in range(p):
   if j in ib:continue
   circ=[i for k,i in enumerate(ids) if X[S[j]]>>k&1]
   if all(j<i for i in circ):E.add(j)
   for i in circ:
    if j<i:I.discard(i)
  B.append((sum(1<<i for i in ib),sum(1<<i for i in I),sum(1<<i for i in E)))
 return A,R,C[1:],B

def mapping(S,T):
 if len(S)!=len(T):return None
 for Y in itertools.permutations(S,4):
  X=coords(Y)
  if X is not None and set(X[v] for v in S)==set(T):return X
 return None

def proj(v,w):
 p=v.bit_length()-1
 if w>>p&1:w^=v
 return (w&((1<<p)-1))|((w>>(p+1))<<p)

def burnside(S,A,cap,L):
 p=len(S);total=0
 for a in A:
  seen=set();sizes=[]
  for i in range(p):
   if i in seen:continue
   j=i;k=0
   while j not in seen:seen.add(j);k+=1;j=a[j]
   sizes.append(k)
  d=[1]+[0]*(cap-p)
  for k in sizes:
   nd=[0]*len(d)
   for i,v in enumerate(d):
    if v:
     for t in range(0,min(2*L-1,(len(d)-1-i)//k)+1):nd[i+t*k]+=v
   d=nd
  total+=sum(d)
 assert total%len(A)==0
 return total//len(A)
if __name__=='__main__':
 cs=json.load(open('cores.json'));AA=[data(S) for S in REPS];lifts=[[] for _ in REPS]
 for i in RES:
  c=cs[i];S=c['S'];p=len(S);assert not any(x.bit_count()==1 for x in c['code'])
  for v in range(p):
   if any(a[v]<v for a in c['aut']):continue
   Q=sorted({proj(S[v],w) for w in S}-{0})
   maps=[(j,X) for j,T in enumerate(REPS) if (X:=mapping(Q,T)) is not None]
   assert len(maps)==1,(i,v,Q,maps)
   j,X=maps[0];g=[-1 if k==v else REPS[j].index(X[proj(S[v],w)]) for k,w in enumerate(S)];lifts[j].append((i,v,g))
 with open('quot12.txt','w') as f:
  print(4,len(REPS),file=f)
  for i,(S,(A,R,C,B)) in enumerate(zip(REPS,AA)):
   print(i,len(S),len(A),len(R),len(C),len(B),file=f);print(*S,file=f)
   for a in A:print(*a,file=f)
   for t in R:print(*t,file=f)
   print(*C,file=f)
   for b in B:print(*b,file=f)
 with open('lifts12.txt','w') as f:
  print(len(cs),file=f)
  for c in cs:
   print(c['id'],len(c['S']),len(c['aut']),len(c['terms']),len(c['code'])-1,file=f);print(*c['S'],file=f)
   for a in c['aut']:print(*a,file=f)
   for t in c['terms']:print(*t,file=f)
   print(*[w for w in c['code'] if w],file=f)
  print(len(REPS),file=f)
  for j,q in enumerate(lifts):
   print(j,len(q),file=f)
   for i,v,g in q:print(i,v,*g,file=f)
 for i,S in enumerate(REPS):
  print(i,len(S),len(lifts[i]),burnside(S,AA[i][0],43,12),[x[0] for x in lifts[i]])
