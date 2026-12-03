"""Exact certificates for the range-bounded cone/lattice hole (Agent35).
No dependencies other than Python 3. No optimization solver is used.
"""
from collections import Counter
from math import gcd
U=(7,-8,-4,6); V=(-2,-7,1,-3)
H1=((-1,-1,1,-1),(1,-1,1,1),(-1,-1,-1,1),(1,-1,-1,-1))
H2=((-1,1,-1,1),(-1,-1,-1,-1),(1,1,-1,-1),(-1,1,1,-1))
def frames(u):
 return (tuple(2*x for x in u),)+tuple(tuple(sum(a*b for a,b in zip(row,u)) for row in H) for H in (H1,H2))
F=frames(U)+frames(V)
def labels(t,c):
 return tuple((c if i<2 else -c)+s*a for i,a in enumerate(F[t]) for s in (-1,1))
def legal_keys(h=1):
 N=48*h
 return [(t,c) for t,f in enumerate(F) for c in range(-N+1+max(map(abs,f)),N-max(map(abs,f))) if c%2!=f[0]%2 and len(set(labels(t,c)))==8]

def check(weights,k,h=1,positive=False):
 keys=set(legal_keys(h));assert set(weights)<=keys
 assert all(isinstance(w,int) for w in weights.values())
 if positive:assert all(w>=0 for w in weights.values())
 cnt=Counter();types=Counter()
 for (t,c),w in weights.items():
  types[t]+=w
  for l in labels(t,c):cnt[l]+=w
 assert all(types[t]==k*h for t in range(6))
 assert all(cnt[l]==k for l in range(-48*h+1,48*h,2))
 assert all(-48*h<l<48*h for l in cnt)

def symmetric(d):
 return {(t,s*c):v for t,row in enumerate(d) for c,v in row.items() for s in (-1,1)}
P12=symmetric([
 {31:5,17:1}, {28:1,26:1,24:2,18:1,8:1}, {18:1,8:2,6:2,0:2},
 {33:1,31:1,27:1,7:3}, {34:4,28:1,6:1}, {36:2,34:3,22:1}])
Q=548700
EXTRA=symmetric([
 {17:6307,29:1107,31:256904},
 {4:21832,12:4484,16:20096,18:30892,20:23410,24:105389,26:56811,30:986},
 {0:97630,6:144533,8:52569,16:22163},
 {7:108874,11:6559,27:68700,31:60305,33:18208},
 {6:9466,8:15340,26:27812,28:35843,34:173767},
 {10:38532,34:129877,36:93819}])
P={key:836+EXTRA.get(key,0) for key in legal_keys()}
# Signed integer solution of A x=b on the SAME legal columns.
S={(t,c):v for t,row in enumerate([
 {-31:-341016134,-29:-95400110,-27:247031143,-25:-44288680,-23:328303947,-21:70180111,-19:173441300,-17:13472279,-15:33823926,-9:151727895,5:-109545463,7:356557722,19:-561150327,21:-624742462,23:401604854},
 {-30:341016135,-26:-588047278,-24:314517288,-22:-259114582,-4:-178549326,0:274170231,4:-63134100,18:-111813412,20:270955045},
 {-6:-47296204,8:413213024,14:-365916819},
 {-21:226338027,-19:-402944446,-17:-618785703,11:280144230,19:833183120,21:110240703,27:-428175930},
 {-28:-517259750,-22:-112616183,-20:-237746740,-18:-52675920,14:-430296130,22:450909625,24:365401344,26:534283755},
 {-34:436416245,-26:-144627719,-24:-26273112,-20:568453248,16:9501100,18:-776275006,24:186661583,30:-253856339,36:1}]) for c,v in row.items()}

def outer_moves():
 # Index k represents the odd magnitude 2*k+1. Bit 2*k+r is track r.
 # Each translated tile has its minimum magnitude at k=0.
 out=[]
 for f in F:
  D=max(map(abs,f))
  for orient in (0,1):
   bits=[2*((D+s*a)//2)+(i//2)^orient for i,a in enumerate(f) for s in (-1,1)]
   assert len(set(bits))==8 and min(bits)//2==0
   out.append(sum(1<<j for j in bits))
 return out

def outer_check():
 moves=outer_moves();queue=[0];seen={0};edges=0;returns=0
 for m in queue:
  # At least one of bits 0,1 is zero. Choose first unfilled track.
  r=m&1
  for s in moves:
   if not (s>>r)&1 or m&s:continue
   M=m|s
   while M&3==3:M>>=2
   edges+=1;returns+=M==0
   if M not in seen:seen.add(M);queue.append(M)
 assert (len(seen),edges,returns)==(26,25,0)
 return len(seen),edges,returns

def lift(weights,h):
 out=Counter()
 for (t,c),w in weights.items():
  for j in range(h):out[t,c+48*(2*j-h+1)]+=w
 return dict(out)

if __name__=='__main__':
 assert gcd(*U,*V)==1
 assert U[2]%2==U[3]%2==0 and U[0]%2!=U[1]%2
 assert V[2]%2==V[3]%2==1 and V[0]%2!=V[1]%2
 assert all(len(set(map(abs,f)))==4 and min(map(abs,f))>0 for f in F)
 assert max(abs(a) for f in F for a in f)==25
 assert len(legal_keys())==150 and min(P.values())==836
 check(P12,12,positive=True);check(P,Q,positive=True);check(S,1)
 M=max(((-S.get(key,0))*(Q-1)+w-1)//w for key,w in P.items())
 print('outer graph',outer_check())
 print('legal columns',len(legal_keys()),'signed support',len(S),'multiplicity',Q,'minimum',min(P.values()),'conductor bound',Q*M)
 for h in (1,2,3,7):
  check(lift(P12,h),12,h,True);check(lift(P,h),Q,h,True);check(lift(S,h),1,h)
  for r in (0,1,Q-1):
   W={key:M*w+r*S.get(key,0) for key,w in P.items()}
   check(lift(W,h),M*Q+r,h,True)
 print('PASS')
