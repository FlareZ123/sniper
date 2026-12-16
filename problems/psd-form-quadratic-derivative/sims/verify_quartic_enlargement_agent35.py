"""Pointwise invariant-quartic symmetry enlargement of residual length-eight classes."""
from verify_regular_frames_agent35 import *

def quartic_orbits(G,cb,ep):
 words={w for w in span(cb) if w.bit_count()==4};out=[]
 while words:
  w=min(words);O={act(inv(g),w):mat_eval(cb,ep,i,w) for i,g in enumerate(G)}
  if all(act(g,w)!=w or mat_eval(cb,ep,i,w)==0 for i,g in enumerate(G)):
   assert all(O[act(inv(g),w)]==mat_eval(cb,ep,i,w) for i,g in enumerate(G));out.append(O)
  words-=set(O)
 return out

def enlargement(k,C,ep):
 G,D,codes,pairs=init(k);cb=basis(sorted(C));O=quartic_orbits(G,cb,ep)
 todo=set(combinations(range(8),2));color={};n=0
 while todo:
  a,b=min(todo);P={tuple(sorted((g[a],g[b]))) for g in G};todo-=P
  for v in P:color[v]=n
  n+=1
 cwords={w:i for i,o in enumerate(O) for w in o}
 # Each candidate must fix each even pair-orbit sum and each signed orbit sum.
 # RREF gives a particular sign lift, and we check it directly.
 def lift(p):
  if any(color[tuple(sorted((p[i],p[j])))]!=v for (i,j),v in color.items()):return None
  if any(cwords.get(act(p,w))!=v for w,v in cwords.items()):return None
  ip=inv(p);rows=[w|((o[w]^o[act(ip,w)])<<8) for o in O for w in o]
  A=rref(rows,8)
  if A is None:return None
  s=sum(1<<i for i,row in A.items() if row>>8&1)
  assert all((s&w).bit_count()%2==o[w]^o[act(ip,w)] for o in O for w in o)
  return s
 assert frozenset(span(basis(cwords)))==frozenset(C)
 from itertools import permutations
 S={p:s for p in permutations(range(8)) if (s:=lift(p)) is not None}
 return S,O

if __name__=='__main__':
 safe=0;res=[]
 for k in (1,2,4):
  for i,(C,ep,num) in enumerate(covdict(k)):
   S,O=enlargement(k,C,ep);gens=[word(w) for w in REPS[0].split()]
   signs=[S.get(g) for g in gens]
   print(k,i,len(C),ep,'orbits',[len(o) for o in O],'projection',len(S),'elementary lifts',signs,flush=True)
   if k in (1,4):
    assert all(s is not None for s in signs);safe+=1
    assert len(S)==(16 if k==1 else 64 if i<=2 else 32)
   else:
    assert len(S)==8;res.append((C,ep,num))
 assert safe==10 and len(res)==2
 print('PASS: 10 residual types solved; 2 signed dihedral representatives remain')
