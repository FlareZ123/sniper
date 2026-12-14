#!/usr/bin/env python3
"""Actual-order completion of n26,b8,target9, ordinary-complement t3.

Canonical dependency imports are the same pinned modules as the n27
scan. The profile helper imports only the self-contained Agent30 b7
arithmetic module. No floating-point solver is used.
"""
from collections import Counter
import json
import residual_witness_agent23 as E
import order27_b8_high_agent30 as H

H.M = 23

def main():
    survivors=[]
    for d in (11,12):
        for h in range(2,6):
            for k in range(1,h):
                L=(d,6,h,k)
                closed=(E.spectrum(23,5,5,6,L)
                        or E.ext_spectrum(23,8,3,9,L,(2,1))
                        or E.small_union(23,8,3,9,L,(2,1)))
                if not closed:survivors.append(L)
    assert survivors==[(11,6,3,1),(12,6,3,1)]
    assert H.cap(survivors[0],3,0)==11
    assert H.cap(survivors[1],3,0)==13
    counts=Counter();failures=[]
    for a in H.profiles(11):
        for D in H.valid_graphs(a):
            direct=H.direct(a)
            if direct:
                counts[direct]+=1
                continue
            score,witness=H.solve(a,D,survivors[0])
            if score is None:failures.append((a,D))
            else:counts['empty' if witness is None else 'score']+=1
    assert not failures,failures
    print(json.dumps(dict(status='PASS',scope='n26-b8-t3',M=23,
                          spectra=survivors,monochromatic_caps=[11,13],
                          degree11_union11=dict(counts),failures=failures),
                     sort_keys=True))

if __name__=='__main__':main()
