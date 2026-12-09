# Exact exhaustive checks for the small orders in the three-deficit theorem.
from itertools import product

def prime_field(p):
 return list(range(p)),lambda a,b:(a+b)%p,lambda a,b:(a*b)%p,lambda a:(-a)%p,0,1

def quadratic(F):
 elems,add,mul,neg,zero,one=F
 squares={mul(x,x) for x in elems}
 d=next(x for x in elems if x not in squares)
 def add2(x,y):return (add(x[0],y[0]),add(x[1],y[1]))
 def mul2(x,y):return (add(mul(x[0],y[0]),mul(d,mul(x[1],y[1]))),add(mul(x[0],y[1]),mul(x[1],y[0])))
 def neg2(x):return(neg(x[0]),neg(x[1]))
 return list(product(elems,repeat=2)),add2,mul2,neg2,(zero,zero),(one,zero)

def check(F):
 Fels=F[0];q=len(Fels)
 K=quadratic(F);els,add,mul,neg,zero,one=K
 sq={mul(x,x) for x in els}-{zero}
 idx={x:i for i,x in enumerate(els)}
 adj=[sum(1<<idx[y] for y in els if add(y,neg(x)) in sq) for x in els]
 base=adj[idx[zero]] & adj[idx[one]]
 outside=sum(1<<i for i,x in enumerate(els) if x[1]!=F[4])
 # normalize clique to contain 0,1, then choose one outside point; search remaining common neighbors.
 count=0
 def search(c,k):
  nonlocal count
  count+=1
  if k==0:return True
  while c.bit_count()>=k:
   v=c&-c;c-=v
   if search(c & adj[v.bit_length()-1],k-1):return True
  return False
 c=base&outside
 total=c.bit_count()
 while c:
  v=c&-c;c-=v
  assert not search(base & adj[v.bit_length()-1],q-6),(q,els[v.bit_length()-1])
 print(q,'PASS',total,'outside anchors;',count,'nodes')
for F in [quadratic(prime_field(3)),prime_field(11),prime_field(13)]:check(F)
