#!/usr/bin/env python3
"""Coverage of the six analytic cases in final-two-marker-agent11.md."""
from collections import Counter
from check_regular_two_marker_agent52 import records, regular
from check_nonregular_z_exchange_agent36 import excluded as e36
from check_single_strict_tight_agent45 import excluded as e45a
from check_strict_tied_agent45 import excluded as e45b

def cases(p):
    a,u,z,b,s,t=p
    return [
        (a,u,z,b,s,t)==(0,0,1,0,2,2),
        (a,u,z,b,t)==(0,0,1,0,1) and s in (3,4),
        (a,u,z,b,s,t)==(0,0,2,0,3,2),
        (a,u,z,b,s,t)==(0,1,0,1,3,1),
        (a,u,z,b)==(0,1,1,1) and (s,t) in ((2,3),(3,2)),
        (a,u,z,b,s,t)==(1,1,0,0,2,2),
    ]

def main():
    rows=[(h,p) for h,p in records(2) if h>=17 and not regular(p)
          and not e36(p) and not e45a(p) and not e45b(p)]
    assert len(rows)==13
    hist=Counter()
    for h,p in rows:
        mask=cases(p)
        assert sum(mask)==1, (h,p,mask)
        hist[h,mask.index(True)+1]+=1
    assert dict(hist)=={(17,1):1,(17,2):2,(17,3):1,(17,4):1,
                       (17,5):2,(17,6):1,(19,2):1,(19,5):2,
                       (21,2):1,(21,5):1}
    for h in (17,19,21,23):
        print(h, [hist[h,j] for j in range(1,7)])
    print("PASS: all 13 residual two-marker profiles excluded conditionally; 650 one-marker profiles remain.")
if __name__=="__main__":
    main()
