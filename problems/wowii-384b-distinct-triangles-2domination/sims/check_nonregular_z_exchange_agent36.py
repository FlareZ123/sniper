#!/usr/bin/env python3
"""Exact coverage of the nonregular two-marker z-exchange theorem."""
from collections import Counter
from check_regular_two_marker_agent52 import records, regular

def excluded(p):
    a,u,z,b,s,t=p
    return a==u==0 and b==1 and (z==1 or (z==2 and (s<=4 or t<=2)))

def main():
    all_rows=list(records(2))
    assert len(all_rows)==463
    nonregular=[(h,p) for h,p in all_rows if not regular(p)]
    assert len(nonregular)==198
    prior=Counter(h for h,p in nonregular if h<=15)
    assert prior=={13:36,15:44}
    rows=[(h,p) for h,p in nonregular if h>=17]
    assert len(rows)==118
    n=Counter(h for h,p in rows)
    c=Counter((h,p[2]) for h,p in rows if excluded(p))
    rem=Counter(h for h,p in rows if not excluded(p))
    assert n=={17:44,19:32,21:25,23:17}
    assert c=={(17,1):8,(17,2):9,(19,1):5,(19,2):9,
               (21,1):4,(21,2):8,(23,1):3,(23,2):5}
    assert rem=={17:27,19:18,21:13,23:9}
    for h in range(17,24,2):
        print(f'h={h}: input {n[h]}, z1 {c[h,1]}, z2 {c[h,2]}, remaining {rem[h]}')
    assert sum(c.values())==51 and sum(rem.values())==67
    print('Remaining m=1, m=2, total: 650 67 717')

if __name__=='__main__':main()
