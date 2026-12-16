"""Exact arithmetic checks for the new residual and semigroup theorem."""
from fractions import Fraction as F
from math import gcd,isqrt,lcm
from pathlib import Path
C0=F(4693559110784424071552988327071891520,52541)
C1=F(6678761944584576789489073832692234651243440,27907788397)
C2=F(1237265804266773916927171439960703607513809600,314970860837)
rows=[]
for line in Path(__file__).with_name("partition_crt_104_112_agent65.tsv").read_text().splitlines():
    if not line or line.startswith("#"):continue
    n,L,R,*_=line.split()
    n,L,R=map(int,(n,L,R))
    assert L==lcm(*range(1,n+1))
    C=F(L,R)
    assert C==({**dict.fromkeys(range(104,107),C0),**dict.fromkeys(range(107,109),C1),**dict.fromkeys(range(109,113),C2)})[n]
    rows.append(n)
assert rows==list(range(104,113)) and C0<C1<C2
for b,C,d1,d2 in [(107,C0,1957,5619930),(109,C1,115047609701,2926901325572)]:
    f=F(b)/C;q,p=f.numerator,f.denominator
    assert d1+d2==q and p%d1==0 and p%d2==0
    assert F(1,p//d1)+F(1,p//d2)==f
w={29:3,49:3,51:1,58:1,59:2,61:2,62:1,64:1,65:1,67:2,69:1,71:2,73:2,74:1,75:1,77:2,79:1,82:1,83:11,87:2,89:2,90:1,91:1,93:1,94:1,95:1,97:3,101:2,103:6,107:5,108:1,109:12}
assert sum(w.values())==77 and max(w)==109
assert 1-sum(F(c,x) for x,c in w.items())==1/C2
cut=F(5675531212232907875812713027342677098687200,314970860837)
assert cut==C2/218

def divisors(n):return {d for x in range(1,isqrt(n)+1) if n%x==0 for d in (x,n//x)}
p,q,v,u,w=1950,37,78,65,75
assert p%v==p%u==p%w==0
a,d=v-u,v-w
g=gcd(a,d);c=(a//g-1)*(d//g-1)
assert gcd(g,q)==1 and g*(c+q-1)<=v
assert not any((e+p)%q==0 for e in divisors(p*p))
ds=divisors(p)
assert not any(gcd(j-i,q)==1 and (j-i)*(q-1)<=j for j in ds for i in ds if i<j)
for t0 in range(q):
    t=100*q+t0
    z=g*(c+(v*t*pow(g,-1,q)-c)%q)
    assert z<=v and (v*t-z)%q==0
    for A in range(z//a+1):
        if (z-a*A)%d==0:
            B=(z-a*A)//d;break
    else:raise AssertionError("no semigroup representation")
    m=(v*t-z)//q
    X,Y,Z=(p*m//j for j in (v,u,w))
    assert min(X,Y,Z)>=F((t-1)*p,q)
    assert t>=A+B
    assert F(t-A-B,X)+F(A,Y)+F(B,Z)==F(q,p)
print("PASS: nine new rows' arithmetic, two endpoint repairs, 77-term witness, cutoff, 37 strict semigroup residues")
