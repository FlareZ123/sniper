"""Exact entropy witness; no floating point or numerical optimizer."""
from collections import Counter
from SubmodularSourceObstruction88 import tree, path

outcomes = (1,2,20,29)
powers = Counter()
for mask,(a,b) in enumerate(zip(tree,path)):
    c=a-b
    powers[4] += 4*c
    for d in Counter(x&mask for x in outcomes).values():
        powers[d] -= c*d
assert powers[4] == -16 and powers[2] == 42 and powers[3] == -6
num=den=1
for d,e in powers.items():
    if e>0:num*=d**e
    else:den*=d**(-e)
from math import gcd
g=gcd(num,den)
assert (num//g,den//g)==(1024,729)
print("PASS: exact entropy sum difference = log2(1024/729)/4 > 0")
