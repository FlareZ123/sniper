#!/usr/bin/env python3
"""Independent exact matrix realization of the seven claimed finite maxima.
Uses rational Gauss--Jordan on additive row/column potentials, no branch recurrence,
no author Bareiss solver, and explicit permutation diagonals.
"""
from fractions import Fraction as Q
from math import gcd,lcm
from itertools import permutations
import json
from pathlib import Path
SUPPORTS=[(1,), (3,3), (3,5,7), (3,5,11,15),
 (13,17,27,30,31),(15,45,49,59,62,63),(47,91,109,113,119,126,127)]

def solve(mat,b):
    m=len(mat); n=len(mat[0]); a=[list(map(Q,r))+[Q(t)] for r,t in zip(mat,b)]
    piv=[];k=0
    for j in range(n):
        x=next((x for x in range(k,m) if a[x][j]),None)
        if x is None:continue
        a[k],a[x]=a[x],a[k]
        v=a[k][j];a[k]=[z/v for z in a[k]]
        for r in range(m):
            if r!=k and a[r][j]:
                v=a[r][j]; a[r]=[z-v*y for z,y in zip(a[r],a[k])]
        piv.append(j); k+=1
    if any(not any(r[:-1]) and r[-1] for r in a):return None
    # Free variables zero, allowed as connected-component gauges.
    v=[Q(0)]*n
    for r,j in enumerate(piv):v[j]=a[r][-1]
    assert all(sum(x*y for x,y in zip(r,v))==t for r,t in zip(mat,b))
    return v

def realize(rows):
    n=len(rows)
    eq=[]
    for i in range(n):
        r=[0]*(2*n)
        for j in range(n):
            if rows[i]>>j&1:r[i]+=1;r[n+j]+=1
        eq.append(r)
    for j in range(n):
        r=[0]*(2*n)
        for i in range(n):
            if rows[i]>>j&1:r[i]+=1;r[n+j]+=1
        eq.append(r)
    pot=solve(eq,[1]*(2*n))
    if pot is None:return None
    E=[[pot[i]+pot[n+j] if rows[i]>>j&1 else Q(0) for j in range(n)] for i in range(n)]
    if any(E[i][j]<=0 for i in range(n) for j in range(n) if rows[i]>>j&1):return None
    d=lcm(*(x.denominator for r in E for x in r))
    Z=[[int(x*d) for x in r] for r in E]
    # Reconstruct integer additive potentials from the realized numerator matrix.
    U=[None]*n; V=[None]*n
    for seed in range(n):
        if U[seed] is not None:continue
        U[seed]=0;todo=[(0,seed)]
        for side,x in todo:
            if side==0:
                for j in range(n):
                    if rows[x]>>j&1 and V[j] is None:V[j]=Z[x][j]-U[x];todo.append((1,j))
            else:
                for i in range(n):
                    if rows[i]>>x&1 and U[i] is None:U[i]=Z[i][x]-V[x];todo.append((0,i))
    assert None not in U and None not in V
    lo=min(U); U=[x-lo for x in U];V=[x+lo for x in V]
    F=sum(x*x for row in Z for x in row)
    pp=list(permutations(range(n)))
    vals=[sum(Z[i][j] for i,j in enumerate(p)) for p in pp]
    mp=pp[vals.index(max(vals))]
    erdos=(F==d*max(vals))
    assert all(sum(r)==d for r in Z)
    assert all(sum(Z[i][j] for i in range(n))==d for j in range(n))
    if erdos:
        assert min(U+V)>=0
        assert all(Z[i][j]<=U[i]+V[j] for i in range(n) for j in range(n))
        assert F==d*(sum(U)+sum(V))
        assert max(vals)==sum(U)+sum(V)
        assert gcd(d,*(x for row in Z for x in row))==1
    return {'n':n,'d':d,'rows':rows,'numerators':Z,'row_potential':U,'column_potential':V,
            'norm_numerator':F,'max_diagonal_numerator':max(vals),'maximizing_permutation':mp,'erdos':erdos}

if __name__=='__main__':
    out=[realize(rows) for rows in SUPPORTS]
    assert [r['d'] for r in out]==[1,2,5,43,10226,1499473,331963304]
    assert all(r['erdos'] for r in out)
    Path(__file__).with_name('witnesses.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))
