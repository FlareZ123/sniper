#!/usr/bin/env python3
"""Exhaustive small signed weighted equality channel diagnostics."""
import itertools,random,subprocess,tempfile,pathlib
from rankfirst91 import CNF
from weighted_binary_agent91 import weighted_equal
rng=random.Random(91)
with tempfile.TemporaryDirectory() as d:
    for trial in range(12):
        ws=[rng.randint(-5,5) for i in range(4)]
        target=rng.randint(-6,6)
        for x in itertools.product((0,1),repeat=4):
            c=CNF();v=[c.new() for _ in x]
            weighted_equal(c,list(zip(ws,v)),target)
            for a,b in zip(x,v):c.add(b if a else -b)
            f=pathlib.Path(d)/'case.cnf';c.write(f)
            z=subprocess.run(['cadical','-q',str(f)],stdout=subprocess.DEVNULL)
            assert z.returncode==(10 if sum(a*b for a,b in zip(x,ws))==target else 20),(ws,target,x,z.returncode)
print('192 signed weighted-equality checks pass')
