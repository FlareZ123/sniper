#!/usr/bin/env python3
"""Exhaustive literal checker of robust overlap witnesses; no SAT dependency."""
import itertools as I
import json
from pathlib import Path
p=Path(__file__).with_name("robust-three-arc-witnesses69.json")
witnesses=json.loads(p.read_text())
expected={"r13":[[0,0,1],[1,0,2],[1,1,3]],"r20":[[0,0,1],[2,0,1]],"r22":[[0,0,1],[2,0,2],[2,1,2]],"r23":[[0,0,1],[2,0,2],[2,1,3]]}
assert set(witnesses)==set(expected)
total=0
for name,W in witnesses.items():
    rows,pairs=W["rows"],W["pairs"]
    assert pairs==expected[name]
    assert len(rows)==3+max(i for i,_,_ in pairs)
    assert all(len(row)==64 and all(isinstance(z,int) and 0<=z<8**8 for z in row) for row in rows)
    def guess(i,h,l,r):
        return rows[i][8*l+r]//8**h%8
    for i,h,l,r in I.product(range(len(rows)),range(8),range(8),range(8)):
        assert guess(i,h,l,r) not in (h,l,r), (name,i,h,l,r)
    count=0
    for i,h,k in pairs:
        assert 0<=h<k<8
        D=[x for x in range(8) if x not in (h,k)]
        local=0
        for word in I.product(D,repeat=5):
            if any(word[j]==word[j+1] for j in range(4)):
                continue
            assert any(guess(i+j,z,word[j],word[j+2])==word[j+1]
                       for j in range(3) for z in (h,k)), (name,i,h,k,word)
            local+=1
        assert local==3750
        count+=local
    total+=count
    print(name,count,"PASS")
assert total==41250
print("TOTAL",total,"PASS")
