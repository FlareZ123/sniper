"""Independent endpoint-seeded ladder coverage; no graph package required."""
from pathlib import Path
from math import comb
B = 150
small = set(map(int, Path('prime-spectrum.txt').read_text().split()))
missing = {1,2,3,4,5,6,8,9,10,11,12,13,15,16,17,18,19,20,21,23,24,25,
           27,29,31,32,33,34,35,36,37,40,42,43,44,45,48,51,54,56,58,59,
           62,64,67,68,70,75,78,86,90,107,112,115,123,131}
assert small == set(range(1,214)) - missing
nontrivial = [tuple(map(int, line.split())) for line in Path('prime-gadgets.txt').read_text().splitlines()]
assert len(nontrivial) == 68 and all(p>=1 and w>=0 for p,w in nontrivial)
alltypes = [(1,0)] + nontrivial
# Choose one genuine network at each endpoint, then one arbitrary connection
# for each of the two remaining endpoint rungs. Each multiset with at least
# two genuine and at least four total connections admits this partition.
R = [1] + [0]*B
for types in (nontrivial, nontrivial, alltypes, alltypes):
    T = [0]*(B+1)
    for S,mask in enumerate(R):
        if mask:
            for p,w in types:
                if S+p<=B:
                    T[S+p] |= mask << w
    R = T
# Add interior rungs in increasing total path budget.
for S in range(B+1):
    if R[S]:
        for p,w in alltypes:
            if S+p<=B:
                R[S+p] |= R[S] << w
attain = set()
for S,m in enumerate(R):
    while m:
        bit=m&-m
        C=comb(S,2)-(bit.bit_length()-1)
        if 1<=C<=2498: attain.add(C)
        m ^= bit
assert len(attain)==2383
assert attain|small == set(range(1,2499))-missing
# Independent residue check of the infinite interval construction.
for r in range(77):
    found = False
    for a in range(45):
        for b in range(10):
            for c in range(7):
                W = 3*a+14*b+22*c
                if W%77==r and W<=132 and 77*(4*a+7*b+8*c)<=14*W+3122:
                    found=True
    assert found, r
assert (77*(73-10)-3122)//14==123
assert (77*(74-10)-3122)//14==129
print('small',len(small),'ladder',len(attain),'union',len(attain|small),'missing',len(missing),'residues',77)
