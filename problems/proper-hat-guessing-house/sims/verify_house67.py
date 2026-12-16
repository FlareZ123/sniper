"""Independent House CNF construction and strict RUP-only LRAT checker.
Run: python3 verify_house67.py /path/to/cadical [--exact75]
The --exact75 mode imports the separately pinned A75 generator, never its checker.
"""
from itertools import product, permutations, combinations
from collections import defaultdict
from pathlib import Path
import hashlib, sys, subprocess, tempfile
Q=range(6)
NEIGH=((1,3,4),(0,2,4),(1,3),(0,2),(0,1))
EDGES=((0,1),(1,2),(2,3),(3,0),(0,4),(1,4))

def instance():
    colors=[c for c in product(Q, repeat=5)
            if c[4]==0 and all(c[u]!=c[v] for u,v in EDGES)]
    def key(c,v):return (v,tuple(c[u] for u in NEIGH[v]),c[v])
    keys=sorted({key(c,v) for c in colors for v in range(5)})
    ids={k:i+1 for i,k in enumerate(keys)}
    clauses=[tuple(ids[key(c,v)] for v in range(5)) for c in colors]
    views=defaultdict(list)
    for (v,w,x),i in ids.items():
        if v!=4:views[(v,w)].append(i)
    for xs in views.values():
        clauses.append(tuple(xs))
        clauses.extend((-i,-j) for i,j in combinations(xs,2))
    for a,b in permutations(range(1,6),2):
        z=ids[4,(a,b),0]
        ts=[ids[0,(b,d,0),a] for d in Q if d!=a]+[ids[1,(a,c,0),b] for c in Q if c!=b]
        assert len(set(ts))==10
        clauses.extend((-z,-t) for t in ts)
        clauses.extend(tuple(-t for t in ls) for ls in combinations(ts,5))
        clauses.extend((z,*ls) for ls in combinations(ts,7))
    return len(keys), clauses

def check(clauses, proof, n):
    known={i+1:tuple(c) for i,c in enumerate(clauses)}
    last=len(clauses); learned=hints=deleted=0
    for line in proof:
        row=line.split()
        if not row:continue
        idx=int(row[0]); assert idx>=last,('order',idx,last)
        if row[1]==b'd':
            assert row[-1]==b'0'
            for i in map(int,row[2:-1]):
                assert i in known,('delete absent',i)
                del known[i]; deleted+=1
            continue
        assert idx>last and idx not in known
        last=idx
        values=list(map(int,row[1:])); assert values.count(0)==2 and values[-1]==0
        z=values.index(0); clause=tuple(values[:z]); hs=values[z+1:-1]
        assert all(0<abs(l)<=n for l in clause)
        assign={}; conflict=False
        for l in clause:
            a=abs(l); b=(l<0)
            if a in assign and assign[a]!=b:conflict=True
            assign[a]=b
        for h in hs:
            assert h>0 and h in known,('non-RUP or absent hint',idx,h)
            if conflict:break
            free=set()
            for l in known[h]:
                v=assign.get(abs(l))
                if v is None:free.add(l)
                elif v==(l>0):raise AssertionError(('satisfied',idx,h))
            if not free:conflict=True
            else:
                assert len(free)==1,('not unit',idx,h,free)
                l=free.pop();assign[abs(l)]=(l>0)
            hints+=1
        assert conflict,('no contradiction',idx)
        known[idx]=clause; learned+=1
        if not clause:return learned,hints,deleted,idx
    raise AssertionError('no empty clause')

def main():
    if '--exact75' in sys.argv:
        from verify_house75 import instance as original
        n,clauses=original()
    else:n,clauses=instance()
    data=(f'p cnf {n} {len(clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in clauses)).encode()
    print(n,len(clauses),hashlib.sha256(data).hexdigest(),flush=True)
    with tempfile.TemporaryDirectory() as td:
        cnf=Path(td)/'house.cnf'; proof=Path(td)/'house.lrat'
        cnf.write_bytes(data)
        r=subprocess.run([sys.argv[1],'-q','--lrat','--no-binary','--plain',str(cnf),str(proof)])
        assert r.returncode==20
        data=proof.read_bytes();print('proof SHA256:',hashlib.sha256(data).hexdigest())
        print('learned, hints, deletions, empty ID:',check(clauses,data.splitlines(),n))
if __name__=='__main__':main()
