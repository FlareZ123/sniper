#!/usr/bin/env python3
"""Second verification route: literal graph domination CNF and checked RUP.
Uses the explicit graph from conjecture14_counterexample_replay.py, not its DP.
Run: python3 conjecture14_sat_replay.py /path/to/cadical
"""
from pathlib import Path
import hashlib, subprocess, sys, tempfile
from conjecture14_counterexample_replay import STARS,TYPES
from nine_pair_projection_replay import check_rup

def build():
    N=[{i} for i in range(55)]
    for st in STARS:
        for j in st[1:]:
            N[st[0]].add(j);N[j].add(st[0])
    for i,t in enumerate(TYPES,19):
        for j in t:
            N[i].add(j);N[j].add(i)
    assert sum(map(len,N))==55+2*154
    # x_i represents selected vertex i-1. Every closed neighborhood hit.
    C=[tuple(x+1 for x in sorted(n)) for n in N]
    # y[i,j]: at least j of x_1,...,x_i are true.
    # Forward implications force y[55,11] whenever eleven vertices selected.
    # Conversely the actual prefix-count truth values extend any set of <=10.
    v=55;Y={}
    for i in range(1,56):
        for j in range(1,min(i,11)+1):
            v+=1;Y[i,j]=v
    for i in range(1,56):
        C.append((-i,Y[i,1]))
        for j in range(1,min(i-1,11)+1):
            C.append((-Y[i-1,j],Y[i,j]))
            if j<11:C.append((-i,-Y[i-1,j],Y[i,j+1]))
    C.append((-Y[55,11],))
    assert (v,len(C))==(605,1145)
    return f'p cnf {v} {len(C)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in C)

if __name__=="__main__":
    if not __debug__:raise RuntimeError("Run without -O")
    cnf=build();sha=hashlib.sha256(cnf.encode()).hexdigest()
    print("CNF SHA256:",sha)
    assert sha=="f4380fa196ef0ecc65d65b4ca35579a5fe2e90be328a75434ae51a62f286ca62"
    with tempfile.TemporaryDirectory() as d:
        f=Path(d)/"domination.cnf";p=Path(d)/"domination.lrat";f.write_text(cnf)
        run=subprocess.run([sys.argv[1] if len(sys.argv)>1 else "cadical","--lrat","--no-binary",str(f),str(p)],stdout=subprocess.DEVNULL)
        assert run.returncode==20
        proof=p.read_text()
        print("LRAT SHA256:",hashlib.sha256(proof.encode()).hexdigest())
        check_rup(cnf,proof)
