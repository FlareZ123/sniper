#!/usr/bin/env python3
"""Exhaustive integer enumeration of A19's necessary near-sharp profile budgets.
Does not enumerate tournaments, matchings, or decycling matrices.
"""

def profiles(e, q=2):
    out = []
    for delta in range(q, e+1):
        for s in range(2*q, e-delta+1):
            g=e-delta-s
            for a in range(q, min(delta,s-q)+1):
                out.append((delta,s,g,a,delta-a))
    return out

def main():
    expected={
        6:[(2,4,0,2,0)],
        7:[(2,4,1,2,0),(2,5,0,2,0),(3,4,0,2,1)],
        8:[(2,4,2,2,0),(2,5,1,2,0),(2,6,0,2,0),
           (3,4,1,2,1),(3,5,0,2,1),(3,5,0,3,0),(4,4,0,2,2)],
    }
    for e, entries in expected.items():
        actual=profiles(e)
        assert actual==entries,(e,actual)
        print("e=",e,"profile_count=",len(actual))
        for delta,s,g,a,m in actual:
            print(" delta=",delta,"s=",s,"g=",g,"a=",a,"max_omitted=",m)

if __name__=="__main__":main()
