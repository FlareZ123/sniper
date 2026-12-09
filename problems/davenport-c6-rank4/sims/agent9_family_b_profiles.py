"""Exact abstract minimum profile census, independent of p and multiplicities."""
from itertools import product, combinations
from collections import Counter, defaultdict

H = range(4)
chars = [[(-1)**((i&j).bit_count()%2) for j in H] for i in H]
rows = {}
for R in range(-1, 6):
    arr = []
    for ds in product(range(-3,4), repeat=3):
        if any((d-R)%2 for d in ds):
            continue
        nums = [R+sum(ds[j-1]*chars[j][b] for j in range(1,4)) for b in H]
        if any(n%4 for n in nums):
            continue
        arr.append((tuple(n//4 for n in nums),ds))
    rows[R] = arr
profiles = []
for R in product(range(-1,6),repeat=3):
    if sum(R) != 3:
        continue
    for a,b,c in product(*(rows[r] for r in R)):
        if any(min(a[1][l]+b[1][l]+c[1][l],
                   a[1][l]-b[1][l]-c[1][l],
                   -a[1][l]+b[1][l]-c[1][l],
                   -a[1][l]-b[1][l]+c[1][l]) < -3 for l in range(3)):
            continue
        profiles.append(a[0]+b[0]+c[0])
W = [[i for i in range(12) if (a&(i+4)).bit_count()%2]
     for a in range(1,16)]
profile_set = set(profiles)
assert len(profiles)==len(profile_set)==30112
classes = defaultdict(list)
for v in profiles:
    assert sum(v)==3
    assert min(v)>=-2 and max(v)<=3
    assert all(2*sum(v[i] for i in w)<=len(w) for w in W)
    orbit = [v]
    for w in W:
        if 2*sum(v[i] for i in w)==len(w):
            t=list(v)
            for i in w:
                t[i]=1-v[i]
            orbit.append(tuple(t))
    assert len(set(orbit))==len(orbit)
    assert all(t in profile_set for t in orbit)
    classes[min(orbit)].append(v)
distribution=Counter(map(len,classes.values()))
assert len(classes)==5824
assert [distribution[i] for i in range(1,10)] == [
    28,132,404,1236,1572,1596,636,204,16]
unique = {v for v,orbit in classes.items() if len(orbit)==1}
good=set()
for j in combinations(range(12),3):
    if len({x//4 for x in j})==1 or (
        len({x//4 for x in j})==3 and (j[0]%4 ^ j[1]%4 ^ j[2]%4)==0):
        good.add(tuple(int(i in j) for i in range(12)))
assert unique==good
for v,orbit in classes.items():
    assert len(orbit)==1+sum(2*sum(v[i] for i in w)==len(w) for w in W)
print(len(profiles),len(classes),sorted(distribution.items()),"PASS")
