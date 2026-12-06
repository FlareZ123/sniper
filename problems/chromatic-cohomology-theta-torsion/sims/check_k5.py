"""Check the exact K5 high-degree group against a direct integral presentation."""
from itertools import combinations
from collections import Counter
from check_complete_graphs import group, expected_smith
for m in range(2,13):
    r,t=group(5,list(combinations(range(5),2)),m-1,2*m-3)
    if m==2: expected=(5,Counter({2:1}))
    elif m==3: expected=(10,expected_smith(3,4,1))
    else: expected=(10,expected_smith(m,10,5 if m==4 or m%2 else 10))
    assert (r,t)==expected,(m,r,t,expected)
    print("PASS K5",m,r,t)
