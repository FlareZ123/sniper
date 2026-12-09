"""Exact fixed-middle-color C5 mask certificate, Agent 21."""
import itertools as I
from collections import Counter
Q=range(5)
REPS=(85,332,327,86,204,92,1166,456,283,91,433,1079,369,465,279,1196,63,1132,344,2190)
WITNESSES={
 85: '040304034442332342442433433330042142321112121000000014400332143443',
 332: '440044030442332312421323224004040112301133342004000104112211234342',
 327: '000344030442332324142344403301124042200203311202044112421302032443',
 86: '400304034442332324421330221444114042330003141034201012442000243341',
 204: '440044004442332322141300033444324042200234411002000012121002033443',
 92: '440004034442332312412424223000340142301134342204003102112311234342',
 1166: '400044404402332322311200024344340411230134413402031130020011334423',
 456: '232031000111211113122433431000144022130224413232300100020212334413',
 283: '004004430442332323342400231330344040120203113342344004000212324423',
 91: '004004034442332333412204023031122442303113342200230114141010143342',
 433: '044300400442332323342223433311340440201102323440040132420211014413',
 1079: '000300434402332324341203234431340111200024423402031134410312334423',
 369: '044300030442332342423300434404112012133134313442200030002032244113',
 465: '044304000442332323342434033311140401201014422000344134422031344113',
 279: '000304430442332324342220431331314040220203113042344030000302034423',
 1196: '440040404402332322311220203344314040130223113042344102120001034423',
 63: '000000434442332332413424404334012020133004112434240404040311234342',
 1132: '440040034402332312421323224040040402303112342200200014141311143342',
 344: '444004030442332342423203404044020110331112323400043134420211014413',
 2190: '400044404440332312312424223031340411303232342400200014411331142342',
}
def orbit(m):
 out=set()
 for p in I.permutations(range(4)):
  a=b=0
  for i,j in I.product(range(4),repeat=2):
   if m>>(4*i+j)&1:
    a|=1<<(4*p[i]+p[j]);b|=1<<(4*p[j]+p[i])
  out|={a,b}
 return sorted(out)
def model():
 worlds=[]
 for n in range(5**5):
  w=tuple(n//5**i%5 for i in Q)
  if w[0]==0 and all(w[i]!=w[(i+1)%5] for i in Q):worlds.append(w)
 rows=sorted({(i,w[i-1],w[(i+1)%5]) for w in worlds for i in Q})
 V={};C=[]
 for i,a,b in rows:
  row=[]
  for c in Q:
   if c not in (a,b):
    V[i,a,b,c]=len(V)+1;row.append(V[i,a,b,c])
  C.append(row);C += [[-x,-y] for x,y in I.combinations(row,2)]
 for w in worlds:C.append([V[i,w[i-1],w[(i+1)%5],w[i]] for i in Q])
 x=[V[0,a,b,0] for a,b in I.product(range(1,5),repeat=2)]
 assert (len(worlds),len(rows),len(V),len(C))==(204,66,212,510)
 return worlds,rows,V,C,x
def write_cnf(path,V,C):
 with open(path,'w') as f:
  print('p cnf',len(V),len(C),file=f)
  for c in C:print(*c,0,file=f)
def main():
 worlds,rows,V,C,x=model()
 masks=set()
 for m in REPS:
  assert min(orbit(m))==m
  assert masks.isdisjoint(orbit(m));masks.update(orbit(m))
  for n in orbit(m):C.append([-x[j] for j in range(16) if n>>j&1])
  f=dict(zip(rows,map(int,WITNESSES[m])))
  assert len(WITNESSES[m])==len(rows)
  assert all(f[i,a,b] not in (a,b) for i,a,b in rows)
  assert all(any(f[i,w[i-1],w[(i+1)%5]]==w[i] for i in Q) for w in worlds)
  assert sum(1<<(4*(a-1)+b-1) for a,b in I.product(range(1,5),repeat=2) if f[0,a,b]==0)==m
 assert len(masks)==630 and Counter(m.bit_count() for m in masks)=={4:198,5:360,6:72}
 assert all(a==b or a&b!=a for a in masks for b in masks)
 good=bytearray(65536)
 for m in masks:
  free=65535^m;s=free
  while True:
   good[m|s]=1
   if s==0:break
   s=(s-1)&free
 maximal_bad=[m for m in range(65536) if not good[m] and all(good[m|1<<j] for j in range(16) if not(m>>j&1))]
 assert sum(good)==57600 and len(maximal_bad)==369
 assert len(C)==1140
 write_cnf('c5_center_masks_complete.cnf',V,C)
 packing=[10560,17425,33314,7344132,196744]
 assert sum(m.bit_count() for m in packing)==sum(packing).bit_count()
 for b,m in enumerate(packing):
  p=[c for c in Q if c!=b]
  compressed=sum(1<<(4*i+j) for i,j in I.product(range(4),repeat=2) if m>>(5*p[i]+p[j])&1)
  assert compressed in masks and compressed.bit_count()==m.bit_count()
 print('20 canonical minimal masks, 630 actual; 57600 feasible, 369 maximal infeasible; all 20 literal witnesses checked')
if __name__=='__main__':main()
