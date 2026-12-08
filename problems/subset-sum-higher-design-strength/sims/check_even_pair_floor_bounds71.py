#!/usr/bin/env python3
"""Check all floor-index bounds used by the uniform asymptotic proof."""
from math import lcm

def bound(b,c,d,d0,k0):
    # J-i increases by lcm(2,b)*(1/2-1/b)>0 per period.
    P=lcm(2,b)
    vals=[(k-2)//2-(k-c)//b if d==2 else (k-1)//2-(k-c)//b
          for k in range(k0,k0+P)]
    assert min(vals)>=d0,(b,c,d,d0,k0,vals)
    assert P//2-P//b>0
    return len(vals)

if __name__=='__main__':
    tests=[(4,4,2,2,6),(4,3,2,1,4),(6,2,2,1,4),
           (3,2,2,0,4),(3,0,2,0,4),(4,2,1,2,5),(3,1,1,1,5)]
    # The d=1 tests are needed only at odd sizes; the stated lower
    # bounds actually hold for every integer k>=5.
    count=sum(bound(*t) for t in tests)
    print(f'PASS {count} residue representatives over {len(tests)} uniform floor bounds')
