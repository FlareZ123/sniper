"""Scalar consequences of unique compression functional and repacking."""
from collections import Counter,defaultdict
import sys
bp=((0,1),(2,2),(0,2),(1,1))
def min_nonzero(bs):
    n=Counter(bs); assert len(bs)%2==0
    return len(bs)//2 - n[0]//2 - min(n[1],n[2])
for fn in sys.argv[1:]:
    hist=Counter(); survivors=[]
    for line in open(fn):
        x=list(map(int,line.split()[:10]));pattern,u=x[:2];pairs=list(zip(x[2::2],x[3::2]));ys={16:u,17:(4-u)%3}
        E=defaultdict(list)
        for g,b in pairs:E[g].extend(bp[b])
        m=sum(min_nonzero(bs) for bs in E.values()); assert 1<=m<=4
        mismatch=any(any(b!=ys[g] for b in E[g]) for g in ys)
        hist[m,mismatch]+=1
        if m==4 and not mismatch:survivors.append(line)
    assert len(survivors)==(231 if pattern==4 else 1146)
    print(fn,'hist (min fixed-singleton outside count, exterior scalar mismatch):',sorted(hist.items()),'rank-five-compatible count',len(survivors))
