"""Exact rational Voronoi-cone certificate for the four sharp C4 codes."""
from fractions import Fraction as F
from itertools import combinations, product
sites={2:(-3,0),3:(-1,1),4:(1,F(1,5)),5:(3,0)}
points={(2,3):(F(-7,4),0),(2,4):(F(-1,2),F(-99,10)),
        (2,5):(0,-21),(3,4):(F(-6,25),0),(3,5):(3,F(17,2)),
        (4,5):(F(199,100),0)}
def distances(p):
    return {i:sum((F(a)-b)**2 for a,b in zip(p,s)) for i,s in sites.items()}
def label(p):
    d=distances(p); return frozenset(i for i,v in d.items() if v==min(d.values()))
for i,p in sites.items(): assert label(p)=={i}
for pair,p in points.items(): assert label(p)==set(pair)
vertices={i:[s]+[p for pair,p in points.items() if i in pair] for i,s in sites.items()}
# All affine nonnegative gaps on each convex hull; every generator has <3-way tie.
for i,vs in vertices.items():
    for p in vs: assert i in label(p) and len(label(p))<=2
xs=[F(-3),F(-7,4),F(-6,25),F(199,100),F(3)]
for i,a,b in zip(range(2,6),xs,xs[1:]):
    assert (a,0) in vertices[i] and (b,0) in vertices[i]
    for j in sites:
        if j==i: continue
        gaps=[distances((x,0))[j]-distances((x,0))[i] for x in [a,b]]
        assert min(gaps)>=0 and max(gaps)>0
    assert label(((a+b)/2,0))=={i}
base={frozenset(map(int,s)) for s in ['2345','123','134','145','13','14','23','34','45','3','4','']}
four_field={frozenset(),frozenset(sites)}|{frozenset([i]) for i in sites}|{frozenset(p) for p in points}
for left,right in product([False,True],repeat=2):
    xs_in=[x for x in xs if (left or x!=xs[0]) and (right or x!=xs[-1])]
    line_labels={label((x,0))|{1} for x in xs_in}|{label(((a+b)/2,0))|{1} for a,b in zip(xs_in,xs_in[1:])}
    expected=base|{frozenset(map(int,s)) for s in ['2','5','24','25','35']}
    if left: expected.add(frozenset([1,2]))
    if right: expected.add(frozenset([1,5]))
    assert four_field|line_labels==expected
print('PASS: six strict pair witnesses, four full line intervals, four sharp C4 masks; exact rational arithmetic')
