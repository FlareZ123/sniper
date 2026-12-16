"""Independent checks for mus5_all_binary.cpp; argument is its complete log."""
import itertools, math, collections, hashlib, sys
pairs=list(itertools.combinations(range(5),2)); ids={p:i for i,p in enumerate(pairs)}
burnside=0; hist=collections.Counter()
for p in itertools.permutations(range(5)):
 for s in range(32):
  perm=[]
  for i,j in pairs:
   for b in range(4):
    x=(b>>1)^((s>>i)&1); y=(b&1)^((s>>j)&1)
    u,v=p[i],p[j]
    if u>v:u,v,x,y=v,u,y,x
    perm.append(4*ids[u,v]+2*x+y)
  assert sorted(perm)==list(range(40))
  seen=set(); lengths=[]
  for i in range(40):
   if i in seen:continue
   j=i;k=0
   while j not in seen: seen.add(j);k+=1;j=perm[j]
   assert j==i;lengths.append(k)
  dp=[1]+[0]*20
  for l in lengths:
   for j in range(20,l-1,-1):dp[j]+=dp[j-l]
  burnside+=dp[20]
assert burnside%3840==0
print('Burnside fixed sum',burnside,'orbit count',burnside//3840)
rows={}
for line in open(sys.argv[1]):
 if not line.startswith('ROW '):continue
 _,i,p,o,raw,reps,best,ext,witness,nodes=line.split()
 i,p,o,raw,reps,best,ext,nodes=map(int,(i,p,o,raw,reps,best,ext,nodes));witness=int(witness,16)
 assert i not in rows; rows[i]=(p,o,raw,reps,best,ext,witness,nodes)
 assert witness.bit_count()==20
 assert sum(((witness>>(4*j))&15).bit_count()*5**j for j in range(10))==p
 assert raw==math.prod(math.comb(4,(p//5**j)%5) for j in range(10))
 hist[best]+=1
assert sorted(rows)==list(range(7723))
assert sum(r[1]*r[2] for r in rows.values())==math.comb(40,20)
assert sum(r[3] for r in rows.values())==burnside//3840
mx=max(r[4] for r in rows.values()); ext=sum(r[1]*r[5] for r in rows.values() if r[4]==mx)
assert (mx,ext)==(738,1920)
print('Maximum',mx,'extremal labeled',ext,'maximizing occupancy classes',[(i,r) for i,r in rows.items() if r[4]==mx])
print('Pattern maxima top',sorted(hist.items(),reverse=True)[:20]);print('sum nodes',sum(r[-1] for r in rows.values()))
print('rows digest',hashlib.sha256(''.join(f'{i} '+ ' '.join(map(str,rows[i]))+'\n' for i in sorted(rows)).encode()).hexdigest())
# independent subset method: every subset of 20 clauses, union of falsifying assignment masks
F=0x3333aa3caa
clauses=[]
for j,(u,v) in enumerate(pairs):
 for b in range(4):
  if F>>(4*j+b)&1:clauses.append((u,v,b>>1,b&1))
print('witness (variable indices, falsifying truth values)',clauses)
mask=[sum(1<<a for a in range(32) if (a>>u)&1==x and (a>>v)&1==y) for u,v,x,y in clauses]
full=(1<<32)-1; unions=[0]*(1<<20); mus=collections.Counter()
for s in range(1,1<<20):
 l=s&-s;unions[s]=unions[s^l]|mask[l.bit_length()-1]
 if unions[s]!=full:continue
 t=s
 while t:
  b=t&-t
  if unions[s^b]==full:break
  t^=b
 else:mus[s.bit_count()]+=1
print('independent witness MUS histogram',dict(mus),'total',sum(mus.values()))
assert sum(mus.values())==mx
