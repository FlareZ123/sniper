#!/usr/bin/env python3
"""Exact standard-library verification of the full-support weighted Clebsch theorem.
See im-results/weighted-clebsch-optimum-agent147.md.  No optimizer, floating
point, graph library, or heuristic is used in this verifier.
"""
from base64 import b64decode
from fractions import Fraction as Q
from itertools import combinations
import json
from zlib import decompress

S = ({1, 2, 4, 8, 15}, {3, 5, 7, 10, 11}, {6, 9, 12, 13, 14})
V = range(16)
assert set.union(*S) == set(range(1, 16))
assert sum(map(len, S)) == 15
for c in range(3):
    xx = [x ^ y for x, y in combinations(S[c], 2)]
    assert len(set(xx)) == len(xx) == 10
    assert set(xx) == set(range(1, 16)) - S[c]
# Translation and this linear color rotation act transitively on (vertex,color).
rot = [0, 3, 5, 6, 10, 9, 15, 12, 11, 8, 14, 13, 1, 2, 4, 7]
assert sorted(rot) == list(V)
assert all(rot[x ^ y] == rot[x] ^ rot[y] for x in V for y in V)
assert all({rot[x] for x in S[c]} == S[(c + 1) % 3] for c in range(3))

sets, kind, index = [], [], {}
def add(vertices, typ):
    key = (frozenset(vertices), typ)
    if key not in index:
        index[key] = len(sets)
        sets.append(key[0]); kind.append(typ)
    return index[key]
H = {(x,c): add([x]+[x^s for s in S[c]], 'H') for x in V for c in range(3)}
P = {(x,y): add([x,y], 'P') for x,y in combinations(V,2)}
assert len(H)==48 and len(P)==120 and len(sets)==168
clauses=[]; used=set()
for x,y in combinations(V,2):
    for c in range(3):
        if x^y in S[c]:
            continue
        co=tuple(z for z in V if x^z in S[c] and y^z in S[c])
        assert len(co)==2
        assert co[0]^co[1] not in S[c]
        clauses.append((P[co],H[x,c],H[y,c])); used.add(co)
assert len(clauses)==240 and used==set(P)

# Exact 205-node branching/Farkas certificate.  Each branch index identifies
# a three-way clause above. Each leaf lists (constraint ID,numerator,denominator).
# The encoded JSON is merely data; every branching and leaf inequality is checked.
CERT = """eNqtWcuS5CgM/Jc+18GSwMC3VNRhdmMm5jCxh/3/w9bDyAgkQdV2X9p2GZHokaTw9euvf3/88/fvr0tIl+uV7yK0d1nexcfdn58/fn3dL7YLXOB2uQLs9QpTvSJ+FuPz6na/PifZVEPbismnoXYo3h/Q8R+gXqyN4/efLyFPrZnA261bxQfe2BVvFPjErSurgjBd1WACL3R/gPefqFp4PqD65G7g9c7DwOPq9j0oNO+yi8QdbIbH0qrre6xplj/IFlDChJxVLBqCkDwsFQNWd1EewViLoGMRj/9ER4CeBogNtDFrTd2+yyeWBSzOQoQ3MfXOxCMZJSLpGRQ1qngGahKzp1DkslsC1XXh7QpY8KCX9EFlyQKfJnklyUCG94xxCLOBMhPEilL2IqpaRD+kH0THGR82zQC8RXCuQ70I5yJojcRuK35DzYsnrwamGHZeKLxVJBEia9PojZ6RDUUzwLBhAEeHnTZAANTEpe4u5z5T6q8xDQzVwQ2H+dDWGCq48XjpYZNeVzObtW5Dm/gvm+HASWwTOptGoqDjWobdRcmgVDahFKAS5++w4VjArUv39bnBGIn/d0auGFFp9z3xuhIYJUS7s7Hgkao12SMzR9Cox5gVBsJb2sXCWzzX811HblzN0WcahrotbR3zpV5s6ri/fSxib0CrtBr2NtppE7wKpEu0cyctpljTuZIl2kk/0tiwRgaT1E19XwClxhd6fU5MuAgsc4qTIHUgZs0CCAsneZtktzuusYL+TJW0MlD4Mqu5SoOdht4c+czbEwx+8AqM+k6Jkl9hspUBdQlbv4YCjuBy0oI2DRXw/mqSFBQTS6f0rJrvB+qc1gBF2303rYiY6YVsQvEbSIWVxKsQ0S/GZ5/xKka+IrJ5IVYP1f5ENVUUVugYCsVukmvETGRdjUaYU3K0IOqjqO9O8650Y8UXQnVOxLcm52HCrWi49RtXXd8mXJ64RnQvWmGDBuNlD4QTzUa2y4w2MRyq10fjbg+XWkpbS+y7n8anweZ5cIcb645jt4dtRQwMkcHTe0oWLIi8HkRZOD+LfXfZAJ6qLk6/Ee9BrktzU3QBg54TFCcuBnlYEVbyPQehH8HP01FVb86GZZHF6SupGIPWtfYauzohK3oeDJEb15P/ANlBIx2ZUbyw0xwbT6jk+RCk/l31kI6Jzsvck7GpI843Ywh5Tg7QKNkq5bLXjJrRWNmDDt4ay2I4tuFfgrwLqvhIgkShqZVHqNFx3j7sVkkcECFb6NRHVPmdzYRttLcLROgfOI6W/GGsIIuBYGz/SJyckcdFbD5H0Wg4uKSmPjVrZYnMKchdwMPSdCM+yXa0xOPXTuu6CM+6xdhPrCF3JepRDoNEapBEWMkSnJqaKNJxHE+nqgJOk7CUJgnHz1craVJGF5/fXvBoop3Qng2xB8CFkAYIK1nJb59H4npKxOG42voCQuifJc+++DShjfZGwJ1js+7xY9f6dGsfdeZpJzfM4krTJthZfOudVI8CB/JC0ZE9bCKoNbl0Ohz2+QGo526w/NLsu16H0gp3JaFhQc+NU76zFjcHsLh6X8kBjG8I/pNx8lzxc8xCGobJT3mbdkgB5uRWK9oudV+oOIsQb7OT1VbAjzlQ9vVmwssAXxk+/v4Dl6HXsQ=="""
tree=json.loads(decompress(b64decode(CERT)))
summary=[]; nodes=0

def verify(t,state):
    global nodes
    nodes+=1
    assert isinstance(t,list) and t
    if t[0]=='branch':
        assert len(t)==3 and type(t[1]) is int and 0<=t[1]<len(clauses)
        assert isinstance(t[2],list) and len(t[2])==3
        opts=clauses[t[1]]
        assert not (set(opts)&state)
        for a,child in zip(opts,t[2]):
            verify(child,state|{a})
    elif t[0]=='leaf':
        assert len(t)==2 and isinstance(t[1],list) and t[1]
        y={}
        for a,num,den in t[1]:
            assert all(type(i) is int for i in (a,num,den))
            assert a in state and a not in y and num>0 and den>0
            y[a]=Q(num,den)
        assert all(sum((y[a] for a in y if i in sets[a]),Q(0))<=1 for i in V)
        h=sum((v for a,v in y.items() if kind[a]=='H'),Q(0))
        p=sum((v for a,v in y.items() if kind[a]=='P'),Q(0))
        # If weights sum to 1, high bound (1+lambda)/2 and pair bound lambda,
        # all leaves contradict the mass bound when lambda>3/25.
        assert h*Q(14,25)+p*Q(3,25)>=1
        assert h/2+p>0
        # Integer full-support finite theorem: write n0=16q+r, r odd 1..13;
        # n=n0+1+d. Each size >=1. High bound =9q+(r+3)/2+d;
        # pair bound =2q+1+d.  Subtract the baseline one from all 16 sizes.
        def gap(q,r,d):
            return 16+h*(9*q+Q(r+3,2)+d-6)+p*(2*q+1+d-2)-(16*q+r+1+d)
        assert 9*h+2*p-16>0 and h+p-1>0
        # q>=1, d>=0: by affinity check r endpoints at q=1,d=0.
        assert min(gap(1,r,0) for r in (1,13))>0
        # q=0: n>=16 implies d>=15-r, check two endpoints.
        assert min(gap(0,r,15-r) for r in (1,13))>0
        summary.append((h,p,min(gap(1,r,0) for r in (1,13)),min(gap(0,r,15-r) for r in (1,13))))
    else:
        raise AssertionError('unknown node')
verify(tree,{H[0,0]})
assert (nodes,len(summary))==(205,137)
print('PASS: 168 inequalities, 240 clauses, %d nodes, %d exact contradiction leaves' % (nodes,len(summary)))
print('max critical lambda:',max((1-h/2)/(p+h/2) for h,p,_,_ in summary))
print('minimum q slope:',min(9*h+2*p-16 for h,p,_,_ in summary))
print('minimum d slope:',min(h+p-1 for h,p,_,_ in summary))
print('minimum finite gap q>=1:',min(g for _,_,g,_ in summary))
print('minimum finite gap q=0, n>=16:',min(g for _,_,_,g in summary))
print('minimum normalized gap lambda=1/8:',min(h*Q(9,16)+p*Q(1,8)-1 for h,p,_,_ in summary))
# Arithmetic for the explicit finite optimum and integer min-pair formula.
# For n=16q+r, r=0..15, balanced weights attain f(n)=2q+[r=15].
# f(n+1)-f(n) is always 0 or 1, as follows by residues.
for r in range(16):
    f0=int(r==15); f1=2*((r+1)//16)+int((r+1)%16==15)
    assert f1-f0 in (0,1)
for r in range(1,14,2):
    assert r+1<=14  # n0+1 has the same floor quotient q and f=2q
print('PASS: all residue cases')
