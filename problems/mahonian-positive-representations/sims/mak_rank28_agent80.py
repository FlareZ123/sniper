#!/usr/bin/env python3
"""Exact rank-28 two-LA-column census outside both classified rank-27 slices.

Uses the pinned A55/A7 analytic bounds and exact filter/join. No change to
the original evidence sources. All generated source edits are literal,
checked once, and only omit previously completely classified subspaces.
"""
import argparse
import hashlib
import inspect
import itertools as it
import math
from pathlib import Path
import subprocess as sub
import numpy as np
import sympy as sp

HERE = Path(__file__).resolve().parent
PINS = {
    "mak_restricted_agent55.py":"901e23b753a57d928da1df8bf6d3a191f25924bd",
    "mak_extreme_shell_agent7.py":"7adadb51ad71e80d2d2312b9801f105b0255f8db",
    "mak_macro_bound_agent7.py":"6537cd08ae4d638254bc75d6d3da6d5140ff7cc4",
    "mak_restricted_filter_agent55.cpp":"7429aed58010bb1f2533ea00e07704acf0425281",
    "mak_extreme_census_agent7.cpp":"34e3a913bd6674a5b2d668eb476316a0b32e53ab",
    "identify_restricted_agent55.py":"b1c92f0f4d19d89eeec840c442f64a23bdd94899",
}

def gitblob(b):
    return hashlib.sha1(b"blob "+str(len(b)).encode()+b"\0"+b).hexdigest()

def once(s, old, new):
    assert s.count(old)==1, old
    return s.replace(old,new,1)

def primitive(row):
    d=math.lcm(*(int(x.q) for x in row))
    a=[int(x*d) for x in row]
    g=math.gcd(*a)
    assert g>0
    return [x//g for x in a]

def membership(V):
    V=V[:,list(V.rref()[1])]
    r=list(V.T.rref()[1])
    U=V[r,:].inv()
    def test(v):
        return V*(U*v[r,:])==v
    return V.cols,test

def run(work,cols,nmax):
    for name,pin in PINS.items():
        assert gitblob((HERE/name).read_bytes())==pin,(name,pin)
    import mak_restricted_agent55 as m
    Y,Z,g=m.restrict(m.BASE+cols)
    d=Y.cols
    print("PAIR",cols,"raw rank",d+19,"macro rank",d,flush=True)
    if d==8:
        assert all(m.restrict(m.BASE+[j])[0].row_join(Y).rank()==8 for j in cols)
        print("ALREADY_CLASSIFIED same macro subspace and full kernel",flush=True)
        return
    assert d==9
    # Generalize A55's generator from one/full LA tables to this pair.
    # The complete proof of its exact outward rounding and gates is
    # unchanged. Its global q cap is reduced using A67's completed shells.
    src=inspect.getsource(m.make)
    src=once(src,"assert d== (8 if len(cols)==1 else 11)","assert d==9")
    src=once(src,"qmax=min(1872,cap_bound(Y,Z,slopes))","qmax=min(1728,cap_bound(Y,Z,slopes))")
    old="assert qmax==({24:1752,25:1656,26:1704,27:1848,28:1704,29:1728}[cols[0]] if len(cols)==1 else 1872)"
    src=once(src,old,"assert 0<=qmax<=1728 and qmax%24==0")
    env=dict(vars(m));exec(compile(src,"<checked-rank28-generator>","exec"),env)
    if not (work/"filter.txt").is_file():m.prep(work)
    env["make"](cols,work)
    Yr=Y*m.lll(g)
    data=list(map(int,(work/"dataLA.txt").read_text().split()))
    assert data[0]==d
    cap=data[2:2+d]
    assert sp.Matrix(15,d,data[2+d:2+d+15*d])==Yr
    # Each solved one-column subspace contains the entire 17D kernel.
    # In rank nine its macro image is a hyperplane. Exact annihilator
    # restriction gives the primitive row in reduced macro coordinates.
    cuts=[]
    for j in cols:
        Yj,_,_=m.restrict(m.BASE+[j])
        annihilator=sp.Matrix.hstack(*Yj.T.nullspace()).T
        C=annihilator*Yr
        assert C.rank()==1 and Yj.row_join(Y).rank()==9
        row=primitive(next(list(C[i,:]) for i in range(C.rows) if any(C[i,:])))
        assert sum(abs(x)*b for x,b in zip(row,cap))<2**62
        assert sp.Matrix([row]).rank()==1
        cuts.append(row)
    print("EXACT_SINGLE_COLUMN_EXCLUSION_ROWS",cuts,flush=True)
    lines=[]
    for row in cuts:
        expr="+".join("("+str(a)+"LL)*z["+str(i)+"]" for i,a in enumerate(row) if a)
        lines.append(" if(("+expr+")==0)return;")
    cpp=(HERE/"mak_restricted_filter_agent55.cpp").read_text()
    cpp=once(cpp,"void handle(){++leaves;","void handle(){++leaves;\n"+"\n".join(lines)+"\n")
    (work/"filter28.cpp").write_text(cpp)
    sub.run(["g++","-O3","-std=c++17",str(work/"filter28.cpp"),"-o",str(work/"filter28")],check=True)
    sub.run([str(work/"filter28"),str(work/"dataLA.txt"),str(work/"dirs.txt")],check=True)
    sub.run(["g++","-O3","-std=c++17",str(HERE/"mak_extreme_census_agent7.cpp"),"-o",str(work/"census")],check=True)
    with (work/"result.txt").open("w") as out:
        sub.run([str(work/"census"),str(work/"census.txt"),str(work/"dirs.txt"),"0","1728"],stdout=out,check=True)
    # Exact canonical coordinates; the 188-law catalog is reconstructed
    # from the pinned proofs/packets, not finite histogram extrapolation.
    import identify_restricted_agent55 as ident
    known=set(ident.known_laws().values())
    for s in ("cdbcddabdac9dddcdccbcdbbbbcdcccdab","dcccccaceac9cdecccdbccbabbccdcccbc"):
        known.add(tuple(int(c,36)-12 for c in s))
    assert len(known)==188
    U=sp.Matrix(ident.W[:,m.PIV])
    rank,test=membership(sp.Matrix(m.W[:,m.BASE+cols]))
    singles=[membership(sp.Matrix(m.W[:,m.BASE+[j]]))[1] for j in cols]
    assert rank==28
    def in_domain(x):
        return test(U*sp.Matrix(x))
    def in_solved(x):
        v=U*sp.Matrix(x)
        return any(t(v) for t in singles)
    expected={x for x in known if in_domain(x)}
    expected_new=expected-{x for x in expected if in_solved(x)}
    # All genuine laws in the searched slice must survive. Other laws
    # in the two solved slices are supplied by A55's theorem.
    sol=ident.solutions(work/"result.txt")
    assert all(in_domain(x) and not in_solved(x) for q,x in sol)
    assert expected_new <= {x for q,x in sol}
    unknown=[(q,x) for q,x in sol if x not in known]
    print("S6_COUNTS",len(sol),"known_outside",len(expected_new),"unknown_outside",len(unknown),
          "known_domain",len(expected),flush=True)
    for line in (work/"result.txt").read_text().splitlines():
        if line.startswith("TOTAL "): print(line,flush=True)
    # Exact integer histograms for only the new finite candidates. The
    # known laws already have all-order proofs.
    for n in range(7,nmax+1):
        if not unknown:break
        target=[1]
        for j in range(1,n+1):
            t=[0]*(len(target)+j-1)
            for i,v in enumerate(target):
                for k in range(j):t[i+k]+=v
            target=t
        C=np.column_stack([np.array(x+(1,),dtype=np.int64) for q,x in unknown])
        assert (n*n+n)*int(np.abs(C).sum(axis=0).max())<2**62
        counts=np.zeros((len(unknown),len(target)),dtype=np.int64)
        alive=np.ones(len(unknown),dtype=bool)
        words=it.permutations(range(n))
        while True:
            batch=list(it.islice(words,4096))
            if not batch:break
            W=np.array([m.features(w) for w in batch],dtype=np.int64)
            F=W[:,m.PIV+[50]]@C
            for j in np.flatnonzero(alive):
                s=F[:,j]
                if int(s.min())<0 or int(s.max())>=len(target):
                    alive[j]=False;continue
                counts[j]+=np.bincount(s,minlength=len(target))
                if np.any(counts[j]>target):alive[j]=False
            if not np.any(alive):break
        unknown=[x for j,x in enumerate(unknown) if alive[j] and np.array_equal(counts[j],target)]
        print("HIGHER_ORDER",n,"unknown",len(unknown),flush=True)
    for q,x in unknown: print("UNKNOWN",q,*x,flush=True)
    if not unknown:
        print("COMPLETE_RANK28_CLASSIFICATION",*cols,"all_order_laws",len(expected),
              "outside_single_slices",len(expected_new),flush=True)
    else:
        print("NECESSARY_CANDIDATES_ONLY",len(expected),len(unknown),flush=True)

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("work",type=Path);ap.add_argument("cols",nargs=2,type=int)
    ap.add_argument("--nmax",type=int,default=9)
    args=ap.parse_args()
    assert sorted(set(args.cols))==sorted(args.cols) and all(24<=j<=29 for j in args.cols)
    assert 6<=args.nmax<=10
    args.work.mkdir(parents=True,exist_ok=True)
    run(args.work.resolve(),sorted(args.cols),args.nmax)
