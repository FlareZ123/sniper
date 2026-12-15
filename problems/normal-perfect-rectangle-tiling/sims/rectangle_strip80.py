"""Independent exact Fraction validation of the synchronous enclosure table.
No approximation or numerical solution is needed for the certificate.
"""
from fractions import Fraction as Q
D = 10**6
ROWS = [
 [(100000,333334),(100000,250000),(100000,250000),(100000,250000),(100000,250000),(100000,250000)],
 [(282870,315354),(193992,232577),(203464,232577),(203464,232577),(203464,232577),(100000,250000)],
 [(287016,295837),(197784,204286),(207036,213824),(207036,212892),(205229,222137),(100000,250000)],
 [(293530,294992),(201823,203478),(211865,213094),(209983,212361),(207142,221736),(100000,250000)],
 [(293713,294086),(201989,202274),(211998,212402),(210097,211687),(207192,221403),(100000,250000)],
 [(293984,294049),(202159,202240),(212184,212374),(210199,211669),(207256,221391),(100000,250000)],
]

def F(x, ns):
    x = Q(x,D)
    ns = [Q(t,D) for t in ns]
    assert 0 < x < 1 and all(0 < 1-x-y for y in ns)
    return 1/x - 1/(1-x) - sum((1/(1-x-y) for y in ns),Q(0))

# Verify every nested endpoint using the *old* neighbor intervals.
checks=0
for old,new in zip(ROWS,ROWS[1:]):
    assert old[-1] == new[-1]
    for i,((l,u),(a,b)) in enumerate(zip(old[:-1],new[:-1])):
        assert 0 < l <= a <= b <= u < D
        js=[j for j in (i-1,i+1) if 0<=j<len(old)]
        if a>l:
            assert F(a,[old[j][1] for j in js])>0
            checks+=1
        if b<u:
            assert F(b,[old[j][0] for j in js])<0
            checks+=1
assert checks == 50
m=Q(ROWS[-1][1][0],D)
M=Q(1987,1000)
assert m>Q(1,5)
assert 1/(m*M)<M/(1-m)
assert M*M<Q(79,20)
assert 2*(M+1/M)<Q(4981,1000)
print(f'PASS {checks} exact rational endpoint tests; b1 >= {m}; aspect < {M*M}; perimeter < {Q(4981,1000)}')
