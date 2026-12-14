#!/usr/bin/env python3
"""Degree-only exhaustive extension certificate for the ten-vertex theorem."""
from collections import Counter

BAD9 = (272769024,369640336,4042007098,4664607696,6543655362,
        17721001217,19378811053,23673446906,34634604544,51560056100)

def decode(code,n):
    out=[0]*n
    for j in range(1,n):
        for i in range(j):
            if code>>(j*(j-1)//2+i)&1:
                out[i]|=1<<j
            else:
                out[j]|=1<<i
    return tuple(out)

def signature(rows,vertices):
    mask=sum(1<<v for v in vertices)
    return tuple(sorted((rows[v]&mask).bit_count() for v in vertices))

def main():
    signatures={signature(decode(c,9),range(9)) for c in BAD9}
    assert len(signatures)==10
    histogram=Counter()
    for c in BAD9:
        assert 0<=c<2**36
        for incident in range(512):
            rows=decode(c|(incident<<36),10)
            for v in range(9):
                if signature(rows,[i for i in range(10) if i!=v]) not in signatures:
                    histogram[v]+=1
                    break
            else:
                raise AssertionError((c,incident))
    counts=[histogram[v] for v in range(9)]
    assert counts==[4132,722,138,99,20,6,1,2,0]
    assert sum(counts)==5120
    print("PASS 5120 extensions; first-failure counts:", counts)
if __name__=="__main__":
    main()
