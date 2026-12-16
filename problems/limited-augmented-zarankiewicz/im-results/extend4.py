#!/usr/bin/env python3
"""Exact SAT model of fixed-cyclic, two-block-local extension.
Unknown half cells restricted to cross rows, one half in each of two column
blocks, so any satisfiable patch lifts to all K_(4t) incidence bases.
"""
from itertools import combinations
from pathlib import Path
import sys
from row_once22 import cyclic, check
n=8; R=list(combinations(range(n),2)); B={(r,c) for r,row in enumerate(R) for c in row}; E0=cyclic(2); O0=B|{c for e in E0 for c in e}
def patterns(e):
    (r,j),(s,q)=e
    if r!=s and j!=q:yield {(r,q),(s,j)}
    for k in range(len(R)):
        if k not in (r,s):
            for l in range(n):
                if l not in (j,q):yield {(k,l),(k,j),(k,q),(r,l),(s,l)}
def legal(e,O):return not any(F<=O for F in patterns(e))
H0={(i,c) for i,(a,b) in enumerate(R) if a<4<=b for c in range(n) if (i,c) not in O0}
old=[F-O0 for e in E0 for F in patterns(e) if F-O0<=H0];assert all(old)
H=sorted(H0-{next(iter(F)) for F in old if len(F)==1}); HH=set(H)
P=[]; patterns_new=[]
for a,b in combinations(H,2):
    if a[0]==b[0] or a[1]//4==b[1]//4:continue
    e=(a,b);O=O0|set(e)
    if not legal(e,O) or not all(legal(x,O) for x in E0):continue
    P.append(e);patterns_new.append([F-O0 for F in patterns(e) if F-O0<=HH])

def encode(target,fn):
    N=0;C=[]
    def new():
        nonlocal N;N+=1;return N
    x=[new() for _ in P];y={p:new() for p in H}
    for p in H:
        inc=[x[i] for i,e in enumerate(P) if p in e]
        for a,b in combinations(inc,2):C.append([-a,-b])
        C.append([-y[p]]+inc)
        for a in inc:C.append([-a,y[p]])
    for F in old:
        if F<=HH:C.append([-y[p] for p in F])
    for i,FF in enumerate(patterns_new):
        for F in FF:C.append([-x[i]]+[-y[p] for p in F])
    T=new();C.append([T]);K=2*target;prev=[T]+[-T]*K
    for p in H:
        cur=[T]
        for k in range(1,K+1):
            z=new();a=prev[k];b=prev[k-1];t=y[p]
            C.extend([[-a,z],[-b,-t,z],[-z,a,b],[-z,a,t]])
            cur.append(z)
        prev=cur
    C.append([prev[K]])
    C=sorted({tuple(sorted(set(cl))) for cl in C if not any(-a in cl for a in cl)})
    with open(fn,'w') as f:
        f.write(f'p cnf {N} {len(C)}\n')
        for cl in C:f.write(' '.join(map(str,cl))+' 0\n')
    print(target,'holes',len(H),'candidates',len(P),'variables',N,'clauses',len(C))

W11 = [((3,2),(10,7)),((3,7),(5,3)),((5,5),(14,0)),((5,7),(9,0)),((6,2),(16,4)),((10,3),(21,4)),((10,6),(14,1)),((12,0),(19,6)),((12,2),(15,6)),((12,4),(19,0)),((16,5),(21,2))]

def check_witness():
    import row_once22 as r
    assert len(W11)==11 and all(e in P or tuple(reversed(e)) in P for e in W11)
    assert check(8,E0+W11)==(28,23)
    r.PATCH=[tuple((*R[i],c) for i,c in e) for e in W11]
    for t in range(2,17):
        m,k=check(4*t,r.cyclic(t,True)); assert k==2*t+19*t*(t-1)//2
    print('11-pair local patch and lifts t=2..16 PASS')

if __name__=='__main__':
    if sys.argv[1]=='witness': check_witness()
    elif sys.argv[1]=='decode':
        S={int(v) for line in open(sys.argv[2]) if line.startswith('v ') for v in line[2:].split() if int(v)>0}
        E=[e for i,e in enumerate(P,1) if i in S]
        check(8,E0+E)
        print('additional',len(E),'total',len(E0)+len(E));print(E)
        print([tuple((*R[r],c) for r,c in e) for e in E])
    else: encode(int(sys.argv[1]),sys.argv[2])
