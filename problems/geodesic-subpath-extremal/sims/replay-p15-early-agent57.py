#!/usr/bin/env python3
"""Second independent review replay. All inputs are immutable Git blobs.

Run in a fresh external directory. Nothing writes into the checkout.
The mathematical correctness review is separate from this execution check.
"""
from pathlib import Path
import concurrent.futures as cf
import gzip
import hashlib
import os
import re
import shutil
import subprocess as sp
import sys
import tempfile

SRC = Path(__file__).resolve().parent
PINS = {
    "geodesic-small-review38.cpp": "bcfa3874a12cb8c3974e48582ae9ab6b0e73b4d4",
    "geodesic-small-review38-output.txt": "dcbefcbb03aa8bbc15f9243f56bddef85e003303",
    "geodesic-half-independent-agent32.cpp": "b07bf6fcb689940555884760f9a3800659e14dea",
    "width32.py": "c1d2cffbf7135b37931271c741ea2026f8792742",
    "width32trade.py": "1b05e21089bec69a88e3685d8de333a811c025b7",
    "make-fast32.py": "de8533c8d7a50baa13cdef67a59a9350f45fa449",
    "geodesic-paired-endpoints-full-agent105.cpp": "fadfa0854720d498db4a4c9507d708b66ef4de20",
    "geodesic-paired-endpoints-full-agent105-output.txt.gz": "d246837bd956d3c1e3f67e46ed025f1fb5c2bae3",
}
EXPECTED = {
    15:(7,75,8878,1,1),16:(8,110,1788,1,1),17:(8,90,1242,1,1),
    18:(9,89,1352,1,1),19:(9,48,798,1,1),20:(10,61,2280,3,3),
    21:(10,56,2002,1,1),22:(11,53,2143,1,1),23:(11,56,2606,1,1),
    24:(12,80,5195,1,1),25:(12,58,3270,1,1),26:(13,97,8744,3,3),
    27:(13,100,8507,1,1),28:(14,103,12124,1,1),29:(14,105,15918,1,1),
    30:(15,157,28826,1,1),31:(15,122,17855,1,1),32:(16,208,54838,3,3),
    33:(16,202,55793,1,1),34:(17,206,69453,1,1),
}

def blob(data):
    return hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()

def stage(work, *names):
    for name in names:
        b = (SRC/name).read_bytes()
        assert blob(b) == PINS[name], (name, blob(b))
        (work/name).write_bytes(b)

def run(work, *cmd):
    p = sp.run(cmd, cwd=work, stdout=sp.PIPE, stderr=sp.PIPE)
    if p.returncode:
        print(p.stdout.decode(errors="replace")[-2000:])
        print(p.stderr.decode(errors="replace")[-5000:])
        p.check_returncode()
    return p.stdout

def compile(work, source, std="c++17"):
    run(work,"g++","-O3","-std="+std,source,"-o","check")

def small(work):
    stage(work,"geodesic-small-review38.cpp","geodesic-small-review38-output.txt")
    compile(work,"geodesic-small-review38.cpp","c++20")
    data = run(work,"./check","2","14")
    assert data == (work/"geodesic-small-review38-output.txt").read_bytes()
    for line in data.decode().splitlines():
        if line.startswith("ORDER") or line.startswith("  "): print(line)
    return data

def half(work,lo,hi):
    stage(work,"geodesic-half-independent-agent32.cpp","width32.py")
    source = "geodesic-half-independent-agent32.cpp"
    width = "width32.py"
    if lo >= 31:
        stage(work,"width32trade.py","make-fast32.py")
        shutil.copyfile(work/source,work/"half32.cpp")
        run(work,sys.executable,"-B","make-fast32.py")
        source="half32fast.cpp";width="width32trade.py"
        assert blob((work/source).read_bytes())=="3928d41a4b7554e0e619a1a54e1309be17e647d0"
    compile(work,source)
    widths=run(work,sys.executable,"-B",width,str(lo),str(hi)).decode().splitlines()
    assert [int(line.split()[0]) for line in widths]==list(range(lo,hi+1))
    output=[]
    for line in widths:
        n,ds=line.split(); n=int(n)
        dlist=list(map(int,ds.split(",")))
        assert len(dlist)==n//2
        seen={}
        for r,d in enumerate(dlist,1):
            o=run(work,"./check",str(n),str(r),str(d))
            output.append(o)
            terminal=o.decode().splitlines()[-1].split()
            assert list(map(int,terminal[:2]))==[n,r]
            if terminal[2]=="SKIP":
                seen[r]=(0,0,0,0)
            else:
                assert terminal[2]=="PASS"
                assert [z.split("=")[0] for z in terminal[3:]]==["H","nodes","leaves","ties"]
                seen[r]=tuple(int(z.split("=")[1]) for z in terminal[3:])
        got=(len(seen),)+tuple(sum(v[i] for v in seen.values()) for i in range(4))
        assert got==EXPECTED[n],(n,got,EXPECTED[n])
        print(n,*got,flush=True)
    data=b"".join(output)
    if lo==15 and hi==30:
        assert hashlib.sha256(data).hexdigest()=="3f79218855f83e2935ec5b2ad783dc0e6ec1ce30bfde2ed65cbeade9adbc9903"
    if lo==31 and hi==34:
        assert hashlib.sha256(data).hexdigest()=="f3ff82dabcd83098fff5d4cef963da4ccf1fe9bec773a9891e94fd26b7d6b4f4"
    return data

def paired(work,lo,hi):
    source="geodesic-paired-endpoints-full-agent105.cpp"
    archive="geodesic-paired-endpoints-full-agent105-output.txt.gz"
    stage(work,source,archive)
    compile(work,source)
    expected=[line for line in gzip.decompress((work/archive).read_bytes()).splitlines(keepends=True)
              if lo<=int(line.split()[0])<=hi]
    cases=[(n,d) for n in range(lo,hi+1) for d in range(4,n)]
    assert len(expected)==len(cases)
    def one(case):
        return run(work,"./check",*map(str,case))
    output=[]
    # Distinct fixed-order/diameter checks share no mutable state.
    with cf.ThreadPoolExecutor(max_workers=min(3,os.cpu_count() or 1)) as pool:
        for case,o,e in zip(cases,pool.map(one,cases),expected):
            assert o==e, (case,o,e)
            assert b" open=0 " in o
            output.append(o)
            print(o.decode().strip(),flush=True)
    return b"".join(output)

def main():
    part=sys.argv[1]
    with tempfile.TemporaryDirectory(prefix="p15-57-") as root:
        work=Path(root)
        if part=="small": data=small(work)
        elif part.startswith("half"):
            lo,hi=map(int,part[4:].split("-"))
            assert (15<=lo<=hi<=30) or (31<=lo<=hi<=34)
            data=half(work,lo,hi)
        elif part.startswith("paired"):
            lo,hi=map(int,part[6:].split("-"))
            assert 35<=lo<=hi<=39
            data=paired(work,lo,hi)
        else: raise ValueError(part)
        print("PASS",part,"sha256",hashlib.sha256(data).hexdigest(),flush=True)
        if "SNIPER_REPLAY_OUT" in os.environ:
            (Path(os.environ["SNIPER_REPLAY_OUT"])/"exact-stdout.txt").write_bytes(data)

if __name__=="__main__":
    main()
