#!/usr/bin/env python3
"""Independent exact grid-interpolation audit of Saito4 orthants.

No imports or calls into the author's certificate.  Matrices are evaluated at
625 integer grids; fraction-free elimination computes their determinants.
Tensor Lagrange interpolation recovers the polynomial, then dense coefficient
transforms certify every translated orthant.  Degree <=4 in each variable
makes the finite grid an identity certificate, not a bounded parameter search.
"""
from collections import Counter
from itertools import permutations, product
from math import prod
from time import perf_counter
import hashlib
import json

P4 = tuple(permutations(range(4)))
GRID = tuple(product(range(5), repeat=4))
PRIMES = (2,3,5,7,11,13)
# 24 times the inverse evaluation matrix at integer nodes 0,1,2,3,4.
INV = ((24,0,0,0,0),(-50,96,-72,32,-6),(35,-104,114,-56,11),
       (-10,36,-48,28,-6),(1,-4,6,-4,1))

def transform(v, axis, matrix, denominator=1):
    out = list(v)
    stride = 5 ** (3-axis)
    width = 5*stride
    for start in range(0,625,width):
        for offset in range(stride):
            line = [v[start+offset+j*stride] for j in range(5)]
            for k,row in enumerate(matrix):
                z = sum(x*y for x,y in zip(row,line))
                assert z % denominator == 0
                out[start+offset+k*stride] = z//denominator
    return out

def det_int(a):
    """Bareiss elimination with pivoting, including singular grid matrices."""
    a = [list(row) for row in a]
    sign = 1
    divisor = 1
    for k in range(3):
        pivot = next((i for i in range(k,4) if a[i][k]),None)
        if pivot is None: return 0
        if pivot != k:
            a[k],a[pivot] = a[pivot],a[k]
            sign *= -1
        q = a[k][k]
        for i in range(k+1,4):
            for j in range(k+1,4):
                z = q*a[i][j]-a[i][k]*a[k][j]
                assert z % divisor == 0
                a[i][j] = z//divisor
            a[i][k] = 0
        divisor = q
    return sign*a[3][3]

def evaluated_cramer(f,a):
    M = [[(a[i] if i==j else 0)+(f[i]==j) for j in range(4)] for i in range(4)]
    d = det_int(M)
    n = [det_int([[1 if j==c else M[i][j] for j in range(4)] for i in range(4)]) for c in range(4)]
    return d,n

def map_orbits():
    remaining = set(product(range(4),repeat=4))
    groups=[]
    while remaining:
        f=min(remaining)
        orbit=set()
        for p in P4:
            g=[None]*4
            for i in range(4): g[p[i]]=p[f[i]]
            orbit.add(tuple(g))
        assert orbit<=remaining
        remaining-=orbit
        groups.append((f,len(orbit)))
    assert sum(size for _,size in groups)==256
    return groups

def antichains():
    # Recursive include/exclude enumeration using the comparability graph.
    def rec(available, selected):
        if not available:
            if selected: yield tuple(selected)
            return
        e,*tail=available
        yield from rec(tail,selected)
        incomparable=[x for x in tail if (x&e)!=x and (x&e)!=e]
        yield from rec(incomparable,selected+[e])
    return sorted(rec(list(range(1,16)),[]))

def compatible(f,H):
    # The complement of each prime support must be forward invariant.
    return all(all((E>>(f[i])) & 1 == 0 for i in range(4) if (E>>i)&1 == 0) for E in H)

def all_bounds(f,H):
    candidates=set()
    for order in permutations(range(len(H))):
        p_for_edge={H[edge]:PRIMES[rank] for rank,edge in enumerate(order)}
        v=[]
        for i in range(4):
            applicable=[p for E,p in p_for_edge.items() if (E>>i)&1 and (f[i]==i or not ((E>>f[i])&1))]
            val=prod(applicable)-(f[i]==i)
            v.append(max(2,val))
        candidates.add(tuple(v))
    minimal=sorted(x for x in candidates if not any(y!=x and all(y[i]<=x[i] for i in range(4)) for y in candidates))
    assert all(any(all(y[i]<=x[i] for i in range(4)) for y in minimal) for x in candidates)
    return minimal,len(candidates)

def translated(coeff,L):
    for axis,l in enumerate(L):
        M=((1,l,l*l,l**3,l**4),(0,1,2*l,3*l*l,4*l**3),
           (0,0,1,3*l,6*l*l),(0,0,0,1,4*l),(0,0,0,0,1))
        coeff=transform(coeff,axis,M)
    return coeff

def main():
    start=perf_counter()
    maps=map_orbits(); Hs=antichains()
    assert len(maps)==19 and len(Hs)==166
    stats=Counter(); zero_cases=[]; digest=hashlib.sha256(); coefficients=0
    for f,orbit_size in maps:
        # All Cramer determinants are numeric; each grid includes singular
        # matrices, which are legitimate polynomial evaluation points.
        evaluations=[evaluated_cramer(f,a) for a in GRID]
        allowed_H=[H for H in Hs if compatible(f,H)]
        for H in allowed_H:
            stats['compatible_pairs']+=1
            # S is a transversal of prime supports, the complementary
            # convention to the author's T-independent-set summation.
            transversals=[S for S in range(16) if all(S&E for E in H)]
            values=[]
            for d,ns in evaluations:
                z=0
                for S in transversals:
                    outside=[i for i in range(4) if not ((S>>i)&1)]
                    z+=(-1)**len(outside)*d**S.bit_count()*prod(ns[i] for i in outside)
                values.append(z)
            if (f,H)==((0,0,2,2),(3,10,12)):
                for a,(d,_),v in zip(GRID,evaluations,values):
                    assert v==d**3*a[0]*a[2]*(a[1]*a[3]-a[1]-a[3])
                stats['factor_identity_grid_points']+=625
            coeff=values
            for axis in range(4): coeff=transform(coeff,axis,INV,24)
            coefficients+=sum(v!=0 for v in coeff)
            # Off-grid consistency checks validate axis order and evaluation.
            for a in ((2,3,5,7),(11,4,8,2)):
                d,ns=evaluated_cramer(f,a)
                direct=sum((-1)**(4-S.bit_count())*d**S.bit_count()*prod(ns[i] for i in range(4) if not (S>>i)&1) for S in transversals)
                interp=sum(v*prod(a[i]**e[i] for i in range(4)) for e,v in zip(GRID,coeff))
                assert direct==interp
            bounds,candidate_count=all_bounds(f,H)
            stats['unpruned_distinct_bounds']+=candidate_count
            for L in bounds:
                Q=translated(coeff,L)
                assert min(Q)>=0,(f,H,L,min(Q))
                stats['orthants']+=1
                if Q[0]>0: stats['strict']+=1
                else:
                    stats['exceptional']+=1
                    zero_cases.append((f,H,L))
                digest.update(json.dumps([f,H,L,Q],separators=(',',':')).encode())
        print(json.dumps({'map':f,'orbit_size':orbit_size,'compatible_H':len(allowed_H),'running_orthants':stats['orthants']}),flush=True)
    assert stats['compatible_pairs']==366
    assert stats['orthants']==2608
    assert stats['strict']==2606
    assert stats['exceptional']==2
    assert zero_cases==[((0,0,2,2),(3,10,12),(2,2,4,2)),((0,0,2,2),(3,10,12),(4,2,2,2))]
    result={'maps':len(maps),'antichains':len(Hs),'map_orbit_sizes':[s for f,s in maps],
            **stats,'nonzero_base_coefficients':coefficients,'zero_cases':zero_cases,
            'coefficient_certificate_sha256':digest.hexdigest(),'seconds':round(perf_counter()-start,3),
            'status':'PASS: independent integer-grid polynomial identity and unbounded-orthant certificate'}
    print(json.dumps(result,sort_keys=True,indent=2),flush=True)

if __name__=='__main__':main()
