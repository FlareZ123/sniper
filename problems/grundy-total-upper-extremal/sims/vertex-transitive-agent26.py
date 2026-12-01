"""Independent exact regression for the vertex-transitive cycle-power theorem.
Enumerate inverse-paired double cosets in transitive coset actions; compare
actual singleton closure with exact recognition of complement cycle powers.
"""
from pathlib import Path
from runpy import run_path
from collections import Counter
from itertools import permutations
base=run_path(str(Path(__file__).with_name('nonabelian-cayley-agent26.py')))
Group,elems,sym,direct,dihedral,cyclic,quaternion=[base[x]for x in ['Group','elems','sym','direct','dihedral','cyclic','quaternion']]

def alternating(m):
 return [p for p in permutations(range(m)) if sum(p[i]>p[j] for i in range(m) for j in range(i+1,m))%2==0],lambda a,b:tuple(a[b[i]]for i in range(m))
def cosets(G,H):
 cos=[];lab=[-1]*G.n
 for g in range(G.n):
  if lab[g]>=0:continue
  C=G.trans(g,H);i=len(cos);cos.append(g)
  for x in elems(C):assert lab[x]<0;lab[x]=i
 return cos,lab

def peel(W,rows):
 while W:
  old=W
  for row in rows:
   x=row&W
   if x and x&(x-1)==0:W^=x
  if W==old:break
 return W

def recognize(rows):
 n=len(rows);d=rows[0].bit_count();allV=(1<<n)-1;k=n-d
 if k==1:return 'A'
 # A and B (matching-block special case) have complement components of uniform order. Test one component,
 # since vertex transitivity gives isomorphic components.
 comp=1;todo=[0]
 while todo:
  x=todo.pop()
  new=(allV^rows[x])&~comp;comp|=new;todo+=list(elems(new))
 m=comp.bit_count();members=list(elems(comp));r=(k-1)//2
 if m==k+1 and all((rows[x]&comp).bit_count()==1 for x in members):return 'B'
 if k%2 and 2*r+2<m:
  # For proper cyclic intervals of length k>=3 with complementary length>=2,
  # the symmetric difference has size two exactly for successive centers.
  # Recover the cycle from this relation, then verify every actual row.
  adj={x:[y for y in members if (rows[x]^rows[y]).bit_count()==2]for x in members}
  if all(len(N)==2 for N in adj.values()):
   order=[members[0],adj[members[0]][0]]
   while len(order)<m:
    z=next(y for y in adj[order[-1]] if y!=order[-2])
    if z in order:break
    order.append(z)
   if len(order)==m and order[0] in adj[order[-1]]:
    if all((allV^rows[x])==sum(1<<order[(i+j)%m] for j in range(-r,r+1))for i,x in enumerate(order)):return 'A'

 return '-'

def test(G,H,limit=15):
 reps,lab=cosets(G,H);n=len(reps)
 if n<2:return None
 # inverse-paired double cosets give all undirected invariant graphs
 seen=H;parts=[]
 for x in range(G.n):
  if seen>>x&1:continue
  C=0
  for h in elems(H):C|=G.trans(G.mul[h][x],H)
  C|=G.inverse(C);assert not C&seen;seen|=C
  P=sum(1<<j for j,x in enumerate(reps) if C>>x&1)
  parts.append((C,P))
 assert seen==G.all
 if len(parts)>limit:return 'skip',n,len(parts)
 orb=[]
 for C,P in parts:
  orb.append([sum(1<<lab[G.mul[x][reps[j]]] for j in elems(P))for x in reps])
 cnt=Counter();allV=(1<<n)-1
 for s in range(1,1<<len(parts)):
  ids=list(elems(s));d=sum(parts[i][1].bit_count()for i in ids)
  cnt['tested']+=1
  rows=[0]*n
  for i in ids:
   for j,R in enumerate(orb[i]):rows[j]|=R
  # Direct equality closure: do not infer equality from candidate structure.
  actual=not peel(allV^rows[0],rows)
  if not any((rows[j]^rows[0]).bit_count()==2 for j in range(1,n)):
   assert not actual;continue
  cnt['near']+=1
  kind=recognize(rows);assert actual==(kind!='-'),(G.n,H,n,d,rows,kind,actual)
  if actual:
   assert (n-d)%2==1
   cnt['equality']+=1;cnt[kind]+=1
   W=(allV^rows[0])^1
   if peel(W,[rows[i]for i in elems(W)]):cnt['nonlocal']+=1
 return cnt

def conjugacy_subgroups(G):
 ss=G.subgroups();reps=[]
 while ss:
  H=min(ss);reps.append(H);conj=set()
  for g in range(G.n):
   conj.add(sum(1<<G.mul[G.mul[g][h]][G.inv[g]]for h in elems(H)))
  ss-=conj
 return reps
def cayley_test():
 semidirect=base['semidirect']
 groups=[(f'C{n}',cyclic(n))for n in range(2,17)]
 groups += [(f'D{2*m}',dihedral(m))for m in range(3,10)]
 groups += [('Q8',quaternion()),('S4',sym(4)),('S3xC3',direct(sym(3),cyclic(3))),('D8xC3',direct(dihedral(4),cyclic(3))),('D10xC2',direct(dihedral(5),cyclic(2))),('C7:C3',semidirect(7,3,2)),('C5:C4',semidirect(5,4,2)),('C3:C4',semidirect(3,4,2))]
 cnt=Counter()
 for name,A in groups:
  G=Group(A);pred,details,trials=G.predict()
  for S in G.inverse_closed():
   cnt['tested']+=1
   actual=G.equality(S)
   if not actual:continue
   kind=recognize([G.trans(g,S)for g in range(G.n)])
   assert kind in ('A','B'),(name,S)
   cnt['equality']+=1;cnt[kind]+=1
   if S in details:cnt['C_representation']+=1
  print('Cayley',name,dict(cnt),flush=True)
 print('CAYLEY TOTAL',dict(cnt),flush=True)
if __name__=='__main__':
 cayley_test()
 groups=[('S4',sym(4)),('A5',alternating(5)),('S5',sym(5)),('S3xS3',direct(sym(3),sym(3))),('D8xD6',direct(dihedral(4),dihedral(3))),('D12xC4',direct(dihedral(6),cyclic(4))),('D10xC4',direct(dihedral(5),cyclic(4))),('Q8xS3',direct(quaternion(),sym(3)))]
 tot=Counter()
 for name,A in groups:
  G=Group(A);cnt=Counter();subs=conjugacy_subgroups(G)
  for H in subs:
   if H.bit_count()<2:continue
   z=test(G,H,15)
   if z is None:continue
   if isinstance(z,tuple):cnt['skip']+=1;continue
   cnt.update(z);cnt['subgroups']+=1
  print(name,dict(cnt),flush=True);tot.update(cnt)
 print('TOTAL',dict(tot),flush=True)
