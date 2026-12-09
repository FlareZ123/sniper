import itertools,sys
n=int(sys.argv[1]);r=int(sys.argv[2]);m=n-r;Q=1<<n;N=Q-1
mod={4:19,5:37,6:67,7:131,8:285,9:529,10:1033}[n]
def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
  if a&Q:a^=mod
 return c
exp=[1]
for _ in range(N-1):exp.append(mul(exp[-1],2))
assert len(set(exp))==N and mul(exp[-1],2)==1
log={a:i for i,a in enumerate(exp)}
mask=(1<<N)-1
def rot(x,k):return ((x<<k)|(x>>(N-k)))&mask if k else x
def spaces(n,m):
 # RREF bases enumerate each binary subspace exactly once.
 for piv in itertools.combinations(range(n),m):
  free=[(i,j) for i,p in enumerate(piv) for j in range(p+1,n) if j not in piv]
  for v in range(1<<len(free)):
   a=[1<<p for p in piv]
   for k,(i,j) in enumerate(free):
    if v>>k&1:a[i]^=1<<j
   s=[0]
   for z in a:s.extend([x^z for x in s])
   yield sum(1<<log[x] for x in s[1:])
allspaces=set(spaces(n,m))
todo=set(allspaces);reps=set()
while todo:
 x=todo.pop();orb={rot(x,k) for k in range(N)}
 reps.add(min(orb));todo.difference_update(orb)
print('n,m,r',n,m,r,'spaces',len(allspaces),'orbits',len(reps),flush=True)
# Scaling either factor only scales the output, so unordered orbit reps suffice.
count=0;bad=[];reps=sorted(reps)
for i,a in enumerate(reps):
 for b in reps[i:]:
  c=0;x=a
  while x:
   z=x&-x;k=z.bit_length()-1;c^=rot(b,k);x^=z
  if c in allspaces:
   count+=1
   if a!=b:bad.append((a,b,c))
print('passing orbit pairs',count,'non-scalar',len(bad))
for a,b,c in bad[:10]:
 print([[exp[i] for i in range(N) if v>>i&1] for v in [a,b,c]])
