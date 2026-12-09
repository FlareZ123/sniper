import itertools,re,collections,sys
N,target=int(sys.argv[1]),int(sys.argv[2])
F=range(11)
T=[a for a in itertools.combinations(F,3) if a==min(tuple(sorted((x+b)%11 for x in a)) for b in F)]
omits={6:[(0,1,2,3,4,5),(0,1,2,3,4,6),(0,1,2,3,5,6),(0,1,2,4,5,6)],7:[(0,1,2,3,4),(0,1,2,3,5)]}[N]
D=len(omits)
K=[tuple(t for t in range(12) if t not in o) for o in omits]
def form(t,s):
 a,b=(0,1) if t==11 else (1,t)
 c,d=(0,1) if s==11 else (1,s)
 return [a*c,b*c,a*d,b*d]
def inv(A):
 a=[list(r)+[int(i==j) for j in range(4)] for i,r in enumerate(A)]
 for k in range(4):
  p=next(i for i in range(k,4) if a[i][k]); a[k],a[p]=a[p],a[k]
  u=pow(a[k][k],-1,11);a[k]=[x*u%11 for x in a[k]]
  for i in range(4):
   if i!=k:
    u=a[i][k];a[i]=[(x-u*y)%11 for x,y in zip(a[i],a[k])]
 return [r[4:] for r in a]
def ev(x,t):
 a,b,c,d=x
 return (b,d) if t==11 else ((a+t*b)%11,(c+t*d)%11)
def first(x):return (x&-x).bit_length()-1
stats=collections.Counter(); leaves=[]; survivor=[]
for line in open(sys.argv[3]):
 if line.startswith('LEAF'):leaves.append(line);continue
 task=int(line.split()[0].split('=')[1]);keep=K[task//D];sp=K[task%D];omit=omits[task//D]
 assert len(leaves)==int(re.search(r'leaves=(\d+)',line).group(1))
 stats['tasks']+=1
 for leaf in leaves:
  m=re.fullmatch(r'LEAF size=(\d+) perm=([\d,]+) basis=([\d,]+) grid=([\d,]+) mask=(\d+),(\d+)\n',leaf); n,p,bs,g,lo,hi=m.groups();p,bs,g=(tuple(map(int,v.strip(',').split(','))) for v in (p,bs,g));mask=int(lo)+(int(hi)<<64)
  B=[form(keep[j],sp[p[j]]) for j in bs];I=inv(B)
  X=[tuple(sum(u*v for u,v in zip(r,Y))%11 for r in I) for i,Y in enumerate(itertools.product(*(T[j] for j in g))) if mask>>i&1]
  n=len(X); assert n==int(m.group(1)); stats['leaves']+=1
  edges=[[] for _ in range(12)]
  for t in range(12):
   groups=collections.defaultdict(list)
   for i,x in enumerate(X):groups[ev(x,t)].append(i)
   for grp in groups.values():edges[t].extend(itertools.combinations(grp,2))
  for inf in [-1]:
   stats['collision tests']+=1
   adj=[0]*n
   for t,e in enumerate(edges):
    if t not in keep:continue
    for i,j in e:adj[i]|=1<<j;adj[j]|=1<<i
   def matching(M):
    count=0
    while M:
     i=first(M);M^=1<<i;js=M&adj[i]
     if js:count+=1;M^=js&-js
    return count
   def solve(M):
    if M.bit_count()<target:return None
    if M.bit_count()-matching(M)<target:return None
    i=-1;d=0;C=M
    while C:
     j=first(C);C^=1<<j;k=(adj[j]&M).bit_count()
     if k>d:i,d=j,k
    if i<0:return M
    q=solve(M^(1<<i))
    if q is not None:return q
    return solve(M&~adj[i])
   q=solve((1<<n)-1)
   if n-matching((1<<n)-1)>=target:stats["requires branching"]+=1
   if q is not None:
    stats['collision survivors']+=1;survivor.append((task,inf,leaf.strip(),[x for i,x in enumerate(X) if q>>i&1]))
 leaves=[]
assert not leaves and stats["tasks"]==D*D
print(stats)
for v in survivor:print(v)
assert not survivor
