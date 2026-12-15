#!/usr/bin/env python3
"""Exact finite diagnostics for agent74-parity-strip-five-ninths.md."""
import argparse

def parameters(p):
    w = 2*((p-1)//3)
    l = max(1, 2*((2*w-p+3)//6)+1)
    assert 0 < l <= w//2 and l%2 == 1
    assert 3*w < 2*p and 3*l > 2*w-p
    return w,l

def check(p):
    w,l = parameters(p)
    D = {x for x in range(w+1) if x%2 == 0 or l <= x <= w-l}
    assert len(D) == w-l+2 and 9*len(D) > 5*p-6
    f = lambda x: x*x + (2*w*w+1)*(x%2)
    rows = wraps = 0
    for a in D:
        for b in D:
            if a == b:
                continue
            c,d = (2*b-a)%p, (3*b-2*a)%p
            if c not in D or d not in D:
                continue
            rows += 1
            g = a%2+d%2-b%2-c%2
            if b-a != c-b or c-b != d-c:
                wraps += 1
                assert g == 2, (p,w,l,a,b,c,d,g)
            else:
                assert g == 0
            assert f(a)+f(d)>f(b)+f(c), (p,w,l,a,b,c,d)
    return rows,wraps

if __name__ == "__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--max-p",type=int,default=499)
    args=parser.parse_args()
    rows=wraps=0
    for p in range(5,args.max_p+1,2):
        c,b=check(p)
        rows+=c
        wraps+=b
    print(f"PASS: odd moduli 5..{args.max_p}; {rows:,} nonconstant rows, {wraps:,} nonordinary rows")
