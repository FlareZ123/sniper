#!/usr/bin/env python3
import sys, re, itertools
from pathlib import Path

def partitions(n, cap):
    if n == 0:
        yield ()
    else:
        for k in range(min(n, cap), 0, -1):
            for tail in partitions(n-k,k):
                yield (k,)+tail

def group_types(M):
    factors=[]
    p=2
    while M>1:
        if M%p:
            p+=1
            continue
        e=0
        while M%p==0:
            M//=p
            e+=1
        factors.append([tuple(p**k for k in a) for a in ([(e,)] if p==2 else partitions(e,e))])
    for t in itertools.product(*factors):
        d=[1]*max(map(len,t))
        for a in t:
            for j,x in enumerate(a): d[j]*=x
        yield ','.join(map(str,d))

want=set()
for row in Path(sys.argv[1]).read_text().splitlines():
    m,M,u,*N=map(int,row.split())
    assert N
    for t in group_types(M):
        key=(m,M,u,t)
        assert key not in want
        want.add(key)
seen={}
pat=re.compile(r'm=(\d+) M=(\d+) u=(\d+) type=([\d,]+), nodes=(\d+) leaves=(\d+) .* cut=(\d+) sec=')
for fn in sys.argv[2:]:
    for line in Path(fn).read_text().splitlines():
        if not line.startswith('m='): continue
        a=pat.match(line)
        assert a,line
        m,M,u,t,n,l,c=a.groups()
        key=(int(m),int(M),int(u),t)
        assert key in want and key not in seen,key
        seen[key]=(int(n),int(l),int(c))
assert set(seen)==want,(len(seen),len(want),want-set(seen))
for key,value in sorted(seen.items(),key=lambda kv:(*kv[0][:3],tuple(map(int,kv[0][3].split(','))))):
    print(*key,*value,sep='\t')
assert all(l==c==0 for n,l,c in seen.values()),'UNRESOLVED: hits or cuts'
