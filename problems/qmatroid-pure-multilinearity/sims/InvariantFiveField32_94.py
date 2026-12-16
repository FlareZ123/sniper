# GF(32) with x^5+x^2+1 (irreducible).
def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
  if a&32:a^=37
 return c
assert all(len({mul(a,b) for b in range(32)})==32 for a in range(1,32))
def span(xs):
 s={0}
 for x in xs:s|={x^y for y in s}
 return frozenset(s)
def subs(n,k):
 a={frozenset({0})}
 for i in range(k):a={span(list(s)+[x]) for s in a for x in range(1,1<<n) if x not in s}
 return a
def orb(s):return min(tuple(sorted(mul(x,a) for x in s)) for a in range(1,32))
def basis(s):
 b=[];v={0}
 for x in sorted(s):
  if x not in v:b.append(x);v|={x^y for y in v}
 return b
P=subs(5,2);T=subs(5,3)
po=sorted({orb(s) for s in P});to=sorted({orb(s) for s in T})
assert len(P)==len(T)==155 and len(po)==len(to)==5
for S,O in ((P,po),(T,to)):
 assert all(len({frozenset(mul(x,a) for x in s) for a in range(1,32)})==31 for s in O)
 assert {frozenset(mul(x,a) for x in s) for a in range(1,32) for s in O}==S
print('orbits',len(po),len(to),po,to)
for i,t in enumerate(to):
 bs=basis(t);print('T',i,bs)
 for j,e in enumerate(po):
  e=set(e);q={}
  for x in range(32):
   if x not in q:
    z=len(set(q.values()))
    for y in e:q[x^y]=z
  assert len(set(q.values()))==8
  assert all(q[a^b]==q[a]^q[b] for a in range(32) for b in range(32))
  ts={sum(q[mul(b,a)]<<(3*k) for k,b in enumerate(bs)) for a in range(32)}
  assert len(ts)==32 and all(a^b in ts for a in ts for b in ts)
  n=sum(1 for a in range(1,32) if e<=set(mul(a,x) for x in t))
  r1={0}
  for x in range(1,8):
   for y in range(1,8):r1.add(sum(y<<(3*k) for k in range(3) if x>>k&1))
  covered={a^b for a in ts for b in r1}
  missing=set(range(512))-covered
  assert len(r1)==50 and len(missing)%32==0
  assert not missing
  print('  E',j,'N',n,'holes',len(missing)//32)
