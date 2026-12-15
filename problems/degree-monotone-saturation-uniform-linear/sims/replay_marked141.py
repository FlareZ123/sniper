#!/usr/bin/env python3
"""Rebuild marked cut formulas; check every excluded formula using Lean LRAT.
Usage: python replay_marked141.py {4|5} [output-directory]
Optional MARK141_ONLY selects comma-separated named cases for targeted replay.
"""
from pathlib import Path
from itertools import permutations
import hashlib,sys,subprocess,tempfile,os
import cut_signature141 as c
import cut5_general as g
import cut_marked141 as m
M=c.M; P=c.PORTS; BASE=Path(__file__).resolve().parent

# A type is (name, markers, exact shore edge sets, expected solver exit code).
def four_cases():
    def row(name,A,B=(),counts=(2,0),expected=20):return (name,counts,(A,B),expected)
    yield row('triple',((0,4),(1,4),(2,4)),counts=(1,0))
    yield row('overlapping',((0,4),(1,4),(0,5),(2,5)))
    for e in (0,1):
        yield row(f'disjoint-{e}',((0,4),(1,4),(2,5),(3,5))+(((4,5),) if e else ()))
    yield row('cross-overlap',((0,4),(1,4)),((0,4),(2,4)),counts=(1,1))
    yield row('cross-disjoint',((0,4),(1,4)),((2,4),(3,4)),counts=(1,1))
    # Controls: these do not prove existence of graphs.
    yield row('single-share',((0,4),(1,4)),counts=(1,0),expected=10)
    yield row('single-adjacency',((0,4),(1,5),(4,5)),expected=10)

def five_cases():
    perms=list(permutations(P));seen=set();out=[]
    def pm(mask,p):return sum(1<<p[i] for i in P if mask>>i&1)
    for a0,b0 in g.classes()[:3]:
        for a,b in set(((a0,b0),(b0,a0))):
            for mark in range(1,1<<M):
                if mark.bit_count()>3:continue
                A=g.edges(a)+tuple((i,M) for i in P if mark>>i&1);B=g.edges(b)
                if not m.Model((1,0),(A,B)).valid():continue
                key=(a,b,mark)
                if key in seen:continue
                orbit={(g.perm(a,p),g.perm(b,p),pm(mark,p)) for p in perms}
                seen|=orbit;out.append(min(orbit))
    out=sorted(out,key=lambda a:(a[0].bit_count()+a[1].bit_count(),a))
    assert len(out)==28
    excluded={7,8,11,13,14,18,19,20,21,22,25,26,27}
    for i,(a,b,mark) in enumerate(out):
        yield (f'{i}-{a}-{b}-{mark}',(1,0),(g.edges(a)+tuple((j,M) for j in P if mark>>j&1),g.edges(b)),20 if i in excluded else 10)

def run(out):
    out.mkdir(parents=True,exist_ok=True);counts={10:0,20:0}
    for name,markers,K,expected in four_cases() if M==4 else five_cases():
        if os.environ.get("MARK141_ONLY") and name not in os.environ["MARK141_ONLY"].split(","):continue
        model=m.Model(markers,K,M==4);assert model.valid()
        cnf,_=model.make_cnf();n,clauses=cnf;p=out/f'{name}.cnf';q=out/f'{name}.lrat';c.write_cnf(p,cnf)
        if q.exists():q.unlink()
        t=subprocess.run(['cadical','-q','--lrat','--no-binary',str(p),str(q)],capture_output=True,text=True)
        assert t.returncode==expected,(name,expected,t.returncode,t.stderr)
        if t.returncode==10:
            vals={int(x) for l in t.stdout.splitlines() if l.startswith('v ') for x in l.split()[1:] if x!='0'}
            assert all(-x not in vals for x in vals)
            assert all(any(x in vals for x in clause) for clause in clauses)
        else:
            empty=next((j for j,clause in enumerate(clauses,1) if not clause),None)
            if empty is not None:q.write_text(f'{len(clauses)+1} 0 {empty} 0\n')
            subprocess.run(['lean','--run',str(BASE/'CheckCut141.lean'),str(p),str(q)],check=True)
        print('CASE',name,t.returncode,hashlib.sha256(p.read_bytes()).hexdigest(),flush=True)
        counts[t.returncode]+=1;model.clear()
    if not os.environ.get("MARK141_ONLY"):
        assert counts==({10:2,20:6} if M==4 else {10:15,20:13}),counts
    print('PASS',M,counts,flush=True)

assert M in (4,5)
if len(sys.argv)>2:run(Path(sys.argv[2]))
else:
    with tempfile.TemporaryDirectory(prefix='mark141-') as d:run(Path(d))
