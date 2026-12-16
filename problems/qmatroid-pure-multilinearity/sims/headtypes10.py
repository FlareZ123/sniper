# Independent polynomial factor/orbit enumeration, no source imports.
from itertools import product

def deg(x): return x.bit_length()-1

def pmul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
 return c

def rem(a,b):
 while a and deg(a)>=deg(b):a^=b<<(deg(a)-deg(b))
 return a

def irreducibles(d):
 return [p for p in range((1<<d)|1,1<<(d+1),2) if all(rem(p,f) for k in range(1,d//2+1) for f in range(1<<k,1<<(k+1)))]

def reciprocal(p):return sum(((p>>i)&1)<<(deg(p)-i) for i in range(deg(p)+1))
def shift(p):
 a=0
 for i in range(deg(p),-1,-1):a=pmul(a,3)^((p>>i)&1)
 return a
# primary factors are (polynomial, partition of its multiplicity).
F={d:irreducibles(d) for d in range(2,8)}
assert [len(F[d]) for d in (2,3,4,5,7)]==[1,2,3,6,18]
T={((p,(1,)),) for p in F[7]}
for a,b in product(F[2],F[5]):T.add(tuple(sorted(((a,(1,)),(b,(1,))))))
for a,b in product(F[3],F[4]):T.add(tuple(sorted(((a,(1,)),(b,(1,))))))
for b in F[3]:
 for part in ((2,),(1,1)):T.add(tuple(sorted(((7,part),(b,(1,))))))
assert len(T)==34

def code(t):
 if any(len(part)>1 for p,part in t):return 0
 f=1
 for p,part in t:
  for _ in range(sum(part)):f=pmul(f,p)
 return f
O=[]
while T:
 x=min(T);orb={x};front=[x]
 while front:
  y=front.pop()
  for tr in (reciprocal,shift):
   z=tuple(sorted((tr(p),part) for p,part in y))
   if z not in orb:orb.add(z);front.append(z)
 assert orb<=T;T-=orb;O.append(orb)
reps={0,131,137,157,251,151,173}
assert len(O)==7
for o in O:
 cs={code(t) for t in o};r=cs&reps;assert len(r)==1; print('representative',next(iter(r)),'orbit',len(o),'codes',sorted(cs))
