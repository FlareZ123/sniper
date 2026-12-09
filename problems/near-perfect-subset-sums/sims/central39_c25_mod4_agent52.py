#!/usr/bin/env python3
"""Check four explicit cyclic C25 whole-fibre packing witnesses."""
import numpy as np
from central39_c25_agent52 import operator,kills_K
from central39_c7_c14_agent52 import incidence,feasible
CASES={
(0,1,3):(33,21,[
[2,5,8,12,14,16,17,18,20,21,24],
[6,7,8,9,10,12,13,14,16,17,20],
[5,7,11,12,13,14,15,16,17,23,24],
[10,11,12,13,16,17,18,19,20,22,24],
[6,8,9,10,11,12,17,18,20,22,24]]),
(0,1,4):(25,18,[
[0,13,15,17,19,21,22,24],
[0,2,8,10,12,14,16,19],
[0,7,11,14,15,17,19,23],
[0,5,6,8,9,12,17,24],
[0,3,12,14,16,17,20,24]]),
(0,1,5):(38,23,[
[1,2,3,5,8,12,13,15,16,19,21,24],
[1,5,6,8,9,14,17,18,20,21,22,23],
[1,2,3,4,5,8,11,14,15,16,17,18],
[1,2,5,7,8,9,13,14,16,20,21,23],
[1,2,3,4,5,8,11,12,13,16,19,20]]),
(0,1,10):(37,21,[
[5,7,10,13,15,16,17,18,19,21,22,24],
[3,6,7,9,10,11,12,15,20,22,23,24],
[2,3,9,10,11,12,15,16,18,20,22,24],
[3,5,7,9,10,12,14,16,20,21,22,23],
[2,3,7,10,13,14,15,16,19,20,21,22]])}
def check():
    eye=np.eye(25,dtype=np.int64)
    for E,(size,h,sets) in CASES.items():
        n=[3+E.count(i) for i in range(25)]
        A,D=operator(E);ids,M=incidence(n)
        assert list(ids)==list(range(25))
        assert all(z%2==0 for row in M for z in row)
        F=np.array([[z//2%4 for z in row] for row in M],dtype=np.int64)
        assert len({tuple(sorted(x)) for x in sets})==5
        assert all(len(x)==len(set(x)) and sum(n[i] for i in x)==size and sum(i*n[i] for i in x)%25==h for x in sets)
        base=eye[sets[0]].sum(axis=0)
        for X in sets[1:]:
            c=eye[X].sum(axis=0)-base
            assert kills_K(A,c)
            assert feasible(D.T.tolist(),c.tolist(),11,1)
            assert feasible(F.T.tolist(),c.tolist(),2,2)
        print('excluded',E,size,h,'five selections')
    print('PASS')
if __name__=='__main__':check()
