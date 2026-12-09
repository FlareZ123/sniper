from math import exp
W = """01210212021012021201210
012102120210201021201210
0121021202102012021201210
01210212021020121021201210
0121021201210
012102010212021012021201210
0121020102120210121021201210
01210201021201210212010201210
012102010212012102012021201210
0121021201020120210201021201210
01210212021020102101201021201210
012102010212021012102012021201210
0121020102120121020120212010201210
01210201021201210212021012021201210""".split()
assert sorted(map(len,W)) == [13]+list(range(23,36))
C = [''.join(str((int(c)+a)%3) for c in w) for a in range(3) for w in W]
assert len(set(C)) == 42
assert all(not v.startswith(u) for u in C for v in C if u!=v)
print('PASS: all 42 compatible guide words form a prefix code')
for gamma in (1.3017597,1.3017619):
    lo,hi=0.,1.
    for _ in range(100):
        x=(lo+hi)/2
        if gamma*sum(exp(-len(w)*x) for w in W)>1: lo=x
        else: hi=x
    print('gamma',gamma,'uniform',gamma**(1/35),'sparse limit',exp((lo+hi)/2))
