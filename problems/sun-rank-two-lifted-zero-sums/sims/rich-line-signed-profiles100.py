"""Necessary signed-class envelopes, not a feasibility census."""
from functools import lru_cache

def partitions(n, k, cap):
    if n == 0:
        yield (0,) * k
        return
    if k == 0 or n > cap * k:
        return
    for a in range(min(n, cap), (n+k-1)//k-1, -1):
        for r in partitions(n-a, k-1, a):
            yield (a,) + r

def growth(p, m):
    m = sorted(m, reverse=True)
    return sum((m[i]-(m[i+1] if i+1<len(m) else 0)) *
               min(p-1, (i+1)*(i+2)//2) for i in range(len(m)))

@lru_cache(maxsize=None)
def balanced(p, m, threshold, extra):
    odds = [i for i,x in enumerate(m) if x % 2]
    a = [x//2 for x in m]
    # Exchange the two parts to fix the final odd extra to side B.
    for bits in range(1 << max(0,len(odds)-1)):
        for j,i in enumerate(odds):
            a[i] = m[i]//2 + (bits >> j & 1)
        b = [x-y for x,y in zip(m,a)]
        ca, cb = growth(p,a), growth(p,b)
        if min(ca,cb) >= threshold and max(ca,cb) >= threshold+extra:
            return True
    return False

def reject(p, m):
    if balanced(p,m,p-1,1):
        return True
    for i,x in enumerate(m):
        if not x or (i and x == m[i-1]):
            continue
        mm = list(m)
        mm[i] -= 1
        mm.sort(reverse=True)
        if balanced(p,tuple(mm),p-1,0):
            return True
    return False

expected = {13: (3220,2823), 17: (21401,20323), 19: (50793,49133)}
for p in (13,17,19):
    h = (p-1)//2
    caps = [0]*p
    nprofiles = rejects = 0
    for N in range(1,2*p-1):
        for m in partitions(N,h,2*p-2):
            nprofiles += 1
            if reject(p,m):
                rejects += 1
                continue
            # Every point-height cap a permits at most 2a in one sign class.
            for a in range((m[0]+1)//2,p):
                caps[a] = max(caps[a],N)
    assert (nprofiles,rejects)==expected[p], (p,nprofiles,rejects)
    print(p,"profiles",nprofiles,"reject",rejects,"caps",caps,flush=True)
for h in range(3,1000):
    M = (7*h+1)//2
    assert 3*(M-2*h)>=2*(2*h+1)
    assert 2*M-4*h>=3*h
    assert 3*h-1+(h+1)//2==(7*h-1)//2
    assert h-1+2*((h+1)//2)<=2*h
print("sharp rich-line arithmetic OK")
