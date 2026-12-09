#!/usr/bin/env python3
'''Replay the short Cayley classification, using exact C++ executables.
Run from sims directory after compiling census.cpp and target_dp.cpp as
./census and ./target_dp. The word-class upper bounds come from symmetry
and Jelinek--Mansour (EJC 16 (2009), R58, Appendix A, Tables 1--2).
'''
import subprocess
from itertools import product

def packed(m):
    return {''.join(map(str,p)) for p in product(range(1,m+1),repeat=m)
            if set(p)==set(range(1,max(p)+1))}

def rep(p):
    c=''.join(str(int(max(p))+1-int(x)) for x in p)
    return min(p,p[::-1],c,c[::-1])

bounds={1:1,2:2,3:3,4:16,5:116}
# At m=4 there are 24 reversal/complement orbits and reductions
# 1+1+3+3=8 from four disjoint classes in Table 1.
# At m=5 there are 143 orbits and reductions 27 from Table 2.
for m,expected in [(4,24),(5,143)]:
    assert len({rep(p) for p in packed(m)})==expected
assert 24-sum([1,1,3,3])==bounds[4]
assert 143-sum([1,1,2,5,1,1,2,5,1,1,2,5])==bounds[5]

def census(m,n):
    rows=subprocess.check_output(['./census',str(m),str(n)],text=True)
    a={r.split()[0]:tuple(map(int,r.split()[1:])) for r in rows.splitlines()}
    assert set(a)==packed(m)
    assert all(len(s)==n-m+1 for s in a.values())
    return a

def target(n,patterns):
    rows=subprocess.check_output(['./target_dp',str(n),*patterns],text=True)
    a={r.split()[0]:int(r.split()[2]) for r in rows.splitlines()}
    assert set(a)==set(patterns)
    return a

for m,n in [(1,3),(2,4),(3,6)]:
    a=census(m,n)
    assert len(set(a.values()))==bounds[m]
    print('PASS',m,bounds[m],flush=True)
a4=census(4,8)
assert len(set(a4.values()))==15
assert a4["1223"]==a4["1332"]
assert target(9,["1223","1332"])=={"1223":4472716,"1332":4472712}
assert 15+1==bounds[4]
print("PASS 4: 16 classes",flush=True)
a=census(5,9)
assert len(set(a.values()))==111
pairs=[('11212','12121'),('11223','11332'),('12123','13232'),
       ('12234','12443'),('13442','14233')]
assert all(a[p]==a[q] for p,q in pairs)
assert len({a[p] for p,q in pairs})==5
patterns=[p for pair in pairs for p in pair]
z=target(10,patterns)
expected={'11212':98890988,'12121':98890980,'11223':94097288,'11332':94097288,
          '12123':93909363,'13232':93909357,'12234':87548792,'12443':87548796,
          '13442':87410614,'14233':87410626}
assert z==expected
assert sum(z[p]!=z[q] for p,q in pairs)==4
z11=target(11,['11223','11332'])
assert z11=={'11223':1445533180,'11332':1445533200}
assert 111+4+1==bounds[5]
print('PASS 5: 116 distinct classes; Cayley and max-refined equivalence coincide for m<=5')
