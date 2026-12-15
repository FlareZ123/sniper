from collections import Counter,defaultdict
import itertools as it
import sys
P=[1,3,9,27,81];N=243
A=[[sum(p*((a//p+b//p)%3) for p in P) for b in range(N)] for a in range(N)]
neg=[A[x][x] for x in range(N)]
D=[[sum((a//p%3)*(b//p%3) for p in P)%3 for b in range(N)] for a in range(N)]
def cf(a):
 q=[0]*N;q[0]=1
 for x in a:
  old=q;q=[(old[t]-old[A[t][neg[x]]])%3 for t in range(N)]
 return q
pat=[(0,4,10,12),(0,5,20,21),(0,5,21,20),(0,8,11,15)]
def project(B,l):
 H=sorted(t for t in range(N) if D[l][t]==0)
 T=0
 for x in B:T=A[T][x]
 Z=neg[T];q=cf(B);Q=[q[A[Z][t]] for t in H]
 fs=sorted({tuple(D[f][t] for t in H) for f in range(N) if D[f][Z]==1 and all(D[f][t]!=0 or Q[j]==0 for j,t in enumerate(H))})
 triples=[(f,g,h) for f,g,h in it.combinations_with_replacement(fs,3) if all(Q[j]==2*f[j]*g[j]*h[j]%3 for j in range(81))]
 if len(triples)!=1:return None
 f,g,h=triples[0];pi={t:f[j]+3*g[j]+9*h[j] for j,t in enumerate(H)}
 if len(set(pi.values()))!=27:return None
 assert pi[Z]==13
 return H,pi
def transform(v,p):return sum((v//3**j%3)*3**k for k,j in enumerate(p))
def outside(B,E,l,pi):
 for order in it.permutations(E):
  if D[l][order[0]]!=1:continue
  e0=order[0];hs=[A[x][neg[e0] if D[l][x]==1 else e0] for x in order]
  ps=[pi[x] for x in hs]
  mn=min(tuple(transform(x,p) for x in ps) for p in it.permutations(range(3)))
  for p in it.permutations(range(3)):
   if tuple(transform(x,p) for x in ps)==mn:yield mn,p,hs
def circuit(B):
 rel=[]
 for x in it.product(range(3),repeat=5):
  if not any(x):continue
  y=0
  for t,c in zip(B,x):y=A[y][t if c==1 else neg[t] if c==2 else 0]
  if y==0:rel.append(x)
 assert len(rel)==2
 return tuple(sorted((rel[0].count(1),rel[0].count(2))))
def instances(path):
 for line in open(path):
  if not line[0].isdigit():continue
  a=P+list(map(int,line.split()[:4]));q=cf(a);l=sum(p*((q[p]-1)%3) for p in P)
  assert all(q[t]==(1+D[l][t])%3 for t in range(N))
  b=[D[l][x] for x in a]
  if sum(x!=0 for x in b)!=4:continue
  B=[x for x,v in zip(a,b) if v==0];E=[x for x,v in zip(a,b) if v]
  yield B,E,l,b.count(1),circuit(B)
orbits=defaultdict(set);count=0
for B,E,l,ones,circ0 in instances(sys.argv[1]):
 if ones!=1 or circ0!=(1,2):continue
 count+=1
 H,pi=project(B,l)
 circ=next(i for i in range(3) if sorted(pi[x]//3**i%3 for x in B)==[0,0,1,2,2]);cols=[i for i in range(3) if i!=circ]
 b1,b2=[x for x in B if pi[x]==2*3**circ];bc=[x for x in B if pi[x]==3**circ][0];assert A[b1][b2]==bc
 c1,c2=[next(x for x in B if pi[x]==2*3**i) for i in cols]
 for a1,a2 in [(b1,b2),(b2,b1)]:
  rr=next(f for f in range(N) if D[f][a1]==0 and D[f][a2]==1 and D[f][c1]==D[f][c2]==0)
  for mn,p,hs in outside(B,E,l,pi):
   rs=tuple(D[rr][x] for x in hs);ci=p.index(circ);orbits[pat.index(mn),ci].add(rs)
assert count==15 and len(orbits)==9 and all(len(v)==18 for v in orbits.values())
profiles=[list(map(int,l.split()[:10])) for l in open(sys.argv[2])]
bp=((0,1),(2,2),(0,2),(1,1));num=0
pairs=open(sys.argv[3]).read().splitlines();assert len(pairs)==8
for ln in pairs:
 w=list(map(int,ln.split()[1:]));pi,k,i,j=w[:4];C=w[4:21];opts=w[21:27];assert len(opts)==6 and pi in (964,968)
 ci=3-i-j;p,u,*pairs=profiles[pi-1];g=[3,5,7,8,10,12,14,16,17];b=[1]*7+[u,(4-u)%3]
 for t,s in zip(pairs[::2],pairs[1::2]):g.extend([t,t]);b.extend(bp[s])
 for axis,t in zip((i,j),(opts[:3],opts[3:])):
  gg,bb,x=t;assert bb==0 and x==3**axis
  g.extend([gg,gg]);b.extend([bb,(-bb)%3]);C.extend([x,x])
 assert len(g)==len(b)==len(C)==21
 for rs in sorted(orbits[k,ci]):
  num+=1
  row=[num,pi,k,ci,*rs]
  for gg,bb,pp in zip(g,b,C):row.extend([gg,bb,pp])
  print(*row)
assert num==144
print('cases',num,file=sys.stderr)
