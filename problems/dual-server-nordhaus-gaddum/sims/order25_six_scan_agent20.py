#!/usr/bin/env python3
"""Actual-order scan for the A20 virtual-sampling six-server proof.
Usage: python order25_six_scan_agent20.py /path/to/extracted/Six26A30
The archive contributes the original exact A4 scalar bounds and A30 witnesses.
The main graph proof and capacity transport are in order25-six-virtual-agent20.md.
"""
import json,sys
from pathlib import Path
root=Path(sys.argv[1]).resolve()
sys.path.insert(0,str(root))
from bounds import dense,low,anchor_seed,center_threshold,repair

A=12
B=json.loads((root/'B26.json').read_text())
T=json.loads((root/'T26.json').read_text())
BW={tuple(row[1:]) for row,cert in B['witnesses']}
TW={tuple(row[1:]) for row,cert in T['witnesses']}
assert len(BW)==4 and len(TW)==19
for n in (25,26):
    basic=[]
    for e in (0,2):
        M=n-e;w=4 if e else 0
        residual=[]
        for d in range(3,M):
            if dense(M,e,w,d,A) or low(M,e,w,d,2,A) or (e and anchor_seed(n,d,A)):
                continue
            residual.append(d)
            if e==2 and d==5:
                assert n==26 and repair(18,6,5,2)<=5
                continue # order-26 A30 two-pair-type equality argument
            assert (e,2,d,'B',0,0,0) in BW,(n,e,d)
        basic.append(residual)
    assert basic==([[6,7,8],[]] if n==25 else [[5,6,7,8],[5]])
    centres=[];impossible=[];res=[]
    for d in range(2,n):
        if dense(n,0,0,d,A):continue
        c=center_threshold(n,d,A);centres.append((d,c))
        for k in range(d+1):
            if d==2 and k<2 or k==0 and d*max(0,c-4)<2*(n-d-1):
                impossible.append((d,k));continue
            if (0,1,d,'T',k,c,0) not in TW:
                res.append((d,k,c))
    assert centres==list(zip(range(2,9),[7,7,7,11,11,13,13]))
    assert impossible==[(2,0),(2,1),(3,0),(4,0),(5,0)]
    expected=[(4,k,7) for k in (3,4)]+[(5,k,11) for k in range(2,6)]+[(6,k,11) for k in range(1,7)]+[(7,k,13) for k in range(2,8)]
    assert res==expected and len(res)==18
    print('PASS scalar branch scan',n,'basic',basic,'centres',centres,'impossible',impossible,'residual',res)
