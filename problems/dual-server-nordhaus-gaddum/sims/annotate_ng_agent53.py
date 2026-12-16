#!/usr/bin/env python3
"""Independent metadata for the exact full satng.py DIMACS.
The Lean checker decodes EVERY actual clause and checks its graph-semantic reason.
A bug here cannot make an invalid reason pass the theorem's guard/matching check.
"""
import argparse,itertools

def annotate(n,a,b,path):
    atoms=[f'e {i} {j}' for i,j in itertools.combinations(range(n),2)]
    reasons=[]
    for i,j in itertools.combinations(range(n),2):
        P=0
        for k in range(n):
            if k in (i,j):continue
            reasons.append(f'l {i} {j} {k} {P}')
            P|=1<<k
            atoms.append(f'p {i} {j} {P}')
    seen=set()
    for lim,h in [(a-1,0),(b-1,1)]:
        for selected in itertools.combinations(range(n),lim):
            S=sum(1<<i for i in selected)
            whites=[v for v in range(n) if not S>>v&1]
            anchor=1<<selected[0]
            R=S
            while R:
                R=(R-1)&S
                if not R or not R&anchor:continue
                B=S^R
                for v in whites:
                    for C in (R,B):
                        key=(v,C,h)
                        if key not in seen:
                            seen.add(key)
                            reason=f'm {v} {C} {h}'
                            atoms.append(reason)
                            reasons.append(reason)
                reasons.append(f'c {R} {B} {h}')
    with open(path,'w') as f:
        f.write(f'{n} {a} {b} {len(atoms)} {len(reasons)}\n')
        f.write('\n'.join(atoms)+'\n')
        f.write('\n'.join(reasons)+'\n')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('a',type=int);p.add_argument('b',type=int);p.add_argument('path');q=p.parse_args();annotate(q.n,q.a,q.b,q.path)
