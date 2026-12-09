#!/usr/bin/env python3
"""Exact 1/3 certificate for G and its (1,1)-translate."""
from base64 import b64decode
from zlib import decompress
from struct import unpack
from pathlib import Path
from math import lcm
from odd_period_certificate_agent30 import clauses,projector,solve_exact
from full_overlap_gluing_agent30 import PHASE, neighbors,closed,ball,g,reflect

SHIFTS=[(1,1),(-1,0),(-1,2),(-2,0),(-1,1),(1,3),(-2,-2),(-2,2),(-1,-1),(-1,3),(3,3),(-3,0),(-3,2),(-2,-1),(-1,4)]
N=215
D_EXPECTED=17244037572750

def verify():
    # g_v preserves G and the parity class of (1,1) translations.
    for v in PHASE:
        for w in PHASE:
            u=g(v,w)
            assert PHASE[u[0]%2,u[1]%2]==(PHASE[v]+PHASE[w])%4
            assert {g(v,z) for z in neighbors(w)}==neighbors(u)
            assert reflect(g(v,reflect(w)))==g(reflect(v),w)
        assert {reflect(z) for z in neighbors(v)}==neighbors(reflect(v))
    S={(x,y) for x in range(-1,3) for y in range(-1,3)};vs=sorted(S);idx={v:i for i,v in enumerate(vs)}
    cs=clauses(S)|{frozenset((x+1,y+1) for x,y in a) for a in clauses({(x-1,y-1) for x,y in S})}
    cm=[sum(1<<idx[v] for v in a) for a in cs];assert len(cm)==20
    assert {frozenset(map(reflect,c)) for c in cs}==cs
    al,ah=projector(tuple(map(reflect,vs)),idx);patterns=[];total=0
    for p in range(1<<16):
        if not all(p&m for m in cm):continue
        total+=1
        if p<=(al[p&255]|ah[p>>8]):patterns.append(p)
    assert (total,len(patterns))==(50544,25524)
    maps=[];off=0
    for t in SHIFTS:
        A=tuple(u for u in vs if g(t,u) in S);B=tuple(g(t,u) for u in A)
        for h in (lambda u:u,reflect):maps.append((off,projector(tuple(map(h,A)),idx),projector(tuple(map(h,B)),idx)))
        off+=1<<len(A)
    assert off==67440
    data=unpack('<'+'I'*N+'H'*N,decompress(b64decode(Path(__file__).with_suffix('.b64').read_text())))
    support,eq=data[:N],data[N:];assert len(set(support))==len(set(eq))==N and all(k<off for k in support)
    ind={k:j for j,k in enumerate(support)};valid=set(patterns);rows=[];root=1<<idx[(0,0)]
    for p in eq:
        assert p in valid
        r={N:3*bool(p&root)-1}
        for o,(al,ah),(bl,bh) in maps:
            for k,z in ((o+(al[p&255]|ah[p>>8]),1),(o+(bl[p&255]|bh[p>>8]),-1)):
                if k in ind:
                    j=ind[k];r[j]=r.get(j,0)+z
        rows.append({j:z for j,z in r.items() if z or j==N})
    X=solve_exact(rows,N);D=lcm(*(x.denominator for x in X));assert D==D_EXPECTED
    Z=[0]*off
    for j,x in zip(support,X):Z[j]=int(x*D)
    assert all(x*D==Z[j] for j,x in zip(support,X))
    minimum=None;tight=0
    for p in patterns:
        q=D*(3*bool(p&root)-1)
        for o,(al,ah),(bl,bh) in maps:q-=Z[o+(al[p&255]|ah[p>>8])]-Z[o+(bl[p&255]|bh[p>>8])]
        minimum=q if minimum is None else min(minimum,q);tight+=q==0
    assert (minimum,tight)==(0,243)
    # Every phase of row stripes is a code, including for the diagonal translate.
    for x in range(2):
        for y in range(6):
            v=(x,y)
            for phase in range(3):
                a={u for u in closed(v) if u[1]%3==phase};assert a
                for w in ball(v,2)-{v}:assert a!={u for u in closed(w) if u[1]%3==phase}
    print('Diagonal exact 1/3:',total,'patterns,',len(patterns),'reflection reps,',N,'coefficients,',tight,'tight; D =',D)

if __name__=='__main__':verify()
