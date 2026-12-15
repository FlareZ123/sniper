#!/usr/bin/env python3
"""Replay literal six-index certificates and certify finite group coverage.

No random search. All labels and group operations are exact integers.
Uses the prior A111 central extension and group construction routines.
Run from any directory: python3 six-stable-proof-certificate-agent66.py
"""
from itertools import combinations
from pathlib import Path
import importlib.util
import json

root = Path(__file__).parent
spec = importlib.util.spec_from_file_location("five", root / "five-stable-census-agent111.py")
f = importlib.util.module_from_spec(spec)
spec.loader.exec_module(f)
m = f.mod
C, A, D = f.C, f.A, f.D
data = json.loads((root / "six-stable-literal-agent66.json").read_text())

def unpack(s, n):
    assert len(s) == n*n
    a = [int(x,36) for x in s]
    assert all(0<=x<n for x in a)
    return tuple(tuple(a[i*n:(i+1)*n]) for i in range(n))

def validate(n,mul,AA,B,left=False):
    assert len(AA)==6 and len(set(AA))==6 and len(B)==len(set(B))>0
    assert all(0<=x<n for x in (*AA,*B))
    products = (lambda a,b:mul(b,a)) if left else mul
    occ={products(a,b) for a in AA for b in B}
    assert len(occ)==6*len(B)
    assert all(any(products(a,v) in occ for a in AA) for v in range(n))

def right_pair(n,mul,row):
    AA,B,C0 = (row[k] for k in ("A","B","C"))
    assert len(B)!=len(C0)
    for X in (B,C0): validate(n,mul,AA,X)

def full_mismatch(T,row):
    n=len(T);mul=lambda a,b:T[a][b]
    assert len(row["left"])!=len(row["right"])
    validate(n,mul,row["A"],row["left"],True)
    validate(n,mul,row["A"],row["right"],False)

def full_check(T):
    n=len(T); inv=[row.index(0) for row in T]
    assert n<18
    for X in combinations(range(1,n),5):
        S=(0,)+X
        right = {T[inv[a]][b] for a in S for b in S}
        left = {T[a][inv[b]] for a in S for b in S}
        if (len(right)==n)!=(len(left)==n):return False
    return True

def cover(generated,cert,n):
    assert len(generated)==len(cert)
    tables=[unpack(row["table"],n) for row in cert]
    for T in tables: f.verify_table(T)
    # Match each generated isomorphism class to exactly one certificate.
    buckets={}
    for i,T in enumerate(tables): buckets.setdefault(f.ranksig(T),[]).append((i,T))
    used=set()
    for G in generated:
        hit=[i for i,T in buckets.get(f.ranksig(G),[]) if f.isomorphic(G,T)]
        assert len(hit)==1, (n,hit)
        assert hit[0] not in used
        used.add(hit[0])
    assert len(used)==len(tables)
    return tables

def check_censuses():
    P8=[C(8),A(C(4),C(2)),A(A(C(2),C(2)),C(2)),D(4,2,3),m.Q8()]
    G16=f.dedup(E for T in P8 for E in f.gauge_ext(T))
    assert len(G16)==14
    tables16=cover(G16,data["order16"],16)
    badModels={"M16":D(8,2,5),"SD16":D(8,2,3),
               "H16":m.vector_action(2,2,4,lambda v:(v[1],v[0]))}
    seen=set()
    for T,row in zip(tables16,data["order16"]):
        if row["bad"] is not None:
            name=row["name"]
            assert name in badModels and name not in seen and f.isomorphic(T,badModels[name])
            full_mismatch(T,row["bad"])
            assert not full_check(T)
            seen.add(name)
        else:
            assert row["name"] is None and full_check(T)
    assert seen==set(badModels)
    print("ORDER16: 14 types; full failures H16, M16, SD16; all others exhaustive PASS",flush=True)

    G32=f.dedup(E for T in G16 for E in f.gauge_ext(T))
    assert len(G32)==51
    for T,row in zip(cover(G32,data["order32"],32),data["order32"]):
        right_pair(32,lambda a,b:T[a][b],row)
    print("ORDER32: all 51 types covered, 102 maximal right packings PASS",flush=True)

    A4=m.vector_action(2,2,3,lambda v:(v[1],v[0]^v[1]))
    G12=[C(12),A(C(6),C(2)),D(6,2,5),D(3,4,2),A4]
    S4=f.permgroup([(1,0,2,3),(1,2,3,0)])
    assert len(S4)==24
    G24=f.dedup([E for T in G12 for E in f.gauge_ext(T)]
            +[f.cyclic_kernel(3,P,h) for P in P8 for h in f.homs_cyclic(P,2)]
            +[S4])
    assert len(G24)==15
    for T,row in zip(cover(G24,data["order24"],24),data["order24"]):
        right_pair(24,lambda a,b:T[a][b],row)
    print("ORDER24: all 15 types covered, 30 maximal right packings PASS",flush=True)

    small={"D12":D(6,2,5),"Dic12":D(3,4,2),"A4":A4,"D14":D(7,2,6)}
    assert set(small)==set(data["smallFull"])
    for name,T in small.items():
        row=data["smallFull"][name]
        if name=="Dic12":
            assert row is None and full_check(T)
        else:
            full_mismatch(T,row)
            assert not full_check(T)
    print("ORDER12/14: full failures D12, A4, D14; Dic12 exhaustive PASS",flush=True)
    return A4

def named(A4):
    E32=A(C(3),C(3))
    A5=f.permgroup([(1,2,0,3,4),(1,2,3,4,0)])
    assert len(A5)==60
    models={
        "C9C3":A(C(9),C(3)),"Heis":m.heis3(),"C9sdC3":D(9,3,4),
        "C18":C(18),"D18":D(9,2,8),"E32C2":A(E32,C(2)),
        "E32mix":m.vector_action(3,2,2,lambda v:(-v[0]%3,v[1])),
        "E32inv":m.vector_action(3,2,2,lambda v:(-v[0]%3,-v[1]%3)),
        "V4C9":m.vector_action(2,2,9,lambda v:(v[1],v[0]^v[1])),
        "A4C3":A(A4,C(3)),
        "E24C3":m.vector_action(2,4,3,lambda v:(v[1],v[0]^v[1],v[3],v[2]^v[3])),
        "C4sqC3":m.vector_action(4,2,3,lambda v:(-v[1]%4,(v[0]-v[1])%4)),
        "E32C5":A(E32,C(5)),
        "C7C3":D(7,3,2),"C13C3":D(13,3,3),"C11C5":D(11,5,3),
        "A5":A5,"C30":C(30),
        **{f"C15C2_a{a}":D(15,2,a) for a in (4,11,14)}
    }
    for p in (5,7,11,13,17): models[f"C{p}sq"]=A(C(p),C(p))
    for p in (5,7):
        for a in ((1,2,4) if p==5 else (1,6)):
            models[f"C{p}C4_a{a}"]=D(p,4,a)
        models[f"C{p}V4"]=A(C(p),A(C(2),C(2)))
        models[f"D{2*p}C2"]=A(D(p,2,p-1),C(2))
    for p in (11,13,17): models[f"D{2*p}"]=D(p,2,p-1)
    modules=[(2,5,[1]*4),(2,7,[1,1,0]),(3,13,[2,2,0])]
    assert set(data["named"])==set(models)|{f"module_{p}_{l}" for p,l,c in modules}
    for name,T in models.items():
        row=data["named"][name]
        assert row["n"]==len(T)
        right_pair(len(T),lambda a,b:T[a][b],row)
    for p,l,c in modules:
        name=f"module_{p}_{l}"; row=data["named"][name]
        d=len(c)
        assert next(i for i in range(1,l) if pow(p,i,l)==1)==d
        N,mul=f.module_neighborhoods_k(p,l,c,tuple(row["A"]))
        n=l*p**d
        assert row["n"]==n==len(N)
        right_pair(n,mul,row)
    assert len(models)+len(modules)==41
    print("NAMED: all 41 unequal-size packing pairs PASS",flush=True)

if __name__=="__main__":
    named(check_censuses())
    print("SIX-INDEX LITERAL AND EXHAUSTIVE COVERAGE CERTIFICATE PASS: 107 right pairs, 6 left/right mismatches")
