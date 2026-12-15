#!/usr/bin/env python3
"""Exhaustive abstract phase-count arithmetic. Analytic premises are separate."""
from itertools import product

def group_shapes():
    # Given g_i edge groups in a phase, their aggregate left/right
    # target counts differ by at most g_i. Only one rich cluster globally.
    for k in range(1,7):
        for m in range(1,k+3):
            for g in range(1,k+1):
                for B in range(2*m+3+g+1):
                    if m+g<=k+1: assert B<=2*k+4
                    for w in range(1,k+1):
                        for t in range(k-w+1):
                            if m+w+t<=k+2 and g<=w+t:
                                assert B<=2*k+6
                        if m+w+g<=k+3: assert B<=2*k+6

def main():
    group_shapes()
    checked=0
    for k in range(1,7):
        for s in range(1,k+1):
            u=k-s
            for A in range(s+3):
                for m in range(u+3):
                    for g in range(1,k+1):
                        if m+g<=u+3:
                            assert A+2*m+3+g+2*k<=4*k+9<=33
                        for t in range(u+1):
                            if m+t<=u+2 and g<=s+t:
                                assert A+2*m+3+g+2*k<=4*k+9<=33
                                checked+=1
                    assert A+2*m+3+2*k<=4*k+8<=32
        assert k+(2*k+6)+2*k<=36
    for A,x,y in product(range(3),repeat=3):
        if min(x,y)<=1: assert A+2*x+2*y<=8
    print("phase arithmetic cases:",checked,"global 36, multi-label 33, band-only 8")
if __name__=="__main__": main()
