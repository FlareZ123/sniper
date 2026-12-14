#!/usr/bin/env python3
"""Integer-only order-23 KE distance-from-saturation certificates."""
from sat_verify33 import *
X=(0,1,0,0)


def edge_values(n,r):
    out=set()
    for v in range(n+1):
        for pp in partitions(v):
            if len(pp)>r:continue
            z=mul(X,X)
            for s in pp:z=mul(z,(1,s,0,0))
            out.add(z)
    return tuple(out|{ZERO})


def verify_gap(path):
    r,m=12,11
    data=json.loads(Path(path).read_text());seen=set();stats=Counter();worst=None
    E=edge_values(r+m-3,r-3)
    for f,ws,d,z in data:
        ws=tuple(ws);key=(f,ws)
        assert key not in seen and 0<=f<=m and ws in partitions(m-f)
        assert isinstance(d,int) and 0<=d<=4 and len(z)==4 and all(isinstance(a,int) for a in z)
        seen.add(key)
        Y=yp(r-m+f)
        G=[(c,tuple(set(mul(Y,p) for p in V))) for c,V in groups(m-f,ws)]
        G.append((1,((0,f,0,0),)))
        if d:G.append((d,E))
        a=exact(G,z);assert a>0,(key,d,a)
        worst=a if worst is None else min(worst,a);stats[d+1]+=1
    assert seen=={(f,ws) for f in range(m+1) for ws in partitions(m-f)}
    assert next(d for f,ws,d,z in data if f==0 and ws==[1]*m)==3
    print('PASS distance cases',len(seen),'lower bounds',dict(sorted(stats.items())),
          'minimum exact margin',worst)


if __name__=='__main__':
    verify_gap(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('sat_gap_23.json'))
