#!/usr/bin/env python3
"""Exact finite-index certificate after the b>=7a^2 and c cutoffs.

Adapts two fixed, independently structured A39/A94 source implementations.
Each witness controls all integer ambient residues modulo its prime.
"""
from pathlib import Path
import argparse, hashlib, subprocess as sp, tempfile

HERE=Path(__file__).resolve().parent
EXPECTED_BLOBS={
    "a4_sieve_agent94.cpp":"5ad3827748c753d4298293234b67b85fd7b2bde0",
    "verify_a4_sieve_agent94.cpp":"5531420a4477725e9e644e954352ae3c07d7a63d",
}
def git_blob(data):
    return hashlib.sha1(f"blob {len(data)}\0".encode()+data).hexdigest()

def pair_range(a,lo,hi):
    return ((b,c) for b in range(lo,hi+1)
            for c in range(b+1,min(9*b,(5*b*(b-1)-1)//(b-a)+1)))

def adapt(source,a,maxp):
    data=(HERE/source).read_bytes()
    assert git_blob(data)==EXPECTED_BLOBS[source], "base source changed"
    s=data.decode()
    hi=7*a*a-1
    s=s.replace("const int a=4;",f"const int a={a};")
    s=s.replace("atoi(argv[1]):5,hi=argc>2?atoi(argv[2]):99",
                f"atoi(argv[1]):{a+1},hi=argc>2?atoi(argv[2]):{hi}")
    s=s.replace("5<=lo&&lo<=hi&&hi<=99",f"{a+1}<=lo&&lo<=hi&&hi<={hi}")
    s=s.replace("2001",str(maxp+1)).replace("2000",str(maxp))
    if source.startswith("verify"):
        n=sum(1 for _ in pair_range(a,a+1,hi))
        s=s.replace("lo==5&&hi==99)assert(rows==21351)",
                    f"lo=={a+1}&&hi=={hi})assert(rows=={n})")
    assert f"const int a={a};" in s and f"hi<={hi}" in s
    assert "hi<=99" not in s and "int c=b+1;c<9*b&&c*(b-a)<5*b*(b-1)" in s
    return s

def run(a,lo,hi,maxp,out):
    assert 5<=a<=30 and a+1<=lo<=hi<7*a*a and maxp<=40000
    expected=list(pair_range(a,lo,hi))
    assert expected and max(c for _,c in expected)<maxp
    print(f"Start a={a} b={lo}..{hi}: {len(expected)} index pairs",flush=True)
    with tempfile.TemporaryDirectory() as t:
        t=Path(t)
        for key,source in (("gen","a4_sieve_agent94.cpp"),("verify","verify_a4_sieve_agent94.cpp")):
            cpp=t/(key+".cpp");cpp.write_text(adapt(source,a,maxp))
            sp.run(["g++","-O3","-Wall","-Wextra","-Werror","-std=c++17",str(cpp),"-o",str(t/key)],check=True)
        with out.open("wb") as f, out.with_suffix(".generator.log").open("wb") as log:
            sp.run([str(t/"gen"),str(lo),str(hi),str(maxp)],stdout=f,stderr=log,check=True)
        with out.open("r") as f:
            for b,c in expected:
                row=f.readline().split(",")
                assert len(row)==4 and (int(row[0]),int(row[1]))==(b,c)
            assert not f.readline()
        with out.open("rb") as f:
            v=sp.run([str(t/"verify"),str(lo),str(hi)],stdin=f,capture_output=True,check=True)
        print(out.with_suffix(".generator.log").read_text().splitlines()[-1],flush=True)
        print(v.stdout.decode().strip(),flush=True)
        print("SHA256",hashlib.sha256(out.read_bytes()).hexdigest(),flush=True)

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("a",type=int)
    ap.add_argument("lo",type=int)
    ap.add_argument("hi",type=int)
    ap.add_argument("maxp",type=int)
    ap.add_argument("out",type=Path)
    ar=ap.parse_args()
    run(ar.a,ar.lo,ar.hi,ar.maxp,ar.out)
