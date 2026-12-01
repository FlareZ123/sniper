#!/usr/bin/env python3
"""Exact short hitting certificates for the final common-line two/four mixed orientations."""
from itertools import product
import json,sys

def read(path):
    with open(path) as f:
        d={}
        while l:=f.readline():
            r,p,n=l.split();r=int(r);p=int(p,16);n=int(n);k=(r,p);assert k not in d
            d[k]={tuple(sorted(map(int,f.readline().split()))) for _ in range(n)};assert len(d[k])==n
    return d

reps=[list(map(int,l.split())) for l in open(sys.argv[1])]
allks=read(sys.argv[2]);assert len(allks)==39
# The prior nine-direction theorem excludes uniform-u=2, no layer-one.
ks={q:K for q,K in allks.items() if any(not any((v&7)==0 and (v&8)==0 for v in k) for k in K)}
assert len(ks)==8
if len(sys.argv)==3:
    for (r,p),K in sorted(ks.items()):print(r,f'{p:x}',len(K),0)
    sys.exit(0)
dual=read(sys.argv[3]);assert ks==dual
H=json.load(open(sys.argv[4]))[0];assert len(H)==168
# Each nonconstant rectangular profile h is ordered (a,b,p-bit).
def capacity(a,b):
    return max((1<<n)+(1<<m)-(1<<a)-(1<<b) for n,m in product(range(a,min(6,1+2*a)+1),range(b,min(6,1+2*b)+1)) if n+m<=7)
Cmax=max(sum(capacity(*h[2*(3*i+j):2*(3*i+j)+2]) for i in range(3)) for h in H for j in range(3));assert Cmax==53
cert={
 (24,0xf060006f000):([208,224,240],[],[[145],[161],[177]]),
 (24,0xf0a000af000):([144,160,176],[],[[209],[225],[241]]),
 (24,0xfff6f0f6f000):([208,224,240],[],[[145],[161],[177]]),
 (24,0xfffaf0faf000):([144,160,176],[],[[209],[225],[241]]),
 (27,0xfff6fff60000):([208,224,240],[],[[210,226,242]]),
 (27,0xfffafffa0000):([144,160,176],[],[[146,162,178]]),
 (17,0xfff6fff60000):([208,224,240],[216,232,248],[[66,130]]),
 (17,0xfffafffa0000):([144,160,176],[152,168,184],[[66,194]])}
assert set(ks)==set(cert)
for (r,p),K in sorted(ks.items()):
    m,*offs,orb=reps[r-1];C=[2+i//2+8*(i%2)+((o|(j<<2) if m>>i&1 else j|(o<<2))<<4) for i,o in enumerate(offs) for j in range(4)];A={c+256*(p>>i&1) for i,c in enumerate(C)}
    U={v for k in K for v in k};assert all(len(k)==7 for k in K);assert all(v<256 for v in U if not(v&7))
    col,layer,cliques=cert[r,p];assert all(v&15==0 for v in col);assert {v>>4&3 for v in col}=={1,2,3} and len({v>>6 for v in col})==1
    assert all(v&15==8 for v in layer)
    for Q in cliques:
        assert all(v&7 for v in Q);assert any(all(v^u in A for v in Q) for u in range(512))
    cover=set(col+layer+[v for Q in cliques for v in Q]);assert cover<=U;assert all(cover.intersection(k) for k in K)
    bound=Cmax+2*len(layer)+sum(14*len(Q)+8 for Q in cliques);assert bound<120
    print(r,f'{p:x}',len(K),bound)
print('All eight exact integer hitting certificates verified; no LP solver required.')
