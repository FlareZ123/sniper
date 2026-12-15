#!/usr/bin/env python3
"""Exact all-r small-rank dual checker with no nonstdlib dependencies.

Data: [rank, lo_index, hi_index, Wnum, Anum, Bnum, Cnum].  The r endpoints
are (48+17*index)/240, and the final four values have denominator 10**11.
The external hard-core input used is just Var(K) <= 2*mu/(1+lambda).
"""
from fractions import Fraction as Q
from math import comb
from pathlib import Path
import argparse, hashlib, json

SCALE = 10**11
SHA256 = 'ba15354ecca6c4e9b9ed78faec5a2e25470187f4731f2cb1fe855b839be5908e'
RLO, RHI = Q(1,5), Q(4,3)

def check(rows):
    groups = {j: [] for j in range(2,22)}
    budget = None
    fibres = 0
    for row in rows:
        assert len(row) == 7 and all(type(i) is int for i in row)
        j, li, ui, wi, ai, bi, ci = row
        assert j in groups and 0 <= li < ui <= 16
        assert 0 <= wi <= SCALE and ci >= 0
        l, u = Q(48+17*li,240), Q(48+17*ui,240)
        w, a, b, c = (Q(v,SCALE) for v in (wi,ai,bi,ci))
        margin = a-c*2*u*(j-1)*(1+u)/(2+u)
        assert margin > 0, ('budget', row)
        budget = margin if budget is None else min(budget, margin)
        for k in range(7*j-3):
            prev, mid, nxt = (comb(k,i) for i in (j-1,j,j+1))
            D = mid-w*prev-(1-w)*nxt
            hvals = [l**j/(1+l)**k, u**j/(1+u)**k]
            if k > j:
                peak = Q(j,k-j)
                if l < peak < u:
                    hvals.append(peak**j/(1+peak)**k)
            x0 = (k-j+1)*l-(j-1)
            x1 = (k-j+1)*u-(j-1)
            upper = a+max(b*x0-c*x0*x0,b*x1-c*x1*x1)+c*(x1-x0)**2/4
            assert all(D*h >= upper for h in hvals), ('fibre',row,k)
            fibres += 1
        groups[j].append(row)
    for j,g in groups.items():
        # Data order itself must exhibit a complete, nonoverlapping cover.
        assert g and g[0][1] == 0 and g[-1][2] == 16
        assert all(x[2] == y[1] for x,y in zip(g,g[1:])), ('cover',j)
    assert len(rows)==172 and fibres==13946 and budget==Q(255228709,1500000000000)
    print(f'EXACT PASS: {len(rows)} boxes, {len(groups)} full rank covers, {fibres} fibres; minimum budget {budget}')
    return groups

def emit_lean(groups, folder):
    folder.mkdir(parents=True,exist_ok=True)
    for j, rows in groups.items():
        body = ',\n'.join('  ⟨'+', '.join(map(str,row))+'⟩' for row in rows)
        source = f'''import UniformForestCert115
open UniformForestCert115
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

def boxes{j} : List Row := [
{body}
]

theorem boxesOK{j} : checkRank {j} boxes{j} = true := by decide +kernel
#print axioms boxesOK{j}
'''
        (folder/f'ForestUniformRank{j}.lean').write_text(source,encoding='utf-8')

if __name__ == '__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--data',type=Path,default=Path(__file__).with_name('forest_uniform_rows115.json'))
    p.add_argument('--emit-lean',type=Path)
    a=p.parse_args()
    raw=a.data.read_bytes()
    assert hashlib.sha256(raw).hexdigest()==SHA256
    groups=check(json.loads(raw))
    if a.emit_lean is not None:
        emit_lean(groups,a.emit_lean)
