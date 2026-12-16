# Standalone exhaustive certificate for the seven residual C6 rows.
from itertools import product
from math import isqrt
TARGETS=[(23,63,53,127,29,63),(23,63,55,127,61,63),
 (29,63,23,127,53,63),(39,55,61,127,31,59),(39,55,63,127,63,59),
 (47,55,61,127,31,59),(47,55,63,127,63,59)]
ALL=range(6)
def mask(R): return sum(1<<(6*a+b) for a,b in set(R))
def pairs(R): return [(i//6,i%6) for i in range(36) if R>>i&1]
def addrel(R,S): return mask(((a+c)%6,(b+d)%6) for a,b in pairs(R) for c,d in pairs(S))
def close(R,e):
 R=set(R); todo=list(R)
 for a,b in todo:
  for p in [(-a%6,(b-a)%6),((b+e)%6,(a+e)%6)]:
   if p not in R:R.add(p);todo.append(p)
 return mask(R)
def row(R,e=3):return tuple(sum(1<<b for a,b in pairs(R) if a==i)+(64 if i==e else 0) for i in ALL)
def mandatory(G,e):return mask([(a,0) for a in G]+[(a,a) for a in G]+[(e,b) for b in G])
def orbits(G,e):
 S=set(product(G,G));out=[]
 while S:
  o=close([min(S)],e);out.append(o);S-=set(pairs(o))
 return out
def contained_relations(G,e,T):
 M=mandatory(G,e)
 if M&~T:return
 opts=[o for o in orbits(G,e) if not o&~T and not o&M]
 for I in range(1<<len(opts)):
  R=M
  for i,o in enumerate(opts):
   if I>>i&1:R|=o
  yield R
def primitive_character(q,mul):
 for g in range(1,q):
  D={};x=1
  while x not in D:D[x]=len(D)%6;x=mul(x,g)
  if len(D)==q-1:
   assert x==1 and 0 not in D
   return D,g
 raise AssertionError('no primitive element')
def tame():
 for p in range(7,441,12):
  if any(p%d==0 for d in range(2,isqrt(p)+1)):continue
  D,g=primitive_character(p,lambda a,b:a*b%p)
  for u in [1,5]:
   R=close([(a,0) for a in ALL]+[(3,a) for a in ALL]+[(D[x]*u%6,D[(1+x)%p]*u%6) for x in range(1,p-1)],3)
   yield R,f'tame F{p} generator {g} exponent {u}'
 # F343 = F7[t]/(t^3-2).
 def mul(a,b):
  A=[a//7**i%7 for i in range(3)];B=[b//7**i%7 for i in range(3)];z=[0]*3
  for i,j in product(range(3),repeat=2):z[(i+j)%3]+=A[i]*B[j]*(2 if i+j>=3 else 1)
  return sum(c%7*7**i for i,c in enumerate(z))
 D,g=primitive_character(343,mul)
 for u in [1,5]:
  R=close([(a,0) for a in ALL]+[(3,a) for a in ALL]+[(D[x]*u%6,D[x-x%7+(x%7+1)%7]*u%6) for x in range(1,343) if x!=6],3)
  yield R,f'tame F343 generator {g} exponent {u}'
def dyadic():
 for j0 in range(3):
  R=[(a,0) for a in ALL]+[(a,3) for a in ALL if a%3!=j0]+[(a,b) for a,b in product(ALL,repeat=2) if (a%3,b%3) in [(1,2),(2,1)]]+[(3,b) for b in ALL]
  yield close(R,3),f'dyadic F4 k2 j0={j0}'
def triadic():
 for parity in range(2):
  for d in range(3):
   R=[(a,0) for a in ALL]+[(a,2 if a%2==parity else 4) for a in ALL]+[(a,b) for a,b in product(ALL,repeat=2) if a%2==0 and b%2==1 and (a+b)%3==d]+[(3,b) for b in ALL]
   yield close(R,3),f'triadic F3 k2 parity={parity} d={d}'
 for D in [(0,1),(0,2),(1,2),(0,1,2)]:
  R=mask((a,b) for a,b in product(ALL,repeat=2) if a%2 or b%2==0 or (a+b)%3 in D)
  yield R,f'triadic F3 k>=3 D={D}'
def possible_factors(T):
 out={}
 def keep(e,R,w):
  if R&~T==0:out.setdefault((e,R),w)
 for G in [(0,),(0,3),(0,2,4)]:
  for e in G:
   if 2*e%6:continue
   for R in contained_relations(G,e,T):keep(e,R,f'proper abstract {G}, e={e}')
 V=mask((a,b) for a,b in product(ALL,repeat=2) if a%3==0 or b%3==0 or a%3==b%3)
 for R in contained_relations(tuple(ALL),3,T&V):keep(3,R,'valuation-only cubic abstract')
 for method in (tame,dyadic,triadic):
  for R,w in method():keep(3,R,w)
 return out
def run():
 for i,t in enumerate(TARGETS):
  T=mask((a,b) for a,b in product(ALL,repeat=2) if t[a]>>b&1)
  B=possible_factors(T); known={(0,1):'trivial'}; todo=list(known)
  for e,R in todo:
   for (f,S),w in B.items():
    z=((e+f)%6,addrel(R,S))
    if z[1]&~T or z in known:continue
    known[z]=known[(e,R)]+' + '+w;todo.append(z)
  assert (3,T) not in known
  assert (len(B),len(known))==[(14,15),(17,18),(18,19),(12,12),(14,14),(24,24),(29,29)][i]
  print('target',i+1,'factor count',len(B),'closure count',len(known),'hit',(3,T) in known,flush=True)
  maximal=[(R,w) for (e,R),w in known.items() if e==3 and not any(f==3 and R!=S and R&~S==0 for f,S in known)]
  for R,w in sorted(maximal):print(' ',row(R),w)
def characteristic_checks():
 # F16 = F2[t]/(t^4+t+1). The primitive order-15 cycle certifies this is a field.
 def mul(a,b):
  c=0
  while b:
   if b&1:c^=a
   b>>=1;a<<=1
   if a&16:a^=19
  return c
 D={};x=1
 for i in range(15):
  assert x and x not in D;D[x]=i%3;x=mul(x,2)
 assert x==1
 assert {(D[x],D[x^1]) for x in range(2,16)}==set(product(range(3),repeat=2))-{(0,0)}
 print('F16 cubic relation checked')
 for i,t in enumerate(TARGETS):
  T=mask((a,b) for a,b in product(ALL,repeat=2) if t[a]>>b&1)
  assert not all(T>>(6*a+b)&1 for a,b in product(ALL,repeat=2) if (a%3,b%3) in [(1,0),(2,0)])
  residues=[p for p in (1,3,5) if all(T>>(6*(a*p%6)+b*p%6)&1 for a,b in pairs(T))]
  assert residues==[[1],[1],[1,3,5],[1],[1],[1,3],[1,3]][i]
  primes=sorted({int(w.split(' ')[1][1:]) for R,w in tame() if not R&~T and 'F343' not in w})
  assert primes==[[],[7,31],[7],[],[7,31],[19],[7,19,31,43]][i]
  print('target',i+1,'Frobenius residues',residues,'possible onto prime-field restrictions',primes)
if __name__=='__main__':
 run();characteristic_checks()
