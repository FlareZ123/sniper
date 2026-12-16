from fractions import Fraction as F
# Each tuple lists (index, coefficient) in u_j = S_(n-j).
H = [
 ((1,2),),
 ((2,4),(3,1)),
 ((2,4),(4,2),(5,2)),
 ((2,4),(3,1),(4,1)),
 ((2,3),(3,2),(4,2)),
 ((2,1),(3,7),(4,1),(5,1)),
 ((2,3),(3,3)),
 ((2,3),(3,3),(5,1)),
 ((2,3),(3,2),(4,2),(5,2),(6,2)),
 ((2,3),(3,2),(4,2),(5,2)),
 ((2,3),(3,2),(4,2),(5,1),(6,3),(7,3)),
]
D = [
 ((2,1),(3,5),(4,3),(5,3)),
 ((3,10),),
 ((2,1),(3,5),(5,9),(6,6)),
 ((2,3),(3,2),(4,2),(5,2)),
 ((2,3),(3,2),(4,2),(5,1)),
]
shifted = [tuple((i+2,3*a) for i,a in row)+((3,3),(4,1),(5,1)) for row in H]
lo, hi = F(2165321,10**6), F(2165322,10**6)
def val(row,x): return sum(F(a)/x**i for i,a in row)
target = ((3,3),(4,13),(5,4),(6,3))
assert val(target,lo)>1>val(target,hi)
def combine(row):
 d={}
 for i,a in row:d[i]=d.get(i,0)+a
 return tuple(sorted(d.items()))
assert combine(shifted[3]) == target
for family in (H,D,shifted):
 for row in family:
  if combine(row)==target:continue
  assert val(row,lo)<1, row
print("PASS 26 strict rational constraints; one characteristic-root equality")
print("2.165321 < beta < 2.165322")
