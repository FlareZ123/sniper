"""Independent four-value reconstruction check (no 16-bit word scan in DFS)."""
from itertools import product, combinations
M=[[0]*16 for _ in range(16)]
for a,b in product(range(16),repeat=2):
 c=0;x=a;y=b
 while y:
  if y&1:c^=x
  y>>=1;x<<=1
  if x&16:x^=19
 M[a][b]=c
P=[[1]*16 for _ in range(16)]
for x in range(16):
 for n in range(1,16):P[x][n]=M[P[x][n-1]][x]
ratio={2,3,8,9,14,15}
allowed=[set(range(16)) if x==0 else {0,x}|{M[x][z] for z in ratio} for x in range(16)]
reps=[25377,31364,28678,50530,39165,4098,4100]
def ev(w):
 a,b,c,d=(w>>(4*i)&15 for i in range(4))
 return tuple(a^M[b][z]^M[c][P[z][4]]^M[d][P[z][5]] for z in range(16))+(d,)
def reconstruct(a,d,p1,p2):
 s=p1^a^d
 c=p2^a^M[P[2][5]][d]^M[2][s]
 b=s^c
 return a|(b<<4)|(c<<8)|(d<<12)
def vals_span(xs):
 s={0}
 for x in xs:s|={x^y for y in s}
 return s
def compat(*es):
 for xs in zip(*es):
  sp=vals_span(xs)
  if len(sp)>4:return False
  if len(sp)==4:
   nz=list(sp-{0})
   if M[nz[1]][P[nz[0]][14]] not in ratio:return False
 return True
def full(*es):return all(len(vals_span(xs))==4 for xs in zip(*es))
for a in reps:
 ea=ev(a)
 assert all(ea[i] for i in (0,16,1,2))
 cand={reconstruct(*vv) for vv in product(*(allowed[ea[i]] for i in (0,16,1,2)))}
 assert len(cand)==4096
 cand=sorted(w for w in cand if w not in (0,a) and compat(ea,ev(w)))
 evs={w:ev(w) for w in cand};evs[a]=ea
 pairs=0;triples=0;full3=0;quads=0;full4=0
 for b in cand:
  if b>(a^b):continue
  pairs+=1
  sp=vals_span((a,b))
  for c in cand:
   if c<=b or c in sp or c>min(c^x for x in sp):continue
   if not compat(ea,evs[b],evs[c]):continue
   triples+=1
   if full(ea,evs[b],evs[c]):full3+=1
   sp3=vals_span((a,b,c))
   for d in cand:
    if d<=c or d in sp3 or d>min(d^x for x in sp3):continue
    if not compat(ea,evs[b],evs[c],evs[d]):continue
    quads+=1
    if full(ea,evs[b],evs[c],evs[d]):full4+=1
 print(a,len(cand),pairs,triples,full3,quads,full4)
