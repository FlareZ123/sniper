#!/usr/bin/env python3
"""Exact all-order certificate for isolation <= packing on every 2-tree."""
from itertools import product
from collections import Counter

DATA = '''
.dd.ddddddd..d.. .b..bbb..bbb..bb
.....e.......... .....cb..ba.....
.ccccccccccccccc .....cc..cc.....
....dddd........ .....cc..bb.....
.d...d...d...d.. .....cb..cb.....
.ccbcccccccbcccb ....ccc..ccc....
.cccccccccccbcbb .c...cc..cc...c.
.d..dddd.ddc.dcc .b..bcb..bbb..bb
.c..cddd.dcc.dcc .....cc..cb.....
.d..dddd.ddc.ddc ....bcb..bbb....
.c..cccc.ccc.ccc .....dc..cc.....
.d..dddd.ddd.dcc .b...cb..bb...b.
'''
# a,b,c,d,e encode -2,-1,0,1,2; I stores NEGATED upper costs.
A = tuple(tuple(None if c=='.' else ord(c)-ord('c') for c in line.replace(' ',''))
          for line in DATA.strip().splitlines())

def idx(a,b): return 4*a+b

def flags(a): return [(False,False,False),(True,True,True),
                      (False,True,False),(False,True,True)][a]

def code(s,p,o): return 1 if s else (0 if not p else (3 if o else 2))

def valid(a,b): return abs(a-b)<=1 and (a!=0 or b==1) and (b!=0 or a==1)

def iso(l,r,parallel):
    a,b=map(flags,divmod(l,4)); c,d=map(flags,divmod(r,4))
    if parallel:
        if a[:2]!=c[:2] or b[:2]!=d[:2]: return None
        return idx(code(*a[:2],a[2] or c[2]),code(*b[:2],b[2] or d[2])),0
    if b[:2]!=c[:2] or (b[1] and not (b[2] or c[2])) or not (a[1] or d[1]): return None
    return idx(code(*a[:2],a[2] or d[0]),code(*d[:2],d[2] or a[0])),-int(b[0])

def pack(l,r,parallel):
    a,b=divmod(l,4); c,d=divmod(r,4)
    if not valid(a,b) or not valid(c,d): return None
    L=((0,a),(1,b)); R=((0,c),(1,d)) if parallel else ((1,c),(2,d))
    for i,x in L:
        for j,y in R:
            if i==j and (x==0)!=(y==0): return None
    shared_selected=any(i==j and x==y==0 for i,x in L for j,y in R)
    if not shared_selected and min(x+int(i!=j)+y for i,x in L for j,y in R)<3: return None
    out=[min(3,min(x+int(i!=j) for j,x in L+R)) for i in (0,1 if parallel else 2)]
    return idx(*out),int(shared_selected and not parallel)

def weak(k,j):
    a,b=divmod(k%16,4); c,d=divmod(j%16,4)
    if (k<16)!=(j<16): return False
    if k<16: return (a==c or (a==3 and c==2)) and (b==d or (b==3 and d==2))
    return valid(a,b) and valid(c,d) and (a==0)==(c==0) and (b==0)==(d==0) and c<=a and d<=b

WEAK=tuple(tuple(j for j in range(32) if weak(k,j)) for k in range(32))

def transitions(parallel):
    T=[]
    for l,r in product(range(16),repeat=2):
        for off,fun in [(0,iso),(16,pack)]:
            v=fun(l,r,parallel)
            if v is not None:
                k,c=v
                T.extend((off+l,off+r,j,c) for j in WEAK[off+k])
    return tuple(T)

SER=transitions(False); PAR=transitions(True)

def merge(L,R,T):
    B=[None]*32
    for l,r,k,c in T:
        if L[l] is None or R[r] is None: continue
        v=L[l]+R[r]+c
        if B[k] is None or B[k]<v: B[k]=v
    return tuple(B)

def base():
    B=[None]*32
    for a,b in product(range(3),repeat=2):
        if not (a or b): continue
        aa=code(*flags(a)[:2],flags(a)[2] or b==1)
        bb=code(*flags(b)[:2],flags(b)[2] or a==1)
        for j in WEAK[idx(aa,bb)]: B[j]=0
    for k in (1,4,15):
        for j in WEAK[16+k]: B[j]=0
    return tuple(B)

def implies(target,raw):
    if any(t is not None and r is None for t,r in zip(target,raw)):return None
    lo=max(t-r for t,r in zip(target[:16],raw[:16]) if t is not None)
    hi=min(r-t for t,r in zip(target[16:],raw[16:]) if t is not None)
    return lo if lo<=hi else None

def root_margin(a):
    i=max(v-int(x//4==1)-int(x%4==1) for x,v in enumerate(a[:16]) if v is not None and 2 not in divmod(x,4))
    p=max(v+int(x//4==0)+int(x%4==0) for x,v in enumerate(a[16:]) if v is not None)
    return i+p

def check():
    assert len(A)==12 and all(len(a)==32 for a in A)
    assert all(v is None or valid(*divmod(i,4)) for a in A for i,v in enumerate(a[16:]))
    assert any(implies(a,base()) is not None for a in A)
    assert all(root_margin(a)>=0 for a in A)
    print('Root margins:',[root_margin(a) for a in A])
    for name,T in [('triangle',SER),('parallel',PAR)]:
        shifts=Counter(); counts=Counter()
        for i,j in product(range(len(A)),repeat=2):
            raw=merge(A[i],A[j],T)
            W=[(k,implies(a,raw)) for k,a in enumerate(A) if implies(a,raw) is not None]
            assert W,(name,i,j)
            shifts[W[0][1]]+=1; counts[len(W)]+=1
        print(name, len(A)**2,'ordered merges; shifts',sorted(shifts.items()),'witness counts',sorted(counts.items()))
    print('PASS: all-order 2-tree certificate')

if __name__=='__main__': check()
