#!/usr/bin/env python3
"""Check exact exhaustion of quotient failures by marked-lift replay."""
import collections, pathlib, re, sys
root=pathlib.Path(sys.argv[1]); expected=[]
for line in (root/'status.log').read_text().splitlines():
    m=re.fullmatch(r'(\d+) (\d+) (\d+) exit=([01])',line); assert m,line
    i,a,b,ec=map(int,m.groups()); s=(root/f'c{i}-{a}-{b}.log').read_text()
    fs=re.findall(r'^FAIL (\d+) M=(\d+):((?: \d+)+) h:',s,re.M)
    expected.extend((int(i),int(M),tuple(map(int,ls.split()))) for i,M,ls in fs)
    assert bool(fs)==bool(ec)
assert len(set(expected))==len(expected)
seen=[]; total=collections.Counter();maxdepth=0
for filename in sys.argv[2:]:
    s=pathlib.Path(filename).read_text()
    rows=re.findall(r'^profile (\d+) M=(\d+):((?: \d+)+) raw (\d+) tested (\d+) failed (\d+)$',s,re.M)
    keys=[]; raw=tested=0
    for i,M,ls,r,t,f in rows:
        k=(int(i),int(M),tuple(map(int,ls.split()))); keys.append(k)
        assert int(f)==0;raw+=int(r);tested+=int(t)
    z=re.findall(r'^profiles (\d+) raw (\d+) nonsimple (\d+) prior (\d+) tests (\d+) witnesses (\d+) unresolved (\d+) exact (\d+) nodes (\d+) depth (\d+)$',s,re.M)
    assert len(z)==1
    p,r,n,prior,t,w,u,e,node,depth=map(int,z[0]);assert p==len(keys) and r==raw and t==tested and r==n+prior+t and w==u==0
    seen.extend(keys);total.update(profiles=p,raw=r,nonsimple=n,prior=prior,tests=t,witnesses=w,unresolved=u,exact=e,nodes=node);maxdepth=max(maxdepth,depth)
assert collections.Counter(seen)==collections.Counter(expected),(len(seen),len(expected),len(set(expected)-set(seen)),len(set(seen)-set(expected)))
print(dict(total),'maxdepth',maxdepth,'all quotient exceptions matched exactly; zero witnesses/unresolved')
