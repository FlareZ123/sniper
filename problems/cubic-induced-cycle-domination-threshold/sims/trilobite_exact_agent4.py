"""Independent direct bitmask replay of the thirteen-vertex three-pole."""
from itertools import product
edges = ([(i,i+3) for i in range(6)] +
         [(9,i) for i in range(3)] + [(10,i) for i in range(3,6)] +
         [(j,i) for j in (11,12) for i in range(6,9)])
adj = [0]*13
for v,w in edges:
    adj[v] |= 1<<w
    adj[w] |= 1<<v
C,D = {},{}
for s in range(1<<13):
    p=s&7
    w=s.bit_count()
    nn=[(s&x).bit_count() for x in adj]
    cyc=all(not(s>>i&1) or nn[i]==2 for i in range(3,13))
    dom=all(nn[i]>=1+(s>>i&1) for i in range(3,13))
    if not(cyc or dom): continue
    for e in range(8):
        if cyc and all(not(p>>i&1) or nn[i]+(e>>i&1)==2 for i in range(3)):
            C[e,p]=max(C.get((e,p),-1),w)
        if dom and all(nn[i]+(e>>i&1)>=1+(p>>i&1) for i in range(3)):
            D[e,p]=min(D.get((e,p),99),w)
for e,p in product(range(8),repeat=2):
    j=(p&~e).bit_count()
    i=(p&e).bit_count()
    k=(e&~p).bit_count()
    l=3-i-j-k
    expected={(0,0):6,(0,2):8,(2,0):7}.get((i,j))
    assert C.get((e,p))==expected
    if expected is not None: assert 2*expected-j+k==15-l
    if (e,p) in D:
        slack=2*D[e,p]-j+k-15
        assert slack>=0
        assert (slack==0)==(i==l==1 and j+k==1)
    if i==l==1 and j+k==1: assert D[e,p]==(8 if j else 7)
    if i==1 and l==2: assert D[e,p]==8
    if i==1 and j+k==2: assert 2*D[e,p]-j+k==16
print("64 boundary states checked; exact cycle maxima and domination tight/defect states verified.")
