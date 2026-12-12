#!/usr/bin/env python3
"""Verify complete C74 census receipts. Run from sims/ after the proof commands."""
import math
from collections import Counter
R=[tuple(map(int,l.split())) for l in open('rows37.txt')]
Q=[tuple(map(int,l.split()[:4])) for l in open('q37.txt')]
assert len(R)==14213 and len(Q)==76
seen=set();tot=Counter();logs=Counter()
for b in range(5,14):
    lines=open(f'a37-{b}.log').read().splitlines()
    final=lines[-1].split();assert final[0]=='FINAL'
    logs.update({final[i]:int(final[i+1]) for i in range(1,len(final),2)})
    for line in open(f'a37-{b}.out'):
        x=line.split();assert x[0]=='DONE',line
        i=int(x[1]);assert i not in seen;seen.add(i)
        r=R[i];assert tuple(map(int,x[2:12]))==r
        a=0 if (2*r[4]+r[6],r[4]) >= (2*r[5]+r[7],r[5]) else 1
        assert int(x[x.index('anchor')+1])==a and r[4+a]==b
        for k in ['S0','otherNodes','B','viable','nodes','leaves','periodic','aperiodic']:
            tot[k]+=int(x[x.index(k)+1])
        if int(x[-3]):assert r==(12,14,46,13,6,6,7,7,23,23)
assert seen==set(range(len(R)))
assert dict(logs)==dict(masks=703679793,canonical=350617,Snodes=86233875,Sleaves=488366,otherNodes=565261128,fullB=29437753)
assert dict(tot)==dict(S0=1025789,otherNodes=565261128,B=29437753,viable=13493429,nodes=13493429,leaves=2,periodic=2,aperiodic=0)
seen=[];w=[];tot=Counter()
for c in range(5,13):
    line=open(f'q37-{c}.log').read().splitlines()[-1].split()
    assert line[0]=='masks' and int(line[1])==math.comb(35,c-2)
    for line in open(f'q37-{c}.out'):
        x=line.split()
        if x[0]=='ROW':
            z=list(map(int,x[1:]));assert z[1]==c;seen.append(tuple(z[:4]))
            tot.update(dict(zip(['pre','canon','nodes','wit'],z[4:])))
        else:
            assert x[0]=='WIT';b,cc,s,T,B,C,S,d=map(int,x[1:]);assert cc==c
            bv={i for i in range(37) if B>>i&1};cv={i for i in range(37) if C>>i&1}
            sv={(x+y)%37 for x in bv for y in bv|cv}
            assert not bv&cv and (len(bv),len(cv),len(sv))==(b,cc,s)
            assert S==sum(1<<v for v in sv)
            degree=min(2*sum((x+y)%37 not in sv for y in cv)-int(2*x%37 not in sv) for x in cv)
            assert d==degree and 23*b*d==78*s
            w.append((B,C,S,d))
assert sorted(seen)==sorted(Q)
assert dict(tot)==dict(pre=1020872090,canon=9185775,nodes=92264678,wit=2)
assert sorted(w)==[(516096,127,137405390848,13),(2113929216,127,137422168064,13)]
print('C74 COMPLETE: 14213 ambient rows, zero aperiodic leaves; 76 quotient rows, two reflected equality witnesses.')
