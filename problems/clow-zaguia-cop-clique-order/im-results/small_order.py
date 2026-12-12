import itertools as it,time,sys
from copgame import cop_win
def complement_pairs(S): return [frozenset(x) for x in it.combinations(S,2)]
def pair_ok(X,Y):return bool(X&Y) and bool(X-Y) and bool(Y-X)
def core_conditions(N,ps):
 for i,j in it.permutations(range(3),2):
  for v in ps[i]:
   if len(N[v]&ps[j])<2:return False
 for i,j,h in [(0,1,2),(0,2,1),(1,2,0)]:
  for v in ps[i]:
   for w in ps[j]:
    X=N[v]&ps[h];Y=N[w]&ps[h]
    if not X-Y or not Y-X or X|Y==ps[h]:return False
 return True
def no_dom(N):
 V=set(range(len(N)))
 return all(N[i]|N[j]|{i,j}!=V for i,j in it.combinations_with_replacement(range(len(N)),2))
def cores44(b):
 A=set(range(4));B=set(range(4,8));C=set(range(8,8+b));ps=[A,B,C]
 pairsA=complement_pairs(A);pairsB=complement_pairs(B)
 for typ in ['2C4','C8']:
  if typ=='2C4':AB={(a,4+b) for a,b in it.product(range(4),repeat=2) if a//2==b//2}
  else:AB={(a,4+b) for a,b in it.product(range(4),repeat=2) if (a-b)%4 in (0,1)}
  N0=[set() for _ in range(8+len(C))]
  for a,b in AB:N0[a].add(b);N0[b].add(a)
  for P in ps:
   for v in P:N0[v].update(P-{v})
  possA=[S for S in pairsA if all(pair_ok(S,N0[v]&A) for v in B)]
  possB=[S for S in pairsB if all(pair_ok(S,N0[v]&B) for v in A)]
  opts=list(it.product(possA,possB));count=0
  for comb in it.combinations_with_replacement(range(len(opts)),len(C)):
   N=[s.copy() for s in N0]
   for v,i in zip(sorted(C),comb):
    aa,bb=opts[i]
    for w in aa|bb:N[v].add(w);N[w].add(v)
   if core_conditions(N,ps):
    count+=1;yield N,ps,typ
  print('type',typ,'cores',count,'signatures',len(opts),flush=True)
def extend(N,ps,extra):
 size=len(N)+len(extra);base=[s.copy() for s in N]+[set() for _ in extra];P=[set(s) for s in ps]
 pairs=[]
 for v,j in zip(range(len(N),size),extra):
  for w in P[j]:base[v].add(w);base[w].add(v)
  for h in range(3):
   if h!=j:pairs.extend((v,w) for w in P[h])
  P[j].add(v)
 for bits in range(1<<len(pairs)):
  Q=[s.copy() for s in base]
  for i,(v,w) in enumerate(pairs):
   if bits>>i&1:Q[v].add(w);Q[w].add(v)
  if any(not (ps[h]-Q[v]-Q[w]) for i,j,h in [(0,1,2),(0,2,1),(1,2,0)] for v in P[i] for w in P[j]):continue
  if no_dom(Q):yield Q,P
def main(n):
 st=time.time();counts=[0,0,0]
 for b in range(4,n-7):
  r=n-(8+b)
  for N,ps,typ in cores44(b):
   counts[0]+=1
   for extra in it.combinations_with_replacement(range(3),r):
    for Q,P in extend(N,ps,extra):
     counts[1]+=1
     if not cop_win(Q,2)[0]:
      counts[2]+=1;print('COUNTEREXAMPLE',n,'core',b,'extra',extra,typ,'edges',[(i,j) for i in range(n) for j in Q[i] if i<j],flush=True);return
   if counts[0]%100==0:print('progress',counts,'elapsed',time.time()-st,flush=True)
  print('finished b',b,counts,'sec',time.time()-st,flush=True)
 print('NO COUNTEREXAMPLE for two 4-sized cores',n,counts,'sec',time.time()-st,flush=True)
if __name__=='__main__':main(int(sys.argv[1]))
