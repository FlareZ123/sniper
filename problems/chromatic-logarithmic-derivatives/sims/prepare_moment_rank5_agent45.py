#!/usr/bin/env python3
"""Generate the existing 67-core model; independently check complete orbit counts.
Usage: python prepare_moment_rank5_agent45.py cores.txt [max_p log ...]
Each supplied log must contain complete cores (first 1 55), exactly once.
"""
import collections, pathlib, runpy, sys
old=runpy.run_path(str(pathlib.Path(__file__).with_name('rank5-balanced-agent35.py')))
R=old['representatives'](old['get_all']())
assert collections.Counter(map(len,R))=={5:1,6:4,7:8,8:13,9:15,10:15,11:7,12:4}
A=[old['maps'](S,S,True) for S in R]
assert all(len(a)==len(set(a)) for a in A)
def connected(S):
    p=len(S); rank=old['rank']
    return not any(rank([S[j] for j in range(p) if m>>j&1])+rank([S[j] for j in range(p) if not m>>j&1])==5 for m in range(1,1<<(p-1)))
with open(sys.argv[1],'w') as f:
    print(len(R),file=f)
    for i,(S,G) in enumerate(zip(R,A)):
        print(i,len(S),len(G),int(connected(S)),file=f);print(*S,file=f)
        for P in G:print(*P,file=f)
def fixed(P,L=55):
    seen=set();c=[]
    for i in range(len(P)):
        if i not in seen:
            j=i;k=0
            while j not in seen:seen.add(j);k+=1;j=P[j]
            c.append(k)
    d=[1]+[0]*(L-len(P))
    for s in c:
        for i in range(s,len(d)):d[i]+=d[i-s]
    return sum(d)
if len(sys.argv)>2:
    maxp=int(sys.argv[2]); rec={}; total=collections.Counter(); by=collections.defaultdict(collections.Counter)
    for path in sys.argv[3:]:
        for line in pathlib.Path(path).read_text().splitlines():
            if not line.startswith('PASS core '):raise ValueError(line)
            t=line.split(); i=int(t[2]);p=int(t[4]);assert p==len(R[i]) and p<=maxp and i not in rec
            assert t[5:10]==['limit','55','first','1','55']
            d={t[j]:int(t[j+1]) for j in range(t.index('raw'),t.index('sec'),2)}
            n=sum(fixed(P) for P in A[i]);assert n%len(A[i])==0 and n//len(A[i])==d['raw']
            assert d['raw']==d['invalid']+d['skip']+d['tests']
            rec[i]=d;v={k:x for k,x in d.items() if k!='depth'};total.update(v);by[p].update(v)
    assert set(rec)=={i for i,S in enumerate(R) if len(S)<=maxp}
    print('BURNSIDE PASS',len(rec),'cores',dict(total),'by_p',dict(by))
