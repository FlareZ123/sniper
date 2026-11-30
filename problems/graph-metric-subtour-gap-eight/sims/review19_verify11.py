from fractions import Fraction
from collections import Counter
n=11
E=[(i,j) for j in range(1,n) for i in range(j)]
h=Counter(); eq=[]; c=0
for base,row in zip(open('residual11b.txt'),open('packs11.txt'),strict=True):
    m,T,b=map(int,base.split())
    mm,tt,L,s,w=row.split()
    assert (m,T)==(int(mm),int(tt))
    L=Fraction(L); s=int(s)
    ws=[tuple(map(int,p.split(':'))) for p in w.split(',')]
    assert s>0 and all(0<=j<1023 and v>=0 for j,v in ws)
    assert all(sum(v for j,v in ws if ((2*j+2)>>u&1)!=((2*j+2)>>vtx&1))<=s for k,(u,vtx) in enumerate(E) if m>>k&1)
    assert L==max(Fraction(b),Fraction(2*sum(v for j,v in ws),s))
    assert 7*L>=6*T
    if 7*L==6*T: eq.append((m,T,L))
    h[T/L]+=1;c+=1
assert c==168560 and eq==[(2001111435314336,14,Fraction(12))]
print('count',c,'equality',eq,'hist',sorted(h.items()))
