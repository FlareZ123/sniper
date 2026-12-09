"""Independent Burnside and maximizing-witness verification for all unit counts.

Usage: python3 sims/verify_mus5_units.py /tmp/mus5_unit
Reads /tmp/mus5_unit1.log through /tmp/mus5_unit10.log.
"""
import itertools,math,sys,collections,hashlib
base=sys.argv[1] if len(sys.argv)>1 else '/tmp/mus5_unit'
pairs=list(itertools.combinations(range(5),2)); ids={p:i for i,p in enumerate(pairs)}
sums=[0]*21
for p in itertools.permutations(range(5)):
 for s in range(32):
  perm=[]
  for i,j in pairs:
   for b in range(4):
    x=(b>>1)^((s>>i)&1); y=(b&1)^((s>>j)&1)
    u,v=p[i],p[j]
    if u>v:u,v,x,y=v,u,y,x
    perm.append(4*ids[u,v]+2*x+y)
  seen=set(); dp=[1]+[0]*20
  for i in range(40):
   if i in seen:continue
   j=i;k=0
   while j not in seen:seen.add(j);k+=1;j=perm[j]
   assert j==i
   for d in range(20,k-1,-1):dp[d]+=dp[d-k]
  sums=[x+y for x,y in zip(sums,dp)]
assert all(x%3840==0 for x in sums)
expect=[656,564,487,436,406,326,275,235,206,160]
npats=[7539,7055,6282,5368,4357,3384,2495,1762,1170,749]
full=(1<<32)-1;covered=math.comb(40,20); totalreps=36600432
for r in range(1,11):
 rows={}
 for line in open(f'{base}{r}.log'):
  if not line.startswith('ROW '):continue
  _,i,p,o,raw,reps,best,ext,witness,nodes,unit,unodes=line.split()
  i,p,o,raw,reps,best,ext,nodes,unit,unodes=map(int,(i,p,o,raw,reps,best,ext,nodes,unit,unodes));witness=int(witness,16)
  assert i not in rows; rows[i]=(p,o,raw,reps,best,ext,witness,nodes,unit,unodes)
  assert witness.bit_count()==20-r and unit.bit_count()==r
  assert sum(((witness>>(4*j))&15).bit_count()*5**j for j in range(10))==p
  assert raw==math.prod(math.comb(4,(p//5**j)%5) for j in range(10))
 assert sorted(rows)==list(range(npats[r-1]))
 assert sum(v[1]*v[2] for v in rows.values())==math.comb(40,20-r)
 reps=sum(v[3] for v in rows.values());assert reps==sums[20-r]//3840
 totalreps+=reps;covered+=math.comb(40,20-r)*math.comb(10,r)
 mx=max(v[4] for v in rows.values());assert mx==expect[r-1]
 v=min((v for v in rows.values() if v[4]==mx),key=lambda v:v[6]);F,unit=v[6],v[8]
 clauses=[]
 for j,(u,vv) in enumerate(pairs):
  for b in range(4):
   if F>>(4*j+b)&1:clauses.append((2*u+(b>>1),2*vv+(b&1)))
 for i in range(10):
  if unit>>i&1:clauses.append((i,i))
 assert len(clauses)==20
 masks=[sum(1<<x for x in range(32) if (x>>(a//2))&1==a%2 and (x>>(b//2))&1==b%2) for a,b in clauses]
 U=[0]*(1<<20); hist=collections.Counter()
 for s in range(1,1<<20):
  l=s&-s;U[s]=U[s^l]|masks[l.bit_length()-1]
  if U[s]!=full:continue
  t=s
  while t:
   b=t&-t
   if U[s^b]==full:break
   t^=b
  else:hist[s.bit_count()]+=1
 assert sum(hist.values())==mx
 dig=hashlib.sha256(''.join(f'{i} '+' '.join(map(str,rows[i]))+'\n' for i in sorted(rows)).encode()).hexdigest()
 print(r,len(rows),reps,mx,hex(F),unit,dict(hist),dig)
print('covered including binary only',covered,'expected',math.comb(50,20),'binary reps',totalreps)
assert covered==math.comb(50,20)
