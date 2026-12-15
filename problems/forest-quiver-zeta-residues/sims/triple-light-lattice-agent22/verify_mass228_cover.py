#!/usr/bin/env python3
"""Independent finite combinatorial check of the recorded terminal subcover."""
from affine import unrestricted_cases
from itertools import product,combinations_with_replacement
from collections import defaultdict
import csv
d=14;N=3*d;cs=unrestricted_cases(d,5);cover=defaultdict(set);nodes=leaves=count=0
def pts(B):
    return {t for t in product(*(range(a,b+1) for a,b in B)) if t[0]<=t[1]<=t[2]}
for row in csv.DictReader(open('mass228-coverage.csv')):
    i=int(row['box']);B=[tuple(map(int,s.split('-')))for s in row['thresholds'].split(';')]
    assert 0<=i<len(cs);p=pts(B)
    assert p<=pts(cs[i]) and not (p&cover[i]);cover[i]|=p
    count+=1;nodes+=int(row['nodes']);leaves+=int(row['points'])
assert set(cover)==set(range(len(cs)))
assert all(cover[i]==pts(b)for i,b in enumerate(cs))
U=set.union(*cover.values());V={(N+1-c,N+1-b,N+1-a)for a,b,c in U}
assert U|V==set(combinations_with_replacement(range(1,N+1),3))
assert (len(cs),count,nodes,leaves)==(85,109,18615368,62)
print('complete combinatorial cover:',len(U|V),'threshold triples; terminal regions',count)
