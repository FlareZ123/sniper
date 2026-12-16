from fractions import Fraction as F
from math import lcm
from pathlib import Path
C={}
for line in Path(__file__).with_name("maximal_power_113_126_agent65.tsv").read_text().splitlines():
    if not line or line.startswith("#"): continue
    n,L,R,*counts=map(int,line.split())
    assert L==lcm(*range(1,n+1)) and 0<R<L
    C[n+1]=F(L,R)
assert set(C)==set(range(114,128))
assert C[114]==F(1237265804266773916927171439960703607513809600,314970860837)
assert all(C[b]<=C[b+1] for b in range(114,127))
assert [b for b in range(114,127) if C[b]<C[b+1]]==[114,116,121]
for b,d1,d2 in [(114,63305025680,251665835157),(116,170446645296,61295861041),(121,39123952258,17413175983)]:
    f=F(b)/C[b]; q,p=f.numerator,f.denominator
    assert d1+d2==q and p%d1==p%d2==0
    assert F(1,p//d1)+F(1,p//d2)==f
cut=C[122]/242
assert cut==F(25768043741530822068652572400947478840681425,395980493)
print("PASS",cut)
