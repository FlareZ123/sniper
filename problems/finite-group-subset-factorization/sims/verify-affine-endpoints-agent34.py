#!/usr/bin/env python3
"""Exact independent replay of Agent 34's p=3 and p=7 witnesses."""
from itertools import product

def check(p, a, b, pairs):
    I = (1, 0, 0, 1)
    negI = (p-1, 0, 0, p-1)
    def mm(x,y):
        return tuple((x[2*i]*y[j]+x[2*i+1]*y[2+j])%p
                     for i in range(2) for j in range(2))
    def mv(x,v):
        return ((x[0]*v[0]+x[1]*v[1])%p,(x[2]*v[0]+x[3]*v[1])%p)
    def inverse(x):
        return (x[3],-x[1]%p,-x[2]%p,x[0])
    def gm(x,y):
        u,h=x; v,k=y; z=mv(h,v)
        return (((u[0]+z[0])%p,(u[1]+z[1])%p),mm(h,k))
    H={I}; todo=[I]
    while todo:
        g=todo.pop()
        for x in (a,b):
            y=mm(g,x)
            if y not in H:
                H.add(y); todo.append(y)
    sl_order=p*(p*p-1)
    sylow_size=sl_order & -sl_order
    assert len(H)==sylow_size
    assert all((h[0]*h[3]-h[1]*h[2])%p==1 for h in H)
    assert mm(b,b)==negI and mm(b,a)==mm(inverse(a),b)
    power=I
    for _ in range(sylow_size//4):
        power=mm(power,a)
    assert power==negI
    v=(1,0)
    A=[((0,t),I) for t in range(p)]
    B=[((mv(h,v)[1],0),h) for h in sorted(H)]
    C=[]
    assert len(pairs)==p
    for w,u,k in pairs:
        assert k in H and mv(inverse(k),v)==u
        C.append((mv(k,w),k))
    assert len(set(C))==p
    for g in H:
        vals=[(mv(g,w)[0]+mv(g,u)[1])%p for w,u,k in pairs]
        assert sorted(vals)==list(range(p)), (p,g,vals)
    expected={(v,h) for v in product(range(p),repeat=2) for h in H}
    products=[gm(gm(x,y),z) for x,y,z in product(A,B,C)]
    assert len(products)==len(set(products))==len(expected)
    assert set(products)==expected
    print(f"p={p}: |H|={len(H)}, {len(H)} scalar permutations and {len(products)} distinct products PASS")

check(3,(0,1,2,0),(1,1,1,2),[
    ((0,0),(1,0),(1,0,0,1)),
    ((1,1),(1,1),(2,2,2,1)),
    ((2,2),(1,2),(2,1,1,1)),
])
check(7,(0,1,6,3),(1,5,1,6),[
    ((0,0),(1,0),(1,0,0,1)),
    ((5,5),(3,1),(0,1,6,3)),
    ((5,2),(6,4),(1,4,3,6)),
    ((4,2),(6,0),(6,0,0,6)),
    ((3,3),(5,2),(2,6,5,5)),
    ((2,2),(6,6),(1,5,1,6)),
    ((2,0),(1,1),(6,2,6,1)),
])
