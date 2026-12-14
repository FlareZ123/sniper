"""Independent exact audit of Agent 41's eleven-index obstruction.

Frozen source blob: dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff.
Uses actual integer divisibility and upper-triangular variance expansion.
"""

from collections import defaultdict
from fractions import Fraction as F

indices=[3,18,72,108,432,648,2592,3888,15552,93312,559872]
A=[-185,370,-240,-315,500,0,-448,192,192,-128,64]
B=[-80,160,180,-420,0,500,-336,-256,444,-296,148]


def expand(vector):
    fixed=F(0)
    unspecified=defaultdict(int)
    for i,m in enumerate(indices):
        for j in range(i,len(indices)):
            low,high=sorted((m,indices[j]))
            coefficient=vector[i]*vector[j]*(1 if i==j else 2)
            if high%low:
                unspecified[(i,j)]+=coefficient
            else:
                quotient=high//low
                covariance=F(1) if quotient==1 else F(1,2) if quotient in (4,6) else F(0)
                fixed+=coefficient*covariance
    return fixed,dict(unspecified)


first,second=expand(A),expand(B)
assert first[0]==15642 and second[0]==-19392
assert set(first[1])==set(second[1])=={(2,3),(4,5),(6,7)}
assert all(first[1][pair]+second[1][pair]==0 for pair in first[1])
assert first[0]+second[0]==-3750
print('Eleven-variable literal-divisibility certificate: PASS')
print('Constants:',first[0],second[0])
print('Unknown coefficients:',first[1],second[1])
print('Variance sum:',first[0]+second[0])
