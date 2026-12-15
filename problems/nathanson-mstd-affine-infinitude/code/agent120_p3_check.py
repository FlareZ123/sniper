"""Literal arithmetic checks for the 21 tiny cases in the elementary P3 proof."""
def counts(a):
    assert len(set(a))==7
    return len({x+y for x in a for y in a}),len({x-y for x in a for y in a})
tables = {
    1: {6:[(13,13)],7:[(15,15),(15,15)],8:[(16,17),(17,17),(17,17)],9:[(17,19),(18,19),(18,19),(18,19)],10:[(18,21),(19,21),(19,21),(20,21),(18,19)]},
    2: {7:[(15,15)],8:[(17,17),(17,17)],9:[(18,19),(19,19),(19,19)]}
}
n=0
for typ, rows in tables.items():
    for m,expected in rows.items():
        sets = ([0,1,2,3,x,m-1,m] for x in range(4,m-1)) if typ==1 else ([0,1,2,x,m-3,m-1,m] for x in range(3,m-3))
        got=list(map(counts,sets))
        assert got==expected, (typ,m,got)
        assert all(s<=d for s,d in got)
        n+=len(got)
        print(typ,m,got)
assert n==21
assert counts([0,2,4,6,7,8,10])==(17,19)
print("PASS: 21 tiny integral cases and one half-integral case")
