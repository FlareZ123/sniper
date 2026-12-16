#!/usr/bin/env python3
"""Exact coverage and PSD verification for every ten-cell fixed polyomino.

All arithmetic in this file is integer arithmetic. Numerical optimization
is used only by the separate, untrusted certificate generator.
"""
import argparse
from collections import Counter
import itertools
import json
from pathlib import Path
import time

N = 10
DIRECTIONS = ((1,0),(-1,0),(0,1),(0,-1))


def canonical_shape(points):
    mx = min(x for x,y in points)
    my = min(y for x,y in points)
    return tuple(sorted((x-mx,y-my) for x,y in points))


def polyominoes(n):
    shapes = {((0,0),)}
    counts = [1]
    for size in range(2,n+1):
        next_shapes = set()
        for shape in shapes:
            old = set(shape)
            for x,y in shape:
                for dx,dy in DIRECTIONS:
                    q = x+dx,y+dy
                    if q not in old:
                        next_shapes.add(canonical_shape(old | {q}))
        shapes = next_shapes
        counts.append(len(shapes))
    return sorted(shapes), counts


def labels(shape):
    """Use literal integer divisibility, not a geometric approximation.

    0 = prescribed zero, 1 = prescribed one half, 2 = free.
    Diagonals have separate label 3.
    """
    nums = [4**x*6**y for x,y in shape]
    assert len(set(nums)) == len(nums)
    n = len(nums)
    lab = [[3 if i==j else 0 for j in range(n)] for i in range(n)]
    for i in range(n):
        for j in range(i):
            ni,nj = nums[i],nums[j]
            if ni % nj == 0:
                q = ni//nj
            elif nj % ni == 0:
                q = nj//ni
            else:
                q = None
            value = 2 if q is None else int(q in (4,6))
            lab[i][j] = lab[j][i] = value
    return lab


def psd_integer(matrix):
    """Exact fraction-free symmetric Schur elimination.

    Every successful pivot is positive. Division is checked exact, and
    a zero pivot is accepted only if its remaining row is identically zero.
    """
    n = len(matrix)
    assert all(len(row)==n for row in matrix)
    assert all(matrix[i][j]==matrix[j][i] for i in range(n) for j in range(i))
    b = [row[:] for row in matrix]
    denominator = 1
    for k in range(n):
        pivot = b[k][k]
        if pivot < 0:
            return False
        if pivot == 0:
            if any(b[k][j] for j in range(k+1,n)):
                return False
            continue
        assert denominator > 0
        for i in range(k+1,n):
            for j in range(i,n):
                num = pivot*b[i][j]-b[i][k]*b[j][k]
                value,remainder = divmod(num,denominator)
                assert remainder == 0, (k,i,j,num,denominator)
                b[i][j] = b[j][i] = value
        denominator = pivot
    return True


def source_check(matrix, lab, denominator):
    n = len(lab)
    assert denominator > 0 and denominator % 2 == 0
    assert len(matrix)==n and all(len(row)==n for row in matrix)
    for i in range(n):
        assert matrix[i][i] == denominator
        for j in range(i):
            assert matrix[i][j] == matrix[j][i]
            if lab[i][j] != 2:
                assert matrix[i][j] == (denominator//2)*lab[i][j]


def simple_matrices(shape, lab):
    """Three explicitly specified half-integer candidate completions."""
    n = len(shape)
    base = [[2 if i==j else int(lab[i][j]==1) for j in range(n)]
            for i in range(n)]
    half = [row[:] for row in base]
    cosine = [row[:] for row in base]
    for i in range(n):
        for j in range(i):
            dr = shape[i][0]-shape[j][0]
            ds = shape[i][1]-shape[j][1]
            dt = dr+ds
            if dt == 0:
                half[i][j] = half[j][i] = 1
                value = (2,1,-1,-2,-1,1)[dr%6]
            elif abs(dt)==1:
                if dt < 0:
                    dr = -dr
                value = (1,1,0,-1,-1,0)[dr%6]
            else:
                value = 0
            cosine[i][j] = cosine[j][i] = value
    for name,m in (("zero",base),("half",half),("cosine",cosine)):
        source_check(m,lab,2)
        yield name,m


def relation_key(lab):
    """Choose a deterministic relabelling; no isomorphism claim is needed.

    The resulting key contains every off-diagonal label exactly. Reuse
    under an equal key is therefore exact, even if this inexpensive
    refinement does not merge all isomorphic instances.
    """
    n = len(lab)
    signatures = [tuple(sum(lab[i][j]==c for j in range(n) if j!=i)
                        for c in (0,1,2)) for i in range(n)]
    unique = {s:k for k,s in enumerate(sorted(set(signatures)))}
    colors = [unique[s] for s in signatures]
    while True:
        nc = max(colors)+1
        signatures = [(colors[i],tuple(
            sum(colors[j]==c and lab[i][j]==edge for j in range(n) if j!=i)
            for c in range(nc) for edge in (0,1,2))) for i in range(n)]
        unique = {s:k for k,s in enumerate(sorted(set(signatures)))}
        new = [unique[s] for s in signatures]
        if len(set(new)) == len(set(colors)):
            colors = new
            break
        colors = new
    cells = [[i for i in range(n) if colors[i]==c]
             for c in range(max(colors)+1)]
    candidates = [
        [i for cell in cells for i in cell],
        [i for cell in cells for i in reversed(cell)],
    ]
    answers = []
    for order in candidates:
        edge_mask=free_mask=bit=0
        for i in range(n):
            for j in range(i):
                value=lab[order[i]][order[j]]
                edge_mask |= int(value==1)<<bit
                free_mask |= int(value==2)<<bit
                bit+=1
        answers.append((format(edge_mask,"x")+":"+format(free_mask,"x"),order))
    return min(answers,key=lambda x:x[0])


def matrix_from_values(lab, order, values, denominator):
    n=len(lab)
    reordered=[[lab[order[i]][order[j]] for j in range(n)] for i in range(n)]
    m=[[denominator if i==j else (denominator//2)*int(reordered[i][j]==1)
        for j in range(n)] for i in range(n)]
    free=[(i,j)for i in range(n)for j in range(i)if reordered[i][j]==2]
    assert len(values)==len(free)
    assert all(type(v) is int for v in values)
    for (i,j),v in zip(free,values):
        m[i][j]=m[j][i]=v
    source_check(m,reordered,denominator)
    return m


def no_duplicate_keys(pairs):
    out={}
    for k,v in pairs:
        assert k not in out, ("duplicate JSON key",k)
        out[k]=v
    return out


def eleven_obstruction():
    indices=[3,18,72,108,432,648,2592,3888,15552,93312,559872]
    a=[-185,370,-240,-315,500,0,-448,192,192,-128,64]
    b=[-80,160,180,-420,0,500,-336,-256,444,-296,148]
    assert len(set(indices))==11 and all(n>0 for n in indices)
    twice_sum=0
    constant=slope=0
    unknown=[]
    for i,ni in enumerate(indices):
        for j,nj in enumerate(indices):
            coefficient=a[i]*a[j]+b[i]*b[j]
            if nj%ni==0:
                quotient=nj//ni
            elif ni%nj==0:
                quotient=ni//nj
            else:
                assert coefficient==0
                if i<j:
                    unknown.append([ni,nj])
                continue
            doubled=2 if quotient==1 else int(quotient in (4,6))
            twice_sum+=coefficient*doubled
            if quotient==1:
                constant+=coefficient
            elif quotient in (4,6):
                slope+=coefficient
    assert twice_sum==-7500
    assert constant==1848750 and slope==-3705000
    assert 988*constant==-493*slope
    assert unknown==[[72,108],[432,648],[2592,3888]]
    return {"indices":indices,"twice_variance_sum":twice_sum,
            "variance_constant":constant,"variance_slope":slope,
            "negative_when_tau_greater_than":"493/988",
            "incomparable_pairs":unknown}


def verify(path):
    data=json.loads(Path(path).read_text(),object_pairs_hook=no_duplicate_keys)
    assert data["format"]=="covariance-ten-completion-v1"
    assert data["size"]==10
    denominator=data["denominator"]
    assert type(denominator) is int and denominator>0 and denominator%2==0
    certificates=data["certificates"]
    shapes,counts=polyominoes(10)
    # A diagnostic, not a coverage assumption: the connected-growth
    # induction in the manuscript proves completeness of polyominoes().
    assert counts==[1,2,6,19,63,216,760,2725,9910,36446]
    used=set()
    stats=Counter()
    for shape in shapes:
        lab=labels(shape)
        for name,m in simple_matrices(shape,lab):
            if psd_integer(m):
                stats[name]+=1
                break
        else:
            key,order=relation_key(lab)
            assert key in certificates, ("missing exact completion",shape,key)
            matrix=matrix_from_values(lab,order,certificates[key],denominator)
            assert psd_integer(matrix), ("non-PSD completion",shape,key)
            used.add(key)
            stats["certificate"]+=1
    assert used==set(certificates), ("unused certificates",set(certificates)-used)
    assert sum(stats.values())==36446
    return {"status":"PASS","size":10,"growth_counts":counts,
            "exact_cases":dict(stats),"rational_certificate_patterns":len(used),
            "denominator":denominator,
            "eleven_index_obstruction":eleven_obstruction(),
            "statement":"Every fixed ten-cell polyomino has a source-faithful PSD completion."}


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("certificate",nargs="?",
        default=str(Path(__file__).with_name("ten_completion_certificates6.json")))
    args=parser.parse_args()
    start=time.monotonic()
    report=verify(args.certificate)
    report["elapsed_seconds"]=round(time.monotonic()-start,3)
    print(json.dumps(report,indent=2))


if __name__=="__main__":
    main()

