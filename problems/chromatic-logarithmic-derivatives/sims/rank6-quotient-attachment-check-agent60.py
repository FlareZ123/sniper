#!/usr/bin/env python3
"""Check exact complete quotient summaries against Burnside and join all failed profiles to the lift replay."""
import collections, pathlib, re, sys
from rank5_long_class_prepare_agent44 import REPS, maps, burnside
a=int(sys.argv[1]);replay=pathlib.Path(sys.argv[2]).read_text()
counts=collections.Counter();tot=collections.Counter();failures=set();depth=0
for path in sys.argv[3:]:
    s=pathlib.Path(path).read_text()
    rows=re.findall(r'^core (\d+) p (\d+) orbits (\d+) simple (\d+) failed (\d+)$',s,re.M)
    t=re.findall(r'^TOTAL (\d+) failed (\d+) nodes (\d+) monotone (\d+) tangent (\d+) rank (\d+) depth (\d+)$',s,re.M)
    assert rows and len(t)==1,path
    n=f=0
    for i,p,o,k,b in map(lambda x:map(int,x),rows):
        assert p==len(REPS[i])
        counts[i]+=o;n+=k;f+=b
    u=list(map(int,t[0]));assert [n,f]==u[:2],path
    tot.update(dict(zip(('simple','failed','nodes','monotone','tangent','rank'),u[:6])));depth=max(depth,u[6])
    fs=[x.split(' h:')[0] for x in re.findall(r'^FAIL (.+)$',s,re.M)]
    assert len(fs)==f and len(set(fs))==f and not failures.intersection(fs),path
    failures.update(fs)
assert dict(counts)=={i:burnside(S,list(maps(S,S)),49-a) for i,S in enumerate(REPS)}
rr=re.findall(r'^REPLAY (.+) checks (\d+) failed (\d+)$',replay,re.M)
assert len(rr)==len(failures)==tot['failed'] and {x[0] for x in rr}==failures and all(int(x[2])==0 for x in rr)
m=re.search(r'^TOTAL exceptions (\d+) liftchecks (\d+) invalid (\d+) failed (\d+) nodes (\d+) rank (\d+) depth (\d+)$',replay,re.M)
assert m and int(m[1])==len(rr) and int(m[2])==sum(int(x[1]) for x in rr) and int(m[4])==0
print('BURNSIDE AND REPLAY PASS',sum(counts.values()),dict(tot),'depth',depth,'lift',m[0])
