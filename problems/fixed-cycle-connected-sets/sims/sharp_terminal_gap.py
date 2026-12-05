#!/usr/bin/env python3
"""Exact certificate for the strengthened universal 3/8 terminal gap.
Uses the pinned support table from universal_terminal_gap.py in this directory.
See sharp-terminal-gap-uniform-surplus-agent45.md for the analytic reductions.
"""
from fractions import Fraction as F
from universal_terminal_gap import build_q, access


def lower_loss(delta,a,b,x,y,z,w,q,rmin=None):
    if rmin is None:rmin=a*b+delta
    def leaf(n):
        if w==0 and rmin>=5:
            # Degree <=3 and connected H on >=5 vertices imply <=2 children.
            return 1-F(5,8)**(n//2)*F(3,4)**(n%2)
        return F(1,2)*(1-F(1,2)**n)
    def state(a,x,y):
        extra=max(F(0),F(1,2)**(a+y+z)-F(1,2)**rmin)
        return max(access(a,x,rmin),q+leaf(y)-(1-F(1,2)**y)*q+extra)
    return q+state(a,x,y)+state(b,y,x)


def main():
    qtable=build_q();total=0;split_count=0
    for delta in range(7):
        target=1-F(3,8)*F(1,2)**delta;minimum=None;arg=None;ct=0
        for a in range(2,9):
            for b in range(a,107):
                if (a-2)*(b-2)>6-delta:continue
                for x in range(a+1):
                    for y in range(b+1):
                        need=delta+a*b-a-b+2-x-y
                        if need>4:continue
                        for z in range(max(0,need),21):
                            w=min(z-need,23);q=qtable.get((z,w),F(1))
                            if q>=F(1,3):continue
                            if z==3 and w==0:q=max(q,F(17,64))
                            if (a,b,x,y,w)==(2,2,0,0,0) and (delta,z) in ((0,2),(1,3)):
                                # No twins: every pair intersection <=1/32.
                                # Twins: H contains a cycle, so r>=ab+delta+2.
                                cases=[(max(q,F(7,32) if z==2 else F(9,32)),a*b+delta),
                                       (q,a*b+delta+2)]
                                split_count+=1
                            else:cases=[(q,a*b+delta)]
                            for qq,rmin in cases:
                                loss=lower_loss(delta,a,b,x,y,z,w,qq,rmin)
                                assert loss>=target,(delta,a,b,x,y,z,w,qq,rmin,loss,target)
                                ct+=1
                                if minimum is None or loss<minimum:
                                    minimum=loss;arg=(a,b,x,y,z,w,qq,rmin)
        total+=ct
        print('delta',delta,'cases',ct,'minimum',minimum,'target',target,
              'witness parameters',arg,flush=True)
    print('TOTAL',total,'split parameter tuples',split_count,'PASS',flush=True)

if __name__=='__main__':main()
