from itertools import combinations
M=0x11b
def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
  if a&256:a^=M
 return c
T=[[mul(a,b) for b in range(256)] for a in range(256)]
I=[0]+[next(b for b in range(1,256) if T[a][b]==1) for a in range(1,256)]
H={T[T[a][a]][a] for a in range(1,256)}
assert len(H)==85
classes=[]; rem=set(range(1,256))
while rem:
 g=min(rem);h={T[g][a] for a in H};classes.append(h);rem-=h
cl=[-1]*256
for i,h in enumerate(classes):
 for x in h:cl[x]=i
# for each plane E containing 1, each ratio p/q (distinct from 0,1), classify S=E+rE
# scalar equivalence E -> aE preserves all-coset/all-class property.

def span(*bs):
 s={0}
 for b in bs:s|={x^b for x in s}
 return frozenset(s)
def rank(vs):
 B=[0]*8
 for v in vs:
  while v:
   i=v.bit_length()-1
   if B[i]:v^=B[i]
   else:B[i]=v;break
 return sum(x!=0 for x in B)
def check(S):
 rem=set(range(256))-set(S);bad=[]
 while rem:
  a=min(rem);cos={a^x for x in S};rem-=cos
  d=rank(I[x] for x in cos)
  if d<8:bad.append((a,d))
 return bad
E_reps=[];seen=set()
for a in range(2,256):
 E=span(1,a)
 if E in seen:continue
 for z in E-{0}:
  seen.add(frozenset(T[I[z]][v] for v in E))
 E_reps.append(E)
print('E reps',len(E_reps),flush=True)
from collections import Counter
stats=Counter(); rows=[]
for E in E_reps:
 a=min(E-{0,1});good=[];bad=[];d3=[]
 for r in range(2,256):
  S=span(1,a,r,T[a][r]);b=check(S)
  if len(S)==8:d3.append(r)
  if not b:good.append(r)
  else:bad.append(r)
  stats[len(S),bool(b)]+=1
 rows.append((a,len(good),len(bad),len(d3),bad))
print(stats)
for r in rows:print(r[:4])
# all 4spaces P containing 1 via unique quotient RREF basis, quotient K/<1> as bits shifted 1
# enumerate directly spans of 3-vectors using incremental span set (fast enough 11811)
L={frozenset({0})}
for d in range(3):
 L={frozenset(set(S)|{x^b for x in S}) for S in L for b in range(1,128) if b not in S}
 print('quotient dim',d+1,'count',len(L),flush=True)
P_reps=[];seen=set()
for L0 in sorted(L,key=lambda s:sorted(s)):
 P=frozenset((v<<1)^e for v in L0 for e in [0,1])
 if P in seen:continue
 for z in P-{0}:
  seen.add(frozenset(T[I[z]][v] for v in P))
 P_reps.append(P)
print('P reps',len(P_reps),flush=True)
hist=Counter();fail=[]
for a,_,_,_,bad in rows:
 bad=set(bad)
 for P in P_reps:
  S=set(P)-{0};cc=[]
  while S:
   todo=[S.pop()];c=set(todo)
   while todo:
    x=todo.pop();ys={y for y in S if T[I[x]][y] not in bad};todo.extend(ys);S-=ys;c|=ys
   cc.append(c)
  largest=max(map(len,cc));hist[largest]+=1
  if largest<8:fail.append((a,sorted(P),sorted(map(len,cc))))
print('component max histogram',hist,'fails',len(fail));print(fail[:20])
