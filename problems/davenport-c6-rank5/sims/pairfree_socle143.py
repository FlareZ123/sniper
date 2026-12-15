#!/usr/bin/env python3
"""Check all 33 core/outer-deletion coset leader claims."""
C=set(range(1,4))
groups=[set(range(x,x+4))|set(range(x^28,(x^28)+4)) for x in [4,8,12]]
rows=[{g for g in range(1,28) if (a&g).bit_count()%2} for a in range(32)]
assert len(set.union(C,*groups))==27 and sum(map(len,groups))==24
for R in groups:
 for c in sorted(C):
  J=(C|R)-{c}
  cc=[J^row for row in rows if len(J^row)<=10]
  assert {frozenset(s) for s in cc}=={frozenset((C|Q)-{c}) for Q in groups}
 for g in R:
  J=(C|R)-{g}
  assert [J^row for row in rows if len(J^row)<=10]==[J]
print('all 33 leader tests passed')
