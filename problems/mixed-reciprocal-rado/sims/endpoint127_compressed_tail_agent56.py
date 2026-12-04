from fractions import Fraction as F
from math import gcd

C=F(6235866585450458940613922521029289879444904850,395980493)
q,p=(127/C).as_integer_ratio()
assert (q,p)==(50289522611,6235866585450458940613922521029289879444904850)
d1,d2=3456704901,46832817710
assert d1+d2==q and p%d1==0 and p%d2==0
assert F(1,p//d1)+F(1,p//d2)==127/C
assert gcd(q,p)==1
w={13:3,25:4,26:1,30:1,37:1,39:1,47:2,49:1,59:5,67:1,
   71:1,73:1,82:1,83:1,86:1,89:2,97:1,101:2,103:3,107:1,
   109:1,121:7,122:1,124:1,133:1,142:1,146:1,162:1,164:1,
   177:2,187:2,194:1,205:1,209:1,212:1,222:1,226:1}
assert min(w)>=2 and max(w)==226 and all(c>0 for c in w.values())
assert sum(w.values())==59
assert sum(F(c,x) for x,c in w.items())==1-1/(2*C)
cut=C/226
assert cut==F(27592330024117074958468683721368539289579225,395980493)
assert cut/(C/242)==F(121,113)
print("PASS: endpoint 127, exact 59-term cap-226 witness, cutoff",cut)
