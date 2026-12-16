#!/usr/bin/env python3
"""Coverage of single-strict-tight exclusion; inherited reduction."""
from collections import Counter
from check_regular_two_marker_agent52 import records, regular
from check_nonregular_z_exchange_agent36 import excluded as preceding

def excluded(p):
    a,u,z,b,s,t=p
    return (a,u,b)==(1,0,0) and ((z==0 and t in (1,2)) or (z==1 and t==1))

def main():
    rows=[(h,p) for h,p in records(2) if h>=17 and not regular(p) and not preceding(p)]
    assert len(rows)==67
    before=Counter(h for h,p in rows)
    closed=Counter(h for h,p in rows if excluded(p))
    remain=Counter(h for h,p in rows if not excluded(p))
    assert before=={17:27,19:18,21:13,23:9}
    assert closed=={17:11,19:9,21:7,23:5}
    assert remain=={17:16,19:9,21:6,23:4}
    assert Counter((p[2],p[5]) for h,p in rows if excluded(p))=={(0,1):13,(0,2):16,(1,1):3}
    for h in range(17,24,2):
        print(f'h={h}: input {before[h]}, excluded {closed[h]}, remaining {remain[h]}')
    print('Remaining m=1, m=2, total: 650 35 685')

if __name__=='__main__':main()
