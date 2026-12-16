from itertools import combinations
from fractions import Fraction
cases=[(2,53,[1,3,4,5,16,21,30,35,46,47,48,50]),(2,56,[0,1,12,15,22,29,32,43,44,48,50,52]),(3,20,[0,1,2,4,7,13]),(3,19,[0,1,2,4,7,12]),(4,97,[28,33,35,38,42,62,77,85,96]),(5,145,[13,60,64,66,72,85,98,111,131,141]),(6,340,[20,35,104,133,162,213,225,232,237,239,260,299])]
for h,w,a in cases:
    assert len(set(a))==len(a)
    s={sum(v)%w for v in combinations(a,h)}
    assert s==set(range(w))
    print(h,w,len(a),len(s),Fraction(w,len(a)**h))
