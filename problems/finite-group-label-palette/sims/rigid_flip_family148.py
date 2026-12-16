#!/usr/bin/env python3
"""Literal unbounded middle-flip distance family for fixed C8 pair {1,3}."""
from itertools import product

def construct(m):
    assert m >= 3 and m % 2 == 1
    E = [(i, (i+1) % (2*m)) for i in range(2*m)]
    gadgets = []
    for i in range(m):
        a,b,w1,w2,w3,w4 = range(2*m+6*i,2*m+6*i+6)
        g = [(a,b),(a,w1),(w1,w2),(w2,w3),(w3,w4),(w4,b),(i,a),(i,b)]
        E += g
        gadgets.append(g)
    return 8*m,E,gadgets

def weights(n,E,bits):
    d=[0]*n;r=[0]*n
    for (u,v),x in zip(E,bits):
        d[u]+=1;d[v]+=1;r[u]+=x;r[v]+=x
    return d,[(a+2*b)%8 for a,b in zip(d,r)]

def witness(m):
    n,E,_=construct(m)
    # Prescribe middle bits equal to a proper cycle coloring flipped on high run.
    c=[(i%2)^(i<m) for i in range(2*m)]
    prev=0;z=[]
    for b in c:
        x=1^prev^b;z.append(x);prev=x
    assert prev==0
    # Each gadget: genuine edge, five wire bits, two boundary bits.
    z += [0,0,0,1,1,0,0,1]*m
    d,W=weights(n,E,z)
    assert len(set(tuple(sorted(e)) for e in E))==len(E)
    assert all(W[u]!=W[v] for u,v in E)
    assert [((w//2)%2) for w in W[:2*m]]==c
    assert sum(x//2 for x in d)%2==1
    return E,z,W

def gadget_test():
    # root index 0, odd vertices 1,2, wire internal 3..6.
    E=[(1,2),(1,3),(3,4),(4,5),(5,6),(6,2),(0,1),(0,2)]
    cnt=0
    for bits in product((0,1),repeat=8):
        _,W=weights(7,E,bits)
        if all(W[u]!=W[v] for u,v in E[:6]):
            assert bits[1]==bits[5]
            assert bits[6]+bits[7]==1
            assert all((W[u]//2)%2!=(W[v]//2)%2 for u,v in [E[j] for j in (0,2,3,4)])
            cnt+=1
    assert cnt==16
    return cnt

def cycle_test(m):
    n=2*m;good=0
    for z in product((0,1),repeat=n):
        R=[(1+2*(i<m)+z[i-1]+z[i])%4 for i in range(n)]
        if all(R[i]!=R[(i+1)%n] for i in range(n)):
            h=sum((R[i]%2)!=(i%2) for i in range(n))
            assert h==m
            good+=1
    assert good==4 # two run choices, two complementary bit solutions each
    return good

if __name__=='__main__':
    print('gadget exhaustive internally proper assignments',gadget_test())
    for m in (3,5,7,9):
        print('cycle m',m,'proper words',cycle_test(m))
    for m in (3,5,101,1001,10001):
        E,z,W=witness(m)
        print('literal witness m',m,'vertices',8*m,'edges',len(E),'min_flips',m)
