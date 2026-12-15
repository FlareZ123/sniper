#!/usr/bin/env python3
"""Close the external-target pure-six branch with A36 singleton necessity."""
from cycle6_projection144 import build
from pathlib import Path
from itertools import permutations
import argparse,subprocess,hashlib
def main():
    a=argparse.ArgumentParser()
    a.add_argument('--checker',required=True);a.add_argument('--cadical',default='cadical')
    a.add_argument('--root',default='cycle6-singleton-144-out');a=a.parse_args()
    c=build((9,10))
    def F(i,j,k):return c.ids[('F',*sorted((i,j)),k)]
    def Q(i,j):return c.ids[('Q',i,j)]
    def And(*xs):
        z=c.var(('newand',*sorted(xs)))
        for x in xs:c.add(-z,x)
        c.add(z,*[-x for x in xs]);return z
    # In case B all four external image slots hit the two deficient sites,
    # and the extra residual leaves have disjoint internal target triangles.
    for i in range(8):
        for j in (11,12):c.add(-F(8,i,j))
    for u in (6,7):
        for j in range(9,13):c.add(-F(8,u,j))
        for v,b in permutations(range(6),2):
            # Red target v of f(yu) must be singleton at v: ordinary
            # transport, dual, outward, and companion are excluded in prose.
            w=[And(-Q(p,u),F(p,u,8),F(p,u,v)) for p in (9,10)]
            c.add(-F(8,u,v),-F(8,u,b),-F(u,v,b),*w)
    root=Path(a.root);root.mkdir(exist_ok=True,parents=True)
    cnf=root/'B.cnf';lrat=root/'B.lrat';cnf.write_bytes(c.dimacs())
    sha=hashlib.sha256(cnf.read_bytes()).hexdigest()
    assert sha=='f3f074045773f6e5045aaff0345cf5e893def272a46b737b5518c57b30cd1c5b',sha
    print(len(c.ids),len(c.cs),sha,flush=True)
    p=subprocess.run([a.cadical,'--quiet','--lrat','--no-binary','-t','120',str(cnf),str(lrat)],capture_output=True,text=True)
    assert p.returncode==20,(p.returncode,p.stdout,p.stderr)
    q=subprocess.run([a.checker,str(cnf),str(lrat)],capture_output=True,text=True)
    assert q.returncode==0,(q.stdout,q.stderr)
    print(q.stdout.strip(),flush=True)
if __name__=='__main__':main()
