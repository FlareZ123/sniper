from itertools import combinations
from collections import Counter
# Agent28 exact graph, independently parsed.
ROWS='''1 10 11 15 16 17 19 24
0 4 11 16 18 19 23
6 15 17 18 20 21 22
8 13 14 16 20 24
1 5 6 9 14 16 18
4 6 7 9 10 12
2 4 5 7 17 18
5 6 8 12 13 17 19
3 7 13 19 20 23
4 5 10 14 15 21
0 5 9 11 12 15
0 1 10 12 13 18 22
5 7 10 11 13
3 7 8 11 12 14 21 22
3 4 9 13 16 21
0 2 9 10 17 20 21 24
0 1 3 4 14 24
0 2 6 7 15 19
1 2 4 6 11 20 22 23
0 1 7 8 17 23
2 3 8 15 18 23 24
2 9 13 14 15 22
2 11 13 18 21
1 8 18 19 20
0 3 15 16 20'''
N=[set(map(int,r.split())) for r in ROWS.splitlines()]
n=len(N)
assert n==25 and all(i not in N[i] and all(0<=j<n and i in N[j] for j in N[i]) for i in range(n))
E=[e for e in combinations(range(n),2) if e[1] in N[e[0]]]
T=[t for t in combinations(range(n),3) if all(e in E for e in combinations(t,2))]
assert (len(E),len(T))==(80,55)
assert all(not any(b not in N[a] for a,b in combinations(N[i]&N[j],2)) for i,j in combinations(range(n),2) if j not in N[i])
assert not any(all(e in E for e in combinations(t,2)) for t in combinations(range(n),4))
par=list(range(n))
def root(v):
 while par[v]!=v:v=par[v]
 return v
S=set()
for u,v in E:
 a,b=root(u),root(v)
 if a!=b:par[b]=a;S.add((u,v))
assert len(S)==n-1
names={e:i+1 for i,e in enumerate(e for e in E if e not in S)}
def gen(u,v):return names.get(tuple(sorted((u,v))),0)*(1 if u<v else -1)
def inv(w):return [-x for x in reversed(w)]
def reduce(w):
 s=[]
 for x in w:
  if not x:continue
  if s and s[-1]==-x:s.pop()
  else:s.append(x)
 return s
def cyc(w):
 w=reduce(w)
 while len(w)>1 and w[0]==-w[-1]:w=w[1:-1]
 return w
R=[cyc([gen(a,b),gen(b,c),gen(c,a)]) for a,b,c in T]
A=set(names.values());steps=0
while True:
 R=[w for w in R if w]
 choices=[]
 for i,w in enumerate(R):
  cnt=Counter(map(abs,w))
  for j,x in enumerate(w):
   if cnt[abs(x)]==1:choices.append((len(w),abs(x),i,j,x))
 if not choices:break
 _,g,i,j,x=min(choices);w=R.pop(i);rest=w[j+1:]+w[:j];rhs=inv(rest) if x>0 else rest
 A.remove(g);steps+=1
 R=[cyc([z for x in w for z in (rhs if x==g else inv(rhs) if x==-g else [x])]) for w in R]
print('Kruskal tree',sorted(S));print('Tietze',steps,'generators',A,'relators',R)
D={f:{f[:i]+f[i+1:]: (-1)**i for i in range(3)} for f in T};rank=0
while D:
 f,e,a=next((f,e,a) for f,col in D.items() for e,a in col.items() if abs(a)==1)
 col=D.pop(f);rank+=1
 for g in D:
  if e in D[g]:
   c=D[g][e]*a
   for h,b in col.items():
    D[g][h]=D[g].get(h,0)-c*b
    if D[g][h]==0:del D[g][h]
assert rank==len(T)
print('PASS: all-field top boundary rank',rank)
assert steps==54 and A=={43,54} and R==[[-43,-54,-54,43,54]]
B=list(combinations(range(1,6),2));P=['12 13 25 34 45','12 14 23 35 45','12 15 24 34 35','14 15 23 25 34','13 14 24 25 35','13 15 23 24 45']
L=[{B.index(tuple(map(int,x))) for x in r.split()} for r in P]
N=[set() for _ in range(16)]
for i,j in combinations(range(10),2):
 if not set(B[i])&set(B[j]):N[i].add(j);N[j].add(i)
for i,S in enumerate(L,10):
 for j in S:N[i].add(j);N[j].add(i)
E=[e for e in combinations(range(16),2) if e[1] in N[e[0]]];T=[t for t in combinations(range(16),3) if all(e in E for e in combinations(t,2))]
assert (len(E),len(T))==(45,30)
assert all(not any(b not in N[a] for a,b in combinations(N[i]&N[j],2)) for i,j in combinations(range(16),2) if j not in N[i])
assert not any(all(e in E for e in combinations(t,2)) for t in combinations(range(16),4))
for v,link in enumerate(N):
 assert all(len(N[u]&link)==2 for u in link)
 seen={next(iter(link))}
 while (a:=seen|set().union(*(N[u]&link for u in seen)))!=seen:seen=a
 assert seen==link
D={e:[] for e in E}
for i,f in enumerate(T):
 for j in range(3):D[f[:j]+f[j+1:]].append((i,(-1)**j))
assert all(len(p)==2 for p in D.values())
Q=[[] for _ in T]
for ((i,a),(j,b)) in D.values():Q[i].append((j,-a*b));Q[j].append((i,-a*b))
S={0:1};todo=[0];bad=False
while todo:
 i=todo.pop()
 for j,s in Q[i]:
  if j not in S:S[j]=S[i]*s;todo.append(j)
  elif S[j]!=S[i]*s:bad=True
assert len(S)==30 and bad
print('PASS: 16-vertex RP2, connected dual, nonorientable, top homology 1 exactly in char 2')
