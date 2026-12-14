"""Exact split certificate for the t=1 Olson branch (14 or 15 outside terms)."""
from collections import Counter
from itertools import product

# H is horizontal; outside directions are (i,1), i=0,...,4.
# Sign flips translate subset sums, so each coefficient is 1 or 2.
patterns = tuple((a,b) for a in range(4) for b in range(4-a))
idx = {p:i for i,p in enumerate(patterns)}
weights = [a+b for a,b in patterns]
base = len(patterns)
powers = [base**i for i in range(5)]
N = base**5
FULL = (1<<25)-1
shifts = [[((x+c*i)%5)+5*((y+c)%5)
           for y in range(5) for x in range(5)]
          for i in range(5) for c in (1,2)]

def translate(mask, perm):
    out = 0
    while mask:
        bit = mask & -mask
        out |= 1 << perm[bit.bit_length()-1]
        mask ^= bit
    return out

def literal(digits):
    out = {(0,0)}
    for i,d in enumerate(digits):
        a,b = patterns[d]
        for c in [1]*a+[2]*b:
            out |= {((x+c*i)%5,(y+c)%5) for x,y in out}
    return out

masks = [0]*N
masks[0] = 1
for state in range(1,N):
    digits = [(state//p)%base for p in powers]
    for i,d in enumerate(digits):
        a,b = patterns[d]
        if a:
            prev = state+(idx[a-1,b]-d)*powers[i]
            shift = 2*i
            break
        if b:
            prev = state+(idx[a,b-1]-d)*powers[i]
            shift = 2*i+1
            break
    assert prev < state
    masks[state] = masks[prev] | translate(masks[prev],shifts[shift])

sub = [[(idx[c,d],idx[a-c,b-d],c+d)
        for c in range(a+1) for d in range(b+1)] for a,b in patterns]
counts = Counter()
for state in range(N):
    digits = [(state//p)%base for p in powers]
    size = sum(weights[d] for d in digits)
    if size not in (14,15):
        continue
    for parts in product(*(sub[d] for d in digits)):
        if sum(t[2] for t in parts)>size//2:
            continue
        left = sum(t[0]*p for t,p in zip(parts,powers))
        right = sum(t[1]*p for t,p in zip(parts,powers))
        if masks[left]==FULL and masks[right]==FULL:
            # Independently reconstruct both successful literal subset sums.
            assert len(literal([t[0] for t in parts]))==25
            assert len(literal([t[1] for t in parts]))==25
            counts[size]+=1
            break
    else:
        raise AssertionError((size,[patterns[d] for d in digits]))
assert N==100000 and counts=={14:3840,15:1024}
print(f"PASS: {N} masks, {counts[14]} size-14 and {counts[15]} size-15 profiles; {2*sum(counts.values())} literal basis checks")
