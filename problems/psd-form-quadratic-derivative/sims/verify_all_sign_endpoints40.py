#!/usr/bin/env python3
"""Exact replay of the full two-level sign-moment boundary census.

Data: endpoint_data40.txt; field arithmetic: verify_sign_multiplier40.py.
The finite orbit completeness is proved in sign-localizer-gap-agent40.md.
No external dependency, numerical solver, or floating point in replay.
"""
from pathlib import Path
from verify_sign_multiplier40 import Q, upper_root, rows, target, orbit_moment, solve


def labels(text):
    return [tuple(map(int, s.split('.'))) for s in text.split(',') if s]


def problem(m,k):
    l=m-k
    r=upper_root(m,k)
    A=l*((k+5)*r+2-k)/(r*(16-k))
    B=l*(3*r-2)/(r*(16-k))
    assert (r-1).sign()>=0 and A.sign()>0 and B.sign()>0
    assert 15*r*A-7*(k-1)*r*B==l*(6*r+1)
    assert 7*(k-1)*r*A-(k-1)*(3*(k-1)+4)*r*B==(k-1)*l*(2*r+1)
    assert l*(l*r+2*l+4)-A*l*(6*r+1)+B*(k-1)*l*(2*r+1)==0
    # Complete list: zero high block, or p equal positive high coordinates.
    atoms={(0,q):(0,q,Q(0),Q(1)) for q in range(1,l+1)}
    for p in range(1,k+1):
        c=A-B*(p-1)
        if c.sign()<0: continue
        if c==0:
            atoms[p,0]=(p,0,Q(1),Q(0))
        else:
            for q in range(1,l+1): atoms[p,q]=(p,q,Q(1),c/q)
    E=rows(m,k)
    C={j:[orbit_moment(*v,e,f,k,l) for e,f in E] for j,v in atoms.items()}
    b=[target(e,f,r) for e,f in E]
    return C,b


def main():
    data=Path(__file__).with_name('endpoint_data40.txt').read_text().splitlines()
    seen=set(); failures=[]; nw=nm=nd=0
    for line in data:
        mtext,rest=line.split(': ',1);m=int(mtext)
        cases=rest.split(';');assert len(cases)==m-1
        for k,case in enumerate(cases,1):
            assert (m,k) not in seen;seen.add((m,k))
            C,b=problem(m,k)
            if case[0]=='Y':
                js=labels(case[1:]);assert len(js)==len(set(js))
                M=list(map(list,zip(*(C[j] for j in js))))
                w=solve(M,b)
                assert all(x.sign()>0 for x in w)
                assert [sum(t*x for t,x in zip(row,w)) for row in M]==b
                nw+=len(w);nm+=len(b)
            else:
                assert case[0]=='N'
                ix,js=case[1:].split(':');ix=list(map(int,ix.split(',')));js=labels(js)
                assert len(ix)==len(js)+1 and len(ix)==len(set(ix))
                # Solve exact y dot b=-1, y dot column=0 on active columns.
                B=[[b[i] for i in ix]]+[[C[j][i] for i in ix] for j in js]
                y=solve(B,[Q(-1)]+[Q(0)]*len(js))
                assert sum(b[i]*v for i,v in zip(ix,y))==-1
                for col in C.values():
                    assert sum(col[i]*v for i,v in zip(ix,y)).sign()>=0
                    nd+=1
                failures.append((m,k))
    assert seen=={(m,k) for m in range(2,17) for k in range(1,m)}
    assert failures==[(9,8),(12,10),(12,11),(13,11),(14,12),(14,13)]+[(15,k) for k in range(1,15)]
    print(f'PASS {len(seen)-len(failures)} lifts, {len(failures)} exclusions, {nw} positive algebraic weights, {nm} exact cubic equations, {nd} exact dual inequalities')

if __name__=='__main__':main()
