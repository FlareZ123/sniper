from itertools import product

def field(q,mod):
 def mul(a,b):
  x=0
  while b:
   if b&1:x^=a
   a<<=1
   if a&q:a^=mod
   b>>=1
  return x
 M=[[mul(a,b) for b in range(q)] for a in range(q)]
 assert all(len(set(M[a]))==q for a in range(1,q))
 I=[0]+[M[a].index(1) for a in range(1,q)]
 def tr(a):
  s=0
  for _ in range(q.bit_length()-1):s^=a;a=M[a][a]
  assert s in (0,1)
  return s
 T=list(map(tr,range(q)))
 return M,I,T

def verify(q,mod,b,u):
 M,I,T=field(q,mod)
 H={}; covered=set(); lines=[]
 B=[a for a in range(q) if not T[a]];c=T.index(1)
 for a in range(q):
  assert sorted(M[b[a]^b[j]][I[a^j]] for j in range(q) if a!=j)==list(range(1,q))
  for j in range(a):assert T[M[u[a]^u[j]][M[b[a]^b[j]][I[a^j]]]]==1
  P=[(x,M[a][x]^b[a]) for x in range(q)]
  for p in P:H[p]=H.get(p,0)+1
  for z in B:lines.append([(x,y,M[u[a]][x]^z) for x,y in P])
 for y in range(q):H[0,y]=H.get((0,y),0)+1
 for z in B:lines.append([(0,y,c^z) for y in range(q)])
 assert len(H)==q*(q+1)//2 and set(H.values())=={2}
 for x,y in product(range(q),repeat=2):
  if (x,y) not in H:lines.append([(x,y,z) for z in range(q)])
 for L in lines:
  assert len(L)==q and not covered.intersection(L)
  covered.update(L)
 assert len(covered)==q**3 and len(lines)==q*q
 # No plane can contain q blocks: nonvertical parallel class <=q/2;
 # any vertical plane projects to an affine base line which meets H.
 for a,d in product(range(q),repeat=2):assert any((x,M[a][x]^d) in H for x in range(q))
 for x in range(q):assert any((x,y) in H for y in range(q))
 print('verified',q,'blocks',len(lines),'anchors',q*(q-1)//2,'unmarked',len(H),flush=True)

if __name__=='__main__':
 verify(16,0b10011,[0,1,3,2,8,11,13,9,10,5,14,15,4,6,12,7],[0,14,10,2,5,13,9,7,6,15,3,12,11,4,8,1])
 for q,mod in [(2,3),(4,7),(8,11),(16,19),(32,37),(64,67)]:
  M,I,T=field(q,mod);c=T.index(1)
  s=[next(b for b in range(q) if M[b][b]==a) for a in range(q)]
  verify(q,mod,s,[M[c][a] for a in s])
