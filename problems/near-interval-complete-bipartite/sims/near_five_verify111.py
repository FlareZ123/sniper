#!/usr/bin/env python3
"""Check all ten literal fifth-frontier certificates using only exact integers."""
from pathlib import Path
from collections import Counter
import json

def verify(z):
    m,n,t=z['m'],z['n'],z['t'];r=n%m;q=n//m;d=r-q;a=m-r
    assert 0<m<=n and t==n+5 and d>0
    assert min(4*r,3*m-2*r)<d*a<=min(5*r,4*m-3*r)
    assert sum(v for _,v in z['rows'])==m and sum(g['size'] for g in z['groups'])==n
    assert all(0<=st<=t-n-1 and v>0 for st,v in z['rows'])
    rowdeg=[Counter() for _ in z['rows']];deg=Counter()
    for g in z['groups']:
        st,b=g['start'],g['size'];H=dict(g['holes']);A=[dict(a) for a in g['alloc']]
        assert len(H)==len(g['holes']) and all(len(a)==len(raw) for a,raw in zip(A,g['alloc']))
        assert b>0 and 0<=st<=t-m-1 and sum(H.values())==b
        assert all(0<=v<=b and st<=c<=st+m for c,v in H.items())
        assert len(A)==len(z['rows'])-1 and all(st<=c<=st+m and v>=0 for mat in A for c,v in mat.items())
        sums=[0]*len(z['rows'])
        for c in range(st,st+m+1):
            vs=[a.get(c,0) for a in A];vs.append(b-H.get(c,0)-sum(vs));assert min(vs)>=0
            for i,((start,s),v) in enumerate(zip(z['rows'],vs)):
                assert not v or (start<=c<=start+n and v<=s)
                sums[i]+=v;rowdeg[i][c]+=v
            deg[c]+=sum(vs)
        assert sums==[b*s for _,s in z['rows']]
    assert all(max(v.values())<=s and sum(v.values())==s*n for v,(_,s) in zip(rowdeg,z['rows']))
    assert all(0<deg[c]<=m for c in range(t))
    return m,n,t

if __name__=='__main__':
    data=json.loads(Path(__file__).with_name('near_five_small111.json').read_text())
    out={verify(z) for z in data}
    assert out=={(10,14,19),(12,29,34),(13,31,36),(15,51,56),(17,75,80),(19,103,108),(11,20,25),(12,22,27),(10,17,22),(11,30,35)}
    print('PASS',len(out),'exact integer certificates')
