#!/usr/bin/env python3
"""Exact seed / literal-switch diagnostic for the 3/16 lower exponent.
No solver required. Python 3 standard library only.
This checks finite data and sample literal injections; asymptotics are analytic.
"""
from itertools import product
import random

P = (4,5,3,7,8,6,1,2,0)
Q = (4,7,8,6,1,2,0,5,3)
SY = (2,3,4,5,6,7,0,1)
SZ = (7,2,6,1,5,0,3,4)
SPECIAL = (1,1,0,2,2,2,0,0)
SIGN = (-1,-1,-1,-1,-1,-1,1,-1)
GROUPS = (
    ('00100100', (-2,0,1,0,0,1,2,0), (
        (-1,5,-3,4,-3,-3,-3,-2),
        (-4,2,-1,5,-1,-1,-1,-1),
        (-2,4,1,1,1,1,1,-5),
        (-5,1,3,2,3,3,3,-4))),
    ('01011010', (0,-1,0,1,1,0,-1,0), (
        (4,0,-3,-3,-5,-3,-1,5),
        (5,-3,-1,-2,1,-1,-3,2),
        (3,-2,0,-4,-1,0,1,3),
        (2,-5,4,-5,5,4,3,0))),
    ('10001011', (-1,0,0,0,-1,0,1,1), (
        (5,-1,-4,-1,-4,-4,-4,5),
        (4,-2,-2,-2,-2,-2,-2,4),
        (3,-4,1,-3,2,1,0,2),
        (1,-3,2,-5,0,2,4,3),
        (2,-5,3,-4,4,3,2,1))),
    ('11110101', (-1,-1,1,1,2,1,0,-1), (
        (-1,5,-4,5,-4,-4,-4,-1),
        (-2,4,-2,4,-2,-2,-2,-2),
        (-3,3,0,3,0,0,0,-3),
        (-4,2,2,2,2,2,2,-4),
        (-5,1,4,1,4,4,4,-5))),
)
SEEDS = [(tuple(map(int,e)), w, c) for e,c,ws in GROUPS for w in ws]

def variation(a,b,c):
    return (-a-c,-2*a+b-c,a,a-b+c,2*a-b,a,b,c)

def matrix():
    A = [[0]*8 for _ in range(8)]
    D = [[0]*8 for _ in range(8)]
    for i in range(8):
        sign = SIGN[i]
        for ax, dest in enumerate((i,SY.index(i),SZ.index(i))):
            if ax == SPECIAL[i]:
                A[dest][i] -= 2
            else:
                A[dest][i] += 1
                D[dest][i] += sign
                sign *= -1
    return A,D

def mul(M,v):
    return tuple(sum(a*b for a,b in zip(row,v)) for row in M)

def add(a,b):
    return tuple(x+y for x,y in zip(a,b))

def times(k,v):
    return tuple(k*x for x in v)

def coarse(p):
    rows = [(i-4,p[i]-4,8-i-p[i]) for i in range(9)]
    assert all(sorted(row[j] for row in rows)==list(range(-4,5)) for j in range(3))
    return rows

def fine(e,W,h,j):
    assert -2*h+e <= W <= 2*h-e and W%2==e
    D=2*h if e==0 else -2*h-1
    vals=[]; sign=SIGN[j]
    for ax in range(3):
        if ax==SPECIAL[j]: vals.append(-W)
        else:
            assert (W+sign*D)%2==0
            vals.append((W+sign*D)//2); sign *= -1
    assert sum(vals)==0
    return tuple(vals)

def canonical(a,r):
    return a+r if a<=0 else a-r-1

def check_static():
    p,q=coarse(P),coarse(Q)
    assert p[0]==q[0]==(-4,0,4)
    for i in range(8):
        assert (p[i+1][0],p[SY[i]+1][1],p[SZ[i]+1][2])==q[i+1]
        assert SY[i]!=i
    A,D=matrix()
    assert len(SEEDS)==18
    for e,w,c in SEEDS:
        assert max(map(abs,w))<=5 and max(map(abs,c))<=2
        assert all(x%2==y for x,y in zip(c,e))
        assert add(mul(A,w),times(6,mul(D,tuple(1-2*x for x in e))))==(0,)*8
        assert mul(A,c)==mul(D,e)
    for i in range(8):
        assert len({(e[i],w[i]) for e,w,c in SEEDS})==18
    for abc in ((1,0,0),(0,1,0),(0,0,1)):
        assert mul(A,variation(*abc))==(0,)*8
    print('PASS 18 seeds, coarse maps, exact matrix/linear kernel, separation data')

def literal_test(q,rng):
    assert q%2==1 and q>=7
    L=q+3; h=6*L; B=4*h+1; r=q//2; T=4*B+2*h
    cp=coarse(P)
    baseline={}; yinv={}; zinv={}; rows={}
    for i in range(9):
        for e in (0,1):
            for W in range(-2*h+e,2*h-e+1,2):
                if i==0:
                    D=2*h if e==0 else -2*h-1
                    f=((W-D)//2,(W+D)//2,-W)
                else:
                    f=fine(e,W,h,i-1)
                xyz=tuple(B*a+b for a,b in zip(cp[i],f))
                assert sum(xyz)==0
                x,y,z=xyz
                assert x not in baseline and y not in yinv and z not in zinv
                baseline[x]=(y,z);yinv[y]=x;zinv[z]=x;rows[i,e,W]=xyz
    assert set(baseline)==set(range(-T,T+1))==set(yinv)==set(zinv)
    output=baseline.copy(); selected=set(); used=set()
    candidates=[(a,b,c) for a,b,c in product(range(-r,r+1),repeat=3)
                if all(-r<=v<=r for v in variation(a,b,c))]
    # Independently select disjoint trades in all 18 cells.
    for seed,(e,w,cc) in enumerate(SEEDS):
        rng.shuffle(candidates); taken=[set() for _ in range(8)]
        for abc in candidates:
            v=variation(*abc)
            if any(x in t for x,t in zip(v,taken)) or rng.randrange(3)==0: continue
            W=tuple(2*L*x+y+2*z for x,y,z in zip(w,cc,v))
            old=[rows[i+1,e[i],W[i]] for i in range(8)]
            assert not ({p[0] for p in old}&used)
            used.update(p[0] for p in old)
            for i,(x,_,_) in enumerate(old):
                y=old[SY[i]][1];z=old[SZ[i]][2];assert x+y+z==0
                output[x]=(y,z);taken[i].add(v[i])
            selected.add((seed,abc))
    assert set(y for y,z in output.values())==set(baseline)
    assert set(z for y,z in output.values())==set(baseline)
    assert all(x+y+z==0 for x,(y,z) in output.items())
    # Recover the exact selected seed and three parameters from the final map.
    recovered=set()
    for seed,(e,w,cc) in enumerate(SEEDS):
        def local_x(i,v):
            return rows[i+1,e[i],2*L*w[i]+cc[i]+2*v][0]
        def val(i,x):
            for v in range(-r,r+1):
                if local_x(i,v)==x:return v
            raise AssertionError('not in seed cell')
        for v in range(-r,r+1):
            x=local_x(0,v);y,z=output[x]
            if output[x]==baseline[x]:continue
            x2=yinv[y];x7=zinv[z];x6=zinv[output[x2][1]]
            abc=(val(2,x2),val(6,x6),val(7,x7))
            assert variation(*abc)[0]==v
            recovered.add((seed,abc))
    assert recovered==selected
    return len(selected)

if __name__=='__main__':
    check_static()
    rng=random.Random(20261206)
    cases=[(q,literal_test(q,rng)) for q in (7,9,11,13,17,19,23,29)]
    print('PASS literal permutations and exact recovery:',cases)
