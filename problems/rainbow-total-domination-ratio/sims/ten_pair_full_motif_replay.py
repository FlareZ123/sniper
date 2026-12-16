#!/usr/bin/env python3
"""Exact both difficult ten-pair matching-core obstructions, with RUP certificate.
Uses check_rup from nine_pair_projection_replay.py. Run without -O.
Usage: python3 ten_pair_full_motif_replay.py /path/to/cadical [2233 or 2224]
"""
from itertools import product,combinations,permutations
from functools import lru_cache
from pathlib import Path
import hashlib, subprocess, sys, tempfile
from nine_pair_projection_replay import check_rup

def build_cnf(which="2224"):
    assert which in ("2224","2233")
    profile = ("22","22","22","2222") if which=="2224" else ("22","22","222","222")
    target = 11
    comps=[];colors=[];N=[];n=0
    for s in profile:
        cc=[];cs=[]
        for ch in s:
            k=int(ch); assert k>=2
            st=tuple(range(n,n+k));cc.append(st);cs+=st
            mask=sum(1<<i for i in st);N.append(mask)
            N.extend((1<<n)|(1<<i) for i in st[1:]);n+=k
        comps.append(cc);colors.append(cs)
    m=sum(map(len,comps));C=tuple(sum(1<<i for i in t) for t in product(*colors));nc=len(C)
    masks=[[sum(1<<i for i in c) for c in cc] for cc in comps]
    @lru_cache(None)
    def ext(p):return tuple(j+1 for j,c in enumerate(C) if c&p==p)
    clauses=[];variables={}
    def presence(p):
        if p in variables:return variables[p]
        x=ext(p);assert x
        if len(x)==1:return x[0]
        v=nc+len(variables)+1;variables[p]=v
        clauses.extend((-a,v) for a in x);clauses.append((-v,*x));return v
    def positive(S):return tuple(j+1 for j,c in enumerate(C) if not c&S)
    def covered(S):
        u=0
        for i in range(n):
            if S>>i&1:u|=N[i]
        return u
    for t in combinations(range(n),target):
        S=sum(1<<i for i in t)
        if covered(S)==(1<<n)-1:clauses.append(positive(S))
    assert len(clauses)==5120
    def forbid(P,l):
        u=0
        for p in P:assert p and ext(p);u|=p
        assert not (u&sum(1<<i for i in colors[l]))
        mix=sum((s&u)==s for j,cc in enumerate(masks) if j!=l for s in cc)
        assert m-len(comps[l])+len(colors[l])+len(P)-mix<=target
        # Extensions need not be distinct: duplicates only lower the cost.
        clauses.append(tuple(-presence(p) for p in P))
    two=four=0
    for l in range(4):
        if m-len(comps[l])+len(colors[l])!=target+1:continue
        others=[a for a in range(4) if a!=l]
        for a,b,c in product(*(comps[i] for i in others)):
            if len(a)==len(b)==len(c)==2:
                for i,j in product(range(2),repeat=2):
                    forbid([sum(1<<x for x in (a[0],b[i],c[j])),sum(1<<x for x in (a[1],b[1-i],c[1-j]))],l);two+=1
        for light in others:
            a,b=[i for i in others if i!=light]
            for pa,pb in product(combinations(comps[a],2),combinations(comps[b],2)):
                A=sum(pa,());B=sum(pb,())
                if len(A)!=4 or len(B)!=4:continue
                for pp in permutations(B):
                    S=[(1<<x)|(1<<y) for x,y in zip(A,pp)]
                    for L in comps[light]:
                        if len(L)>4:continue
                        for pos in permutations(range(4),len(L)):
                            P=S.copy()
                            for i,x in zip(pos,L):P[i]|=1<<x
                            forbid(P,l);four+=1
    if which=="2233":
        # Entire three-pair color + four leaves covering six other pairs.
        extra=0
        for l in range(4):
            if len(comps[l])!=3:continue
            others=[i for i in range(4) if i!=l]
            for chosen in product(*(combinations(comps[i],2) for i in others)):
                A,B,D=[sum(x,()) for x in chosen]
                assert len(A)==len(B)==len(D)==4
                for b,d in product(permutations(B),permutations(D)):
                    forbid([sum(1<<x for x in t) for t in zip(A,b,d)],l);extra+=1
        assert (two,four,extra)==(144,20736,3456)
        assert nc+len(variables)==1188 and len(clauses)==35252
    else:
        assert (two,four)==(192,24192)
        assert nc+len(variables)==1040 and len(clauses)==34640
    return f'p cnf {nc+len(variables)} {len(clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in clauses)

def main():
    if not __debug__: raise RuntimeError("Run without -O")
    which=sys.argv[2] if len(sys.argv)>2 else '2224'
    cnf=build_cnf(which)
    print("CNF SHA256:",hashlib.sha256(cnf.encode()).hexdigest())
    assert hashlib.sha256(cnf.encode()).hexdigest()=={"2224":"2e70bce97de18f4b00e15a693311b2d5f6371012ee0cbf1ab3bdc3f05aa8d9db","2233":"12fa8c8cc1342cf02d428eb29775227fcda7eb5b133d500f3f90ea2166898f10"}[which]
    with tempfile.TemporaryDirectory() as d:
        f=Path(d)/"full.cnf";p=Path(d)/"full.lrat";f.write_text(cnf)
        run=subprocess.run([sys.argv[1] if len(sys.argv)>1 else "cadical","--lrat","--no-binary",str(f),str(p)],stdout=subprocess.DEVNULL)
        assert run.returncode==20
        proof=p.read_text()
        print("LRAT SHA256:",hashlib.sha256(proof.encode()).hexdigest())
        check_rup(cnf,proof)
if __name__=="__main__":main()
