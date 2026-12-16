#!/usr/bin/env python3
"""Exact bounded-error Farkas certificate verifier, standard library only."""
import json
from pathlib import Path
from runpy import run_path
from math import comb,lcm
from collections import defaultdict
root=Path(__file__).resolve().parent
base=run_path(str(root/'degree-type-certificates-agent46.py'))
rows,choose=base['rows'],base['choose']

def check(cert):
    k,x=cert['k'],cert['xsize']
    assert x==comb(2*k,k)+comb(2*k-2,k-1)//k+1
    free,eq,rhs,ub=rows(k,x,cert['groups'])
    N=comb(2*k+1,k);m=k+3
    rel=[comb(k,t)*comb(k+1,k-t) for t in range(k+1)]
    L=lcm(*rel)
    for j,v in cert['extra']:
        assert 1<=j<=k and len(v)==m and all(type(a)==int for a in v)
        theta=[sum((-1)**(j-i)*choose(j,i)*choose(k-i,t-i)*choose(k+1-j+i,k-j-t+i) for i in range(j+1)) for t in range(k+1)]
        proj=[theta[t]*(L//rel[t]) for t in range(k+1)]
        ub.append({(t,i,l):-proj[t]*v[i]*v[l]*(1 if i==l else 2) for t,i,l in free})
    c=defaultdict(int);B=0
    for j,a in cert['equalities']:
        assert 0<=j<len(eq) and type(a)==int
        B+=a*rhs[j]
        for key,b in eq[j].items():c[key]+=a*b
    for j,a in cert['inequalities']:
        assert 0<=j<len(ub) and type(a)==int and a>=0
        for key,b in ub[j].items():c[key]+=a*b
    # Every free D_t(i,l) counts a subset of all N*rel[t] ordered pairs.
    lower=sum(min(0,c[key])*N*rel[key[0]] for key in free)
    assert B==cert['rhs'] and lower==cert['lower'] and B<lower
    print(f'k={k}, x={x}: exact contradiction {B} < {lower}; PASS')

if __name__=='__main__':
    for p in sorted(root.glob('degree-type-rounded-*.json')):
        check(json.loads(p.read_text()))
