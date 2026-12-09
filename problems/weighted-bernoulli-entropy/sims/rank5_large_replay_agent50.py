#!/usr/bin/env python3
"""Replay the rank-four envelopes and large-active-support rank-five proof.

Run from the problem directory with C++17, Boost multiprecision and Python 3.
The exact cost table is generated at /tmp/curvature_cost.txt. The n=24 signed
census can take several minutes; no random search or floating-point is used.
"""
from pathlib import Path
import collections
import subprocess as sp
import tempfile
import re

S = 10**6
root = Path(__file__).resolve().parent
def run(args, **kw):
    return sp.run([str(x) for x in args], check=True, **kw)
def build(src, binary):
    run(["g++", "-O3", "-std=c++17", src, "-o", binary])
with tempfile.TemporaryDirectory(prefix="rank5-large-") as tmp:
    t = Path(tmp)
    costsrc = t/"cost.cpp"
    # Same integer formula, larger range; powers are cpp_int and indices <=52.
    costsrc.write_text((root/"sharp_curvature_cost_agent50.cpp").read_text().replace("nmax<=40", "nmax<=52"))
    build(costsrc,t/"cost")
    with open("/tmp/curvature_cost.txt","w") as out:
        run([t/"cost",5,52],stdout=out)
    U=collections.defaultdict(int)
    for line in open("/tmp/curvature_cost.txt"):
        n,h,d,c=map(int,line.split())
        U[n,h]=max(U[n,h],c)
    assert all(U[n,h]>0 for n in range(5,53) for h in range(2,n+1))
    assert all(U[n,h]>=U[n,h+1] for n in range(5,53) for h in range(2,n))
    # Instrument the previously exhaustive sparse rank-four census to record
    # a uniform upper bound, not just its yes/no concavity decision.
    src=(root/"rank4_sparse_agent50.cpp").read_text()
    assert "I C[41][41]{};" in src
    src=src.replace("I C[41][41]{};", "I C[64][64]{},maxcost[35]{};")
    needle="if(tot<=target){stage=1;return true;}"
    assert needle in src
    src=src.replace(needle,"I best=tot;for(int i=0;i<Rn;i++)best=min(best,tot-B[i]+P[i]);maxcost[N]=max(maxcost[N],best);\n  "+needle)
    needle='<<" fail "<<fail[n]<<endl;'
    assert needle in src
    src=src.replace(needle,'<<" fail "<<fail[n]<<" maxcost "<<maxcost[n]<<endl;')
    (t/"sparse.cpp").write_text(src)
    build(t/"sparse.cpp",t/"sparse")
    def envelope(minn,maxh):
        p=run([t/"sparse",minn,maxh,t/"sparse-fail"],stdout=sp.PIPE,text=True)
        print(p.stdout,flush=True)
        assert not (t/"sparse-fail").read_text().strip()
        rows={}
        for line in p.stdout.splitlines():
            if line and line[0].isdigit():
                n=int(line.split()[0])
                rows[n]=int(re.search(r"maxcost (\d+)",line)[1])
        assert set(rows)==set(range(minn,4*maxh-2))
        return rows
    a=envelope(14,7)
    assert [a[n] for n in range(14,26)]==[13852666,12178872,10560625,7778887,6688648,5199753,3832210,3369940,2914143,2543866,2194499,2021541]
    b=envelope(23,8)
    assert max(b.values())<=4*S
    E={}
    for n in range(5,53):
        if n<=8:E[n]=4*S
        elif n<=13:E[n]=n*S
        elif n<=25:E[n]=max(4*S,a[n],3*S+(28 if n<=21 else 19)*U[n,8])
        else:E[n]=max(4*S,3*S+19*U[n,(n+6)//4])
    assert max(E.values())<=14*S
    assert max(E[n] for n in range(42,53))<=4*S
    assert all(U[n,8]<S for n in range(14,26))
    for n in range(24,37):
        c=max(max(k*S+(94-k)*U[n,9] for k in range(4)),
              max(E[m]+57*U[n,max(9,n-m)] for m in range(5,min(n-1,32)+1)),
              4*S+90*U[n,9] if n<=32 else 0)
        assert c<n*S,(n,c)
        print("short-span rank-five bound",n,c,flush=True)
    for name in ["private","private_recursive","private_sign"]:
        build(root/f"rank5_{name}_agent50.cpp",t/name)
    for n in range(24,37):
        p=t/f"fail-{n}"
        run([t/"private",n,p])
        if n>=27:
            assert not p.read_text().strip()
        else:
            assert p.read_text().strip()
            if n==24:
                q=t/"recursive-24"
                run([t/"private_recursive",24,p,q])
                p=q
            run([t/"private_sign",n,p])
    print("PASS: every rank-five collision space with at least 24 active coordinates")
