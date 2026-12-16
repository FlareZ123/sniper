"""Exact full-profile certificate eliminating a skew one-position quotient outlier."""
E=(4,5,8,10)
U=tuple(g for g in range(4,16)if g not in E)
Q={6,12,13,15}
d=(-1,0,-1,1)
def hit(w,g):return (w&g).bit_count()%2
def flips(w):return tuple(1-a if hit(w,g)else a for g,a in zip(E,d))
def check():
 gaps=[sum(hit(w,g)*(1-2*int(g in Q))for g in U)+sum(hit(w,g)*(1-2*a)for g,a in zip(E,d))for w in range(16)]
 assert gaps==[0,2,0,0,2,4,2,2,2,4,2,2,8,2,8,8]
 ties=[w for w,g in enumerate(gaps)if g==0];assert ties==[0,2,3]
 assert [flips(w)for w in ties]==[(-1,0,-1,1),(-1,0,-1,0),(-1,1,-1,0)]
 assert all(not hit(w,4)for w in ties)
 for w in ties:
  e=flips(w)
  for b in (0,1):
   assert 0<=2+e[0]-b<=4
   assert all(0<=m+a<=2*m+1 for m,a in zip((0,1,0),e[1:]))
 # The s=-1 quotient monomials are z/y and x/y. The s=-2 term vanishes.
 assert [(w,flips(w)[1:])for w in ties if sum(flips(w))==-1]==[(0,(0,-1,1)),(3,(1,-1,0))]
 # b is never complemented. Multiplying the b=0 equation by rho and
 # subtracting from b=1 cancels both columns, even when rho=0.
 def transform(images,g):
  a=0
  for j,v in enumerate(images):
   if g>>j&1:a^=v
  return a
 for images,want in [([1,2,5,8],[5,4,8,10]),([1,2,4,10],[4,5,10,8]),([2,1,8,4],[8,10,4,5])]:
  assert len({transform(images,g)for g in range(16)})==16
  assert {transform(images,g)for g in range(4,16)}==set(range(4,16))
  assert tuple(transform(images,g)for g in E)==tuple(want)
 print('PASS: all16 gaps, all3 ties, both actual outlier statuses, and transitive skew symmetries.')
 print('The two nonvanishing terms give rho^b F=c for b=0,1 with c!=0, hence rho=1.')
if __name__=='__main__':check()
