"""Exact certificates extending the balanced good-cross obstruction.
Allows one exceptional projection (including zero), and rescaled type-5
slope at a zero effective projection. No field enumeration.
"""
from collections import defaultdict
from good_cross_certificate_agent10 import CERTS as PURE, E, U, CAP, hit, clean

# j, interior extra set, rows (v, shifts, exceptional bit, multiplier, exponent), RHS.
DATA = [
 [0,[6,10],[[5,[0,0,0,-1],0,-1,[0,0,1,1]],[5,[0,0,0,-1],1,1,[0,0,1,0]],[6,[0,0,0,0],0,1,[1,0,0,1]],[6,[0,0,0,0],1,-1,[1,0,0,0]]],[[[0,0,1,0],1],[[0,0,1,1],-1],[[1,0,0,0],-1],[[1,0,0,1],1]]],
 [0,[6,7],[[4,[-1,1,0,0],0,-1,[0,0,0,1]],[4,[-1,1,0,0],1,1,[0,0,0,0]],[4,[0,0,0,0],0,1,[1,0,0,1]],[4,[0,0,0,0],1,-1,[1,0,0,0]]],[[[0,0,0,0],1],[[0,0,0,1],-1],[[1,0,0,0],-1],[[1,0,0,1],1]]],
 [0,[6,7],[[4,[-1,0,0,1],0,-1,[0,0,0,1]],[4,[-1,0,0,1],1,1,[0,0,0,0]],[4,[0,0,0,0],0,1,[0,0,1,1]],[4,[0,0,0,0],1,-1,[0,0,1,0]],[12,[0,0,0,0],0,1,[0,1,0,1]],[12,[0,0,0,0],1,-1,[0,1,0,0]]],[[[0,0,0,0],1],[[0,0,0,1],-1],[[0,0,1,0],-1],[[0,0,1,1],1],[[0,1,0,0],-1],[[0,1,0,1],1]]],
 [2,[6,10],[[5,[0,0,0,-1],0,-1,[0,0,1,1]],[5,[0,0,0,-1],1,1,[0,0,1,0]],[6,[0,0,0,0],0,1,[1,0,0,1]],[6,[0,0,0,0],1,-1,[1,0,0,0]]],[[[0,0,1,0],1],[[0,0,1,1],-1],[[1,0,0,0],-1],[[1,0,0,1],1]]],
 [2,[6,7,9],[[0,[0,1,-1,0],0,1,[0,0,0,1]],[0,[0,1,-1,0],1,-1,[0,0,0,0]],[0,[1,0,-1,0],0,-1,[1,0,0,1]],[0,[1,0,-1,0],1,1,[1,0,0,0]],[4,[0,0,-1,0],0,1,[0,0,1,1]],[4,[0,0,-1,0],1,-1,[0,0,1,0]]],[[[0,0,0,0],-1],[[0,0,0,1],1],[[0,0,1,0],-1],[[0,0,1,1],1],[[1,0,0,0],1],[[1,0,0,1],-1]]]
]
CERTS = [(j,Q,rows,{tuple(e):a for e,a in rhs}) for j,Q,rows,rhs in DATA]

def check():
 # The old 24-row identities also hold after scaling the type-5 slope by 1/x.
 # All x-exponents in every resulting term are nonnegative, so x=0 is legal.
 for Q0,rows,want in PURE:
  L=defaultdict(int); R=defaultdict(int)
  for v,d,a,e in rows:
   assert e[0]>=0
   Q=set(Q0)^set(g for g in U if hit(v,g))
   R[e]+=a
   for w in range(16):
    G=sum(hit(w,g)*(1-2*int(g in Q)) for g in U)+sum(hit(w,g)*(1-2*t) for g,t in zip(E,d))
    if G:continue
    z=tuple(1-t if hit(w,g) else t for g,t in zip(E,d)); s=sum(z)
    if s<-1:continue
    assert s<=0 and z[1] in (0,1)
    ex=tuple(b+t for b,t in zip(e,z[1:]));assert ex[0]>=0
    if s==-1:L[v^w,0,ex]+=a
    else:
     L[v^w,1,ex]+=a
     for j in range(3):
      if not z[j]:continue
      f=(ex[0]-1,*ex[1:]) if j==1 else ex
      assert f[0]>=0
      L[v^w,2+j,f]+=a*z[j]
  assert not clean(L) and clean(R)==want
 for j,Q0,rows,want in CERTS:
  L=defaultdict(int);R=defaultdict(int)
  for v,d,b,a,e in rows:
   assert all(-c<=t<=c+1 for t,c in zip(d,CAP))
   assert b in (0,1) and 0<=2+d[j]-b<=4
   assert e[3]>=0
   Q=set(Q0)^set(g for g in U if hit(v,g));assert sum(d)+len(Q)==3
   gaps=[sum(hit(w,g)*(1-2*int(g in Q)) for g in U)+sum(hit(w,g)*(1-2*t) for g,t in zip(E,d)) for w in range(16)]
   assert min(gaps)==0
   R[tuple(e)]+=a
   for w,G in enumerate(gaps):
    if G:continue
    z=tuple(1-t if hit(w,g) else t for g,t in zip(E,d)); s=sum(z)
    bp=b^hit(w,E[j]);assert 0<=2+z[j]-bp<=4
    assert s<=0
    if s<-1:continue
    ex=tuple(a+t for a,t in zip(e,(*z[1:],bp)))
    if s==-1:L[v^w,0,ex]+=a
    else:
     L[v^w,1,ex]+=a
     for h in range(3):L[v^w,2+h,ex]+=a*z[h]
     if bp:
      f=tuple(a+t for a,t in zip(e,(*z[1:],0)))
      L[v^w,5,f]+=a
  assert not clean(L),(j,Q0,clean(L))
  assert clean(R)==want,(j,Q0,clean(R),want)
 print('PASS: rescaled old 24 rows and five new outlier certificates (24 rows); all polynomial at exceptional ratio zero')
if __name__=='__main__':check()
