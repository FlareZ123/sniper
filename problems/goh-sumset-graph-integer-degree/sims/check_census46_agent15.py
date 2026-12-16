#!/usr/bin/env python3
"""Validate the completed exact row receipts; not a substitute for running the census."""
import sys
from pathlib import Path
from census_rows15 import rows46,rows23
def check(rows,paths,totals,witnesses):
    data={}; ws=[]
    keys=('B','viable','nodes','leaves','periodic','aperiodic')
    for path in paths:
        for line in Path(path).read_text().splitlines():
            z=line.split()
            if z[0]=='WITNESS':ws.append(line);continue
            assert z[0]=='DONE',line
            i=int(z[1]);assert i not in data and 0<=i<len(rows)
            assert tuple(map(int,z[2:12]))==rows[i]
            data[i]=[int(z[z.index(k)+1]) for k in keys]
    assert set(data)==set(range(len(rows)))
    assert tuple(map(sum,zip(*data.values())))==totals
    assert sorted(ws)==sorted(witnesses)
    print('PASS',len(rows),totals)
if __name__=='__main__':
    # Split the lists at a literal --, allowing any number of disjoint logs.
    i=sys.argv.index('--')
    check(list(rows46()),sys.argv[1:i],(190965124,37339028,182888870,2,2,0),[])
    check(list(rows23()),sys.argv[i+1:],(6148,3451,34371,2,0,2),
          ['WITNESS 7 3968 16287 degree 9','WITNESS 7 507904 2080799 degree 9'])
