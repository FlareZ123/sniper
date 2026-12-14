#!/usr/bin/env python3
"""Exact finite-field scan of the balanced-skew four-distinct profile system."""
from itertools import product
import json
from pathlib import Path
HERE=Path(__file__).resolve().parent
DATA=HERE/"skew_three_values135.json"
E=(4,5,8,10)
U=tuple(g for g in range(4,16) if g not in E)
PRIMES=(11,13,17,19,23,29,31,37,41)

def hit(w,g):
    return ((w & g).bit_count() & 1)==1

def profiles_from_data():
    d=json.loads(DATA.read_text())
    certs=list(d["same"].values())+list(d["cross"].values())+[d["same_opposite"],d["cross_opposite"]]+list(d["parametric"])
    ps=set()
    for c in certs:
        q=tuple(c.get("Q",(6,7)))
        for v,shift,_ in c["rows"]:
            ps.add((int(v),tuple(shift),q))
    ps=sorted(ps)
    assert len(ps)==86
    return ps

def alphas(s):
    assert -1<=s<=1
    return [(a,b,c) for a in range(s+2) for b in range(s+2-a) for c in range(s+2-a-b)]

def build(ps):
    rows=[]; cols=set()
    for v,d,q0 in ps:
        q=set(q0)
        for g in U:
            if hit(v,g):
                if g in q:q.remove(g)
                else:q.add(g)
        ties=[]
        for w in range(16):
            G=sum(1-2*int(g in q) for g in U if hit(w,g))
            G+=sum(1-2*d[i] for i,g in enumerate(E) if hit(w,g))
            assert G>=0
            if G:continue
            e=tuple(1-d[i] if hit(w,E[i]) else d[i] for i in range(4))
            s=sum(e)
            if s < -1:continue
            assert s<=1
            aa=alphas(s); key=(v^w,s)
            ties.append((e,key,aa))
            for a in aa:cols.add(key+a)
        rows.append(ties)
    cols=sorted(cols)
    assert len(cols)==60
    return rows,cols

def matrix(rows,cols,x,y,z,p):
    ix={k:i for i,k in enumerate(cols)}; n=len(cols); M=[]
    for ties in rows:
        row=[0]*(n+1)
        for e,key,aa in ties:
            e0,e1,e2,e3=e
            f=pow(x,e1,p)*pow(y,e2,p)*pow(z,e3,p)%p
            for a0,a1,a2 in aa:
                c=f*pow(e0,a0,p)%p*pow(e1,a1,p)%p*pow(e2,a2,p)%p
                j=ix[key+(a0,a1,a2)]
                row[j]=(row[j]+c)%p
        row[n]=1; M.append(row)
    return M

def inconsistent(M,n,p):
    m=len(M); r=0
    for c in range(n):
        q=r
        while q<m and M[q][c]==0:q+=1
        if q==m:continue
        M[r],M[q]=M[q],M[r]
        inv=pow(M[r][c],p-2,p)
        for j in range(c,n+1):M[r][j]=M[r][j]*inv%p
        for i in range(r+1,m):
            f=M[i][c]
            if f:
                for j in range(c,n+1):M[i][j]=(M[i][j]-f*M[r][j])%p
        r+=1
    return any(not any(row[:n]) and row[n] for row in M[r:])

def main():
    rows,cols=build(profiles_from_data()); total=0
    for p in PRIMES:
        assert all(p%d for d in range(2,int(p**0.5)+1))
        values=[a for a in range(1,p) if a!=1]; checked=soluble=0
        for x,y,z in product(values,repeat=3):
            if len({1,x,y,z})!=4:continue
            checked+=1
            if not inconsistent(matrix(rows,cols,x,y,z,p),len(cols),p):soluble+=1
        expected=(p-2)*(p-3)*(p-4)
        assert checked==expected,(p,checked,expected)
        assert soluble==0,(p,soluble)
        total+=checked
        print(f"p={p}: {checked} normalized tuples; 0 soluble")
    assert total==149862
    print(f"PASS: 86 profiles, 60 columns, {total} exact tuples.")

if __name__=="__main__":main()
