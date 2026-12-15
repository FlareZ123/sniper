#!/usr/bin/env python3
"""Additional exact all-degree positive-reversal exclusions modulo 625."""
from check_graded_729_agent98 import Context, panel_smith

C625=(37,97,101,137,161,197,201,237,261,297,301,337,361,397,401,461)

def survives(m):
    return (m%4==1 and m%162 in (1,19,33,73,87,127,141,159)
        and m%100 not in (9,21,29,41,49,57,69,77,89)
        and m%500 not in C625)

if __name__=="__main__":
    C=Context(5,4)
    for cls in C625:
        B,M=C.matrix(cls)
        assert len(B)==3750
        actual=panel_smith(M,5,625)
        assert actual==[3000,625,100,25,0],(cls,actual)
        print("PASS mod625",cls,actual,flush=True)
    remaining=[m for m in range(1,40500,4) if survives(m)]
    assert len(remaining)==512
    print("512 remaining positive residues mod40500",flush=True)
