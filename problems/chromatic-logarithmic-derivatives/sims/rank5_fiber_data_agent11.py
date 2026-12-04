from rank5_band_data_agent11 import autom,cyc,coeff
from rank5_joint_sample_agent17 import SIGNATURES as S,terms
import sys
L=int(sys.argv[1]);low=int(sys.argv[2])
for c,s in S.items():
 p=len(s);g=autom(c);t=terms(c)
 # Choose a full orbit of largest size first. Greedily follow with largest orbit of residual pointwise stabilizer.
 order=[];H=list(g)
 while len(order)<p:
  rem=set(range(p))-set(order);i=max(rem,key=lambda j:(len({a[j] for a in H}),-j));orb=sorted({a[i] for a in H});assert set(orb)<=rem
  order+=orb;H=[a for a in H if all(a[j]==j for j in orb)]
 inv={j:i for i,j in enumerate(order)}
 print(c,order)
 G=[tuple(inv[a[j]] for j in order) for a in g];tt=[(sum(1<<inv[j] for j in range(p) if m>>j&1),k,v) for m,k,v in t]
 with open(f'fiber-band-{c}-{L}-{low}.txt','w') as f:
  print(p,len(g),len(t),file=f)
  for P in G:print(*P,file=f)
  for m,k,v in tt:print(m,k,v,file=f)
  for M in range(48,56):
   z=sum(coeff(cyc(P),M,L,p-10)-coeff(cyc(P),M,low-1,p-10) for P in g);assert z%len(g)==0;print(z//len(g),file=f)
