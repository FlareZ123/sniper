"""Exact local table entries used by the four-port parity-forest theorem."""
from itertools import product
for j in (6,7):
    edges=[(i,i+3) for i in range(6)]
    for i in range(3):
        edges += [(i,9),(i,13),(i+3,10),(i+6,11),(i+6,12)]
    edges.remove((0,9)); edges.remove((j,11))
    ports=(0,9,j,11)
    adj=[0]*14
    for a,b in edges:
        adj[a]|=1<<b;adj[b]|=1<<a
    C={};D={}
    for s in range(1<<14):
        w=s.bit_count();p=sum(((s>>v)&1)<<i for i,v in enumerate(ports))
        d=[(s&a).bit_count() for a in adj]
        cc=all(not(s>>v&1) or d[v]==2 for v in range(14) if v not in ports)
        dd=all(d[v]>=1+(s>>v&1) for v in range(14) if v not in ports)
        for e in range(16):
            if cc and all(not(p>>i&1) or d[v]+(e>>i&1)==2 for i,v in enumerate(ports)):
                C[p,e]=max(C.get((p,e),-1),w)
            if dd and all(d[v]+(e>>i&1)>=1+(p>>i&1) for i,v in enumerate(ports)):
                D[p,e]=min(D.get((p,e),15),w)
    assert C[5,5]==(9 if j==6 else 7)
    assert D[5,5]==(9 if j==6 else 7)
    assert all(C[10|z,10]==9 for z in (1,4))
    assert D[(15 if j==6 else 10),10]==(9 if j==6 else 7)
    assert all(C[q,q]==D[q,q]==8 for q in (6,9))
    for q in (3,12):
        for z in (1,2,4,8):
            if not(q&z):
                assert C[q|z,q]==8 and D[q|z,q]==9
    # Independent stronger C estimate when active mask meets each cap once.
    for q,base,both in [(5,9 if j==6 else 7,11),(10,7,9 if j==6 else 11)]:
        assert C[q,q]==base and C[15,q]==both
    print('aligned' if j==6 else 'skew','PASS')
