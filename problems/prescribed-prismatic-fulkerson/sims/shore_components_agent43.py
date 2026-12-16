from itertools import permutations
F=(1,2,4,7)
def sign(f):
 return [((i+((f&((1<<(i//2))-1)).bit_count()))&1) for i in range(6)]
def good(order,f,S):
 ss=sign(f);z=[ss[i] for i,v in enumerate(order) if S>>v&1]
 return len(z)%2==1 and all(a!=b for a,b in zip(z,z[1:]))
def checks():
 count=two=0
 for tail in permutations(range(1,6)):
  B=(0,)+tail
  for r in F:
   for b in F:
    common=[s for s in range(1,64) if s.bit_count() in (3,5) and good(range(6),r,s) and good(B,b,s)]
    assert common,(B,r,b)
    count+=1
    if not any(s.bit_count()==3 for s in common):two+=1
 print('PASS',count,'two-only',two)
def example():
 w=[0,1,12,13,2,3,9,8,4,5,10,9,6,7,11,10,0,7,14,13,6,5,8,15,4,3,12,11,2,1,15,14]
 k=8;n=17;m=16
 pos=[[i for i,x in enumerate(w) if x==v] for v in range(m)]
 A=[sum(1<<j for j,(c,d) in enumerate(pos) if j!=v and ((a<c<b)!=(a<d<b))) for v,(a,b) in enumerate(pos)]
 assert A==[14846,49153,61441,59393,60161,27137,27649,3073,27153,1328,2752,62969,51205,18813,14718,6174]
 assert A[0]&255==254 and all(A[i]&255==1 for i in range(1,k)) and not A[0]>>9&1
 for S in range(1,1<<(m-1)):
  if 2<=S.bit_count()<=m-2:
   cross={A[i]&((1<<m)-1^S) for i in range(m) if S>>i&1}-{0}
   assert len(cross)>=2
 R=[]
 for c,t in [(0,0),(1,9)]:
  labels=[w[4*(i//2)+2*c+i%2] for i in range(m)]
  mate=[next(j for j,x in enumerate(labels) if j!=i and x==v) for i,v in enumerate(labels)]
  st=labels.index(t);u=st;cyc=[0]
  while True:
   cyc.append((u+c)%m+1);u^=1;cyc.append((u+c)%m+1);u=mate[u]
   if u==st:break
  assert len(cyc)==n and len(set(cyc))==n
  R.append(cyc)
 inv={x:i for i,x in enumerate(R[0])};blue=[inv[x] for x in R[1]]
 assert blue==[0,6,9,11,8,3,1,15,12,5,2,7,4,14,16,10,13]
 def intervals(c):return {sum(1<<c[(i+j)%n] for j in range(l)) for i in range(n) for l in range(2,n-1)}
 assert not intervals(range(n))&intervals(blue)
 s=[2,0,1,1,0,1,0,1,0,0,0,1,1,1,1,0]
 assert all(sum(1 for j in range(m) if A[i]>>j&1 and s[i]!=s[j])%2==(i in (0,9)) for i in range(m))
 t=0;C=[[] for _ in range(4)]
 for i,c in enumerate(w):
  t^=(1,2,3)[s[c]]
  if i%2==1:C[t].append(inv[(i//2+1)%m+1])
 assert t==0
 C=[sorted(c) for c in C]+[[0]]
 assert C==[[1,4,7,12,15],[10,13,16],[2,5,6,9,14],[3,8,11],[0]]
 for order in [list(range(n)),blue]:
  p={v:i for i,v in enumerate(order)}
  for X in C:
   z=sorted(p[v] for v in X)
   assert all((b-a)%2 for a,b in zip(z,z[1:])) and (z[0]+n-z[-1])%2
 print('PASS literal n17 reconstruction, irreducibility, split-primality and five classes')
if __name__=='__main__':checks();example()
