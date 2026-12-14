"""Integer Laurent-coefficient certificate for the good 2+1+1 shape.
No external libraries. No field enumeration and no rank test.
"""
from collections import defaultdict
E=(4,5,8,12)
U=tuple(g for g in range(4,16) if g not in E)
CAP=(2,0,2,2)
# Each row: (starting word, marked shifts, integer weight,
#            exponents of x,y,z in the weight).
CERTS=(
 ((),(
  (5,(-2,0,1,0),1,(0,0,0)),
  (5,(-1,0,1,-1),-2,(0,0,1)),
  (5,(0,0,1,-2),1,(0,0,2)),
  (9,(1,1,-2,0),1,(0,2,0)),
  (9,(1,1,-1,-1),-2,(0,1,1)),
  (13,(-1,0,-1,1),-2,(0,1,0)),
 ),{(0,0,0):1,(0,2,0):1,(0,0,2):1,(0,1,1):-2,(0,1,0):-2,(0,0,1):-2}),
 ((6,7),(
  (4,(-2,1,0,1),1,(0,0,0)),
  (4,(-1,0,0,1),-1,(1,0,0)),
  (4,(-1,1,0,0),-1,(0,0,1)),
  (4,(0,0,0,0),1,(1,0,1)),
  (12,(-1,1,0,0),-1,(0,1,0)),
  (12,(0,0,0,0),1,(1,1,0)),
 ),{(0,0,0):1,(1,1,0):1,(1,0,1):1,(1,0,0):-1,(0,1,0):-1,(0,0,1):-1}),
 ((6,10),(
  (5,(0,0,0,-1),-1,(0,1,1)),
  (5,(0,0,1,-2),1,(0,0,2)),
  (6,(0,0,0,0),1,(1,1,0)),
  (6,(0,0,1,-1),-1,(1,0,1)),
  (9,(0,0,0,0),1,(1,0,0)),
  (9,(0,1,0,-1),-1,(0,0,1)),
 ),{(1,1,0):1,(1,0,1):-1,(1,0,0):1,(0,1,1):-1,(0,0,2):1,(0,0,1):-1}),
 ((6,7,10),(
  (0,(0,0,-1,1),1,(1,1,0)),
  (0,(0,0,0,0),-1,(1,0,1)),
  (0,(0,1,-2,1),-1,(0,2,0)),
  (0,(0,1,-1,0),1,(0,1,1)),
  (4,(0,0,-1,0),1,(0,1,0)),
  (7,(0,0,0,0),-1,(1,0,0)),
 ),{(1,1,0):1,(1,0,1):-1,(1,0,0):-1,(0,2,0):-1,(0,1,1):1,(0,1,0):1}),
)

def hit(w,g):return (w&g).bit_count()%2

def clean(a):return {k:v for k,v in a.items() if v}
def check():
 for i,(Q0,rows,want) in enumerate(CERTS,1):
  L=defaultdict(int);R=defaultdict(int)
  for v,d,a,e in rows:
   assert all(-c<=t<=c+1 for t,c in zip(d,CAP))
   Q=set(Q0)^set(g for g in U if hit(v,g))
   assert sum(d)+len(Q)==3
   gaps=[sum(hit(w,g)*(1-2*int(g in Q)) for g in U)
        +sum(hit(w,g)*(1-2*t) for g,t in zip(E,d)) for w in range(16)]
   assert min(gaps)==0
   R[e]+=a
   for w,G in enumerate(gaps):
    if G:continue
    z=tuple(1-t if hit(w,g) else t for g,t in zip(E,d))
    s=sum(z)
    assert s<=0
    if s<-1:continue
    # A_v for exterior count p-1; affine B_v(d) for count p.
    ex=tuple(b+t for b,t in zip(e,z[1:]))
    if s==-1:L[v^w,0,ex]+=a
    else:
     L[v^w,1,ex]+=a
     for j in range(3):L[v^w,2+j,ex]+=a*z[j]
  assert not clean(L),(i,clean(L))
  assert clean(R)==want,(i,clean(R),want)
 print('PASS: 24 full profiles, all 384 binary gaps, four exact Laurent identities')
if __name__=='__main__':check()
